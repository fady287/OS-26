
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
  800048:	e8 54 1f 00 00       	call   801fa1 <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 00 30 80 00       	push   $0x803000
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 7f 1b 00 00       	call   801bdf <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 02 30 80 00       	push   $0x803002
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 69 1b 00 00       	call   801bdf <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int * finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 0b 30 80 00       	push   $0x80300b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 53 1b 00 00       	call   801bdf <sget>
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
  8000a2:	68 19 30 80 00       	push   $0x803019
  8000a7:	ff 75 ec             	pushl  -0x14(%ebp)
  8000aa:	50                   	push   %eax
  8000ab:	e8 2a 29 00 00       	call   8029da <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 1b 30 80 00       	push   $0x80301b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 13 29 00 00       	call   8029da <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 24 30 80 00       	push   $0x803024
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 fc 28 00 00       	call   8029da <get_semaphore>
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
  8000f0:	68 19 30 80 00       	push   $0x803019
  8000f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000f8:	e8 e2 1a 00 00       	call   801bdf <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 24 30 80 00       	push   $0x803024
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 cc 1a 00 00       	call   801bdf <sget>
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
  800129:	e8 c6 28 00 00       	call   8029f4 <wait_semaphore>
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
  800143:	e8 f8 29 00 00       	call   802b40 <acquire_uspinlock>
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
  80017f:	e8 af 28 00 00       	call   802a33 <env_sleep>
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
  8001c4:	e8 6a 28 00 00       	call   802a33 <env_sleep>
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
  800208:	e8 26 28 00 00       	call   802a33 <env_sleep>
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
  800220:	e8 e9 27 00 00       	call   802a0e <signal_semaphore>
  800225:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022e:	e8 c1 27 00 00       	call   8029f4 <wait_semaphore>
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
  800249:	e8 c0 27 00 00       	call   802a0e <signal_semaphore>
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
  800263:	e8 d8 28 00 00       	call   802b40 <acquire_uspinlock>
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
  80027e:	e8 ef 28 00 00       	call   802b72 <release_uspinlock>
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
  800288:	e8 83 1a 00 00       	call   801d10 <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800290:	8b 00                	mov    (%eax),%eax
  800292:	8d 50 01             	lea    0x1(%eax),%edx
  800295:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800298:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029a:	e8 8b 1a 00 00       	call   801d2a <sys_unlock_cons>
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
  8002ae:	e8 d5 1c 00 00       	call   801f88 <sys_getenvindex>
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
  800313:	0f 84 b8 01 00 00    	je     8004d1 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800319:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80031f:	bb 74 31 80 00       	mov    $0x803174,%ebx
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
  800357:	e8 2c 1e 00 00       	call   802188 <sys_utilities>
  80035c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80035f:	e8 ac 19 00 00       	call   801d10 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 50 30 80 00       	push   $0x803050
  80036c:	e8 72 02 00 00       	call   8005e3 <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800374:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800377:	85 c0                	test   %eax,%eax
  800379:	74 58                	je     8003d3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037b:	e8 26 1e 00 00       	call   8021a6 <sys_get_optimal_num_faults>
  800380:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800383:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800389:	bb d8 31 80 00       	mov    $0x8031d8,%ebx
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
  8003b6:	e8 cd 1d 00 00       	call   802188 <sys_utilities>
  8003bb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c4:	68 78 30 80 00       	push   $0x803078
  8003c9:	e8 15 02 00 00       	call   8005e3 <cprintf>
  8003ce:	83 c4 10             	add    $0x10,%esp
  8003d1:	eb 59                	jmp    80042c <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d8:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8003de:	a1 20 40 80 00       	mov    0x804020,%eax
  8003e3:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003e9:	83 ec 04             	sub    $0x4,%esp
  8003ec:	52                   	push   %edx
  8003ed:	50                   	push   %eax
  8003ee:	68 9c 30 80 00       	push   $0x80309c
  8003f3:	e8 eb 01 00 00       	call   8005e3 <cprintf>
  8003f8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fb:	a1 20 40 80 00       	mov    0x804020,%eax
  800400:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800406:	a1 20 40 80 00       	mov    0x804020,%eax
  80040b:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800411:	a1 20 40 80 00       	mov    0x804020,%eax
  800416:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80041c:	51                   	push   %ecx
  80041d:	52                   	push   %edx
  80041e:	50                   	push   %eax
  80041f:	68 c4 30 80 00       	push   $0x8030c4
  800424:	e8 ba 01 00 00       	call   8005e3 <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80042c:	a1 20 40 80 00       	mov    0x804020,%eax
  800431:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	50                   	push   %eax
  80043b:	68 1c 31 80 00       	push   $0x80311c
  800440:	e8 9e 01 00 00       	call   8005e3 <cprintf>
  800445:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800448:	83 ec 0c             	sub    $0xc,%esp
  80044b:	68 30 31 80 00       	push   $0x803130
  800450:	e8 8e 01 00 00       	call   8005e3 <cprintf>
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
  80047a:	68 47 31 80 00       	push   $0x803147
  80047f:	e8 5f 01 00 00       	call   8005e3 <cprintf>
  800484:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800487:	ff 45 e4             	incl   -0x1c(%ebp)
  80048a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80048e:	7e d1                	jle    800461 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800490:	83 ec 0c             	sub    $0xc,%esp
  800493:	68 56 31 80 00       	push   $0x803156
  800498:	e8 46 01 00 00       	call   8005e3 <cprintf>
  80049d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8004a0:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a5:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 5a 31 80 00       	push   $0x80315a
  8004b4:	e8 2a 01 00 00       	call   8005e3 <cprintf>
  8004b9:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004bc:	83 ec 0c             	sub    $0xc,%esp
  8004bf:	68 50 30 80 00       	push   $0x803050
  8004c4:	e8 1a 01 00 00       	call   8005e3 <cprintf>
  8004c9:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004cc:	e8 59 18 00 00       	call   801d2a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004d1:	e8 1f 00 00 00       	call   8004f5 <exit>
}
  8004d6:	90                   	nop
  8004d7:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004da:	5b                   	pop    %ebx
  8004db:	5e                   	pop    %esi
  8004dc:	5f                   	pop    %edi
  8004dd:	5d                   	pop    %ebp
  8004de:	c3                   	ret    

008004df <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004df:	55                   	push   %ebp
  8004e0:	89 e5                	mov    %esp,%ebp
  8004e2:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004e5:	83 ec 0c             	sub    $0xc,%esp
  8004e8:	6a 00                	push   $0x0
  8004ea:	e8 65 1a 00 00       	call   801f54 <sys_destroy_env>
  8004ef:	83 c4 10             	add    $0x10,%esp
}
  8004f2:	90                   	nop
  8004f3:	c9                   	leave  
  8004f4:	c3                   	ret    

008004f5 <exit>:

void
exit(void)
{
  8004f5:	55                   	push   %ebp
  8004f6:	89 e5                	mov    %esp,%ebp
  8004f8:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004fb:	e8 ba 1a 00 00       	call   801fba <sys_exit_env>
}
  800500:	90                   	nop
  800501:	c9                   	leave  
  800502:	c3                   	ret    

00800503 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800503:	55                   	push   %ebp
  800504:	89 e5                	mov    %esp,%ebp
  800506:	53                   	push   %ebx
  800507:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80050a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80050d:	8b 00                	mov    (%eax),%eax
  80050f:	8d 48 01             	lea    0x1(%eax),%ecx
  800512:	8b 55 0c             	mov    0xc(%ebp),%edx
  800515:	89 0a                	mov    %ecx,(%edx)
  800517:	8b 55 08             	mov    0x8(%ebp),%edx
  80051a:	88 d1                	mov    %dl,%cl
  80051c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80051f:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800523:	8b 45 0c             	mov    0xc(%ebp),%eax
  800526:	8b 00                	mov    (%eax),%eax
  800528:	3d ff 00 00 00       	cmp    $0xff,%eax
  80052d:	75 30                	jne    80055f <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80052f:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  800535:	a0 40 40 80 00       	mov    0x804040,%al
  80053a:	0f b6 c0             	movzbl %al,%eax
  80053d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800540:	8b 09                	mov    (%ecx),%ecx
  800542:	89 cb                	mov    %ecx,%ebx
  800544:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800547:	83 c1 08             	add    $0x8,%ecx
  80054a:	52                   	push   %edx
  80054b:	50                   	push   %eax
  80054c:	53                   	push   %ebx
  80054d:	51                   	push   %ecx
  80054e:	e8 79 17 00 00       	call   801ccc <sys_cputs>
  800553:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800556:	8b 45 0c             	mov    0xc(%ebp),%eax
  800559:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80055f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800562:	8b 40 04             	mov    0x4(%eax),%eax
  800565:	8d 50 01             	lea    0x1(%eax),%edx
  800568:	8b 45 0c             	mov    0xc(%ebp),%eax
  80056b:	89 50 04             	mov    %edx,0x4(%eax)
}
  80056e:	90                   	nop
  80056f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800572:	c9                   	leave  
  800573:	c3                   	ret    

00800574 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800574:	55                   	push   %ebp
  800575:	89 e5                	mov    %esp,%ebp
  800577:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80057d:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800584:	00 00 00 
	b.cnt = 0;
  800587:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80058e:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800591:	ff 75 0c             	pushl  0xc(%ebp)
  800594:	ff 75 08             	pushl  0x8(%ebp)
  800597:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80059d:	50                   	push   %eax
  80059e:	68 03 05 80 00       	push   $0x800503
  8005a3:	e8 5a 02 00 00       	call   800802 <vprintfmt>
  8005a8:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005ab:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  8005b1:	a0 40 40 80 00       	mov    0x804040,%al
  8005b6:	0f b6 c0             	movzbl %al,%eax
  8005b9:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005bf:	52                   	push   %edx
  8005c0:	50                   	push   %eax
  8005c1:	51                   	push   %ecx
  8005c2:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005c8:	83 c0 08             	add    $0x8,%eax
  8005cb:	50                   	push   %eax
  8005cc:	e8 fb 16 00 00       	call   801ccc <sys_cputs>
  8005d1:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005d4:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8005db:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005e1:	c9                   	leave  
  8005e2:	c3                   	ret    

008005e3 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005e3:	55                   	push   %ebp
  8005e4:	89 e5                	mov    %esp,%ebp
  8005e6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005e9:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8005f0:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005f3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f9:	83 ec 08             	sub    $0x8,%esp
  8005fc:	ff 75 f4             	pushl  -0xc(%ebp)
  8005ff:	50                   	push   %eax
  800600:	e8 6f ff ff ff       	call   800574 <vcprintf>
  800605:	83 c4 10             	add    $0x10,%esp
  800608:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80060b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80060e:	c9                   	leave  
  80060f:	c3                   	ret    

00800610 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800610:	55                   	push   %ebp
  800611:	89 e5                	mov    %esp,%ebp
  800613:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800616:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80061d:	8b 45 08             	mov    0x8(%ebp),%eax
  800620:	c1 e0 08             	shl    $0x8,%eax
  800623:	a3 a8 41 a0 00       	mov    %eax,0xa041a8
	va_start(ap, fmt);
  800628:	8d 45 0c             	lea    0xc(%ebp),%eax
  80062b:	83 c0 04             	add    $0x4,%eax
  80062e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800631:	8b 45 0c             	mov    0xc(%ebp),%eax
  800634:	83 ec 08             	sub    $0x8,%esp
  800637:	ff 75 f4             	pushl  -0xc(%ebp)
  80063a:	50                   	push   %eax
  80063b:	e8 34 ff ff ff       	call   800574 <vcprintf>
  800640:	83 c4 10             	add    $0x10,%esp
  800643:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800646:	c7 05 a8 41 a0 00 00 	movl   $0x700,0xa041a8
  80064d:	07 00 00 

	return cnt;
  800650:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800653:	c9                   	leave  
  800654:	c3                   	ret    

00800655 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800655:	55                   	push   %ebp
  800656:	89 e5                	mov    %esp,%ebp
  800658:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80065b:	e8 b0 16 00 00       	call   801d10 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800660:	8d 45 0c             	lea    0xc(%ebp),%eax
  800663:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800666:	8b 45 08             	mov    0x8(%ebp),%eax
  800669:	83 ec 08             	sub    $0x8,%esp
  80066c:	ff 75 f4             	pushl  -0xc(%ebp)
  80066f:	50                   	push   %eax
  800670:	e8 ff fe ff ff       	call   800574 <vcprintf>
  800675:	83 c4 10             	add    $0x10,%esp
  800678:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80067b:	e8 aa 16 00 00       	call   801d2a <sys_unlock_cons>
	return cnt;
  800680:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800683:	c9                   	leave  
  800684:	c3                   	ret    

00800685 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800685:	55                   	push   %ebp
  800686:	89 e5                	mov    %esp,%ebp
  800688:	53                   	push   %ebx
  800689:	83 ec 14             	sub    $0x14,%esp
  80068c:	8b 45 10             	mov    0x10(%ebp),%eax
  80068f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800692:	8b 45 14             	mov    0x14(%ebp),%eax
  800695:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800698:	8b 45 18             	mov    0x18(%ebp),%eax
  80069b:	ba 00 00 00 00       	mov    $0x0,%edx
  8006a0:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006a3:	77 55                	ja     8006fa <printnum+0x75>
  8006a5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006a8:	72 05                	jb     8006af <printnum+0x2a>
  8006aa:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006ad:	77 4b                	ja     8006fa <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006af:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006b2:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006b5:	8b 45 18             	mov    0x18(%ebp),%eax
  8006b8:	ba 00 00 00 00       	mov    $0x0,%edx
  8006bd:	52                   	push   %edx
  8006be:	50                   	push   %eax
  8006bf:	ff 75 f4             	pushl  -0xc(%ebp)
  8006c2:	ff 75 f0             	pushl  -0x10(%ebp)
  8006c5:	e8 d2 26 00 00       	call   802d9c <__udivdi3>
  8006ca:	83 c4 10             	add    $0x10,%esp
  8006cd:	83 ec 04             	sub    $0x4,%esp
  8006d0:	ff 75 20             	pushl  0x20(%ebp)
  8006d3:	53                   	push   %ebx
  8006d4:	ff 75 18             	pushl  0x18(%ebp)
  8006d7:	52                   	push   %edx
  8006d8:	50                   	push   %eax
  8006d9:	ff 75 0c             	pushl  0xc(%ebp)
  8006dc:	ff 75 08             	pushl  0x8(%ebp)
  8006df:	e8 a1 ff ff ff       	call   800685 <printnum>
  8006e4:	83 c4 20             	add    $0x20,%esp
  8006e7:	eb 1a                	jmp    800703 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8006e9:	83 ec 08             	sub    $0x8,%esp
  8006ec:	ff 75 0c             	pushl  0xc(%ebp)
  8006ef:	ff 75 20             	pushl  0x20(%ebp)
  8006f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f5:	ff d0                	call   *%eax
  8006f7:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8006fa:	ff 4d 1c             	decl   0x1c(%ebp)
  8006fd:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800701:	7f e6                	jg     8006e9 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800703:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800706:	bb 00 00 00 00       	mov    $0x0,%ebx
  80070b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80070e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800711:	53                   	push   %ebx
  800712:	51                   	push   %ecx
  800713:	52                   	push   %edx
  800714:	50                   	push   %eax
  800715:	e8 92 27 00 00       	call   802eac <__umoddi3>
  80071a:	83 c4 10             	add    $0x10,%esp
  80071d:	05 54 34 80 00       	add    $0x803454,%eax
  800722:	8a 00                	mov    (%eax),%al
  800724:	0f be c0             	movsbl %al,%eax
  800727:	83 ec 08             	sub    $0x8,%esp
  80072a:	ff 75 0c             	pushl  0xc(%ebp)
  80072d:	50                   	push   %eax
  80072e:	8b 45 08             	mov    0x8(%ebp),%eax
  800731:	ff d0                	call   *%eax
  800733:	83 c4 10             	add    $0x10,%esp
}
  800736:	90                   	nop
  800737:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80073a:	c9                   	leave  
  80073b:	c3                   	ret    

0080073c <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80073c:	55                   	push   %ebp
  80073d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80073f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800743:	7e 1c                	jle    800761 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800745:	8b 45 08             	mov    0x8(%ebp),%eax
  800748:	8b 00                	mov    (%eax),%eax
  80074a:	8d 50 08             	lea    0x8(%eax),%edx
  80074d:	8b 45 08             	mov    0x8(%ebp),%eax
  800750:	89 10                	mov    %edx,(%eax)
  800752:	8b 45 08             	mov    0x8(%ebp),%eax
  800755:	8b 00                	mov    (%eax),%eax
  800757:	83 e8 08             	sub    $0x8,%eax
  80075a:	8b 50 04             	mov    0x4(%eax),%edx
  80075d:	8b 00                	mov    (%eax),%eax
  80075f:	eb 40                	jmp    8007a1 <getuint+0x65>
	else if (lflag)
  800761:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800765:	74 1e                	je     800785 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800767:	8b 45 08             	mov    0x8(%ebp),%eax
  80076a:	8b 00                	mov    (%eax),%eax
  80076c:	8d 50 04             	lea    0x4(%eax),%edx
  80076f:	8b 45 08             	mov    0x8(%ebp),%eax
  800772:	89 10                	mov    %edx,(%eax)
  800774:	8b 45 08             	mov    0x8(%ebp),%eax
  800777:	8b 00                	mov    (%eax),%eax
  800779:	83 e8 04             	sub    $0x4,%eax
  80077c:	8b 00                	mov    (%eax),%eax
  80077e:	ba 00 00 00 00       	mov    $0x0,%edx
  800783:	eb 1c                	jmp    8007a1 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800785:	8b 45 08             	mov    0x8(%ebp),%eax
  800788:	8b 00                	mov    (%eax),%eax
  80078a:	8d 50 04             	lea    0x4(%eax),%edx
  80078d:	8b 45 08             	mov    0x8(%ebp),%eax
  800790:	89 10                	mov    %edx,(%eax)
  800792:	8b 45 08             	mov    0x8(%ebp),%eax
  800795:	8b 00                	mov    (%eax),%eax
  800797:	83 e8 04             	sub    $0x4,%eax
  80079a:	8b 00                	mov    (%eax),%eax
  80079c:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007a1:	5d                   	pop    %ebp
  8007a2:	c3                   	ret    

008007a3 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007a3:	55                   	push   %ebp
  8007a4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007a6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007aa:	7e 1c                	jle    8007c8 <getint+0x25>
		return va_arg(*ap, long long);
  8007ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8007af:	8b 00                	mov    (%eax),%eax
  8007b1:	8d 50 08             	lea    0x8(%eax),%edx
  8007b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b7:	89 10                	mov    %edx,(%eax)
  8007b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bc:	8b 00                	mov    (%eax),%eax
  8007be:	83 e8 08             	sub    $0x8,%eax
  8007c1:	8b 50 04             	mov    0x4(%eax),%edx
  8007c4:	8b 00                	mov    (%eax),%eax
  8007c6:	eb 38                	jmp    800800 <getint+0x5d>
	else if (lflag)
  8007c8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007cc:	74 1a                	je     8007e8 <getint+0x45>
		return va_arg(*ap, long);
  8007ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d1:	8b 00                	mov    (%eax),%eax
  8007d3:	8d 50 04             	lea    0x4(%eax),%edx
  8007d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d9:	89 10                	mov    %edx,(%eax)
  8007db:	8b 45 08             	mov    0x8(%ebp),%eax
  8007de:	8b 00                	mov    (%eax),%eax
  8007e0:	83 e8 04             	sub    $0x4,%eax
  8007e3:	8b 00                	mov    (%eax),%eax
  8007e5:	99                   	cltd   
  8007e6:	eb 18                	jmp    800800 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8007e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007eb:	8b 00                	mov    (%eax),%eax
  8007ed:	8d 50 04             	lea    0x4(%eax),%edx
  8007f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f3:	89 10                	mov    %edx,(%eax)
  8007f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f8:	8b 00                	mov    (%eax),%eax
  8007fa:	83 e8 04             	sub    $0x4,%eax
  8007fd:	8b 00                	mov    (%eax),%eax
  8007ff:	99                   	cltd   
}
  800800:	5d                   	pop    %ebp
  800801:	c3                   	ret    

00800802 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800802:	55                   	push   %ebp
  800803:	89 e5                	mov    %esp,%ebp
  800805:	56                   	push   %esi
  800806:	53                   	push   %ebx
  800807:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80080a:	eb 17                	jmp    800823 <vprintfmt+0x21>
			if (ch == '\0')
  80080c:	85 db                	test   %ebx,%ebx
  80080e:	0f 84 c1 03 00 00    	je     800bd5 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800814:	83 ec 08             	sub    $0x8,%esp
  800817:	ff 75 0c             	pushl  0xc(%ebp)
  80081a:	53                   	push   %ebx
  80081b:	8b 45 08             	mov    0x8(%ebp),%eax
  80081e:	ff d0                	call   *%eax
  800820:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800823:	8b 45 10             	mov    0x10(%ebp),%eax
  800826:	8d 50 01             	lea    0x1(%eax),%edx
  800829:	89 55 10             	mov    %edx,0x10(%ebp)
  80082c:	8a 00                	mov    (%eax),%al
  80082e:	0f b6 d8             	movzbl %al,%ebx
  800831:	83 fb 25             	cmp    $0x25,%ebx
  800834:	75 d6                	jne    80080c <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800836:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80083a:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800841:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800848:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80084f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800856:	8b 45 10             	mov    0x10(%ebp),%eax
  800859:	8d 50 01             	lea    0x1(%eax),%edx
  80085c:	89 55 10             	mov    %edx,0x10(%ebp)
  80085f:	8a 00                	mov    (%eax),%al
  800861:	0f b6 d8             	movzbl %al,%ebx
  800864:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800867:	83 f8 5b             	cmp    $0x5b,%eax
  80086a:	0f 87 3d 03 00 00    	ja     800bad <vprintfmt+0x3ab>
  800870:	8b 04 85 78 34 80 00 	mov    0x803478(,%eax,4),%eax
  800877:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800879:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80087d:	eb d7                	jmp    800856 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80087f:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800883:	eb d1                	jmp    800856 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800885:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80088c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80088f:	89 d0                	mov    %edx,%eax
  800891:	c1 e0 02             	shl    $0x2,%eax
  800894:	01 d0                	add    %edx,%eax
  800896:	01 c0                	add    %eax,%eax
  800898:	01 d8                	add    %ebx,%eax
  80089a:	83 e8 30             	sub    $0x30,%eax
  80089d:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8008a3:	8a 00                	mov    (%eax),%al
  8008a5:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008a8:	83 fb 2f             	cmp    $0x2f,%ebx
  8008ab:	7e 3e                	jle    8008eb <vprintfmt+0xe9>
  8008ad:	83 fb 39             	cmp    $0x39,%ebx
  8008b0:	7f 39                	jg     8008eb <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008b2:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008b5:	eb d5                	jmp    80088c <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8008ba:	83 c0 04             	add    $0x4,%eax
  8008bd:	89 45 14             	mov    %eax,0x14(%ebp)
  8008c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c3:	83 e8 04             	sub    $0x4,%eax
  8008c6:	8b 00                	mov    (%eax),%eax
  8008c8:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008cb:	eb 1f                	jmp    8008ec <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008cd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008d1:	79 83                	jns    800856 <vprintfmt+0x54>
				width = 0;
  8008d3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008da:	e9 77 ff ff ff       	jmp    800856 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008df:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8008e6:	e9 6b ff ff ff       	jmp    800856 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8008eb:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8008ec:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008f0:	0f 89 60 ff ff ff    	jns    800856 <vprintfmt+0x54>
				width = precision, precision = -1;
  8008f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008f9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008fc:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800903:	e9 4e ff ff ff       	jmp    800856 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800908:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80090b:	e9 46 ff ff ff       	jmp    800856 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800910:	8b 45 14             	mov    0x14(%ebp),%eax
  800913:	83 c0 04             	add    $0x4,%eax
  800916:	89 45 14             	mov    %eax,0x14(%ebp)
  800919:	8b 45 14             	mov    0x14(%ebp),%eax
  80091c:	83 e8 04             	sub    $0x4,%eax
  80091f:	8b 00                	mov    (%eax),%eax
  800921:	83 ec 08             	sub    $0x8,%esp
  800924:	ff 75 0c             	pushl  0xc(%ebp)
  800927:	50                   	push   %eax
  800928:	8b 45 08             	mov    0x8(%ebp),%eax
  80092b:	ff d0                	call   *%eax
  80092d:	83 c4 10             	add    $0x10,%esp
			break;
  800930:	e9 9b 02 00 00       	jmp    800bd0 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800935:	8b 45 14             	mov    0x14(%ebp),%eax
  800938:	83 c0 04             	add    $0x4,%eax
  80093b:	89 45 14             	mov    %eax,0x14(%ebp)
  80093e:	8b 45 14             	mov    0x14(%ebp),%eax
  800941:	83 e8 04             	sub    $0x4,%eax
  800944:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800946:	85 db                	test   %ebx,%ebx
  800948:	79 02                	jns    80094c <vprintfmt+0x14a>
				err = -err;
  80094a:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80094c:	83 fb 64             	cmp    $0x64,%ebx
  80094f:	7f 0b                	jg     80095c <vprintfmt+0x15a>
  800951:	8b 34 9d c0 32 80 00 	mov    0x8032c0(,%ebx,4),%esi
  800958:	85 f6                	test   %esi,%esi
  80095a:	75 19                	jne    800975 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80095c:	53                   	push   %ebx
  80095d:	68 65 34 80 00       	push   $0x803465
  800962:	ff 75 0c             	pushl  0xc(%ebp)
  800965:	ff 75 08             	pushl  0x8(%ebp)
  800968:	e8 70 02 00 00       	call   800bdd <printfmt>
  80096d:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800970:	e9 5b 02 00 00       	jmp    800bd0 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800975:	56                   	push   %esi
  800976:	68 6e 34 80 00       	push   $0x80346e
  80097b:	ff 75 0c             	pushl  0xc(%ebp)
  80097e:	ff 75 08             	pushl  0x8(%ebp)
  800981:	e8 57 02 00 00       	call   800bdd <printfmt>
  800986:	83 c4 10             	add    $0x10,%esp
			break;
  800989:	e9 42 02 00 00       	jmp    800bd0 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80098e:	8b 45 14             	mov    0x14(%ebp),%eax
  800991:	83 c0 04             	add    $0x4,%eax
  800994:	89 45 14             	mov    %eax,0x14(%ebp)
  800997:	8b 45 14             	mov    0x14(%ebp),%eax
  80099a:	83 e8 04             	sub    $0x4,%eax
  80099d:	8b 30                	mov    (%eax),%esi
  80099f:	85 f6                	test   %esi,%esi
  8009a1:	75 05                	jne    8009a8 <vprintfmt+0x1a6>
				p = "(null)";
  8009a3:	be 71 34 80 00       	mov    $0x803471,%esi
			if (width > 0 && padc != '-')
  8009a8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009ac:	7e 6d                	jle    800a1b <vprintfmt+0x219>
  8009ae:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009b2:	74 67                	je     800a1b <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009b4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009b7:	83 ec 08             	sub    $0x8,%esp
  8009ba:	50                   	push   %eax
  8009bb:	56                   	push   %esi
  8009bc:	e8 1e 03 00 00       	call   800cdf <strnlen>
  8009c1:	83 c4 10             	add    $0x10,%esp
  8009c4:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009c7:	eb 16                	jmp    8009df <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009c9:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009cd:	83 ec 08             	sub    $0x8,%esp
  8009d0:	ff 75 0c             	pushl  0xc(%ebp)
  8009d3:	50                   	push   %eax
  8009d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d7:	ff d0                	call   *%eax
  8009d9:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009dc:	ff 4d e4             	decl   -0x1c(%ebp)
  8009df:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009e3:	7f e4                	jg     8009c9 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009e5:	eb 34                	jmp    800a1b <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8009e7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8009eb:	74 1c                	je     800a09 <vprintfmt+0x207>
  8009ed:	83 fb 1f             	cmp    $0x1f,%ebx
  8009f0:	7e 05                	jle    8009f7 <vprintfmt+0x1f5>
  8009f2:	83 fb 7e             	cmp    $0x7e,%ebx
  8009f5:	7e 12                	jle    800a09 <vprintfmt+0x207>
					putch('?', putdat);
  8009f7:	83 ec 08             	sub    $0x8,%esp
  8009fa:	ff 75 0c             	pushl  0xc(%ebp)
  8009fd:	6a 3f                	push   $0x3f
  8009ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800a02:	ff d0                	call   *%eax
  800a04:	83 c4 10             	add    $0x10,%esp
  800a07:	eb 0f                	jmp    800a18 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a09:	83 ec 08             	sub    $0x8,%esp
  800a0c:	ff 75 0c             	pushl  0xc(%ebp)
  800a0f:	53                   	push   %ebx
  800a10:	8b 45 08             	mov    0x8(%ebp),%eax
  800a13:	ff d0                	call   *%eax
  800a15:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a18:	ff 4d e4             	decl   -0x1c(%ebp)
  800a1b:	89 f0                	mov    %esi,%eax
  800a1d:	8d 70 01             	lea    0x1(%eax),%esi
  800a20:	8a 00                	mov    (%eax),%al
  800a22:	0f be d8             	movsbl %al,%ebx
  800a25:	85 db                	test   %ebx,%ebx
  800a27:	74 24                	je     800a4d <vprintfmt+0x24b>
  800a29:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a2d:	78 b8                	js     8009e7 <vprintfmt+0x1e5>
  800a2f:	ff 4d e0             	decl   -0x20(%ebp)
  800a32:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a36:	79 af                	jns    8009e7 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a38:	eb 13                	jmp    800a4d <vprintfmt+0x24b>
				putch(' ', putdat);
  800a3a:	83 ec 08             	sub    $0x8,%esp
  800a3d:	ff 75 0c             	pushl  0xc(%ebp)
  800a40:	6a 20                	push   $0x20
  800a42:	8b 45 08             	mov    0x8(%ebp),%eax
  800a45:	ff d0                	call   *%eax
  800a47:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a4a:	ff 4d e4             	decl   -0x1c(%ebp)
  800a4d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a51:	7f e7                	jg     800a3a <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a53:	e9 78 01 00 00       	jmp    800bd0 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a58:	83 ec 08             	sub    $0x8,%esp
  800a5b:	ff 75 e8             	pushl  -0x18(%ebp)
  800a5e:	8d 45 14             	lea    0x14(%ebp),%eax
  800a61:	50                   	push   %eax
  800a62:	e8 3c fd ff ff       	call   8007a3 <getint>
  800a67:	83 c4 10             	add    $0x10,%esp
  800a6a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a6d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a70:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a73:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a76:	85 d2                	test   %edx,%edx
  800a78:	79 23                	jns    800a9d <vprintfmt+0x29b>
				putch('-', putdat);
  800a7a:	83 ec 08             	sub    $0x8,%esp
  800a7d:	ff 75 0c             	pushl  0xc(%ebp)
  800a80:	6a 2d                	push   $0x2d
  800a82:	8b 45 08             	mov    0x8(%ebp),%eax
  800a85:	ff d0                	call   *%eax
  800a87:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a8d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a90:	f7 d8                	neg    %eax
  800a92:	83 d2 00             	adc    $0x0,%edx
  800a95:	f7 da                	neg    %edx
  800a97:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a9a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800a9d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800aa4:	e9 bc 00 00 00       	jmp    800b65 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800aa9:	83 ec 08             	sub    $0x8,%esp
  800aac:	ff 75 e8             	pushl  -0x18(%ebp)
  800aaf:	8d 45 14             	lea    0x14(%ebp),%eax
  800ab2:	50                   	push   %eax
  800ab3:	e8 84 fc ff ff       	call   80073c <getuint>
  800ab8:	83 c4 10             	add    $0x10,%esp
  800abb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800abe:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ac1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ac8:	e9 98 00 00 00       	jmp    800b65 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800acd:	83 ec 08             	sub    $0x8,%esp
  800ad0:	ff 75 0c             	pushl  0xc(%ebp)
  800ad3:	6a 58                	push   $0x58
  800ad5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad8:	ff d0                	call   *%eax
  800ada:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800add:	83 ec 08             	sub    $0x8,%esp
  800ae0:	ff 75 0c             	pushl  0xc(%ebp)
  800ae3:	6a 58                	push   $0x58
  800ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae8:	ff d0                	call   *%eax
  800aea:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800aed:	83 ec 08             	sub    $0x8,%esp
  800af0:	ff 75 0c             	pushl  0xc(%ebp)
  800af3:	6a 58                	push   $0x58
  800af5:	8b 45 08             	mov    0x8(%ebp),%eax
  800af8:	ff d0                	call   *%eax
  800afa:	83 c4 10             	add    $0x10,%esp
			break;
  800afd:	e9 ce 00 00 00       	jmp    800bd0 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b02:	83 ec 08             	sub    $0x8,%esp
  800b05:	ff 75 0c             	pushl  0xc(%ebp)
  800b08:	6a 30                	push   $0x30
  800b0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0d:	ff d0                	call   *%eax
  800b0f:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b12:	83 ec 08             	sub    $0x8,%esp
  800b15:	ff 75 0c             	pushl  0xc(%ebp)
  800b18:	6a 78                	push   $0x78
  800b1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1d:	ff d0                	call   *%eax
  800b1f:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b22:	8b 45 14             	mov    0x14(%ebp),%eax
  800b25:	83 c0 04             	add    $0x4,%eax
  800b28:	89 45 14             	mov    %eax,0x14(%ebp)
  800b2b:	8b 45 14             	mov    0x14(%ebp),%eax
  800b2e:	83 e8 04             	sub    $0x4,%eax
  800b31:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b33:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b36:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b3d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b44:	eb 1f                	jmp    800b65 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b46:	83 ec 08             	sub    $0x8,%esp
  800b49:	ff 75 e8             	pushl  -0x18(%ebp)
  800b4c:	8d 45 14             	lea    0x14(%ebp),%eax
  800b4f:	50                   	push   %eax
  800b50:	e8 e7 fb ff ff       	call   80073c <getuint>
  800b55:	83 c4 10             	add    $0x10,%esp
  800b58:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b5b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b5e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b65:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b69:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b6c:	83 ec 04             	sub    $0x4,%esp
  800b6f:	52                   	push   %edx
  800b70:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b73:	50                   	push   %eax
  800b74:	ff 75 f4             	pushl  -0xc(%ebp)
  800b77:	ff 75 f0             	pushl  -0x10(%ebp)
  800b7a:	ff 75 0c             	pushl  0xc(%ebp)
  800b7d:	ff 75 08             	pushl  0x8(%ebp)
  800b80:	e8 00 fb ff ff       	call   800685 <printnum>
  800b85:	83 c4 20             	add    $0x20,%esp
			break;
  800b88:	eb 46                	jmp    800bd0 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b8a:	83 ec 08             	sub    $0x8,%esp
  800b8d:	ff 75 0c             	pushl  0xc(%ebp)
  800b90:	53                   	push   %ebx
  800b91:	8b 45 08             	mov    0x8(%ebp),%eax
  800b94:	ff d0                	call   *%eax
  800b96:	83 c4 10             	add    $0x10,%esp
			break;
  800b99:	eb 35                	jmp    800bd0 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800b9b:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800ba2:	eb 2c                	jmp    800bd0 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800ba4:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800bab:	eb 23                	jmp    800bd0 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bad:	83 ec 08             	sub    $0x8,%esp
  800bb0:	ff 75 0c             	pushl  0xc(%ebp)
  800bb3:	6a 25                	push   $0x25
  800bb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb8:	ff d0                	call   *%eax
  800bba:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bbd:	ff 4d 10             	decl   0x10(%ebp)
  800bc0:	eb 03                	jmp    800bc5 <vprintfmt+0x3c3>
  800bc2:	ff 4d 10             	decl   0x10(%ebp)
  800bc5:	8b 45 10             	mov    0x10(%ebp),%eax
  800bc8:	48                   	dec    %eax
  800bc9:	8a 00                	mov    (%eax),%al
  800bcb:	3c 25                	cmp    $0x25,%al
  800bcd:	75 f3                	jne    800bc2 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800bcf:	90                   	nop
		}
	}
  800bd0:	e9 35 fc ff ff       	jmp    80080a <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bd5:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bd6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bd9:	5b                   	pop    %ebx
  800bda:	5e                   	pop    %esi
  800bdb:	5d                   	pop    %ebp
  800bdc:	c3                   	ret    

00800bdd <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bdd:	55                   	push   %ebp
  800bde:	89 e5                	mov    %esp,%ebp
  800be0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800be3:	8d 45 10             	lea    0x10(%ebp),%eax
  800be6:	83 c0 04             	add    $0x4,%eax
  800be9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800bec:	8b 45 10             	mov    0x10(%ebp),%eax
  800bef:	ff 75 f4             	pushl  -0xc(%ebp)
  800bf2:	50                   	push   %eax
  800bf3:	ff 75 0c             	pushl  0xc(%ebp)
  800bf6:	ff 75 08             	pushl  0x8(%ebp)
  800bf9:	e8 04 fc ff ff       	call   800802 <vprintfmt>
  800bfe:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c01:	90                   	nop
  800c02:	c9                   	leave  
  800c03:	c3                   	ret    

00800c04 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c04:	55                   	push   %ebp
  800c05:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c07:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0a:	8b 40 08             	mov    0x8(%eax),%eax
  800c0d:	8d 50 01             	lea    0x1(%eax),%edx
  800c10:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c13:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c16:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c19:	8b 10                	mov    (%eax),%edx
  800c1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1e:	8b 40 04             	mov    0x4(%eax),%eax
  800c21:	39 c2                	cmp    %eax,%edx
  800c23:	73 12                	jae    800c37 <sprintputch+0x33>
		*b->buf++ = ch;
  800c25:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c28:	8b 00                	mov    (%eax),%eax
  800c2a:	8d 48 01             	lea    0x1(%eax),%ecx
  800c2d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c30:	89 0a                	mov    %ecx,(%edx)
  800c32:	8b 55 08             	mov    0x8(%ebp),%edx
  800c35:	88 10                	mov    %dl,(%eax)
}
  800c37:	90                   	nop
  800c38:	5d                   	pop    %ebp
  800c39:	c3                   	ret    

00800c3a <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c3a:	55                   	push   %ebp
  800c3b:	89 e5                	mov    %esp,%ebp
  800c3d:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c40:	8b 45 08             	mov    0x8(%ebp),%eax
  800c43:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c46:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c49:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4f:	01 d0                	add    %edx,%eax
  800c51:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c54:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c5b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c5f:	74 06                	je     800c67 <vsnprintf+0x2d>
  800c61:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c65:	7f 07                	jg     800c6e <vsnprintf+0x34>
		return -E_INVAL;
  800c67:	b8 03 00 00 00       	mov    $0x3,%eax
  800c6c:	eb 20                	jmp    800c8e <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c6e:	ff 75 14             	pushl  0x14(%ebp)
  800c71:	ff 75 10             	pushl  0x10(%ebp)
  800c74:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c77:	50                   	push   %eax
  800c78:	68 04 0c 80 00       	push   $0x800c04
  800c7d:	e8 80 fb ff ff       	call   800802 <vprintfmt>
  800c82:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c85:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c88:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c8b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800c8e:	c9                   	leave  
  800c8f:	c3                   	ret    

00800c90 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800c90:	55                   	push   %ebp
  800c91:	89 e5                	mov    %esp,%ebp
  800c93:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800c96:	8d 45 10             	lea    0x10(%ebp),%eax
  800c99:	83 c0 04             	add    $0x4,%eax
  800c9c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800c9f:	8b 45 10             	mov    0x10(%ebp),%eax
  800ca2:	ff 75 f4             	pushl  -0xc(%ebp)
  800ca5:	50                   	push   %eax
  800ca6:	ff 75 0c             	pushl  0xc(%ebp)
  800ca9:	ff 75 08             	pushl  0x8(%ebp)
  800cac:	e8 89 ff ff ff       	call   800c3a <vsnprintf>
  800cb1:	83 c4 10             	add    $0x10,%esp
  800cb4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cba:	c9                   	leave  
  800cbb:	c3                   	ret    

00800cbc <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cbc:	55                   	push   %ebp
  800cbd:	89 e5                	mov    %esp,%ebp
  800cbf:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cc2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cc9:	eb 06                	jmp    800cd1 <strlen+0x15>
		n++;
  800ccb:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800cce:	ff 45 08             	incl   0x8(%ebp)
  800cd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd4:	8a 00                	mov    (%eax),%al
  800cd6:	84 c0                	test   %al,%al
  800cd8:	75 f1                	jne    800ccb <strlen+0xf>
		n++;
	return n;
  800cda:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cdd:	c9                   	leave  
  800cde:	c3                   	ret    

00800cdf <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cdf:	55                   	push   %ebp
  800ce0:	89 e5                	mov    %esp,%ebp
  800ce2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ce5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cec:	eb 09                	jmp    800cf7 <strnlen+0x18>
		n++;
  800cee:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800cf1:	ff 45 08             	incl   0x8(%ebp)
  800cf4:	ff 4d 0c             	decl   0xc(%ebp)
  800cf7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cfb:	74 09                	je     800d06 <strnlen+0x27>
  800cfd:	8b 45 08             	mov    0x8(%ebp),%eax
  800d00:	8a 00                	mov    (%eax),%al
  800d02:	84 c0                	test   %al,%al
  800d04:	75 e8                	jne    800cee <strnlen+0xf>
		n++;
	return n;
  800d06:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d09:	c9                   	leave  
  800d0a:	c3                   	ret    

00800d0b <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d0b:	55                   	push   %ebp
  800d0c:	89 e5                	mov    %esp,%ebp
  800d0e:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d11:	8b 45 08             	mov    0x8(%ebp),%eax
  800d14:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d17:	90                   	nop
  800d18:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1b:	8d 50 01             	lea    0x1(%eax),%edx
  800d1e:	89 55 08             	mov    %edx,0x8(%ebp)
  800d21:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d24:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d27:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d2a:	8a 12                	mov    (%edx),%dl
  800d2c:	88 10                	mov    %dl,(%eax)
  800d2e:	8a 00                	mov    (%eax),%al
  800d30:	84 c0                	test   %al,%al
  800d32:	75 e4                	jne    800d18 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d34:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d37:	c9                   	leave  
  800d38:	c3                   	ret    

00800d39 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d39:	55                   	push   %ebp
  800d3a:	89 e5                	mov    %esp,%ebp
  800d3c:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d42:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d45:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d4c:	eb 1f                	jmp    800d6d <strncpy+0x34>
		*dst++ = *src;
  800d4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d51:	8d 50 01             	lea    0x1(%eax),%edx
  800d54:	89 55 08             	mov    %edx,0x8(%ebp)
  800d57:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d5a:	8a 12                	mov    (%edx),%dl
  800d5c:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d61:	8a 00                	mov    (%eax),%al
  800d63:	84 c0                	test   %al,%al
  800d65:	74 03                	je     800d6a <strncpy+0x31>
			src++;
  800d67:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d6a:	ff 45 fc             	incl   -0x4(%ebp)
  800d6d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d70:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d73:	72 d9                	jb     800d4e <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d75:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d78:	c9                   	leave  
  800d79:	c3                   	ret    

00800d7a <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d7a:	55                   	push   %ebp
  800d7b:	89 e5                	mov    %esp,%ebp
  800d7d:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d80:	8b 45 08             	mov    0x8(%ebp),%eax
  800d83:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d86:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d8a:	74 30                	je     800dbc <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d8c:	eb 16                	jmp    800da4 <strlcpy+0x2a>
			*dst++ = *src++;
  800d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d91:	8d 50 01             	lea    0x1(%eax),%edx
  800d94:	89 55 08             	mov    %edx,0x8(%ebp)
  800d97:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d9a:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d9d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800da0:	8a 12                	mov    (%edx),%dl
  800da2:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800da4:	ff 4d 10             	decl   0x10(%ebp)
  800da7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dab:	74 09                	je     800db6 <strlcpy+0x3c>
  800dad:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db0:	8a 00                	mov    (%eax),%al
  800db2:	84 c0                	test   %al,%al
  800db4:	75 d8                	jne    800d8e <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800db6:	8b 45 08             	mov    0x8(%ebp),%eax
  800db9:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dbc:	8b 55 08             	mov    0x8(%ebp),%edx
  800dbf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dc2:	29 c2                	sub    %eax,%edx
  800dc4:	89 d0                	mov    %edx,%eax
}
  800dc6:	c9                   	leave  
  800dc7:	c3                   	ret    

00800dc8 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800dc8:	55                   	push   %ebp
  800dc9:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800dcb:	eb 06                	jmp    800dd3 <strcmp+0xb>
		p++, q++;
  800dcd:	ff 45 08             	incl   0x8(%ebp)
  800dd0:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd6:	8a 00                	mov    (%eax),%al
  800dd8:	84 c0                	test   %al,%al
  800dda:	74 0e                	je     800dea <strcmp+0x22>
  800ddc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddf:	8a 10                	mov    (%eax),%dl
  800de1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de4:	8a 00                	mov    (%eax),%al
  800de6:	38 c2                	cmp    %al,%dl
  800de8:	74 e3                	je     800dcd <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800dea:	8b 45 08             	mov    0x8(%ebp),%eax
  800ded:	8a 00                	mov    (%eax),%al
  800def:	0f b6 d0             	movzbl %al,%edx
  800df2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df5:	8a 00                	mov    (%eax),%al
  800df7:	0f b6 c0             	movzbl %al,%eax
  800dfa:	29 c2                	sub    %eax,%edx
  800dfc:	89 d0                	mov    %edx,%eax
}
  800dfe:	5d                   	pop    %ebp
  800dff:	c3                   	ret    

00800e00 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e00:	55                   	push   %ebp
  800e01:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e03:	eb 09                	jmp    800e0e <strncmp+0xe>
		n--, p++, q++;
  800e05:	ff 4d 10             	decl   0x10(%ebp)
  800e08:	ff 45 08             	incl   0x8(%ebp)
  800e0b:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e0e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e12:	74 17                	je     800e2b <strncmp+0x2b>
  800e14:	8b 45 08             	mov    0x8(%ebp),%eax
  800e17:	8a 00                	mov    (%eax),%al
  800e19:	84 c0                	test   %al,%al
  800e1b:	74 0e                	je     800e2b <strncmp+0x2b>
  800e1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e20:	8a 10                	mov    (%eax),%dl
  800e22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e25:	8a 00                	mov    (%eax),%al
  800e27:	38 c2                	cmp    %al,%dl
  800e29:	74 da                	je     800e05 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e2b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e2f:	75 07                	jne    800e38 <strncmp+0x38>
		return 0;
  800e31:	b8 00 00 00 00       	mov    $0x0,%eax
  800e36:	eb 14                	jmp    800e4c <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e38:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3b:	8a 00                	mov    (%eax),%al
  800e3d:	0f b6 d0             	movzbl %al,%edx
  800e40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e43:	8a 00                	mov    (%eax),%al
  800e45:	0f b6 c0             	movzbl %al,%eax
  800e48:	29 c2                	sub    %eax,%edx
  800e4a:	89 d0                	mov    %edx,%eax
}
  800e4c:	5d                   	pop    %ebp
  800e4d:	c3                   	ret    

00800e4e <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e4e:	55                   	push   %ebp
  800e4f:	89 e5                	mov    %esp,%ebp
  800e51:	83 ec 04             	sub    $0x4,%esp
  800e54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e57:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e5a:	eb 12                	jmp    800e6e <strchr+0x20>
		if (*s == c)
  800e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5f:	8a 00                	mov    (%eax),%al
  800e61:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e64:	75 05                	jne    800e6b <strchr+0x1d>
			return (char *) s;
  800e66:	8b 45 08             	mov    0x8(%ebp),%eax
  800e69:	eb 11                	jmp    800e7c <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e6b:	ff 45 08             	incl   0x8(%ebp)
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	8a 00                	mov    (%eax),%al
  800e73:	84 c0                	test   %al,%al
  800e75:	75 e5                	jne    800e5c <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e77:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e7c:	c9                   	leave  
  800e7d:	c3                   	ret    

00800e7e <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e7e:	55                   	push   %ebp
  800e7f:	89 e5                	mov    %esp,%ebp
  800e81:	83 ec 04             	sub    $0x4,%esp
  800e84:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e87:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e8a:	eb 0d                	jmp    800e99 <strfind+0x1b>
		if (*s == c)
  800e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8f:	8a 00                	mov    (%eax),%al
  800e91:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e94:	74 0e                	je     800ea4 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800e96:	ff 45 08             	incl   0x8(%ebp)
  800e99:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9c:	8a 00                	mov    (%eax),%al
  800e9e:	84 c0                	test   %al,%al
  800ea0:	75 ea                	jne    800e8c <strfind+0xe>
  800ea2:	eb 01                	jmp    800ea5 <strfind+0x27>
		if (*s == c)
			break;
  800ea4:	90                   	nop
	return (char *) s;
  800ea5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ea8:	c9                   	leave  
  800ea9:	c3                   	ret    

00800eaa <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800eaa:	55                   	push   %ebp
  800eab:	89 e5                	mov    %esp,%ebp
  800ead:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800eb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800eb6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800eba:	76 63                	jbe    800f1f <memset+0x75>
		uint64 data_block = c;
  800ebc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ebf:	99                   	cltd   
  800ec0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ec3:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ec6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ec9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ecc:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ed0:	c1 e0 08             	shl    $0x8,%eax
  800ed3:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ed6:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ed9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800edc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800edf:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800ee3:	c1 e0 10             	shl    $0x10,%eax
  800ee6:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ee9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800eec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800eef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ef2:	89 c2                	mov    %eax,%edx
  800ef4:	b8 00 00 00 00       	mov    $0x0,%eax
  800ef9:	09 45 f0             	or     %eax,-0x10(%ebp)
  800efc:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800eff:	eb 18                	jmp    800f19 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f01:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f04:	8d 41 08             	lea    0x8(%ecx),%eax
  800f07:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f0d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f10:	89 01                	mov    %eax,(%ecx)
  800f12:	89 51 04             	mov    %edx,0x4(%ecx)
  800f15:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f19:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f1d:	77 e2                	ja     800f01 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f1f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f23:	74 23                	je     800f48 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f25:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f28:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f2b:	eb 0e                	jmp    800f3b <memset+0x91>
			*p8++ = (uint8)c;
  800f2d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f30:	8d 50 01             	lea    0x1(%eax),%edx
  800f33:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f36:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f39:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f3b:	8b 45 10             	mov    0x10(%ebp),%eax
  800f3e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f41:	89 55 10             	mov    %edx,0x10(%ebp)
  800f44:	85 c0                	test   %eax,%eax
  800f46:	75 e5                	jne    800f2d <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f48:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f4b:	c9                   	leave  
  800f4c:	c3                   	ret    

00800f4d <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f4d:	55                   	push   %ebp
  800f4e:	89 e5                	mov    %esp,%ebp
  800f50:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f56:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f59:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f5f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f63:	76 24                	jbe    800f89 <memcpy+0x3c>
		while(n >= 8){
  800f65:	eb 1c                	jmp    800f83 <memcpy+0x36>
			*d64 = *s64;
  800f67:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f6a:	8b 50 04             	mov    0x4(%eax),%edx
  800f6d:	8b 00                	mov    (%eax),%eax
  800f6f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f72:	89 01                	mov    %eax,(%ecx)
  800f74:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f77:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f7b:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f7f:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f83:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f87:	77 de                	ja     800f67 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f89:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f8d:	74 31                	je     800fc0 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800f8f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f92:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800f95:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f98:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800f9b:	eb 16                	jmp    800fb3 <memcpy+0x66>
			*d8++ = *s8++;
  800f9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa0:	8d 50 01             	lea    0x1(%eax),%edx
  800fa3:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fa6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa9:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fac:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800faf:	8a 12                	mov    (%edx),%dl
  800fb1:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fb3:	8b 45 10             	mov    0x10(%ebp),%eax
  800fb6:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fb9:	89 55 10             	mov    %edx,0x10(%ebp)
  800fbc:	85 c0                	test   %eax,%eax
  800fbe:	75 dd                	jne    800f9d <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fc0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fc3:	c9                   	leave  
  800fc4:	c3                   	ret    

00800fc5 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fc5:	55                   	push   %ebp
  800fc6:	89 e5                	mov    %esp,%ebp
  800fc8:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fcb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fce:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800fd7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fda:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fdd:	73 50                	jae    80102f <memmove+0x6a>
  800fdf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800fe2:	8b 45 10             	mov    0x10(%ebp),%eax
  800fe5:	01 d0                	add    %edx,%eax
  800fe7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fea:	76 43                	jbe    80102f <memmove+0x6a>
		s += n;
  800fec:	8b 45 10             	mov    0x10(%ebp),%eax
  800fef:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800ff2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff5:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ff8:	eb 10                	jmp    80100a <memmove+0x45>
			*--d = *--s;
  800ffa:	ff 4d f8             	decl   -0x8(%ebp)
  800ffd:	ff 4d fc             	decl   -0x4(%ebp)
  801000:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801003:	8a 10                	mov    (%eax),%dl
  801005:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801008:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80100a:	8b 45 10             	mov    0x10(%ebp),%eax
  80100d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801010:	89 55 10             	mov    %edx,0x10(%ebp)
  801013:	85 c0                	test   %eax,%eax
  801015:	75 e3                	jne    800ffa <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801017:	eb 23                	jmp    80103c <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801019:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101c:	8d 50 01             	lea    0x1(%eax),%edx
  80101f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801022:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801025:	8d 4a 01             	lea    0x1(%edx),%ecx
  801028:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80102b:	8a 12                	mov    (%edx),%dl
  80102d:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80102f:	8b 45 10             	mov    0x10(%ebp),%eax
  801032:	8d 50 ff             	lea    -0x1(%eax),%edx
  801035:	89 55 10             	mov    %edx,0x10(%ebp)
  801038:	85 c0                	test   %eax,%eax
  80103a:	75 dd                	jne    801019 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80103c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80103f:	c9                   	leave  
  801040:	c3                   	ret    

00801041 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801041:	55                   	push   %ebp
  801042:	89 e5                	mov    %esp,%ebp
  801044:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801047:	8b 45 08             	mov    0x8(%ebp),%eax
  80104a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80104d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801050:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801053:	eb 2a                	jmp    80107f <memcmp+0x3e>
		if (*s1 != *s2)
  801055:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801058:	8a 10                	mov    (%eax),%dl
  80105a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105d:	8a 00                	mov    (%eax),%al
  80105f:	38 c2                	cmp    %al,%dl
  801061:	74 16                	je     801079 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801063:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801066:	8a 00                	mov    (%eax),%al
  801068:	0f b6 d0             	movzbl %al,%edx
  80106b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80106e:	8a 00                	mov    (%eax),%al
  801070:	0f b6 c0             	movzbl %al,%eax
  801073:	29 c2                	sub    %eax,%edx
  801075:	89 d0                	mov    %edx,%eax
  801077:	eb 18                	jmp    801091 <memcmp+0x50>
		s1++, s2++;
  801079:	ff 45 fc             	incl   -0x4(%ebp)
  80107c:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80107f:	8b 45 10             	mov    0x10(%ebp),%eax
  801082:	8d 50 ff             	lea    -0x1(%eax),%edx
  801085:	89 55 10             	mov    %edx,0x10(%ebp)
  801088:	85 c0                	test   %eax,%eax
  80108a:	75 c9                	jne    801055 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80108c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801091:	c9                   	leave  
  801092:	c3                   	ret    

00801093 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801093:	55                   	push   %ebp
  801094:	89 e5                	mov    %esp,%ebp
  801096:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801099:	8b 55 08             	mov    0x8(%ebp),%edx
  80109c:	8b 45 10             	mov    0x10(%ebp),%eax
  80109f:	01 d0                	add    %edx,%eax
  8010a1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010a4:	eb 15                	jmp    8010bb <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a9:	8a 00                	mov    (%eax),%al
  8010ab:	0f b6 d0             	movzbl %al,%edx
  8010ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b1:	0f b6 c0             	movzbl %al,%eax
  8010b4:	39 c2                	cmp    %eax,%edx
  8010b6:	74 0d                	je     8010c5 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010b8:	ff 45 08             	incl   0x8(%ebp)
  8010bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010be:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010c1:	72 e3                	jb     8010a6 <memfind+0x13>
  8010c3:	eb 01                	jmp    8010c6 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010c5:	90                   	nop
	return (void *) s;
  8010c6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010c9:	c9                   	leave  
  8010ca:	c3                   	ret    

008010cb <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010cb:	55                   	push   %ebp
  8010cc:	89 e5                	mov    %esp,%ebp
  8010ce:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010d1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010d8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010df:	eb 03                	jmp    8010e4 <strtol+0x19>
		s++;
  8010e1:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e7:	8a 00                	mov    (%eax),%al
  8010e9:	3c 20                	cmp    $0x20,%al
  8010eb:	74 f4                	je     8010e1 <strtol+0x16>
  8010ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f0:	8a 00                	mov    (%eax),%al
  8010f2:	3c 09                	cmp    $0x9,%al
  8010f4:	74 eb                	je     8010e1 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8010f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f9:	8a 00                	mov    (%eax),%al
  8010fb:	3c 2b                	cmp    $0x2b,%al
  8010fd:	75 05                	jne    801104 <strtol+0x39>
		s++;
  8010ff:	ff 45 08             	incl   0x8(%ebp)
  801102:	eb 13                	jmp    801117 <strtol+0x4c>
	else if (*s == '-')
  801104:	8b 45 08             	mov    0x8(%ebp),%eax
  801107:	8a 00                	mov    (%eax),%al
  801109:	3c 2d                	cmp    $0x2d,%al
  80110b:	75 0a                	jne    801117 <strtol+0x4c>
		s++, neg = 1;
  80110d:	ff 45 08             	incl   0x8(%ebp)
  801110:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801117:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80111b:	74 06                	je     801123 <strtol+0x58>
  80111d:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801121:	75 20                	jne    801143 <strtol+0x78>
  801123:	8b 45 08             	mov    0x8(%ebp),%eax
  801126:	8a 00                	mov    (%eax),%al
  801128:	3c 30                	cmp    $0x30,%al
  80112a:	75 17                	jne    801143 <strtol+0x78>
  80112c:	8b 45 08             	mov    0x8(%ebp),%eax
  80112f:	40                   	inc    %eax
  801130:	8a 00                	mov    (%eax),%al
  801132:	3c 78                	cmp    $0x78,%al
  801134:	75 0d                	jne    801143 <strtol+0x78>
		s += 2, base = 16;
  801136:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80113a:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801141:	eb 28                	jmp    80116b <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801143:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801147:	75 15                	jne    80115e <strtol+0x93>
  801149:	8b 45 08             	mov    0x8(%ebp),%eax
  80114c:	8a 00                	mov    (%eax),%al
  80114e:	3c 30                	cmp    $0x30,%al
  801150:	75 0c                	jne    80115e <strtol+0x93>
		s++, base = 8;
  801152:	ff 45 08             	incl   0x8(%ebp)
  801155:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80115c:	eb 0d                	jmp    80116b <strtol+0xa0>
	else if (base == 0)
  80115e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801162:	75 07                	jne    80116b <strtol+0xa0>
		base = 10;
  801164:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80116b:	8b 45 08             	mov    0x8(%ebp),%eax
  80116e:	8a 00                	mov    (%eax),%al
  801170:	3c 2f                	cmp    $0x2f,%al
  801172:	7e 19                	jle    80118d <strtol+0xc2>
  801174:	8b 45 08             	mov    0x8(%ebp),%eax
  801177:	8a 00                	mov    (%eax),%al
  801179:	3c 39                	cmp    $0x39,%al
  80117b:	7f 10                	jg     80118d <strtol+0xc2>
			dig = *s - '0';
  80117d:	8b 45 08             	mov    0x8(%ebp),%eax
  801180:	8a 00                	mov    (%eax),%al
  801182:	0f be c0             	movsbl %al,%eax
  801185:	83 e8 30             	sub    $0x30,%eax
  801188:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80118b:	eb 42                	jmp    8011cf <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80118d:	8b 45 08             	mov    0x8(%ebp),%eax
  801190:	8a 00                	mov    (%eax),%al
  801192:	3c 60                	cmp    $0x60,%al
  801194:	7e 19                	jle    8011af <strtol+0xe4>
  801196:	8b 45 08             	mov    0x8(%ebp),%eax
  801199:	8a 00                	mov    (%eax),%al
  80119b:	3c 7a                	cmp    $0x7a,%al
  80119d:	7f 10                	jg     8011af <strtol+0xe4>
			dig = *s - 'a' + 10;
  80119f:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a2:	8a 00                	mov    (%eax),%al
  8011a4:	0f be c0             	movsbl %al,%eax
  8011a7:	83 e8 57             	sub    $0x57,%eax
  8011aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011ad:	eb 20                	jmp    8011cf <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011af:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b2:	8a 00                	mov    (%eax),%al
  8011b4:	3c 40                	cmp    $0x40,%al
  8011b6:	7e 39                	jle    8011f1 <strtol+0x126>
  8011b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bb:	8a 00                	mov    (%eax),%al
  8011bd:	3c 5a                	cmp    $0x5a,%al
  8011bf:	7f 30                	jg     8011f1 <strtol+0x126>
			dig = *s - 'A' + 10;
  8011c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c4:	8a 00                	mov    (%eax),%al
  8011c6:	0f be c0             	movsbl %al,%eax
  8011c9:	83 e8 37             	sub    $0x37,%eax
  8011cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011d2:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011d5:	7d 19                	jge    8011f0 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011d7:	ff 45 08             	incl   0x8(%ebp)
  8011da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011dd:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011e1:	89 c2                	mov    %eax,%edx
  8011e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011e6:	01 d0                	add    %edx,%eax
  8011e8:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8011eb:	e9 7b ff ff ff       	jmp    80116b <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8011f0:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8011f1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011f5:	74 08                	je     8011ff <strtol+0x134>
		*endptr = (char *) s;
  8011f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011fa:	8b 55 08             	mov    0x8(%ebp),%edx
  8011fd:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8011ff:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801203:	74 07                	je     80120c <strtol+0x141>
  801205:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801208:	f7 d8                	neg    %eax
  80120a:	eb 03                	jmp    80120f <strtol+0x144>
  80120c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80120f:	c9                   	leave  
  801210:	c3                   	ret    

00801211 <ltostr>:

void
ltostr(long value, char *str)
{
  801211:	55                   	push   %ebp
  801212:	89 e5                	mov    %esp,%ebp
  801214:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801217:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80121e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801225:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801229:	79 13                	jns    80123e <ltostr+0x2d>
	{
		neg = 1;
  80122b:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801232:	8b 45 0c             	mov    0xc(%ebp),%eax
  801235:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801238:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80123b:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80123e:	8b 45 08             	mov    0x8(%ebp),%eax
  801241:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801246:	99                   	cltd   
  801247:	f7 f9                	idiv   %ecx
  801249:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80124c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80124f:	8d 50 01             	lea    0x1(%eax),%edx
  801252:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801255:	89 c2                	mov    %eax,%edx
  801257:	8b 45 0c             	mov    0xc(%ebp),%eax
  80125a:	01 d0                	add    %edx,%eax
  80125c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80125f:	83 c2 30             	add    $0x30,%edx
  801262:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801264:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801267:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80126c:	f7 e9                	imul   %ecx
  80126e:	c1 fa 02             	sar    $0x2,%edx
  801271:	89 c8                	mov    %ecx,%eax
  801273:	c1 f8 1f             	sar    $0x1f,%eax
  801276:	29 c2                	sub    %eax,%edx
  801278:	89 d0                	mov    %edx,%eax
  80127a:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80127d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801281:	75 bb                	jne    80123e <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801283:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80128a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80128d:	48                   	dec    %eax
  80128e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801291:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801295:	74 3d                	je     8012d4 <ltostr+0xc3>
		start = 1 ;
  801297:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80129e:	eb 34                	jmp    8012d4 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012a0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a6:	01 d0                	add    %edx,%eax
  8012a8:	8a 00                	mov    (%eax),%al
  8012aa:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012ad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b3:	01 c2                	add    %eax,%edx
  8012b5:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bb:	01 c8                	add    %ecx,%eax
  8012bd:	8a 00                	mov    (%eax),%al
  8012bf:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012c1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c7:	01 c2                	add    %eax,%edx
  8012c9:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012cc:	88 02                	mov    %al,(%edx)
		start++ ;
  8012ce:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012d1:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012d7:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012da:	7c c4                	jl     8012a0 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012dc:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e2:	01 d0                	add    %edx,%eax
  8012e4:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8012e7:	90                   	nop
  8012e8:	c9                   	leave  
  8012e9:	c3                   	ret    

008012ea <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8012ea:	55                   	push   %ebp
  8012eb:	89 e5                	mov    %esp,%ebp
  8012ed:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8012f0:	ff 75 08             	pushl  0x8(%ebp)
  8012f3:	e8 c4 f9 ff ff       	call   800cbc <strlen>
  8012f8:	83 c4 04             	add    $0x4,%esp
  8012fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8012fe:	ff 75 0c             	pushl  0xc(%ebp)
  801301:	e8 b6 f9 ff ff       	call   800cbc <strlen>
  801306:	83 c4 04             	add    $0x4,%esp
  801309:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80130c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801313:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80131a:	eb 17                	jmp    801333 <strcconcat+0x49>
		final[s] = str1[s] ;
  80131c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80131f:	8b 45 10             	mov    0x10(%ebp),%eax
  801322:	01 c2                	add    %eax,%edx
  801324:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801327:	8b 45 08             	mov    0x8(%ebp),%eax
  80132a:	01 c8                	add    %ecx,%eax
  80132c:	8a 00                	mov    (%eax),%al
  80132e:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801330:	ff 45 fc             	incl   -0x4(%ebp)
  801333:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801336:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801339:	7c e1                	jl     80131c <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80133b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801342:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801349:	eb 1f                	jmp    80136a <strcconcat+0x80>
		final[s++] = str2[i] ;
  80134b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80134e:	8d 50 01             	lea    0x1(%eax),%edx
  801351:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801354:	89 c2                	mov    %eax,%edx
  801356:	8b 45 10             	mov    0x10(%ebp),%eax
  801359:	01 c2                	add    %eax,%edx
  80135b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80135e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801361:	01 c8                	add    %ecx,%eax
  801363:	8a 00                	mov    (%eax),%al
  801365:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801367:	ff 45 f8             	incl   -0x8(%ebp)
  80136a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80136d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801370:	7c d9                	jl     80134b <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801372:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801375:	8b 45 10             	mov    0x10(%ebp),%eax
  801378:	01 d0                	add    %edx,%eax
  80137a:	c6 00 00             	movb   $0x0,(%eax)
}
  80137d:	90                   	nop
  80137e:	c9                   	leave  
  80137f:	c3                   	ret    

00801380 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801380:	55                   	push   %ebp
  801381:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801383:	8b 45 14             	mov    0x14(%ebp),%eax
  801386:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80138c:	8b 45 14             	mov    0x14(%ebp),%eax
  80138f:	8b 00                	mov    (%eax),%eax
  801391:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801398:	8b 45 10             	mov    0x10(%ebp),%eax
  80139b:	01 d0                	add    %edx,%eax
  80139d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013a3:	eb 0c                	jmp    8013b1 <strsplit+0x31>
			*string++ = 0;
  8013a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a8:	8d 50 01             	lea    0x1(%eax),%edx
  8013ab:	89 55 08             	mov    %edx,0x8(%ebp)
  8013ae:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b4:	8a 00                	mov    (%eax),%al
  8013b6:	84 c0                	test   %al,%al
  8013b8:	74 18                	je     8013d2 <strsplit+0x52>
  8013ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bd:	8a 00                	mov    (%eax),%al
  8013bf:	0f be c0             	movsbl %al,%eax
  8013c2:	50                   	push   %eax
  8013c3:	ff 75 0c             	pushl  0xc(%ebp)
  8013c6:	e8 83 fa ff ff       	call   800e4e <strchr>
  8013cb:	83 c4 08             	add    $0x8,%esp
  8013ce:	85 c0                	test   %eax,%eax
  8013d0:	75 d3                	jne    8013a5 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d5:	8a 00                	mov    (%eax),%al
  8013d7:	84 c0                	test   %al,%al
  8013d9:	74 5a                	je     801435 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013db:	8b 45 14             	mov    0x14(%ebp),%eax
  8013de:	8b 00                	mov    (%eax),%eax
  8013e0:	83 f8 0f             	cmp    $0xf,%eax
  8013e3:	75 07                	jne    8013ec <strsplit+0x6c>
		{
			return 0;
  8013e5:	b8 00 00 00 00       	mov    $0x0,%eax
  8013ea:	eb 66                	jmp    801452 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8013ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ef:	8b 00                	mov    (%eax),%eax
  8013f1:	8d 48 01             	lea    0x1(%eax),%ecx
  8013f4:	8b 55 14             	mov    0x14(%ebp),%edx
  8013f7:	89 0a                	mov    %ecx,(%edx)
  8013f9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801400:	8b 45 10             	mov    0x10(%ebp),%eax
  801403:	01 c2                	add    %eax,%edx
  801405:	8b 45 08             	mov    0x8(%ebp),%eax
  801408:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80140a:	eb 03                	jmp    80140f <strsplit+0x8f>
			string++;
  80140c:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80140f:	8b 45 08             	mov    0x8(%ebp),%eax
  801412:	8a 00                	mov    (%eax),%al
  801414:	84 c0                	test   %al,%al
  801416:	74 8b                	je     8013a3 <strsplit+0x23>
  801418:	8b 45 08             	mov    0x8(%ebp),%eax
  80141b:	8a 00                	mov    (%eax),%al
  80141d:	0f be c0             	movsbl %al,%eax
  801420:	50                   	push   %eax
  801421:	ff 75 0c             	pushl  0xc(%ebp)
  801424:	e8 25 fa ff ff       	call   800e4e <strchr>
  801429:	83 c4 08             	add    $0x8,%esp
  80142c:	85 c0                	test   %eax,%eax
  80142e:	74 dc                	je     80140c <strsplit+0x8c>
			string++;
	}
  801430:	e9 6e ff ff ff       	jmp    8013a3 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801435:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801436:	8b 45 14             	mov    0x14(%ebp),%eax
  801439:	8b 00                	mov    (%eax),%eax
  80143b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801442:	8b 45 10             	mov    0x10(%ebp),%eax
  801445:	01 d0                	add    %edx,%eax
  801447:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80144d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801452:	c9                   	leave  
  801453:	c3                   	ret    

00801454 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801454:	55                   	push   %ebp
  801455:	89 e5                	mov    %esp,%ebp
  801457:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80145a:	8b 45 08             	mov    0x8(%ebp),%eax
  80145d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801460:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801467:	eb 4a                	jmp    8014b3 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801469:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80146c:	8b 45 08             	mov    0x8(%ebp),%eax
  80146f:	01 c2                	add    %eax,%edx
  801471:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801474:	8b 45 0c             	mov    0xc(%ebp),%eax
  801477:	01 c8                	add    %ecx,%eax
  801479:	8a 00                	mov    (%eax),%al
  80147b:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80147d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801480:	8b 45 0c             	mov    0xc(%ebp),%eax
  801483:	01 d0                	add    %edx,%eax
  801485:	8a 00                	mov    (%eax),%al
  801487:	3c 40                	cmp    $0x40,%al
  801489:	7e 25                	jle    8014b0 <str2lower+0x5c>
  80148b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80148e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801491:	01 d0                	add    %edx,%eax
  801493:	8a 00                	mov    (%eax),%al
  801495:	3c 5a                	cmp    $0x5a,%al
  801497:	7f 17                	jg     8014b0 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801499:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80149c:	8b 45 08             	mov    0x8(%ebp),%eax
  80149f:	01 d0                	add    %edx,%eax
  8014a1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014a4:	8b 55 08             	mov    0x8(%ebp),%edx
  8014a7:	01 ca                	add    %ecx,%edx
  8014a9:	8a 12                	mov    (%edx),%dl
  8014ab:	83 c2 20             	add    $0x20,%edx
  8014ae:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014b0:	ff 45 fc             	incl   -0x4(%ebp)
  8014b3:	ff 75 0c             	pushl  0xc(%ebp)
  8014b6:	e8 01 f8 ff ff       	call   800cbc <strlen>
  8014bb:	83 c4 04             	add    $0x4,%esp
  8014be:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014c1:	7f a6                	jg     801469 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014c3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014c6:	c9                   	leave  
  8014c7:	c3                   	ret    

008014c8 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8014c8:	55                   	push   %ebp
  8014c9:	89 e5                	mov    %esp,%ebp
  8014cb:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8014ce:	a1 10 40 80 00       	mov    0x804010,%eax
  8014d3:	85 c0                	test   %eax,%eax
  8014d5:	74 2d                	je     801504 <uheap_init+0x3c>
	{
		buddy_init();
  8014d7:	e8 38 0d 00 00       	call   802214 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014dc:	e8 e2 0b 00 00       	call   8020c3 <sys_get_uheap_strategy>
  8014e1:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  8014e6:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  8014ed:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8014f0:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  8014f7:	00 00 80 
		__firstTimeFlag = 0;
  8014fa:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801501:	00 00 00 
	}
}
  801504:	90                   	nop
  801505:	c9                   	leave  
  801506:	c3                   	ret    

00801507 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801507:	55                   	push   %ebp
  801508:	89 e5                	mov    %esp,%ebp
  80150a:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  80150d:	8b 45 08             	mov    0x8(%ebp),%eax
  801510:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801513:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801516:	05 00 00 00 80       	add    $0x80000000,%eax
  80151b:	c1 e8 0c             	shr    $0xc,%eax
  80151e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801521:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801524:	c9                   	leave  
  801525:	c3                   	ret    

00801526 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801526:	55                   	push   %ebp
  801527:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801529:	8b 45 08             	mov    0x8(%ebp),%eax
  80152c:	05 00 00 08 00       	add    $0x80000,%eax
  801531:	c1 e0 0c             	shl    $0xc,%eax
}
  801534:	5d                   	pop    %ebp
  801535:	c3                   	ret    

00801536 <uremgap>:

void uremgap(uint32 curgap)
{
  801536:	55                   	push   %ebp
  801537:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801539:	8b 45 08             	mov    0x8(%ebp),%eax
  80153c:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801543:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801548:	74 1d                	je     801567 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  80154a:	8b 45 08             	mov    0x8(%ebp),%eax
  80154d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801554:	8b 55 08             	mov    0x8(%ebp),%edx
  801557:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  80155e:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801565:	eb 0f                	jmp    801576 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801567:	8b 45 08             	mov    0x8(%ebp),%eax
  80156a:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801571:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801576:	8b 45 08             	mov    0x8(%ebp),%eax
  801579:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801580:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801585:	74 1d                	je     8015a4 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801587:	8b 45 08             	mov    0x8(%ebp),%eax
  80158a:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801591:	8b 55 08             	mov    0x8(%ebp),%edx
  801594:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  80159b:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  8015a2:	eb 0f                	jmp    8015b3 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8015a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a7:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8015ae:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8015b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b6:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  8015bd:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8015c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c4:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  8015cb:	00 00 00 a0 
}
  8015cf:	90                   	nop
  8015d0:	5d                   	pop    %ebp
  8015d1:	c3                   	ret    

008015d2 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8015d2:	55                   	push   %ebp
  8015d3:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8015d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d8:	8b 55 08             	mov    0x8(%ebp),%edx
  8015db:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  8015e2:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8015e9:	75 1a                	jne    801605 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8015eb:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8015f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f4:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  8015fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015fe:	a3 08 40 80 00       	mov    %eax,0x804008
  801603:	eb 21                	jmp    801626 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801605:	8b 45 08             	mov    0x8(%ebp),%eax
  801608:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  80160f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801612:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801619:	8b 45 08             	mov    0x8(%ebp),%eax
  80161c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80161f:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801626:	8b 45 0c             	mov    0xc(%ebp),%eax
  801629:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801630:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801635:	74 16                	je     80164d <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801637:	8b 45 0c             	mov    0xc(%ebp),%eax
  80163a:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801641:	8b 55 0c             	mov    0xc(%ebp),%edx
  801644:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  80164b:	eb 08                	jmp    801655 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  80164d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801650:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801655:	90                   	nop
  801656:	5d                   	pop    %ebp
  801657:	c3                   	ret    

00801658 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801658:	55                   	push   %ebp
  801659:	89 e5                	mov    %esp,%ebp
  80165b:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80165e:	83 ec 0c             	sub    $0xc,%esp
  801661:	68 00 10 00 00       	push   $0x1000
  801666:	e8 6a 00 00 00       	call   8016d5 <malloc>
  80166b:	83 c4 10             	add    $0x10,%esp
  80166e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801671:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801675:	75 07                	jne    80167e <create_buddy_space+0x26>
  801677:	b8 00 00 00 00       	mov    $0x0,%eax
  80167c:	eb 22                	jmp    8016a0 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80167e:	83 ec 0c             	sub    $0xc,%esp
  801681:	ff 75 f4             	pushl  -0xc(%ebp)
  801684:	e8 7e fe ff ff       	call   801507 <ugetindex>
  801689:	83 c4 10             	add    $0x10,%esp
  80168c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80168f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801692:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801699:	01 00 00 00 
	return va;
  80169d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8016a0:	c9                   	leave  
  8016a1:	c3                   	ret    

008016a2 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8016a2:	55                   	push   %ebp
  8016a3:	89 e5                	mov    %esp,%ebp
  8016a5:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8016a8:	ff 75 08             	pushl  0x8(%ebp)
  8016ab:	e8 57 fe ff ff       	call   801507 <ugetindex>
  8016b0:	83 c4 04             	add    $0x4,%esp
  8016b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8016b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016b9:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  8016c0:	00 00 00 00 
	free(va);
  8016c4:	83 ec 0c             	sub    $0xc,%esp
  8016c7:	ff 75 08             	pushl  0x8(%ebp)
  8016ca:	e8 4c 02 00 00       	call   80191b <free>
  8016cf:	83 c4 10             	add    $0x10,%esp
}
  8016d2:	90                   	nop
  8016d3:	c9                   	leave  
  8016d4:	c3                   	ret    

008016d5 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8016d5:	55                   	push   %ebp
  8016d6:	89 e5                	mov    %esp,%ebp
  8016d8:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8016db:	e8 e8 fd ff ff       	call   8014c8 <uheap_init>
	if (size == 0) return NULL ;
  8016e0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8016e4:	75 0a                	jne    8016f0 <malloc+0x1b>
  8016e6:	b8 00 00 00 00       	mov    $0x0,%eax
  8016eb:	e9 29 02 00 00       	jmp    801919 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8016f0:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8016f7:	77 13                	ja     80170c <malloc+0x37>
  8016f9:	83 ec 0c             	sub    $0xc,%esp
  8016fc:	ff 75 08             	pushl  0x8(%ebp)
  8016ff:	e8 ca 0b 00 00       	call   8022ce <alloc_block>
  801704:	83 c4 10             	add    $0x10,%esp
  801707:	e9 0d 02 00 00       	jmp    801919 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80170c:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801713:	76 0a                	jbe    80171f <malloc+0x4a>
  801715:	b8 00 00 00 00       	mov    $0x0,%eax
  80171a:	e9 fa 01 00 00       	jmp    801919 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  80171f:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801726:	8b 55 08             	mov    0x8(%ebp),%edx
  801729:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80172c:	01 d0                	add    %edx,%eax
  80172e:	48                   	dec    %eax
  80172f:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801732:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801735:	ba 00 00 00 00       	mov    $0x0,%edx
  80173a:	f7 75 ec             	divl   -0x14(%ebp)
  80173d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801740:	29 d0                	sub    %edx,%eax
  801742:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801745:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80174c:	a1 08 40 80 00       	mov    0x804008,%eax
  801751:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801754:	eb 4b                	jmp    8017a1 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801756:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801759:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801760:	3b 45 08             	cmp    0x8(%ebp),%eax
  801763:	75 08                	jne    80176d <malloc+0x98>
			mx = cur;
  801765:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801768:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80176b:	eb 3d                	jmp    8017aa <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80176d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801774:	74 18                	je     80178e <malloc+0xb9>
  801776:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801779:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801780:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801783:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80178a:	39 c2                	cmp    %eax,%edx
  80178c:	73 06                	jae    801794 <malloc+0xbf>
  80178e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801791:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801794:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801797:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80179e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017a1:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8017a8:	75 ac                	jne    801756 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8017aa:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8017b1:	0f 84 a3 00 00 00    	je     80185a <malloc+0x185>
  8017b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017ba:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8017c1:	3b 45 08             	cmp    0x8(%ebp),%eax
  8017c4:	0f 86 90 00 00 00    	jbe    80185a <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8017ca:	83 ec 0c             	sub    $0xc,%esp
  8017cd:	ff 75 f0             	pushl  -0x10(%ebp)
  8017d0:	e8 51 fd ff ff       	call   801526 <ugetaddr>
  8017d5:	83 c4 10             	add    $0x10,%esp
  8017d8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8017db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017de:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8017e5:	2b 45 08             	sub    0x8(%ebp),%eax
  8017e8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8017eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ee:	c1 e8 0c             	shr    $0xc,%eax
  8017f1:	89 c2                	mov    %eax,%edx
  8017f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017f6:	01 d0                	add    %edx,%eax
  8017f8:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8017fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017fe:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801805:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801808:	83 ec 0c             	sub    $0xc,%esp
  80180b:	ff 75 f0             	pushl  -0x10(%ebp)
  80180e:	e8 23 fd ff ff       	call   801536 <uremgap>
  801813:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801816:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801819:	8b 55 08             	mov    0x8(%ebp),%edx
  80181c:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801823:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801826:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801829:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801830:	83 ec 08             	sub    $0x8,%esp
  801833:	ff 75 dc             	pushl  -0x24(%ebp)
  801836:	ff 75 d8             	pushl  -0x28(%ebp)
  801839:	e8 94 fd ff ff       	call   8015d2 <uaddgap>
  80183e:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801841:	83 ec 08             	sub    $0x8,%esp
  801844:	ff 75 08             	pushl  0x8(%ebp)
  801847:	ff 75 e4             	pushl  -0x1c(%ebp)
  80184a:	e8 a9 09 00 00       	call   8021f8 <sys_allocate_user_mem>
  80184f:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801852:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801855:	e9 bf 00 00 00       	jmp    801919 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80185a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801861:	74 51                	je     8018b4 <malloc+0x1df>
  801863:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801866:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80186d:	3b 45 08             	cmp    0x8(%ebp),%eax
  801870:	75 42                	jne    8018b4 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801872:	83 ec 0c             	sub    $0xc,%esp
  801875:	ff 75 f0             	pushl  -0x10(%ebp)
  801878:	e8 a9 fc ff ff       	call   801526 <ugetaddr>
  80187d:	83 c4 10             	add    $0x10,%esp
  801880:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801883:	83 ec 0c             	sub    $0xc,%esp
  801886:	ff 75 f0             	pushl  -0x10(%ebp)
  801889:	e8 a8 fc ff ff       	call   801536 <uremgap>
  80188e:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801891:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801894:	8b 55 08             	mov    0x8(%ebp),%edx
  801897:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80189e:	83 ec 08             	sub    $0x8,%esp
  8018a1:	ff 75 08             	pushl  0x8(%ebp)
  8018a4:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018a7:	e8 4c 09 00 00       	call   8021f8 <sys_allocate_user_mem>
  8018ac:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8018af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8018b2:	eb 65                	jmp    801919 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8018b4:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8018b9:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8018be:	29 c2                	sub    %eax,%edx
  8018c0:	89 d0                	mov    %edx,%eax
  8018c2:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018c5:	73 07                	jae    8018ce <malloc+0x1f9>
  8018c7:	b8 00 00 00 00       	mov    $0x0,%eax
  8018cc:	eb 4b                	jmp    801919 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8018ce:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8018d3:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8018d6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8018d9:	83 ec 0c             	sub    $0xc,%esp
  8018dc:	50                   	push   %eax
  8018dd:	e8 25 fc ff ff       	call   801507 <ugetindex>
  8018e2:	83 c4 10             	add    $0x10,%esp
  8018e5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8018e8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018eb:	8b 55 08             	mov    0x8(%ebp),%edx
  8018ee:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  8018f5:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  8018fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fe:	01 d0                	add    %edx,%eax
  801900:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801905:	83 ec 08             	sub    $0x8,%esp
  801908:	ff 75 08             	pushl  0x8(%ebp)
  80190b:	ff 75 d0             	pushl  -0x30(%ebp)
  80190e:	e8 e5 08 00 00       	call   8021f8 <sys_allocate_user_mem>
  801913:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801916:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801919:	c9                   	leave  
  80191a:	c3                   	ret    

0080191b <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80191b:	55                   	push   %ebp
  80191c:	89 e5                	mov    %esp,%ebp
  80191e:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801921:	8b 45 08             	mov    0x8(%ebp),%eax
  801924:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801927:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80192a:	85 c0                	test   %eax,%eax
  80192c:	0f 89 fd 01 00 00    	jns    801b2f <free+0x214>
  801932:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801937:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80193a:	0f 83 ef 01 00 00    	jae    801b2f <free+0x214>
  801940:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801944:	0f 84 e5 01 00 00    	je     801b2f <free+0x214>
	uint32 index = ugetindex((void*)va);
  80194a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80194d:	50                   	push   %eax
  80194e:	e8 b4 fb ff ff       	call   801507 <ugetindex>
  801953:	83 c4 04             	add    $0x4,%esp
  801956:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801959:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80195c:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801963:	85 c0                	test   %eax,%eax
  801965:	74 13                	je     80197a <free+0x5f>
		free_block(virtual_address);
  801967:	83 ec 0c             	sub    $0xc,%esp
  80196a:	ff 75 08             	pushl  0x8(%ebp)
  80196d:	e8 12 0e 00 00       	call   802784 <free_block>
  801972:	83 c4 10             	add    $0x10,%esp
		return;
  801975:	e9 b9 01 00 00       	jmp    801b33 <free+0x218>
	}
	uint32 size = usz[index];
  80197a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80197d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801984:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801987:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80198a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80198d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801994:	a1 08 40 80 00       	mov    0x804008,%eax
  801999:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80199c:	eb 1b                	jmp    8019b9 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80199e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8019a4:	73 1e                	jae    8019c4 <free+0xa9>
  8019a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8019ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019af:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8019b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019b9:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8019c0:	75 dc                	jne    80199e <free+0x83>
  8019c2:	eb 01                	jmp    8019c5 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8019c4:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8019c5:	83 ec 08             	sub    $0x8,%esp
  8019c8:	ff 75 e0             	pushl  -0x20(%ebp)
  8019cb:	ff 75 f0             	pushl  -0x10(%ebp)
  8019ce:	e8 ff fb ff ff       	call   8015d2 <uaddgap>
  8019d3:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8019d6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019d9:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8019e0:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8019e3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019e6:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8019ed:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8019f0:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8019f7:	74 55                	je     801a4e <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8019f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019fc:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a03:	c1 e8 0c             	shr    $0xc,%eax
  801a06:	89 c2                	mov    %eax,%edx
  801a08:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a0b:	01 d0                	add    %edx,%eax
  801a0d:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a10:	75 3c                	jne    801a4e <free+0x133>
			usz[cur] += usz[nxt];
  801a12:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a15:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801a1c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a1f:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a26:	01 c2                	add    %eax,%edx
  801a28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a2b:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801a32:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a35:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801a3c:	00 00 00 00 
			uremgap(nxt);
  801a40:	83 ec 0c             	sub    $0xc,%esp
  801a43:	ff 75 dc             	pushl  -0x24(%ebp)
  801a46:	e8 eb fa ff ff       	call   801536 <uremgap>
  801a4b:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801a4e:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801a55:	74 5b                	je     801ab2 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801a57:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a5a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a61:	c1 e8 0c             	shr    $0xc,%eax
  801a64:	89 c2                	mov    %eax,%edx
  801a66:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a69:	01 d0                	add    %edx,%eax
  801a6b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a6e:	75 42                	jne    801ab2 <free+0x197>
			usz[prv] += usz[cur];
  801a70:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a73:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801a7a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a7d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a84:	01 c2                	add    %eax,%edx
  801a86:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a89:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801a90:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a93:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801a9a:	00 00 00 00 
			uremgap(cur);
  801a9e:	83 ec 0c             	sub    $0xc,%esp
  801aa1:	ff 75 e0             	pushl  -0x20(%ebp)
  801aa4:	e8 8d fa ff ff       	call   801536 <uremgap>
  801aa9:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801aac:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801aaf:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801ab2:	83 ec 08             	sub    $0x8,%esp
  801ab5:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ab8:	ff 75 ec             	pushl  -0x14(%ebp)
  801abb:	e8 1c 07 00 00       	call   8021dc <sys_free_user_mem>
  801ac0:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801ac3:	eb 5c                	jmp    801b21 <free+0x206>
		uint32 tmp = ULastGap;
  801ac5:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801aca:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801acd:	83 ec 0c             	sub    $0xc,%esp
  801ad0:	ff 75 d4             	pushl  -0x2c(%ebp)
  801ad3:	e8 4e fa ff ff       	call   801526 <ugetaddr>
  801ad8:	83 c4 10             	add    $0x10,%esp
  801adb:	89 c2                	mov    %eax,%edx
  801add:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ae0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ae7:	01 c2                	add    %eax,%edx
  801ae9:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801aee:	39 c2                	cmp    %eax,%edx
  801af0:	75 40                	jne    801b32 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801af2:	83 ec 0c             	sub    $0xc,%esp
  801af5:	ff 75 d4             	pushl  -0x2c(%ebp)
  801af8:	e8 29 fa ff ff       	call   801526 <ugetaddr>
  801afd:	83 c4 10             	add    $0x10,%esp
  801b00:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801b05:	83 ec 0c             	sub    $0xc,%esp
  801b08:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b0b:	e8 26 fa ff ff       	call   801536 <uremgap>
  801b10:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801b13:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b16:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b1d:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801b21:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b26:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b2b:	75 98                	jne    801ac5 <free+0x1aa>
  801b2d:	eb 04                	jmp    801b33 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801b2f:	90                   	nop
  801b30:	eb 01                	jmp    801b33 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801b32:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801b33:	c9                   	leave  
  801b34:	c3                   	ret    

00801b35 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801b35:	55                   	push   %ebp
  801b36:	89 e5                	mov    %esp,%ebp
  801b38:	83 ec 38             	sub    $0x38,%esp
  801b3b:	8b 45 10             	mov    0x10(%ebp),%eax
  801b3e:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801b41:	e8 82 f9 ff ff       	call   8014c8 <uheap_init>
	if (size == 0) return NULL ;
  801b46:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b4a:	75 0a                	jne    801b56 <smalloc+0x21>
  801b4c:	b8 00 00 00 00       	mov    $0x0,%eax
  801b51:	e9 87 00 00 00       	jmp    801bdd <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801b56:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801b5d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b60:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b63:	01 d0                	add    %edx,%eax
  801b65:	48                   	dec    %eax
  801b66:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801b69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b6c:	ba 00 00 00 00       	mov    $0x0,%edx
  801b71:	f7 75 f4             	divl   -0xc(%ebp)
  801b74:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b77:	29 d0                	sub    %edx,%eax
  801b79:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801b7c:	83 ec 0c             	sub    $0xc,%esp
  801b7f:	ff 75 ec             	pushl  -0x14(%ebp)
  801b82:	e8 4e fb ff ff       	call   8016d5 <malloc>
  801b87:	83 c4 10             	add    $0x10,%esp
  801b8a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801b8d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801b91:	75 07                	jne    801b9a <smalloc+0x65>
  801b93:	b8 00 00 00 00       	mov    $0x0,%eax
  801b98:	eb 43                	jmp    801bdd <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801b9a:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801b9e:	ff 75 e8             	pushl  -0x18(%ebp)
  801ba1:	50                   	push   %eax
  801ba2:	ff 75 0c             	pushl  0xc(%ebp)
  801ba5:	ff 75 08             	pushl  0x8(%ebp)
  801ba8:	e8 eb 02 00 00       	call   801e98 <sys_create_shared_object>
  801bad:	83 c4 10             	add    $0x10,%esp
  801bb0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801bb3:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801bb7:	74 0c                	je     801bc5 <smalloc+0x90>
  801bb9:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801bbd:	74 06                	je     801bc5 <smalloc+0x90>
  801bbf:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801bc3:	75 15                	jne    801bda <smalloc+0xa5>
		free(va);
  801bc5:	83 ec 0c             	sub    $0xc,%esp
  801bc8:	ff 75 e8             	pushl  -0x18(%ebp)
  801bcb:	e8 4b fd ff ff       	call   80191b <free>
  801bd0:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801bd3:	b8 00 00 00 00       	mov    $0x0,%eax
  801bd8:	eb 03                	jmp    801bdd <smalloc+0xa8>
	}
	return va;
  801bda:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801bdd:	c9                   	leave  
  801bde:	c3                   	ret    

00801bdf <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801bdf:	55                   	push   %ebp
  801be0:	89 e5                	mov    %esp,%ebp
  801be2:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801be5:	e8 de f8 ff ff       	call   8014c8 <uheap_init>
	//==============================================================
	int size = 0;
  801bea:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801bf1:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf4:	83 ec 04             	sub    $0x4,%esp
  801bf7:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801bfa:	52                   	push   %edx
  801bfb:	ff 75 0c             	pushl  0xc(%ebp)
  801bfe:	50                   	push   %eax
  801bff:	e8 be 02 00 00       	call   801ec2 <sys_get_share_info>
  801c04:	83 c4 10             	add    $0x10,%esp
  801c07:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801c0a:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801c0e:	75 07                	jne    801c17 <sget+0x38>
  801c10:	b8 00 00 00 00       	mov    $0x0,%eax
  801c15:	eb 6b                	jmp    801c82 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801c17:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801c1e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c21:	89 c2                	mov    %eax,%edx
  801c23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c26:	01 d0                	add    %edx,%eax
  801c28:	48                   	dec    %eax
  801c29:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801c2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c2f:	ba 00 00 00 00       	mov    $0x0,%edx
  801c34:	f7 75 f0             	divl   -0x10(%ebp)
  801c37:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c3a:	29 d0                	sub    %edx,%eax
  801c3c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801c3f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c42:	83 ec 0c             	sub    $0xc,%esp
  801c45:	50                   	push   %eax
  801c46:	e8 8a fa ff ff       	call   8016d5 <malloc>
  801c4b:	83 c4 10             	add    $0x10,%esp
  801c4e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c51:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c55:	75 07                	jne    801c5e <sget+0x7f>
  801c57:	b8 00 00 00 00       	mov    $0x0,%eax
  801c5c:	eb 24                	jmp    801c82 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801c5e:	83 ec 08             	sub    $0x8,%esp
  801c61:	ff 75 e8             	pushl  -0x18(%ebp)
  801c64:	ff 75 f4             	pushl  -0xc(%ebp)
  801c67:	e8 74 02 00 00       	call   801ee0 <sys_get_shared_object>
  801c6c:	83 c4 10             	add    $0x10,%esp
  801c6f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801c72:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801c76:	75 05                	jne    801c7d <sget+0x9e>
  801c78:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c7b:	eb 05                	jmp    801c82 <sget+0xa3>
	else return NULL;
  801c7d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801c82:	c9                   	leave  
  801c83:	c3                   	ret    

00801c84 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801c84:	55                   	push   %ebp
  801c85:	89 e5                	mov    %esp,%ebp
  801c87:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801c8a:	83 ec 04             	sub    $0x4,%esp
  801c8d:	68 e8 35 80 00       	push   $0x8035e8
  801c92:	68 0b 01 00 00       	push   $0x10b
  801c97:	68 0c 36 80 00       	push   $0x80360c
  801c9c:	e8 0c 0f 00 00       	call   802bad <_panic>

00801ca1 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801ca1:	55                   	push   %ebp
  801ca2:	89 e5                	mov    %esp,%ebp
  801ca4:	57                   	push   %edi
  801ca5:	56                   	push   %esi
  801ca6:	53                   	push   %ebx
  801ca7:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801caa:	8b 45 08             	mov    0x8(%ebp),%eax
  801cad:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cb0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801cb3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801cb6:	8b 7d 18             	mov    0x18(%ebp),%edi
  801cb9:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801cbc:	cd 30                	int    $0x30
  801cbe:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801cc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801cc4:	83 c4 10             	add    $0x10,%esp
  801cc7:	5b                   	pop    %ebx
  801cc8:	5e                   	pop    %esi
  801cc9:	5f                   	pop    %edi
  801cca:	5d                   	pop    %ebp
  801ccb:	c3                   	ret    

00801ccc <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801ccc:	55                   	push   %ebp
  801ccd:	89 e5                	mov    %esp,%ebp
  801ccf:	83 ec 04             	sub    $0x4,%esp
  801cd2:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801cd8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801cdb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce2:	6a 00                	push   $0x0
  801ce4:	51                   	push   %ecx
  801ce5:	52                   	push   %edx
  801ce6:	ff 75 0c             	pushl  0xc(%ebp)
  801ce9:	50                   	push   %eax
  801cea:	6a 00                	push   $0x0
  801cec:	e8 b0 ff ff ff       	call   801ca1 <syscall>
  801cf1:	83 c4 18             	add    $0x18,%esp
}
  801cf4:	90                   	nop
  801cf5:	c9                   	leave  
  801cf6:	c3                   	ret    

00801cf7 <sys_cgetc>:

int
sys_cgetc(void)
{
  801cf7:	55                   	push   %ebp
  801cf8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801cfa:	6a 00                	push   $0x0
  801cfc:	6a 00                	push   $0x0
  801cfe:	6a 00                	push   $0x0
  801d00:	6a 00                	push   $0x0
  801d02:	6a 00                	push   $0x0
  801d04:	6a 02                	push   $0x2
  801d06:	e8 96 ff ff ff       	call   801ca1 <syscall>
  801d0b:	83 c4 18             	add    $0x18,%esp
}
  801d0e:	c9                   	leave  
  801d0f:	c3                   	ret    

00801d10 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801d10:	55                   	push   %ebp
  801d11:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801d13:	6a 00                	push   $0x0
  801d15:	6a 00                	push   $0x0
  801d17:	6a 00                	push   $0x0
  801d19:	6a 00                	push   $0x0
  801d1b:	6a 00                	push   $0x0
  801d1d:	6a 03                	push   $0x3
  801d1f:	e8 7d ff ff ff       	call   801ca1 <syscall>
  801d24:	83 c4 18             	add    $0x18,%esp
}
  801d27:	90                   	nop
  801d28:	c9                   	leave  
  801d29:	c3                   	ret    

00801d2a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801d2a:	55                   	push   %ebp
  801d2b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801d2d:	6a 00                	push   $0x0
  801d2f:	6a 00                	push   $0x0
  801d31:	6a 00                	push   $0x0
  801d33:	6a 00                	push   $0x0
  801d35:	6a 00                	push   $0x0
  801d37:	6a 04                	push   $0x4
  801d39:	e8 63 ff ff ff       	call   801ca1 <syscall>
  801d3e:	83 c4 18             	add    $0x18,%esp
}
  801d41:	90                   	nop
  801d42:	c9                   	leave  
  801d43:	c3                   	ret    

00801d44 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d44:	55                   	push   %ebp
  801d45:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d47:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4d:	6a 00                	push   $0x0
  801d4f:	6a 00                	push   $0x0
  801d51:	6a 00                	push   $0x0
  801d53:	52                   	push   %edx
  801d54:	50                   	push   %eax
  801d55:	6a 08                	push   $0x8
  801d57:	e8 45 ff ff ff       	call   801ca1 <syscall>
  801d5c:	83 c4 18             	add    $0x18,%esp
}
  801d5f:	c9                   	leave  
  801d60:	c3                   	ret    

00801d61 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d61:	55                   	push   %ebp
  801d62:	89 e5                	mov    %esp,%ebp
  801d64:	56                   	push   %esi
  801d65:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801d66:	8b 75 18             	mov    0x18(%ebp),%esi
  801d69:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d6c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d6f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d72:	8b 45 08             	mov    0x8(%ebp),%eax
  801d75:	56                   	push   %esi
  801d76:	53                   	push   %ebx
  801d77:	51                   	push   %ecx
  801d78:	52                   	push   %edx
  801d79:	50                   	push   %eax
  801d7a:	6a 09                	push   $0x9
  801d7c:	e8 20 ff ff ff       	call   801ca1 <syscall>
  801d81:	83 c4 18             	add    $0x18,%esp
}
  801d84:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d87:	5b                   	pop    %ebx
  801d88:	5e                   	pop    %esi
  801d89:	5d                   	pop    %ebp
  801d8a:	c3                   	ret    

00801d8b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801d8b:	55                   	push   %ebp
  801d8c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801d8e:	6a 00                	push   $0x0
  801d90:	6a 00                	push   $0x0
  801d92:	6a 00                	push   $0x0
  801d94:	6a 00                	push   $0x0
  801d96:	ff 75 08             	pushl  0x8(%ebp)
  801d99:	6a 0a                	push   $0xa
  801d9b:	e8 01 ff ff ff       	call   801ca1 <syscall>
  801da0:	83 c4 18             	add    $0x18,%esp
}
  801da3:	c9                   	leave  
  801da4:	c3                   	ret    

00801da5 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801da5:	55                   	push   %ebp
  801da6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801da8:	6a 00                	push   $0x0
  801daa:	6a 00                	push   $0x0
  801dac:	6a 00                	push   $0x0
  801dae:	ff 75 0c             	pushl  0xc(%ebp)
  801db1:	ff 75 08             	pushl  0x8(%ebp)
  801db4:	6a 0b                	push   $0xb
  801db6:	e8 e6 fe ff ff       	call   801ca1 <syscall>
  801dbb:	83 c4 18             	add    $0x18,%esp
}
  801dbe:	c9                   	leave  
  801dbf:	c3                   	ret    

00801dc0 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801dc0:	55                   	push   %ebp
  801dc1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801dc3:	6a 00                	push   $0x0
  801dc5:	6a 00                	push   $0x0
  801dc7:	6a 00                	push   $0x0
  801dc9:	6a 00                	push   $0x0
  801dcb:	6a 00                	push   $0x0
  801dcd:	6a 0c                	push   $0xc
  801dcf:	e8 cd fe ff ff       	call   801ca1 <syscall>
  801dd4:	83 c4 18             	add    $0x18,%esp
}
  801dd7:	c9                   	leave  
  801dd8:	c3                   	ret    

00801dd9 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801dd9:	55                   	push   %ebp
  801dda:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ddc:	6a 00                	push   $0x0
  801dde:	6a 00                	push   $0x0
  801de0:	6a 00                	push   $0x0
  801de2:	6a 00                	push   $0x0
  801de4:	6a 00                	push   $0x0
  801de6:	6a 0d                	push   $0xd
  801de8:	e8 b4 fe ff ff       	call   801ca1 <syscall>
  801ded:	83 c4 18             	add    $0x18,%esp
}
  801df0:	c9                   	leave  
  801df1:	c3                   	ret    

00801df2 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801df2:	55                   	push   %ebp
  801df3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801df5:	6a 00                	push   $0x0
  801df7:	6a 00                	push   $0x0
  801df9:	6a 00                	push   $0x0
  801dfb:	6a 00                	push   $0x0
  801dfd:	6a 00                	push   $0x0
  801dff:	6a 0e                	push   $0xe
  801e01:	e8 9b fe ff ff       	call   801ca1 <syscall>
  801e06:	83 c4 18             	add    $0x18,%esp
}
  801e09:	c9                   	leave  
  801e0a:	c3                   	ret    

00801e0b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801e0b:	55                   	push   %ebp
  801e0c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801e0e:	6a 00                	push   $0x0
  801e10:	6a 00                	push   $0x0
  801e12:	6a 00                	push   $0x0
  801e14:	6a 00                	push   $0x0
  801e16:	6a 00                	push   $0x0
  801e18:	6a 0f                	push   $0xf
  801e1a:	e8 82 fe ff ff       	call   801ca1 <syscall>
  801e1f:	83 c4 18             	add    $0x18,%esp
}
  801e22:	c9                   	leave  
  801e23:	c3                   	ret    

00801e24 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801e24:	55                   	push   %ebp
  801e25:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801e27:	6a 00                	push   $0x0
  801e29:	6a 00                	push   $0x0
  801e2b:	6a 00                	push   $0x0
  801e2d:	6a 00                	push   $0x0
  801e2f:	ff 75 08             	pushl  0x8(%ebp)
  801e32:	6a 10                	push   $0x10
  801e34:	e8 68 fe ff ff       	call   801ca1 <syscall>
  801e39:	83 c4 18             	add    $0x18,%esp
}
  801e3c:	c9                   	leave  
  801e3d:	c3                   	ret    

00801e3e <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e3e:	55                   	push   %ebp
  801e3f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e41:	6a 00                	push   $0x0
  801e43:	6a 00                	push   $0x0
  801e45:	6a 00                	push   $0x0
  801e47:	6a 00                	push   $0x0
  801e49:	6a 00                	push   $0x0
  801e4b:	6a 11                	push   $0x11
  801e4d:	e8 4f fe ff ff       	call   801ca1 <syscall>
  801e52:	83 c4 18             	add    $0x18,%esp
}
  801e55:	90                   	nop
  801e56:	c9                   	leave  
  801e57:	c3                   	ret    

00801e58 <sys_cputc>:

void
sys_cputc(const char c)
{
  801e58:	55                   	push   %ebp
  801e59:	89 e5                	mov    %esp,%ebp
  801e5b:	83 ec 04             	sub    $0x4,%esp
  801e5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e61:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801e64:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e68:	6a 00                	push   $0x0
  801e6a:	6a 00                	push   $0x0
  801e6c:	6a 00                	push   $0x0
  801e6e:	6a 00                	push   $0x0
  801e70:	50                   	push   %eax
  801e71:	6a 01                	push   $0x1
  801e73:	e8 29 fe ff ff       	call   801ca1 <syscall>
  801e78:	83 c4 18             	add    $0x18,%esp
}
  801e7b:	90                   	nop
  801e7c:	c9                   	leave  
  801e7d:	c3                   	ret    

00801e7e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801e7e:	55                   	push   %ebp
  801e7f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801e81:	6a 00                	push   $0x0
  801e83:	6a 00                	push   $0x0
  801e85:	6a 00                	push   $0x0
  801e87:	6a 00                	push   $0x0
  801e89:	6a 00                	push   $0x0
  801e8b:	6a 14                	push   $0x14
  801e8d:	e8 0f fe ff ff       	call   801ca1 <syscall>
  801e92:	83 c4 18             	add    $0x18,%esp
}
  801e95:	90                   	nop
  801e96:	c9                   	leave  
  801e97:	c3                   	ret    

00801e98 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801e98:	55                   	push   %ebp
  801e99:	89 e5                	mov    %esp,%ebp
  801e9b:	83 ec 04             	sub    $0x4,%esp
  801e9e:	8b 45 10             	mov    0x10(%ebp),%eax
  801ea1:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801ea4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ea7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801eab:	8b 45 08             	mov    0x8(%ebp),%eax
  801eae:	6a 00                	push   $0x0
  801eb0:	51                   	push   %ecx
  801eb1:	52                   	push   %edx
  801eb2:	ff 75 0c             	pushl  0xc(%ebp)
  801eb5:	50                   	push   %eax
  801eb6:	6a 15                	push   $0x15
  801eb8:	e8 e4 fd ff ff       	call   801ca1 <syscall>
  801ebd:	83 c4 18             	add    $0x18,%esp
}
  801ec0:	c9                   	leave  
  801ec1:	c3                   	ret    

00801ec2 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801ec2:	55                   	push   %ebp
  801ec3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801ec5:	8b 55 10             	mov    0x10(%ebp),%edx
  801ec8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ecb:	6a 00                	push   $0x0
  801ecd:	6a 00                	push   $0x0
  801ecf:	52                   	push   %edx
  801ed0:	50                   	push   %eax
  801ed1:	ff 75 08             	pushl  0x8(%ebp)
  801ed4:	6a 16                	push   $0x16
  801ed6:	e8 c6 fd ff ff       	call   801ca1 <syscall>
  801edb:	83 c4 18             	add    $0x18,%esp
}
  801ede:	c9                   	leave  
  801edf:	c3                   	ret    

00801ee0 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801ee0:	55                   	push   %ebp
  801ee1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ee3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 00                	push   $0x0
  801eed:	6a 00                	push   $0x0
  801eef:	52                   	push   %edx
  801ef0:	50                   	push   %eax
  801ef1:	6a 17                	push   $0x17
  801ef3:	e8 a9 fd ff ff       	call   801ca1 <syscall>
  801ef8:	83 c4 18             	add    $0x18,%esp
}
  801efb:	c9                   	leave  
  801efc:	c3                   	ret    

00801efd <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801efd:	55                   	push   %ebp
  801efe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f00:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f03:	8b 45 08             	mov    0x8(%ebp),%eax
  801f06:	6a 00                	push   $0x0
  801f08:	6a 00                	push   $0x0
  801f0a:	6a 00                	push   $0x0
  801f0c:	52                   	push   %edx
  801f0d:	50                   	push   %eax
  801f0e:	6a 18                	push   $0x18
  801f10:	e8 8c fd ff ff       	call   801ca1 <syscall>
  801f15:	83 c4 18             	add    $0x18,%esp
}
  801f18:	c9                   	leave  
  801f19:	c3                   	ret    

00801f1a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f1a:	55                   	push   %ebp
  801f1b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f20:	6a 00                	push   $0x0
  801f22:	ff 75 14             	pushl  0x14(%ebp)
  801f25:	ff 75 10             	pushl  0x10(%ebp)
  801f28:	ff 75 0c             	pushl  0xc(%ebp)
  801f2b:	50                   	push   %eax
  801f2c:	6a 19                	push   $0x19
  801f2e:	e8 6e fd ff ff       	call   801ca1 <syscall>
  801f33:	83 c4 18             	add    $0x18,%esp
}
  801f36:	c9                   	leave  
  801f37:	c3                   	ret    

00801f38 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f38:	55                   	push   %ebp
  801f39:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 00                	push   $0x0
  801f42:	6a 00                	push   $0x0
  801f44:	6a 00                	push   $0x0
  801f46:	50                   	push   %eax
  801f47:	6a 1a                	push   $0x1a
  801f49:	e8 53 fd ff ff       	call   801ca1 <syscall>
  801f4e:	83 c4 18             	add    $0x18,%esp
}
  801f51:	90                   	nop
  801f52:	c9                   	leave  
  801f53:	c3                   	ret    

00801f54 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f54:	55                   	push   %ebp
  801f55:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f57:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5a:	6a 00                	push   $0x0
  801f5c:	6a 00                	push   $0x0
  801f5e:	6a 00                	push   $0x0
  801f60:	6a 00                	push   $0x0
  801f62:	50                   	push   %eax
  801f63:	6a 1b                	push   $0x1b
  801f65:	e8 37 fd ff ff       	call   801ca1 <syscall>
  801f6a:	83 c4 18             	add    $0x18,%esp
}
  801f6d:	c9                   	leave  
  801f6e:	c3                   	ret    

00801f6f <sys_getenvid>:

int32 sys_getenvid(void)
{
  801f6f:	55                   	push   %ebp
  801f70:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801f72:	6a 00                	push   $0x0
  801f74:	6a 00                	push   $0x0
  801f76:	6a 00                	push   $0x0
  801f78:	6a 00                	push   $0x0
  801f7a:	6a 00                	push   $0x0
  801f7c:	6a 05                	push   $0x5
  801f7e:	e8 1e fd ff ff       	call   801ca1 <syscall>
  801f83:	83 c4 18             	add    $0x18,%esp
}
  801f86:	c9                   	leave  
  801f87:	c3                   	ret    

00801f88 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801f88:	55                   	push   %ebp
  801f89:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801f8b:	6a 00                	push   $0x0
  801f8d:	6a 00                	push   $0x0
  801f8f:	6a 00                	push   $0x0
  801f91:	6a 00                	push   $0x0
  801f93:	6a 00                	push   $0x0
  801f95:	6a 06                	push   $0x6
  801f97:	e8 05 fd ff ff       	call   801ca1 <syscall>
  801f9c:	83 c4 18             	add    $0x18,%esp
}
  801f9f:	c9                   	leave  
  801fa0:	c3                   	ret    

00801fa1 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801fa1:	55                   	push   %ebp
  801fa2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801fa4:	6a 00                	push   $0x0
  801fa6:	6a 00                	push   $0x0
  801fa8:	6a 00                	push   $0x0
  801faa:	6a 00                	push   $0x0
  801fac:	6a 00                	push   $0x0
  801fae:	6a 07                	push   $0x7
  801fb0:	e8 ec fc ff ff       	call   801ca1 <syscall>
  801fb5:	83 c4 18             	add    $0x18,%esp
}
  801fb8:	c9                   	leave  
  801fb9:	c3                   	ret    

00801fba <sys_exit_env>:


void sys_exit_env(void)
{
  801fba:	55                   	push   %ebp
  801fbb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801fbd:	6a 00                	push   $0x0
  801fbf:	6a 00                	push   $0x0
  801fc1:	6a 00                	push   $0x0
  801fc3:	6a 00                	push   $0x0
  801fc5:	6a 00                	push   $0x0
  801fc7:	6a 1c                	push   $0x1c
  801fc9:	e8 d3 fc ff ff       	call   801ca1 <syscall>
  801fce:	83 c4 18             	add    $0x18,%esp
}
  801fd1:	90                   	nop
  801fd2:	c9                   	leave  
  801fd3:	c3                   	ret    

00801fd4 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801fd4:	55                   	push   %ebp
  801fd5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801fd7:	6a 00                	push   $0x0
  801fd9:	6a 00                	push   $0x0
  801fdb:	ff 75 10             	pushl  0x10(%ebp)
  801fde:	ff 75 0c             	pushl  0xc(%ebp)
  801fe1:	ff 75 08             	pushl  0x8(%ebp)
  801fe4:	6a 13                	push   $0x13
  801fe6:	e8 b6 fc ff ff       	call   801ca1 <syscall>
  801feb:	83 c4 18             	add    $0x18,%esp
	return ;
  801fee:	90                   	nop
}
  801fef:	c9                   	leave  
  801ff0:	c3                   	ret    

00801ff1 <sys_rcr2>:
uint32 sys_rcr2()
{
  801ff1:	55                   	push   %ebp
  801ff2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801ff4:	6a 00                	push   $0x0
  801ff6:	6a 00                	push   $0x0
  801ff8:	6a 00                	push   $0x0
  801ffa:	6a 00                	push   $0x0
  801ffc:	6a 00                	push   $0x0
  801ffe:	6a 1e                	push   $0x1e
  802000:	e8 9c fc ff ff       	call   801ca1 <syscall>
  802005:	83 c4 18             	add    $0x18,%esp
}
  802008:	c9                   	leave  
  802009:	c3                   	ret    

0080200a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80200a:	55                   	push   %ebp
  80200b:	89 e5                	mov    %esp,%ebp
  80200d:	83 ec 04             	sub    $0x4,%esp
  802010:	8b 45 08             	mov    0x8(%ebp),%eax
  802013:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802016:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80201a:	6a 00                	push   $0x0
  80201c:	6a 00                	push   $0x0
  80201e:	6a 00                	push   $0x0
  802020:	6a 00                	push   $0x0
  802022:	50                   	push   %eax
  802023:	6a 1f                	push   $0x1f
  802025:	e8 77 fc ff ff       	call   801ca1 <syscall>
  80202a:	83 c4 18             	add    $0x18,%esp
	return ;
  80202d:	90                   	nop
}
  80202e:	c9                   	leave  
  80202f:	c3                   	ret    

00802030 <rsttst>:
void rsttst()
{
  802030:	55                   	push   %ebp
  802031:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802033:	6a 00                	push   $0x0
  802035:	6a 00                	push   $0x0
  802037:	6a 00                	push   $0x0
  802039:	6a 00                	push   $0x0
  80203b:	6a 00                	push   $0x0
  80203d:	6a 21                	push   $0x21
  80203f:	e8 5d fc ff ff       	call   801ca1 <syscall>
  802044:	83 c4 18             	add    $0x18,%esp
	return ;
  802047:	90                   	nop
}
  802048:	c9                   	leave  
  802049:	c3                   	ret    

0080204a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80204a:	55                   	push   %ebp
  80204b:	89 e5                	mov    %esp,%ebp
  80204d:	83 ec 04             	sub    $0x4,%esp
  802050:	8b 45 14             	mov    0x14(%ebp),%eax
  802053:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802056:	8b 55 18             	mov    0x18(%ebp),%edx
  802059:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80205d:	52                   	push   %edx
  80205e:	50                   	push   %eax
  80205f:	ff 75 10             	pushl  0x10(%ebp)
  802062:	ff 75 0c             	pushl  0xc(%ebp)
  802065:	ff 75 08             	pushl  0x8(%ebp)
  802068:	6a 20                	push   $0x20
  80206a:	e8 32 fc ff ff       	call   801ca1 <syscall>
  80206f:	83 c4 18             	add    $0x18,%esp
	return ;
  802072:	90                   	nop
}
  802073:	c9                   	leave  
  802074:	c3                   	ret    

00802075 <chktst>:
void chktst(uint32 n)
{
  802075:	55                   	push   %ebp
  802076:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802078:	6a 00                	push   $0x0
  80207a:	6a 00                	push   $0x0
  80207c:	6a 00                	push   $0x0
  80207e:	6a 00                	push   $0x0
  802080:	ff 75 08             	pushl  0x8(%ebp)
  802083:	6a 22                	push   $0x22
  802085:	e8 17 fc ff ff       	call   801ca1 <syscall>
  80208a:	83 c4 18             	add    $0x18,%esp
	return ;
  80208d:	90                   	nop
}
  80208e:	c9                   	leave  
  80208f:	c3                   	ret    

00802090 <inctst>:

void inctst()
{
  802090:	55                   	push   %ebp
  802091:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802093:	6a 00                	push   $0x0
  802095:	6a 00                	push   $0x0
  802097:	6a 00                	push   $0x0
  802099:	6a 00                	push   $0x0
  80209b:	6a 00                	push   $0x0
  80209d:	6a 23                	push   $0x23
  80209f:	e8 fd fb ff ff       	call   801ca1 <syscall>
  8020a4:	83 c4 18             	add    $0x18,%esp
	return ;
  8020a7:	90                   	nop
}
  8020a8:	c9                   	leave  
  8020a9:	c3                   	ret    

008020aa <gettst>:
uint32 gettst()
{
  8020aa:	55                   	push   %ebp
  8020ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8020ad:	6a 00                	push   $0x0
  8020af:	6a 00                	push   $0x0
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 24                	push   $0x24
  8020b9:	e8 e3 fb ff ff       	call   801ca1 <syscall>
  8020be:	83 c4 18             	add    $0x18,%esp
}
  8020c1:	c9                   	leave  
  8020c2:	c3                   	ret    

008020c3 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8020c3:	55                   	push   %ebp
  8020c4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8020c6:	6a 00                	push   $0x0
  8020c8:	6a 00                	push   $0x0
  8020ca:	6a 00                	push   $0x0
  8020cc:	6a 00                	push   $0x0
  8020ce:	6a 00                	push   $0x0
  8020d0:	6a 25                	push   $0x25
  8020d2:	e8 ca fb ff ff       	call   801ca1 <syscall>
  8020d7:	83 c4 18             	add    $0x18,%esp
  8020da:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  8020df:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  8020e4:	c9                   	leave  
  8020e5:	c3                   	ret    

008020e6 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8020e6:	55                   	push   %ebp
  8020e7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8020e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ec:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8020f1:	6a 00                	push   $0x0
  8020f3:	6a 00                	push   $0x0
  8020f5:	6a 00                	push   $0x0
  8020f7:	6a 00                	push   $0x0
  8020f9:	ff 75 08             	pushl  0x8(%ebp)
  8020fc:	6a 26                	push   $0x26
  8020fe:	e8 9e fb ff ff       	call   801ca1 <syscall>
  802103:	83 c4 18             	add    $0x18,%esp
	return ;
  802106:	90                   	nop
}
  802107:	c9                   	leave  
  802108:	c3                   	ret    

00802109 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802109:	55                   	push   %ebp
  80210a:	89 e5                	mov    %esp,%ebp
  80210c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80210d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802110:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802113:	8b 55 0c             	mov    0xc(%ebp),%edx
  802116:	8b 45 08             	mov    0x8(%ebp),%eax
  802119:	6a 00                	push   $0x0
  80211b:	53                   	push   %ebx
  80211c:	51                   	push   %ecx
  80211d:	52                   	push   %edx
  80211e:	50                   	push   %eax
  80211f:	6a 27                	push   $0x27
  802121:	e8 7b fb ff ff       	call   801ca1 <syscall>
  802126:	83 c4 18             	add    $0x18,%esp
}
  802129:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80212c:	c9                   	leave  
  80212d:	c3                   	ret    

0080212e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80212e:	55                   	push   %ebp
  80212f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802131:	8b 55 0c             	mov    0xc(%ebp),%edx
  802134:	8b 45 08             	mov    0x8(%ebp),%eax
  802137:	6a 00                	push   $0x0
  802139:	6a 00                	push   $0x0
  80213b:	6a 00                	push   $0x0
  80213d:	52                   	push   %edx
  80213e:	50                   	push   %eax
  80213f:	6a 28                	push   $0x28
  802141:	e8 5b fb ff ff       	call   801ca1 <syscall>
  802146:	83 c4 18             	add    $0x18,%esp
}
  802149:	c9                   	leave  
  80214a:	c3                   	ret    

0080214b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80214b:	55                   	push   %ebp
  80214c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80214e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802151:	8b 55 0c             	mov    0xc(%ebp),%edx
  802154:	8b 45 08             	mov    0x8(%ebp),%eax
  802157:	6a 00                	push   $0x0
  802159:	51                   	push   %ecx
  80215a:	ff 75 10             	pushl  0x10(%ebp)
  80215d:	52                   	push   %edx
  80215e:	50                   	push   %eax
  80215f:	6a 29                	push   $0x29
  802161:	e8 3b fb ff ff       	call   801ca1 <syscall>
  802166:	83 c4 18             	add    $0x18,%esp
}
  802169:	c9                   	leave  
  80216a:	c3                   	ret    

0080216b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80216b:	55                   	push   %ebp
  80216c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80216e:	6a 00                	push   $0x0
  802170:	6a 00                	push   $0x0
  802172:	ff 75 10             	pushl  0x10(%ebp)
  802175:	ff 75 0c             	pushl  0xc(%ebp)
  802178:	ff 75 08             	pushl  0x8(%ebp)
  80217b:	6a 12                	push   $0x12
  80217d:	e8 1f fb ff ff       	call   801ca1 <syscall>
  802182:	83 c4 18             	add    $0x18,%esp
	return ;
  802185:	90                   	nop
}
  802186:	c9                   	leave  
  802187:	c3                   	ret    

00802188 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802188:	55                   	push   %ebp
  802189:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80218b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80218e:	8b 45 08             	mov    0x8(%ebp),%eax
  802191:	6a 00                	push   $0x0
  802193:	6a 00                	push   $0x0
  802195:	6a 00                	push   $0x0
  802197:	52                   	push   %edx
  802198:	50                   	push   %eax
  802199:	6a 2a                	push   $0x2a
  80219b:	e8 01 fb ff ff       	call   801ca1 <syscall>
  8021a0:	83 c4 18             	add    $0x18,%esp
	return;
  8021a3:	90                   	nop
}
  8021a4:	c9                   	leave  
  8021a5:	c3                   	ret    

008021a6 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8021a6:	55                   	push   %ebp
  8021a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8021a9:	6a 00                	push   $0x0
  8021ab:	6a 00                	push   $0x0
  8021ad:	6a 00                	push   $0x0
  8021af:	6a 00                	push   $0x0
  8021b1:	6a 00                	push   $0x0
  8021b3:	6a 2b                	push   $0x2b
  8021b5:	e8 e7 fa ff ff       	call   801ca1 <syscall>
  8021ba:	83 c4 18             	add    $0x18,%esp
}
  8021bd:	c9                   	leave  
  8021be:	c3                   	ret    

008021bf <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8021bf:	55                   	push   %ebp
  8021c0:	89 e5                	mov    %esp,%ebp
  8021c2:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8021c5:	83 ec 04             	sub    $0x4,%esp
  8021c8:	68 18 36 80 00       	push   $0x803618
  8021cd:	68 0a 01 00 00       	push   $0x10a
  8021d2:	68 28 36 80 00       	push   $0x803628
  8021d7:	e8 d1 09 00 00       	call   802bad <_panic>

008021dc <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8021dc:	55                   	push   %ebp
  8021dd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8021df:	6a 00                	push   $0x0
  8021e1:	6a 00                	push   $0x0
  8021e3:	6a 00                	push   $0x0
  8021e5:	ff 75 0c             	pushl  0xc(%ebp)
  8021e8:	ff 75 08             	pushl  0x8(%ebp)
  8021eb:	6a 33                	push   $0x33
  8021ed:	e8 af fa ff ff       	call   801ca1 <syscall>
  8021f2:	83 c4 18             	add    $0x18,%esp
	return;
  8021f5:	90                   	nop
}
  8021f6:	c9                   	leave  
  8021f7:	c3                   	ret    

008021f8 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8021f8:	55                   	push   %ebp
  8021f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8021fb:	6a 00                	push   $0x0
  8021fd:	6a 00                	push   $0x0
  8021ff:	6a 00                	push   $0x0
  802201:	ff 75 0c             	pushl  0xc(%ebp)
  802204:	ff 75 08             	pushl  0x8(%ebp)
  802207:	6a 34                	push   $0x34
  802209:	e8 93 fa ff ff       	call   801ca1 <syscall>
  80220e:	83 c4 18             	add    $0x18,%esp
	return ;
  802211:	90                   	nop
}
  802212:	c9                   	leave  
  802213:	c3                   	ret    

00802214 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802214:	55                   	push   %ebp
  802215:	89 e5                	mov    %esp,%ebp
  802217:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80221a:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802221:	eb 36                	jmp    802259 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802223:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802226:	c1 e0 04             	shl    $0x4,%eax
  802229:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80222e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802234:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802237:	c1 e0 04             	shl    $0x4,%eax
  80223a:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  80223f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802245:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802248:	c1 e0 04             	shl    $0x4,%eax
  80224b:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802250:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802256:	ff 45 fc             	incl   -0x4(%ebp)
  802259:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80225d:	7e c4                	jle    802223 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80225f:	90                   	nop
  802260:	c9                   	leave  
  802261:	c3                   	ret    

00802262 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802262:	55                   	push   %ebp
  802263:	89 e5                	mov    %esp,%ebp
  802265:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802268:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80226f:	eb 24                	jmp    802295 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802271:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802274:	c1 e0 04             	shl    $0x4,%eax
  802277:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80227c:	8b 00                	mov    (%eax),%eax
  80227e:	83 ec 04             	sub    $0x4,%esp
  802281:	50                   	push   %eax
  802282:	ff 75 f4             	pushl  -0xc(%ebp)
  802285:	68 38 36 80 00       	push   $0x803638
  80228a:	e8 54 e3 ff ff       	call   8005e3 <cprintf>
  80228f:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802292:	ff 45 f4             	incl   -0xc(%ebp)
  802295:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802299:	7e d6                	jle    802271 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80229b:	90                   	nop
  80229c:	c9                   	leave  
  80229d:	c3                   	ret    

0080229e <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80229e:	55                   	push   %ebp
  80229f:	89 e5                	mov    %esp,%ebp
  8022a1:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8022a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a7:	83 e8 0a             	sub    $0xa,%eax
  8022aa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8022ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022b0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8022b3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8022b6:	8a 00                	mov    (%eax),%al
  8022b8:	0f b6 c0             	movzbl %al,%eax
  8022bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8022be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c1:	ba 01 00 00 00       	mov    $0x1,%edx
  8022c6:	88 c1                	mov    %al,%cl
  8022c8:	d3 e2                	shl    %cl,%edx
  8022ca:	89 d0                	mov    %edx,%eax

}
  8022cc:	c9                   	leave  
  8022cd:	c3                   	ret    

008022ce <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8022ce:	55                   	push   %ebp
  8022cf:	89 e5                	mov    %esp,%ebp
  8022d1:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8022d4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022d8:	75 0a                	jne    8022e4 <alloc_block+0x16>
  8022da:	b8 00 00 00 00       	mov    $0x0,%eax
  8022df:	e9 9e 04 00 00       	jmp    802782 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8022e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e7:	83 c0 0a             	add    $0xa,%eax
  8022ea:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8022ed:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8022f4:	eb 1e                	jmp    802314 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8022f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022f9:	ba 01 00 00 00       	mov    $0x1,%edx
  8022fe:	88 c1                	mov    %al,%cl
  802300:	d3 e2                	shl    %cl,%edx
  802302:	89 d0                	mov    %edx,%eax
  802304:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802307:	72 08                	jb     802311 <alloc_block+0x43>
			level=i;
  802309:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80230c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80230f:	eb 09                	jmp    80231a <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802311:	ff 45 f0             	incl   -0x10(%ebp)
  802314:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802318:	7e dc                	jle    8022f6 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80231a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802321:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802324:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802327:	eb 23                	jmp    80234c <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802329:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80232c:	c1 e0 04             	shl    $0x4,%eax
  80232f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802334:	8b 00                	mov    (%eax),%eax
  802336:	85 c0                	test   %eax,%eax
  802338:	74 0f                	je     802349 <alloc_block+0x7b>
			found = 1;
  80233a:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802341:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802344:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802347:	eb 09                	jmp    802352 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802349:	ff 45 e4             	incl   -0x1c(%ebp)
  80234c:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802350:	7e d7                	jle    802329 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802352:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802356:	0f 85 4e 03 00 00    	jne    8026aa <alloc_block+0x3dc>

		void *address = create_buddy_space();
  80235c:	e8 f7 f2 ff ff       	call   801658 <create_buddy_space>
  802361:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802364:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802368:	75 0a                	jne    802374 <alloc_block+0xa6>
  80236a:	b8 00 00 00 00       	mov    $0x0,%eax
  80236f:	e9 0e 04 00 00       	jmp    802782 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802374:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802377:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80237a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80237d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802380:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802383:	05 00 08 00 00       	add    $0x800,%eax
  802388:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80238b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80238e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802391:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802394:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802398:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80239b:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80239e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023a1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8023a5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023a8:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8023ab:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8023af:	75 14                	jne    8023c5 <alloc_block+0xf7>
  8023b1:	83 ec 04             	sub    $0x4,%esp
  8023b4:	68 48 36 80 00       	push   $0x803648
  8023b9:	6a 5a                	push   $0x5a
  8023bb:	68 6b 36 80 00       	push   $0x80366b
  8023c0:	e8 e8 07 00 00       	call   802bad <_panic>
  8023c5:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8023cb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023ce:	89 50 02             	mov    %edx,0x2(%eax)
  8023d1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023d4:	8b 40 02             	mov    0x2(%eax),%eax
  8023d7:	85 c0                	test   %eax,%eax
  8023d9:	74 0d                	je     8023e8 <alloc_block+0x11a>
  8023db:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8023e0:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8023e3:	89 50 06             	mov    %edx,0x6(%eax)
  8023e6:	eb 08                	jmp    8023f0 <alloc_block+0x122>
  8023e8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023eb:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8023f0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023f3:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8023f8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023fb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802402:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802407:	40                   	inc    %eax
  802408:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80240d:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802411:	75 14                	jne    802427 <alloc_block+0x159>
  802413:	83 ec 04             	sub    $0x4,%esp
  802416:	68 48 36 80 00       	push   $0x803648
  80241b:	6a 5b                	push   $0x5b
  80241d:	68 6b 36 80 00       	push   $0x80366b
  802422:	e8 86 07 00 00       	call   802bad <_panic>
  802427:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  80242d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802430:	89 50 02             	mov    %edx,0x2(%eax)
  802433:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802436:	8b 40 02             	mov    0x2(%eax),%eax
  802439:	85 c0                	test   %eax,%eax
  80243b:	74 0d                	je     80244a <alloc_block+0x17c>
  80243d:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802442:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802445:	89 50 06             	mov    %edx,0x6(%eax)
  802448:	eb 08                	jmp    802452 <alloc_block+0x184>
  80244a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80244d:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802452:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802455:	a3 90 41 a0 00       	mov    %eax,0xa04190
  80245a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80245d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802464:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802469:	40                   	inc    %eax
  80246a:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  80246f:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802476:	e9 2f 02 00 00       	jmp    8026aa <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80247b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80247e:	c1 e0 04             	shl    $0x4,%eax
  802481:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802486:	8b 00                	mov    (%eax),%eax
  802488:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80248b:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80248f:	75 14                	jne    8024a5 <alloc_block+0x1d7>
  802491:	83 ec 04             	sub    $0x4,%esp
  802494:	68 83 36 80 00       	push   $0x803683
  802499:	6a 62                	push   $0x62
  80249b:	68 6b 36 80 00       	push   $0x80366b
  8024a0:	e8 08 07 00 00       	call   802bad <_panic>
  8024a5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024a8:	8b 40 02             	mov    0x2(%eax),%eax
  8024ab:	85 c0                	test   %eax,%eax
  8024ad:	74 11                	je     8024c0 <alloc_block+0x1f2>
  8024af:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024b2:	8b 40 02             	mov    0x2(%eax),%eax
  8024b5:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8024b8:	8b 52 06             	mov    0x6(%edx),%edx
  8024bb:	89 50 06             	mov    %edx,0x6(%eax)
  8024be:	eb 14                	jmp    8024d4 <alloc_block+0x206>
  8024c0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024c3:	8b 40 06             	mov    0x6(%eax),%eax
  8024c6:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8024c9:	c1 e2 04             	shl    $0x4,%edx
  8024cc:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8024d2:	89 02                	mov    %eax,(%edx)
  8024d4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024d7:	8b 40 06             	mov    0x6(%eax),%eax
  8024da:	85 c0                	test   %eax,%eax
  8024dc:	74 11                	je     8024ef <alloc_block+0x221>
  8024de:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024e1:	8b 40 06             	mov    0x6(%eax),%eax
  8024e4:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8024e7:	8b 52 02             	mov    0x2(%edx),%edx
  8024ea:	89 50 02             	mov    %edx,0x2(%eax)
  8024ed:	eb 14                	jmp    802503 <alloc_block+0x235>
  8024ef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024f2:	8b 40 02             	mov    0x2(%eax),%eax
  8024f5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8024f8:	c1 e2 04             	shl    $0x4,%edx
  8024fb:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802501:	89 02                	mov    %eax,(%edx)
  802503:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802506:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80250d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802510:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802517:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80251a:	c1 e0 04             	shl    $0x4,%eax
  80251d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802522:	8b 00                	mov    (%eax),%eax
  802524:	8d 50 ff             	lea    -0x1(%eax),%edx
  802527:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80252a:	c1 e0 04             	shl    $0x4,%eax
  80252d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802532:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802534:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802537:	48                   	dec    %eax
  802538:	ba 01 00 00 00       	mov    $0x1,%edx
  80253d:	88 c1                	mov    %al,%cl
  80253f:	d3 e2                	shl    %cl,%edx
  802541:	89 d0                	mov    %edx,%eax
  802543:	89 c2                	mov    %eax,%edx
  802545:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802548:	31 d0                	xor    %edx,%eax
  80254a:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80254d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802550:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802553:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802556:	8d 50 ff             	lea    -0x1(%eax),%edx
  802559:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80255c:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80255e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802561:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802565:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802568:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  80256c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80256f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802572:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802575:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802577:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80257b:	75 14                	jne    802591 <alloc_block+0x2c3>
  80257d:	83 ec 04             	sub    $0x4,%esp
  802580:	68 48 36 80 00       	push   $0x803648
  802585:	6a 69                	push   $0x69
  802587:	68 6b 36 80 00       	push   $0x80366b
  80258c:	e8 1c 06 00 00       	call   802bad <_panic>
  802591:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802594:	48                   	dec    %eax
  802595:	c1 e0 04             	shl    $0x4,%eax
  802598:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80259d:	8b 10                	mov    (%eax),%edx
  80259f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025a2:	89 50 02             	mov    %edx,0x2(%eax)
  8025a5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025a8:	8b 40 02             	mov    0x2(%eax),%eax
  8025ab:	85 c0                	test   %eax,%eax
  8025ad:	74 16                	je     8025c5 <alloc_block+0x2f7>
  8025af:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b2:	48                   	dec    %eax
  8025b3:	c1 e0 04             	shl    $0x4,%eax
  8025b6:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8025bb:	8b 00                	mov    (%eax),%eax
  8025bd:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8025c0:	89 50 06             	mov    %edx,0x6(%eax)
  8025c3:	eb 12                	jmp    8025d7 <alloc_block+0x309>
  8025c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c8:	48                   	dec    %eax
  8025c9:	c1 e0 04             	shl    $0x4,%eax
  8025cc:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8025d2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025d5:	89 02                	mov    %eax,(%edx)
  8025d7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025da:	48                   	dec    %eax
  8025db:	c1 e0 04             	shl    $0x4,%eax
  8025de:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8025e4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025e7:	89 02                	mov    %eax,(%edx)
  8025e9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025ec:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f6:	48                   	dec    %eax
  8025f7:	89 c2                	mov    %eax,%edx
  8025f9:	c1 e2 04             	shl    $0x4,%edx
  8025fc:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802602:	8b 12                	mov    (%edx),%edx
  802604:	42                   	inc    %edx
  802605:	c1 e0 04             	shl    $0x4,%eax
  802608:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80260d:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  80260f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802613:	75 14                	jne    802629 <alloc_block+0x35b>
  802615:	83 ec 04             	sub    $0x4,%esp
  802618:	68 48 36 80 00       	push   $0x803648
  80261d:	6a 6a                	push   $0x6a
  80261f:	68 6b 36 80 00       	push   $0x80366b
  802624:	e8 84 05 00 00       	call   802bad <_panic>
  802629:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80262c:	48                   	dec    %eax
  80262d:	c1 e0 04             	shl    $0x4,%eax
  802630:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802635:	8b 10                	mov    (%eax),%edx
  802637:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80263a:	89 50 02             	mov    %edx,0x2(%eax)
  80263d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802640:	8b 40 02             	mov    0x2(%eax),%eax
  802643:	85 c0                	test   %eax,%eax
  802645:	74 16                	je     80265d <alloc_block+0x38f>
  802647:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80264a:	48                   	dec    %eax
  80264b:	c1 e0 04             	shl    $0x4,%eax
  80264e:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802653:	8b 00                	mov    (%eax),%eax
  802655:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802658:	89 50 06             	mov    %edx,0x6(%eax)
  80265b:	eb 12                	jmp    80266f <alloc_block+0x3a1>
  80265d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802660:	48                   	dec    %eax
  802661:	c1 e0 04             	shl    $0x4,%eax
  802664:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  80266a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80266d:	89 02                	mov    %eax,(%edx)
  80266f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802672:	48                   	dec    %eax
  802673:	c1 e0 04             	shl    $0x4,%eax
  802676:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  80267c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80267f:	89 02                	mov    %eax,(%edx)
  802681:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802684:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80268b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268e:	48                   	dec    %eax
  80268f:	89 c2                	mov    %eax,%edx
  802691:	c1 e2 04             	shl    $0x4,%edx
  802694:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80269a:	8b 12                	mov    (%edx),%edx
  80269c:	42                   	inc    %edx
  80269d:	c1 e0 04             	shl    $0x4,%eax
  8026a0:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8026a5:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8026a7:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8026aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ad:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8026b0:	0f 87 c5 fd ff ff    	ja     80247b <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8026b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026b9:	c1 e0 04             	shl    $0x4,%eax
  8026bc:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8026c1:	8b 00                	mov    (%eax),%eax
  8026c3:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8026c6:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8026ca:	75 14                	jne    8026e0 <alloc_block+0x412>
  8026cc:	83 ec 04             	sub    $0x4,%esp
  8026cf:	68 83 36 80 00       	push   $0x803683
  8026d4:	6a 6e                	push   $0x6e
  8026d6:	68 6b 36 80 00       	push   $0x80366b
  8026db:	e8 cd 04 00 00       	call   802bad <_panic>
  8026e0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026e3:	8b 40 02             	mov    0x2(%eax),%eax
  8026e6:	85 c0                	test   %eax,%eax
  8026e8:	74 11                	je     8026fb <alloc_block+0x42d>
  8026ea:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026ed:	8b 40 02             	mov    0x2(%eax),%eax
  8026f0:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8026f3:	8b 52 06             	mov    0x6(%edx),%edx
  8026f6:	89 50 06             	mov    %edx,0x6(%eax)
  8026f9:	eb 14                	jmp    80270f <alloc_block+0x441>
  8026fb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026fe:	8b 40 06             	mov    0x6(%eax),%eax
  802701:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802704:	c1 e2 04             	shl    $0x4,%edx
  802707:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  80270d:	89 02                	mov    %eax,(%edx)
  80270f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802712:	8b 40 06             	mov    0x6(%eax),%eax
  802715:	85 c0                	test   %eax,%eax
  802717:	74 11                	je     80272a <alloc_block+0x45c>
  802719:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80271c:	8b 40 06             	mov    0x6(%eax),%eax
  80271f:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802722:	8b 52 02             	mov    0x2(%edx),%edx
  802725:	89 50 02             	mov    %edx,0x2(%eax)
  802728:	eb 14                	jmp    80273e <alloc_block+0x470>
  80272a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80272d:	8b 40 02             	mov    0x2(%eax),%eax
  802730:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802733:	c1 e2 04             	shl    $0x4,%edx
  802736:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  80273c:	89 02                	mov    %eax,(%edx)
  80273e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802741:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802748:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80274b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802752:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802755:	c1 e0 04             	shl    $0x4,%eax
  802758:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80275d:	8b 00                	mov    (%eax),%eax
  80275f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802762:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802765:	c1 e0 04             	shl    $0x4,%eax
  802768:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80276d:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80276f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802772:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802776:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802779:	83 c0 0a             	add    $0xa,%eax
  80277c:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80277f:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802782:	c9                   	leave  
  802783:	c3                   	ret    

00802784 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802784:	55                   	push   %ebp
  802785:	89 e5                	mov    %esp,%ebp
  802787:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80278a:	8b 45 08             	mov    0x8(%ebp),%eax
  80278d:	83 e8 0a             	sub    $0xa,%eax
  802790:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802793:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802796:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802799:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80279c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8027a0:	e9 1a 01 00 00       	jmp    8028bf <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8027a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a8:	83 c0 0a             	add    $0xa,%eax
  8027ab:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8027ae:	ff 75 ec             	pushl  -0x14(%ebp)
  8027b1:	e8 e8 fa ff ff       	call   80229e <get_block_size>
  8027b6:	83 c4 04             	add    $0x4,%esp
  8027b9:	33 45 f4             	xor    -0xc(%ebp),%eax
  8027bc:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8027bf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027c2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8027c5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027c8:	8a 40 01             	mov    0x1(%eax),%al
  8027cb:	3c 01                	cmp    $0x1,%al
  8027cd:	0f 85 f9 00 00 00    	jne    8028cc <free_block+0x148>
  8027d3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027d6:	8a 10                	mov    (%eax),%dl
  8027d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027db:	8a 00                	mov    (%eax),%al
  8027dd:	38 c2                	cmp    %al,%dl
  8027df:	0f 85 e7 00 00 00    	jne    8028cc <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8027e5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027e8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027eb:	73 06                	jae    8027f3 <free_block+0x6f>
  8027ed:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8027f3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8027f7:	75 17                	jne    802810 <free_block+0x8c>
  8027f9:	83 ec 04             	sub    $0x4,%esp
  8027fc:	68 83 36 80 00       	push   $0x803683
  802801:	68 83 00 00 00       	push   $0x83
  802806:	68 6b 36 80 00       	push   $0x80366b
  80280b:	e8 9d 03 00 00       	call   802bad <_panic>
  802810:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802813:	8b 40 02             	mov    0x2(%eax),%eax
  802816:	85 c0                	test   %eax,%eax
  802818:	74 11                	je     80282b <free_block+0xa7>
  80281a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80281d:	8b 40 02             	mov    0x2(%eax),%eax
  802820:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802823:	8b 52 06             	mov    0x6(%edx),%edx
  802826:	89 50 06             	mov    %edx,0x6(%eax)
  802829:	eb 19                	jmp    802844 <free_block+0xc0>
  80282b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80282e:	8a 00                	mov    (%eax),%al
  802830:	0f b6 d0             	movzbl %al,%edx
  802833:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802836:	8b 40 06             	mov    0x6(%eax),%eax
  802839:	c1 e2 04             	shl    $0x4,%edx
  80283c:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802842:	89 02                	mov    %eax,(%edx)
  802844:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802847:	8b 40 06             	mov    0x6(%eax),%eax
  80284a:	85 c0                	test   %eax,%eax
  80284c:	74 11                	je     80285f <free_block+0xdb>
  80284e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802851:	8b 40 06             	mov    0x6(%eax),%eax
  802854:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802857:	8b 52 02             	mov    0x2(%edx),%edx
  80285a:	89 50 02             	mov    %edx,0x2(%eax)
  80285d:	eb 19                	jmp    802878 <free_block+0xf4>
  80285f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802862:	8a 00                	mov    (%eax),%al
  802864:	0f b6 d0             	movzbl %al,%edx
  802867:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80286a:	8b 40 02             	mov    0x2(%eax),%eax
  80286d:	c1 e2 04             	shl    $0x4,%edx
  802870:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802876:	89 02                	mov    %eax,(%edx)
  802878:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80287b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802882:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802885:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80288c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80288f:	8a 00                	mov    (%eax),%al
  802891:	0f b6 c0             	movzbl %al,%eax
  802894:	89 c2                	mov    %eax,%edx
  802896:	c1 e2 04             	shl    $0x4,%edx
  802899:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80289f:	8b 12                	mov    (%edx),%edx
  8028a1:	4a                   	dec    %edx
  8028a2:	c1 e0 04             	shl    $0x4,%eax
  8028a5:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028aa:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8028ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028af:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8028b2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028b5:	8a 00                	mov    (%eax),%al
  8028b7:	8d 50 01             	lea    0x1(%eax),%edx
  8028ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028bd:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8028bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c2:	8a 00                	mov    (%eax),%al
  8028c4:	3c 0b                	cmp    $0xb,%al
  8028c6:	0f 86 d9 fe ff ff    	jbe    8027a5 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8028cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028cf:	8a 00                	mov    (%eax),%al
  8028d1:	3c 0b                	cmp    $0xb,%al
  8028d3:	76 1c                	jbe    8028f1 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028d8:	83 c0 0a             	add    $0xa,%eax
  8028db:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8028de:	83 ec 0c             	sub    $0xc,%esp
  8028e1:	ff 75 e0             	pushl  -0x20(%ebp)
  8028e4:	e8 b9 ed ff ff       	call   8016a2 <delete_buddy_space>
  8028e9:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8028ec:	e9 af 00 00 00       	jmp    8029a0 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8028f1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8028f5:	75 17                	jne    80290e <free_block+0x18a>
  8028f7:	83 ec 04             	sub    $0x4,%esp
  8028fa:	68 48 36 80 00       	push   $0x803648
  8028ff:	68 8d 00 00 00       	push   $0x8d
  802904:	68 6b 36 80 00       	push   $0x80366b
  802909:	e8 9f 02 00 00       	call   802bad <_panic>
  80290e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802911:	8a 00                	mov    (%eax),%al
  802913:	0f b6 c0             	movzbl %al,%eax
  802916:	c1 e0 04             	shl    $0x4,%eax
  802919:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80291e:	8b 10                	mov    (%eax),%edx
  802920:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802923:	89 50 02             	mov    %edx,0x2(%eax)
  802926:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802929:	8b 40 02             	mov    0x2(%eax),%eax
  80292c:	85 c0                	test   %eax,%eax
  80292e:	74 1a                	je     80294a <free_block+0x1c6>
  802930:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802933:	8a 00                	mov    (%eax),%al
  802935:	0f b6 c0             	movzbl %al,%eax
  802938:	c1 e0 04             	shl    $0x4,%eax
  80293b:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802940:	8b 00                	mov    (%eax),%eax
  802942:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802945:	89 50 06             	mov    %edx,0x6(%eax)
  802948:	eb 16                	jmp    802960 <free_block+0x1dc>
  80294a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80294d:	8a 00                	mov    (%eax),%al
  80294f:	0f b6 c0             	movzbl %al,%eax
  802952:	c1 e0 04             	shl    $0x4,%eax
  802955:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  80295b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80295e:	89 02                	mov    %eax,(%edx)
  802960:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802963:	8a 00                	mov    (%eax),%al
  802965:	0f b6 c0             	movzbl %al,%eax
  802968:	c1 e0 04             	shl    $0x4,%eax
  80296b:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802971:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802974:	89 02                	mov    %eax,(%edx)
  802976:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802979:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802980:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802983:	8a 00                	mov    (%eax),%al
  802985:	0f b6 c0             	movzbl %al,%eax
  802988:	89 c2                	mov    %eax,%edx
  80298a:	c1 e2 04             	shl    $0x4,%edx
  80298d:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802993:	8b 12                	mov    (%edx),%edx
  802995:	42                   	inc    %edx
  802996:	c1 e0 04             	shl    $0x4,%eax
  802999:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80299e:	89 10                	mov    %edx,(%eax)
}
  8029a0:	90                   	nop
  8029a1:	c9                   	leave  
  8029a2:	c3                   	ret    

008029a3 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8029a3:	55                   	push   %ebp
  8029a4:	89 e5                	mov    %esp,%ebp
  8029a6:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8029a9:	83 ec 04             	sub    $0x4,%esp
  8029ac:	68 a4 36 80 00       	push   $0x8036a4
  8029b1:	68 9c 00 00 00       	push   $0x9c
  8029b6:	68 6b 36 80 00       	push   $0x80366b
  8029bb:	e8 ed 01 00 00       	call   802bad <_panic>

008029c0 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  8029c0:	55                   	push   %ebp
  8029c1:	89 e5                	mov    %esp,%ebp
  8029c3:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  8029c6:	83 ec 04             	sub    $0x4,%esp
  8029c9:	68 c8 36 80 00       	push   $0x8036c8
  8029ce:	6a 07                	push   $0x7
  8029d0:	68 f7 36 80 00       	push   $0x8036f7
  8029d5:	e8 d3 01 00 00       	call   802bad <_panic>

008029da <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  8029da:	55                   	push   %ebp
  8029db:	89 e5                	mov    %esp,%ebp
  8029dd:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  8029e0:	83 ec 04             	sub    $0x4,%esp
  8029e3:	68 08 37 80 00       	push   $0x803708
  8029e8:	6a 0b                	push   $0xb
  8029ea:	68 f7 36 80 00       	push   $0x8036f7
  8029ef:	e8 b9 01 00 00       	call   802bad <_panic>

008029f4 <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  8029f4:	55                   	push   %ebp
  8029f5:	89 e5                	mov    %esp,%ebp
  8029f7:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  8029fa:	83 ec 04             	sub    $0x4,%esp
  8029fd:	68 34 37 80 00       	push   $0x803734
  802a02:	6a 10                	push   $0x10
  802a04:	68 f7 36 80 00       	push   $0x8036f7
  802a09:	e8 9f 01 00 00       	call   802bad <_panic>

00802a0e <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802a0e:	55                   	push   %ebp
  802a0f:	89 e5                	mov    %esp,%ebp
  802a11:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802a14:	83 ec 04             	sub    $0x4,%esp
  802a17:	68 64 37 80 00       	push   $0x803764
  802a1c:	6a 15                	push   $0x15
  802a1e:	68 f7 36 80 00       	push   $0x8036f7
  802a23:	e8 85 01 00 00       	call   802bad <_panic>

00802a28 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802a28:	55                   	push   %ebp
  802a29:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2e:	8b 40 10             	mov    0x10(%eax),%eax
}
  802a31:	5d                   	pop    %ebp
  802a32:	c3                   	ret    

00802a33 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  802a33:	55                   	push   %ebp
  802a34:	89 e5                	mov    %esp,%ebp
  802a36:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802a39:	8b 55 08             	mov    0x8(%ebp),%edx
  802a3c:	89 d0                	mov    %edx,%eax
  802a3e:	c1 e0 02             	shl    $0x2,%eax
  802a41:	01 d0                	add    %edx,%eax
  802a43:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802a4a:	01 d0                	add    %edx,%eax
  802a4c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802a53:	01 d0                	add    %edx,%eax
  802a55:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802a5c:	01 d0                	add    %edx,%eax
  802a5e:	c1 e0 04             	shl    $0x4,%eax
  802a61:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  802a64:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802a6b:	0f 31                	rdtsc  
  802a6d:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802a70:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802a73:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a76:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a79:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a7c:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802a7f:	eb 46                	jmp    802ac7 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802a81:	0f 31                	rdtsc  
  802a83:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802a86:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802a89:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a8c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802a8f:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802a92:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  802a95:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802a98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a9b:	29 c2                	sub    %eax,%edx
  802a9d:	89 d0                	mov    %edx,%eax
  802a9f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  802aa2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802aa5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aa8:	89 d1                	mov    %edx,%ecx
  802aaa:	29 c1                	sub    %eax,%ecx
  802aac:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802aaf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ab2:	39 c2                	cmp    %eax,%edx
  802ab4:	0f 97 c0             	seta   %al
  802ab7:	0f b6 c0             	movzbl %al,%eax
  802aba:	29 c1                	sub    %eax,%ecx
  802abc:	89 c8                	mov    %ecx,%eax
  802abe:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  802ac1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ac4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802ac7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802aca:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802acd:	72 b2                	jb     802a81 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  802acf:	90                   	nop
  802ad0:	c9                   	leave  
  802ad1:	c3                   	ret    

00802ad2 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  802ad2:	55                   	push   %ebp
  802ad3:	89 e5                	mov    %esp,%ebp
  802ad5:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  802ad8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  802adf:	eb 03                	jmp    802ae4 <busy_wait+0x12>
  802ae1:	ff 45 fc             	incl   -0x4(%ebp)
  802ae4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ae7:	3b 45 08             	cmp    0x8(%ebp),%eax
  802aea:	72 f5                	jb     802ae1 <busy_wait+0xf>
	return i;
  802aec:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802aef:	c9                   	leave  
  802af0:	c3                   	ret    

00802af1 <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802af1:	55                   	push   %ebp
  802af2:	89 e5                	mov    %esp,%ebp
  802af4:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802af7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802afb:	74 1c                	je     802b19 <init_uspinlock+0x28>
  802afd:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802b01:	74 16                	je     802b19 <init_uspinlock+0x28>
  802b03:	68 94 37 80 00       	push   $0x803794
  802b08:	68 b3 37 80 00       	push   $0x8037b3
  802b0d:	6a 15                	push   $0x15
  802b0f:	68 c8 37 80 00       	push   $0x8037c8
  802b14:	e8 94 00 00 00       	call   802bad <_panic>
	strcpy(lk->name, name);
  802b19:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1c:	83 c0 04             	add    $0x4,%eax
  802b1f:	83 ec 08             	sub    $0x8,%esp
  802b22:	ff 75 0c             	pushl  0xc(%ebp)
  802b25:	50                   	push   %eax
  802b26:	e8 e0 e1 ff ff       	call   800d0b <strcpy>
  802b2b:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802b2e:	b8 01 00 00 00       	mov    $0x1,%eax
  802b33:	2b 45 10             	sub    0x10(%ebp),%eax
  802b36:	89 c2                	mov    %eax,%edx
  802b38:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3b:	89 10                	mov    %edx,(%eax)
}
  802b3d:	90                   	nop
  802b3e:	c9                   	leave  
  802b3f:	c3                   	ret    

00802b40 <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802b40:	55                   	push   %ebp
  802b41:	89 e5                	mov    %esp,%ebp
  802b43:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802b46:	90                   	nop
  802b47:	8b 45 08             	mov    0x8(%ebp),%eax
  802b4a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802b4d:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802b54:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b57:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b5a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802b5d:	f0 87 02             	lock xchg %eax,(%edx)
  802b60:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802b63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b66:	85 c0                	test   %eax,%eax
  802b68:	75 dd                	jne    802b47 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802b6a:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802b6f:	90                   	nop
  802b70:	c9                   	leave  
  802b71:	c3                   	ret    

00802b72 <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802b72:	55                   	push   %ebp
  802b73:	89 e5                	mov    %esp,%ebp
  802b75:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802b78:	8b 45 08             	mov    0x8(%ebp),%eax
  802b7b:	8b 00                	mov    (%eax),%eax
  802b7d:	85 c0                	test   %eax,%eax
  802b7f:	75 18                	jne    802b99 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802b81:	8b 45 08             	mov    0x8(%ebp),%eax
  802b84:	83 c0 04             	add    $0x4,%eax
  802b87:	50                   	push   %eax
  802b88:	68 d8 37 80 00       	push   $0x8037d8
  802b8d:	6a 30                	push   $0x30
  802b8f:	68 c8 37 80 00       	push   $0x8037c8
  802b94:	e8 14 00 00 00       	call   802bad <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802b99:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802b9e:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba1:	8b 55 08             	mov    0x8(%ebp),%edx
  802ba4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802baa:	90                   	nop
  802bab:	c9                   	leave  
  802bac:	c3                   	ret    

00802bad <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802bad:	55                   	push   %ebp
  802bae:	89 e5                	mov    %esp,%ebp
  802bb0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802bb3:	8d 45 10             	lea    0x10(%ebp),%eax
  802bb6:	83 c0 04             	add    $0x4,%eax
  802bb9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802bbc:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802bc1:	85 c0                	test   %eax,%eax
  802bc3:	74 16                	je     802bdb <_panic+0x2e>
		cprintf("%s: ", argv0);
  802bc5:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802bca:	83 ec 08             	sub    $0x8,%esp
  802bcd:	50                   	push   %eax
  802bce:	68 f8 37 80 00       	push   $0x8037f8
  802bd3:	e8 0b da ff ff       	call   8005e3 <cprintf>
  802bd8:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802bdb:	a1 04 40 80 00       	mov    0x804004,%eax
  802be0:	83 ec 0c             	sub    $0xc,%esp
  802be3:	ff 75 0c             	pushl  0xc(%ebp)
  802be6:	ff 75 08             	pushl  0x8(%ebp)
  802be9:	50                   	push   %eax
  802bea:	68 00 38 80 00       	push   $0x803800
  802bef:	6a 74                	push   $0x74
  802bf1:	e8 1a da ff ff       	call   800610 <cprintf_colored>
  802bf6:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802bf9:	8b 45 10             	mov    0x10(%ebp),%eax
  802bfc:	83 ec 08             	sub    $0x8,%esp
  802bff:	ff 75 f4             	pushl  -0xc(%ebp)
  802c02:	50                   	push   %eax
  802c03:	e8 6c d9 ff ff       	call   800574 <vcprintf>
  802c08:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802c0b:	83 ec 08             	sub    $0x8,%esp
  802c0e:	6a 00                	push   $0x0
  802c10:	68 28 38 80 00       	push   $0x803828
  802c15:	e8 5a d9 ff ff       	call   800574 <vcprintf>
  802c1a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802c1d:	e8 d3 d8 ff ff       	call   8004f5 <exit>

	// should not return here
	while (1) ;
  802c22:	eb fe                	jmp    802c22 <_panic+0x75>

00802c24 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802c24:	55                   	push   %ebp
  802c25:	89 e5                	mov    %esp,%ebp
  802c27:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802c2a:	a1 20 40 80 00       	mov    0x804020,%eax
  802c2f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802c35:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c38:	39 c2                	cmp    %eax,%edx
  802c3a:	74 14                	je     802c50 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802c3c:	83 ec 04             	sub    $0x4,%esp
  802c3f:	68 2c 38 80 00       	push   $0x80382c
  802c44:	6a 26                	push   $0x26
  802c46:	68 78 38 80 00       	push   $0x803878
  802c4b:	e8 5d ff ff ff       	call   802bad <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802c50:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802c57:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802c5e:	e9 c5 00 00 00       	jmp    802d28 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802c63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c66:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c6d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c70:	01 d0                	add    %edx,%eax
  802c72:	8b 00                	mov    (%eax),%eax
  802c74:	85 c0                	test   %eax,%eax
  802c76:	75 08                	jne    802c80 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802c78:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802c7b:	e9 a5 00 00 00       	jmp    802d25 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802c80:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c87:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802c8e:	eb 69                	jmp    802cf9 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802c90:	a1 20 40 80 00       	mov    0x804020,%eax
  802c95:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802c9b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802c9e:	89 d0                	mov    %edx,%eax
  802ca0:	01 c0                	add    %eax,%eax
  802ca2:	01 d0                	add    %edx,%eax
  802ca4:	c1 e0 03             	shl    $0x3,%eax
  802ca7:	01 c8                	add    %ecx,%eax
  802ca9:	8a 40 04             	mov    0x4(%eax),%al
  802cac:	84 c0                	test   %al,%al
  802cae:	75 46                	jne    802cf6 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802cb0:	a1 20 40 80 00       	mov    0x804020,%eax
  802cb5:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802cbb:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802cbe:	89 d0                	mov    %edx,%eax
  802cc0:	01 c0                	add    %eax,%eax
  802cc2:	01 d0                	add    %edx,%eax
  802cc4:	c1 e0 03             	shl    $0x3,%eax
  802cc7:	01 c8                	add    %ecx,%eax
  802cc9:	8b 00                	mov    (%eax),%eax
  802ccb:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802cce:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cd1:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802cd6:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802cd8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cdb:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802ce2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce5:	01 c8                	add    %ecx,%eax
  802ce7:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802ce9:	39 c2                	cmp    %eax,%edx
  802ceb:	75 09                	jne    802cf6 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802ced:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802cf4:	eb 15                	jmp    802d0b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802cf6:	ff 45 e8             	incl   -0x18(%ebp)
  802cf9:	a1 20 40 80 00       	mov    0x804020,%eax
  802cfe:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802d04:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d07:	39 c2                	cmp    %eax,%edx
  802d09:	77 85                	ja     802c90 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802d0b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802d0f:	75 14                	jne    802d25 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802d11:	83 ec 04             	sub    $0x4,%esp
  802d14:	68 84 38 80 00       	push   $0x803884
  802d19:	6a 3a                	push   $0x3a
  802d1b:	68 78 38 80 00       	push   $0x803878
  802d20:	e8 88 fe ff ff       	call   802bad <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802d25:	ff 45 f0             	incl   -0x10(%ebp)
  802d28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d2b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802d2e:	0f 8c 2f ff ff ff    	jl     802c63 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802d34:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802d3b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802d42:	eb 26                	jmp    802d6a <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802d44:	a1 20 40 80 00       	mov    0x804020,%eax
  802d49:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802d4f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802d52:	89 d0                	mov    %edx,%eax
  802d54:	01 c0                	add    %eax,%eax
  802d56:	01 d0                	add    %edx,%eax
  802d58:	c1 e0 03             	shl    $0x3,%eax
  802d5b:	01 c8                	add    %ecx,%eax
  802d5d:	8a 40 04             	mov    0x4(%eax),%al
  802d60:	3c 01                	cmp    $0x1,%al
  802d62:	75 03                	jne    802d67 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802d64:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802d67:	ff 45 e0             	incl   -0x20(%ebp)
  802d6a:	a1 20 40 80 00       	mov    0x804020,%eax
  802d6f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802d75:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d78:	39 c2                	cmp    %eax,%edx
  802d7a:	77 c8                	ja     802d44 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802d7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d7f:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802d82:	74 14                	je     802d98 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802d84:	83 ec 04             	sub    $0x4,%esp
  802d87:	68 d8 38 80 00       	push   $0x8038d8
  802d8c:	6a 44                	push   $0x44
  802d8e:	68 78 38 80 00       	push   $0x803878
  802d93:	e8 15 fe ff ff       	call   802bad <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802d98:	90                   	nop
  802d99:	c9                   	leave  
  802d9a:	c3                   	ret    
  802d9b:	90                   	nop

00802d9c <__udivdi3>:
  802d9c:	55                   	push   %ebp
  802d9d:	57                   	push   %edi
  802d9e:	56                   	push   %esi
  802d9f:	53                   	push   %ebx
  802da0:	83 ec 1c             	sub    $0x1c,%esp
  802da3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802da7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802dab:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802daf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802db3:	89 ca                	mov    %ecx,%edx
  802db5:	89 f8                	mov    %edi,%eax
  802db7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802dbb:	85 f6                	test   %esi,%esi
  802dbd:	75 2d                	jne    802dec <__udivdi3+0x50>
  802dbf:	39 cf                	cmp    %ecx,%edi
  802dc1:	77 65                	ja     802e28 <__udivdi3+0x8c>
  802dc3:	89 fd                	mov    %edi,%ebp
  802dc5:	85 ff                	test   %edi,%edi
  802dc7:	75 0b                	jne    802dd4 <__udivdi3+0x38>
  802dc9:	b8 01 00 00 00       	mov    $0x1,%eax
  802dce:	31 d2                	xor    %edx,%edx
  802dd0:	f7 f7                	div    %edi
  802dd2:	89 c5                	mov    %eax,%ebp
  802dd4:	31 d2                	xor    %edx,%edx
  802dd6:	89 c8                	mov    %ecx,%eax
  802dd8:	f7 f5                	div    %ebp
  802dda:	89 c1                	mov    %eax,%ecx
  802ddc:	89 d8                	mov    %ebx,%eax
  802dde:	f7 f5                	div    %ebp
  802de0:	89 cf                	mov    %ecx,%edi
  802de2:	89 fa                	mov    %edi,%edx
  802de4:	83 c4 1c             	add    $0x1c,%esp
  802de7:	5b                   	pop    %ebx
  802de8:	5e                   	pop    %esi
  802de9:	5f                   	pop    %edi
  802dea:	5d                   	pop    %ebp
  802deb:	c3                   	ret    
  802dec:	39 ce                	cmp    %ecx,%esi
  802dee:	77 28                	ja     802e18 <__udivdi3+0x7c>
  802df0:	0f bd fe             	bsr    %esi,%edi
  802df3:	83 f7 1f             	xor    $0x1f,%edi
  802df6:	75 40                	jne    802e38 <__udivdi3+0x9c>
  802df8:	39 ce                	cmp    %ecx,%esi
  802dfa:	72 0a                	jb     802e06 <__udivdi3+0x6a>
  802dfc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802e00:	0f 87 9e 00 00 00    	ja     802ea4 <__udivdi3+0x108>
  802e06:	b8 01 00 00 00       	mov    $0x1,%eax
  802e0b:	89 fa                	mov    %edi,%edx
  802e0d:	83 c4 1c             	add    $0x1c,%esp
  802e10:	5b                   	pop    %ebx
  802e11:	5e                   	pop    %esi
  802e12:	5f                   	pop    %edi
  802e13:	5d                   	pop    %ebp
  802e14:	c3                   	ret    
  802e15:	8d 76 00             	lea    0x0(%esi),%esi
  802e18:	31 ff                	xor    %edi,%edi
  802e1a:	31 c0                	xor    %eax,%eax
  802e1c:	89 fa                	mov    %edi,%edx
  802e1e:	83 c4 1c             	add    $0x1c,%esp
  802e21:	5b                   	pop    %ebx
  802e22:	5e                   	pop    %esi
  802e23:	5f                   	pop    %edi
  802e24:	5d                   	pop    %ebp
  802e25:	c3                   	ret    
  802e26:	66 90                	xchg   %ax,%ax
  802e28:	89 d8                	mov    %ebx,%eax
  802e2a:	f7 f7                	div    %edi
  802e2c:	31 ff                	xor    %edi,%edi
  802e2e:	89 fa                	mov    %edi,%edx
  802e30:	83 c4 1c             	add    $0x1c,%esp
  802e33:	5b                   	pop    %ebx
  802e34:	5e                   	pop    %esi
  802e35:	5f                   	pop    %edi
  802e36:	5d                   	pop    %ebp
  802e37:	c3                   	ret    
  802e38:	bd 20 00 00 00       	mov    $0x20,%ebp
  802e3d:	89 eb                	mov    %ebp,%ebx
  802e3f:	29 fb                	sub    %edi,%ebx
  802e41:	89 f9                	mov    %edi,%ecx
  802e43:	d3 e6                	shl    %cl,%esi
  802e45:	89 c5                	mov    %eax,%ebp
  802e47:	88 d9                	mov    %bl,%cl
  802e49:	d3 ed                	shr    %cl,%ebp
  802e4b:	89 e9                	mov    %ebp,%ecx
  802e4d:	09 f1                	or     %esi,%ecx
  802e4f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802e53:	89 f9                	mov    %edi,%ecx
  802e55:	d3 e0                	shl    %cl,%eax
  802e57:	89 c5                	mov    %eax,%ebp
  802e59:	89 d6                	mov    %edx,%esi
  802e5b:	88 d9                	mov    %bl,%cl
  802e5d:	d3 ee                	shr    %cl,%esi
  802e5f:	89 f9                	mov    %edi,%ecx
  802e61:	d3 e2                	shl    %cl,%edx
  802e63:	8b 44 24 08          	mov    0x8(%esp),%eax
  802e67:	88 d9                	mov    %bl,%cl
  802e69:	d3 e8                	shr    %cl,%eax
  802e6b:	09 c2                	or     %eax,%edx
  802e6d:	89 d0                	mov    %edx,%eax
  802e6f:	89 f2                	mov    %esi,%edx
  802e71:	f7 74 24 0c          	divl   0xc(%esp)
  802e75:	89 d6                	mov    %edx,%esi
  802e77:	89 c3                	mov    %eax,%ebx
  802e79:	f7 e5                	mul    %ebp
  802e7b:	39 d6                	cmp    %edx,%esi
  802e7d:	72 19                	jb     802e98 <__udivdi3+0xfc>
  802e7f:	74 0b                	je     802e8c <__udivdi3+0xf0>
  802e81:	89 d8                	mov    %ebx,%eax
  802e83:	31 ff                	xor    %edi,%edi
  802e85:	e9 58 ff ff ff       	jmp    802de2 <__udivdi3+0x46>
  802e8a:	66 90                	xchg   %ax,%ax
  802e8c:	8b 54 24 08          	mov    0x8(%esp),%edx
  802e90:	89 f9                	mov    %edi,%ecx
  802e92:	d3 e2                	shl    %cl,%edx
  802e94:	39 c2                	cmp    %eax,%edx
  802e96:	73 e9                	jae    802e81 <__udivdi3+0xe5>
  802e98:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802e9b:	31 ff                	xor    %edi,%edi
  802e9d:	e9 40 ff ff ff       	jmp    802de2 <__udivdi3+0x46>
  802ea2:	66 90                	xchg   %ax,%ax
  802ea4:	31 c0                	xor    %eax,%eax
  802ea6:	e9 37 ff ff ff       	jmp    802de2 <__udivdi3+0x46>
  802eab:	90                   	nop

00802eac <__umoddi3>:
  802eac:	55                   	push   %ebp
  802ead:	57                   	push   %edi
  802eae:	56                   	push   %esi
  802eaf:	53                   	push   %ebx
  802eb0:	83 ec 1c             	sub    $0x1c,%esp
  802eb3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802eb7:	8b 74 24 34          	mov    0x34(%esp),%esi
  802ebb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802ebf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802ec3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802ec7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802ecb:	89 f3                	mov    %esi,%ebx
  802ecd:	89 fa                	mov    %edi,%edx
  802ecf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802ed3:	89 34 24             	mov    %esi,(%esp)
  802ed6:	85 c0                	test   %eax,%eax
  802ed8:	75 1a                	jne    802ef4 <__umoddi3+0x48>
  802eda:	39 f7                	cmp    %esi,%edi
  802edc:	0f 86 a2 00 00 00    	jbe    802f84 <__umoddi3+0xd8>
  802ee2:	89 c8                	mov    %ecx,%eax
  802ee4:	89 f2                	mov    %esi,%edx
  802ee6:	f7 f7                	div    %edi
  802ee8:	89 d0                	mov    %edx,%eax
  802eea:	31 d2                	xor    %edx,%edx
  802eec:	83 c4 1c             	add    $0x1c,%esp
  802eef:	5b                   	pop    %ebx
  802ef0:	5e                   	pop    %esi
  802ef1:	5f                   	pop    %edi
  802ef2:	5d                   	pop    %ebp
  802ef3:	c3                   	ret    
  802ef4:	39 f0                	cmp    %esi,%eax
  802ef6:	0f 87 ac 00 00 00    	ja     802fa8 <__umoddi3+0xfc>
  802efc:	0f bd e8             	bsr    %eax,%ebp
  802eff:	83 f5 1f             	xor    $0x1f,%ebp
  802f02:	0f 84 ac 00 00 00    	je     802fb4 <__umoddi3+0x108>
  802f08:	bf 20 00 00 00       	mov    $0x20,%edi
  802f0d:	29 ef                	sub    %ebp,%edi
  802f0f:	89 fe                	mov    %edi,%esi
  802f11:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802f15:	89 e9                	mov    %ebp,%ecx
  802f17:	d3 e0                	shl    %cl,%eax
  802f19:	89 d7                	mov    %edx,%edi
  802f1b:	89 f1                	mov    %esi,%ecx
  802f1d:	d3 ef                	shr    %cl,%edi
  802f1f:	09 c7                	or     %eax,%edi
  802f21:	89 e9                	mov    %ebp,%ecx
  802f23:	d3 e2                	shl    %cl,%edx
  802f25:	89 14 24             	mov    %edx,(%esp)
  802f28:	89 d8                	mov    %ebx,%eax
  802f2a:	d3 e0                	shl    %cl,%eax
  802f2c:	89 c2                	mov    %eax,%edx
  802f2e:	8b 44 24 08          	mov    0x8(%esp),%eax
  802f32:	d3 e0                	shl    %cl,%eax
  802f34:	89 44 24 04          	mov    %eax,0x4(%esp)
  802f38:	8b 44 24 08          	mov    0x8(%esp),%eax
  802f3c:	89 f1                	mov    %esi,%ecx
  802f3e:	d3 e8                	shr    %cl,%eax
  802f40:	09 d0                	or     %edx,%eax
  802f42:	d3 eb                	shr    %cl,%ebx
  802f44:	89 da                	mov    %ebx,%edx
  802f46:	f7 f7                	div    %edi
  802f48:	89 d3                	mov    %edx,%ebx
  802f4a:	f7 24 24             	mull   (%esp)
  802f4d:	89 c6                	mov    %eax,%esi
  802f4f:	89 d1                	mov    %edx,%ecx
  802f51:	39 d3                	cmp    %edx,%ebx
  802f53:	0f 82 87 00 00 00    	jb     802fe0 <__umoddi3+0x134>
  802f59:	0f 84 91 00 00 00    	je     802ff0 <__umoddi3+0x144>
  802f5f:	8b 54 24 04          	mov    0x4(%esp),%edx
  802f63:	29 f2                	sub    %esi,%edx
  802f65:	19 cb                	sbb    %ecx,%ebx
  802f67:	89 d8                	mov    %ebx,%eax
  802f69:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802f6d:	d3 e0                	shl    %cl,%eax
  802f6f:	89 e9                	mov    %ebp,%ecx
  802f71:	d3 ea                	shr    %cl,%edx
  802f73:	09 d0                	or     %edx,%eax
  802f75:	89 e9                	mov    %ebp,%ecx
  802f77:	d3 eb                	shr    %cl,%ebx
  802f79:	89 da                	mov    %ebx,%edx
  802f7b:	83 c4 1c             	add    $0x1c,%esp
  802f7e:	5b                   	pop    %ebx
  802f7f:	5e                   	pop    %esi
  802f80:	5f                   	pop    %edi
  802f81:	5d                   	pop    %ebp
  802f82:	c3                   	ret    
  802f83:	90                   	nop
  802f84:	89 fd                	mov    %edi,%ebp
  802f86:	85 ff                	test   %edi,%edi
  802f88:	75 0b                	jne    802f95 <__umoddi3+0xe9>
  802f8a:	b8 01 00 00 00       	mov    $0x1,%eax
  802f8f:	31 d2                	xor    %edx,%edx
  802f91:	f7 f7                	div    %edi
  802f93:	89 c5                	mov    %eax,%ebp
  802f95:	89 f0                	mov    %esi,%eax
  802f97:	31 d2                	xor    %edx,%edx
  802f99:	f7 f5                	div    %ebp
  802f9b:	89 c8                	mov    %ecx,%eax
  802f9d:	f7 f5                	div    %ebp
  802f9f:	89 d0                	mov    %edx,%eax
  802fa1:	e9 44 ff ff ff       	jmp    802eea <__umoddi3+0x3e>
  802fa6:	66 90                	xchg   %ax,%ax
  802fa8:	89 c8                	mov    %ecx,%eax
  802faa:	89 f2                	mov    %esi,%edx
  802fac:	83 c4 1c             	add    $0x1c,%esp
  802faf:	5b                   	pop    %ebx
  802fb0:	5e                   	pop    %esi
  802fb1:	5f                   	pop    %edi
  802fb2:	5d                   	pop    %ebp
  802fb3:	c3                   	ret    
  802fb4:	3b 04 24             	cmp    (%esp),%eax
  802fb7:	72 06                	jb     802fbf <__umoddi3+0x113>
  802fb9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802fbd:	77 0f                	ja     802fce <__umoddi3+0x122>
  802fbf:	89 f2                	mov    %esi,%edx
  802fc1:	29 f9                	sub    %edi,%ecx
  802fc3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802fc7:	89 14 24             	mov    %edx,(%esp)
  802fca:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802fce:	8b 44 24 04          	mov    0x4(%esp),%eax
  802fd2:	8b 14 24             	mov    (%esp),%edx
  802fd5:	83 c4 1c             	add    $0x1c,%esp
  802fd8:	5b                   	pop    %ebx
  802fd9:	5e                   	pop    %esi
  802fda:	5f                   	pop    %edi
  802fdb:	5d                   	pop    %ebp
  802fdc:	c3                   	ret    
  802fdd:	8d 76 00             	lea    0x0(%esi),%esi
  802fe0:	2b 04 24             	sub    (%esp),%eax
  802fe3:	19 fa                	sbb    %edi,%edx
  802fe5:	89 d1                	mov    %edx,%ecx
  802fe7:	89 c6                	mov    %eax,%esi
  802fe9:	e9 71 ff ff ff       	jmp    802f5f <__umoddi3+0xb3>
  802fee:	66 90                	xchg   %ax,%ax
  802ff0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802ff4:	72 ea                	jb     802fe0 <__umoddi3+0x134>
  802ff6:	89 d9                	mov    %ebx,%ecx
  802ff8:	e9 62 ff ff ff       	jmp    802f5f <__umoddi3+0xb3>
