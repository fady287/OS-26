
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
  800048:	e8 70 1f 00 00       	call   801fbd <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 80 33 80 00       	push   $0x803380
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 9b 1b 00 00       	call   801bfb <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 82 33 80 00       	push   $0x803382
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 85 1b 00 00       	call   801bfb <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int * finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 8b 33 80 00       	push   $0x80338b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 6f 1b 00 00       	call   801bfb <sget>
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
  8000a2:	68 99 33 80 00       	push   $0x803399
  8000a7:	ff 75 ec             	pushl  -0x14(%ebp)
  8000aa:	50                   	push   %eax
  8000ab:	e8 a3 2c 00 00       	call   802d53 <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 9b 33 80 00       	push   $0x80339b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 8c 2c 00 00       	call   802d53 <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 a4 33 80 00       	push   $0x8033a4
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 75 2c 00 00       	call   802d53 <get_semaphore>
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
  8000f0:	68 99 33 80 00       	push   $0x803399
  8000f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000f8:	e8 fe 1a 00 00       	call   801bfb <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 a4 33 80 00       	push   $0x8033a4
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 e8 1a 00 00       	call   801bfb <sget>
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
  800129:	e8 3f 2c 00 00       	call   802d6d <wait_semaphore>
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
  800143:	e8 71 2d 00 00       	call   802eb9 <acquire_uspinlock>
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
  80017f:	e8 28 2c 00 00       	call   802dac <env_sleep>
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
  8001c4:	e8 e3 2b 00 00       	call   802dac <env_sleep>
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
  800208:	e8 9f 2b 00 00       	call   802dac <env_sleep>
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
  800220:	e8 62 2b 00 00       	call   802d87 <signal_semaphore>
  800225:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022e:	e8 3a 2b 00 00       	call   802d6d <wait_semaphore>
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
  800249:	e8 39 2b 00 00       	call   802d87 <signal_semaphore>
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
  800263:	e8 51 2c 00 00       	call   802eb9 <acquire_uspinlock>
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
  80027e:	e8 68 2c 00 00       	call   802eeb <release_uspinlock>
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
  800288:	e8 9f 1a 00 00       	call   801d2c <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800290:	8b 00                	mov    (%eax),%eax
  800292:	8d 50 01             	lea    0x1(%eax),%edx
  800295:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800298:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029a:	e8 a7 1a 00 00       	call   801d46 <sys_unlock_cons>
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
  8002ae:	e8 f1 1c 00 00       	call   801fa4 <sys_getenvindex>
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
  80031f:	bb 33 35 80 00       	mov    $0x803533,%ebx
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
  800357:	e8 48 1e 00 00       	call   8021a4 <sys_utilities>
  80035c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80035f:	e8 c8 19 00 00       	call   801d2c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 d0 33 80 00       	push   $0x8033d0
  80036c:	e8 8e 02 00 00       	call   8005ff <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800374:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800377:	85 c0                	test   %eax,%eax
  800379:	74 58                	je     8003d3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037b:	e8 42 1e 00 00       	call   8021c2 <sys_get_optimal_num_faults>
  800380:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800383:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800389:	bb 97 35 80 00       	mov    $0x803597,%ebx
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
  8003b6:	e8 e9 1d 00 00       	call   8021a4 <sys_utilities>
  8003bb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c4:	68 f8 33 80 00       	push   $0x8033f8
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
  8003ee:	68 1c 34 80 00       	push   $0x80341c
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
  80041f:	68 48 34 80 00       	push   $0x803448
  800424:	e8 d6 01 00 00       	call   8005ff <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80042c:	a1 20 40 80 00       	mov    0x804020,%eax
  800431:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	50                   	push   %eax
  80043b:	68 a5 34 80 00       	push   $0x8034a5
  800440:	e8 ba 01 00 00       	call   8005ff <cprintf>
  800445:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800448:	83 ec 0c             	sub    $0xc,%esp
  80044b:	68 be 34 80 00       	push   $0x8034be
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
  80047a:	68 da 34 80 00       	push   $0x8034da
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
  800493:	68 e9 34 80 00       	push   $0x8034e9
  800498:	e8 62 01 00 00       	call   8005ff <cprintf>
  80049d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004a0:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a5:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 f0 34 80 00       	push   $0x8034f0
  8004b4:	e8 46 01 00 00       	call   8005ff <cprintf>
  8004b9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004bc:	a1 20 40 80 00       	mov    0x804020,%eax
  8004c1:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8004c7:	83 ec 08             	sub    $0x8,%esp
  8004ca:	50                   	push   %eax
  8004cb:	68 10 35 80 00       	push   $0x803510
  8004d0:	e8 2a 01 00 00       	call   8005ff <cprintf>
  8004d5:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d8:	83 ec 0c             	sub    $0xc,%esp
  8004db:	68 d0 33 80 00       	push   $0x8033d0
  8004e0:	e8 1a 01 00 00       	call   8005ff <cprintf>
  8004e5:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e8:	e8 59 18 00 00       	call   801d46 <sys_unlock_cons>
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
  800506:	e8 65 1a 00 00       	call   801f70 <sys_destroy_env>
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
  800517:	e8 ba 1a 00 00       	call   801fd6 <sys_exit_env>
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
  80056a:	e8 79 17 00 00       	call   801ce8 <sys_cputs>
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
  8005e8:	e8 fb 16 00 00       	call   801ce8 <sys_cputs>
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
  800677:	e8 b0 16 00 00       	call   801d2c <sys_lock_cons>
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
  800697:	e8 aa 16 00 00       	call   801d46 <sys_unlock_cons>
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
  8006e1:	e8 2e 2a 00 00       	call   803114 <__udivdi3>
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
  800731:	e8 ee 2a 00 00       	call   803224 <__umoddi3>
  800736:	83 c4 10             	add    $0x10,%esp
  800739:	05 14 38 80 00       	add    $0x803814,%eax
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
  80088c:	8b 04 85 38 38 80 00 	mov    0x803838(,%eax,4),%eax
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
  80096d:	8b 34 9d 80 36 80 00 	mov    0x803680(,%ebx,4),%esi
  800974:	85 f6                	test   %esi,%esi
  800976:	75 19                	jne    800991 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800978:	53                   	push   %ebx
  800979:	68 25 38 80 00       	push   $0x803825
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
  800992:	68 2e 38 80 00       	push   $0x80382e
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
  8009bf:	be 31 38 80 00       	mov    $0x803831,%esi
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
  8014f3:	e8 38 0d 00 00       	call   802230 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014f8:	e8 e2 0b 00 00       	call   8020df <sys_get_uheap_strategy>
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
  801558:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80155f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801564:	74 1d                	je     801583 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801566:	8b 45 08             	mov    0x8(%ebp),%eax
  801569:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801570:	8b 55 08             	mov    0x8(%ebp),%edx
  801573:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  80157a:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801581:	eb 0f                	jmp    801592 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801583:	8b 45 08             	mov    0x8(%ebp),%eax
  801586:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80158d:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801592:	8b 45 08             	mov    0x8(%ebp),%eax
  801595:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80159c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8015a1:	74 1d                	je     8015c0 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  8015a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a6:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8015ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8015b0:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  8015b7:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  8015be:	eb 0f                	jmp    8015cf <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8015c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c3:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8015ca:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8015cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d2:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  8015d9:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8015dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e0:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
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
  8015f7:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  8015fe:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801605:	75 1a                	jne    801621 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801607:	8b 15 08 40 80 00    	mov    0x804008,%edx
  80160d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801610:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  801617:	8b 45 0c             	mov    0xc(%ebp),%eax
  80161a:	a3 08 40 80 00       	mov    %eax,0x804008
  80161f:	eb 21                	jmp    801642 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801621:	8b 45 08             	mov    0x8(%ebp),%eax
  801624:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  80162b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80162e:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  801635:	8b 45 08             	mov    0x8(%ebp),%eax
  801638:	8b 55 0c             	mov    0xc(%ebp),%edx
  80163b:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801642:	8b 45 0c             	mov    0xc(%ebp),%eax
  801645:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80164c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801651:	74 16                	je     801669 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801653:	8b 45 0c             	mov    0xc(%ebp),%eax
  801656:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80165d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801660:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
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
  8016ae:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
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
  8016d5:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  8016dc:	00 00 00 00 
	free(va);
  8016e0:	83 ec 0c             	sub    $0xc,%esp
  8016e3:	ff 75 08             	pushl  0x8(%ebp)
  8016e6:	e8 4c 02 00 00       	call   801937 <free>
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
  801707:	e9 29 02 00 00       	jmp    801935 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80170c:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801713:	77 13                	ja     801728 <malloc+0x37>
  801715:	83 ec 0c             	sub    $0xc,%esp
  801718:	ff 75 08             	pushl  0x8(%ebp)
  80171b:	e8 ca 0b 00 00       	call   8022ea <alloc_block>
  801720:	83 c4 10             	add    $0x10,%esp
  801723:	e9 0d 02 00 00       	jmp    801935 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801728:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80172f:	76 0a                	jbe    80173b <malloc+0x4a>
  801731:	b8 00 00 00 00       	mov    $0x0,%eax
  801736:	e9 fa 01 00 00       	jmp    801935 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  80173b:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801742:	8b 55 08             	mov    0x8(%ebp),%edx
  801745:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801748:	01 d0                	add    %edx,%eax
  80174a:	48                   	dec    %eax
  80174b:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80174e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801751:	ba 00 00 00 00       	mov    $0x0,%edx
  801756:	f7 75 ec             	divl   -0x14(%ebp)
  801759:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80175c:	29 d0                	sub    %edx,%eax
  80175e:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801761:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801768:	a1 08 40 80 00       	mov    0x804008,%eax
  80176d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801770:	eb 4b                	jmp    8017bd <malloc+0xcc>
	{
		if(usz[cur] == size){
  801772:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801775:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80177c:	3b 45 08             	cmp    0x8(%ebp),%eax
  80177f:	75 08                	jne    801789 <malloc+0x98>
			mx = cur;
  801781:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801784:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801787:	eb 3d                	jmp    8017c6 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801789:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801790:	74 18                	je     8017aa <malloc+0xb9>
  801792:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801795:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  80179c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80179f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017a6:	39 c2                	cmp    %eax,%edx
  8017a8:	73 06                	jae    8017b0 <malloc+0xbf>
  8017aa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8017b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017b3:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8017ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017bd:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8017c4:	75 ac                	jne    801772 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8017c6:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8017cd:	0f 84 a3 00 00 00    	je     801876 <malloc+0x185>
  8017d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017d6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017dd:	3b 45 08             	cmp    0x8(%ebp),%eax
  8017e0:	0f 86 90 00 00 00    	jbe    801876 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8017e6:	83 ec 0c             	sub    $0xc,%esp
  8017e9:	ff 75 f0             	pushl  -0x10(%ebp)
  8017ec:	e8 51 fd ff ff       	call   801542 <ugetaddr>
  8017f1:	83 c4 10             	add    $0x10,%esp
  8017f4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8017f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017fa:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801801:	2b 45 08             	sub    0x8(%ebp),%eax
  801804:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801807:	8b 45 08             	mov    0x8(%ebp),%eax
  80180a:	c1 e8 0c             	shr    $0xc,%eax
  80180d:	89 c2                	mov    %eax,%edx
  80180f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801812:	01 d0                	add    %edx,%eax
  801814:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801817:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80181a:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801821:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801824:	83 ec 0c             	sub    $0xc,%esp
  801827:	ff 75 f0             	pushl  -0x10(%ebp)
  80182a:	e8 23 fd ff ff       	call   801552 <uremgap>
  80182f:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801832:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801835:	8b 55 08             	mov    0x8(%ebp),%edx
  801838:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  80183f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801842:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801845:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  80184c:	83 ec 08             	sub    $0x8,%esp
  80184f:	ff 75 dc             	pushl  -0x24(%ebp)
  801852:	ff 75 d8             	pushl  -0x28(%ebp)
  801855:	e8 94 fd ff ff       	call   8015ee <uaddgap>
  80185a:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80185d:	83 ec 08             	sub    $0x8,%esp
  801860:	ff 75 08             	pushl  0x8(%ebp)
  801863:	ff 75 e4             	pushl  -0x1c(%ebp)
  801866:	e8 a9 09 00 00       	call   802214 <sys_allocate_user_mem>
  80186b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80186e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801871:	e9 bf 00 00 00       	jmp    801935 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801876:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80187d:	74 51                	je     8018d0 <malloc+0x1df>
  80187f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801882:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801889:	3b 45 08             	cmp    0x8(%ebp),%eax
  80188c:	75 42                	jne    8018d0 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80188e:	83 ec 0c             	sub    $0xc,%esp
  801891:	ff 75 f0             	pushl  -0x10(%ebp)
  801894:	e8 a9 fc ff ff       	call   801542 <ugetaddr>
  801899:	83 c4 10             	add    $0x10,%esp
  80189c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80189f:	83 ec 0c             	sub    $0xc,%esp
  8018a2:	ff 75 f0             	pushl  -0x10(%ebp)
  8018a5:	e8 a8 fc ff ff       	call   801552 <uremgap>
  8018aa:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b0:	8b 55 08             	mov    0x8(%ebp),%edx
  8018b3:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8018ba:	83 ec 08             	sub    $0x8,%esp
  8018bd:	ff 75 08             	pushl  0x8(%ebp)
  8018c0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018c3:	e8 4c 09 00 00       	call   802214 <sys_allocate_user_mem>
  8018c8:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8018cb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8018ce:	eb 65                	jmp    801935 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8018d0:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8018d5:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8018da:	29 c2                	sub    %eax,%edx
  8018dc:	89 d0                	mov    %edx,%eax
  8018de:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018e1:	73 07                	jae    8018ea <malloc+0x1f9>
  8018e3:	b8 00 00 00 00       	mov    $0x0,%eax
  8018e8:	eb 4b                	jmp    801935 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8018ea:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8018ef:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8018f2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8018f5:	83 ec 0c             	sub    $0xc,%esp
  8018f8:	50                   	push   %eax
  8018f9:	e8 25 fc ff ff       	call   801523 <ugetindex>
  8018fe:	83 c4 10             	add    $0x10,%esp
  801901:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801904:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801907:	8b 55 08             	mov    0x8(%ebp),%edx
  80190a:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801911:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801917:	8b 45 08             	mov    0x8(%ebp),%eax
  80191a:	01 d0                	add    %edx,%eax
  80191c:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801921:	83 ec 08             	sub    $0x8,%esp
  801924:	ff 75 08             	pushl  0x8(%ebp)
  801927:	ff 75 d0             	pushl  -0x30(%ebp)
  80192a:	e8 e5 08 00 00       	call   802214 <sys_allocate_user_mem>
  80192f:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801932:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801935:	c9                   	leave  
  801936:	c3                   	ret    

00801937 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801937:	55                   	push   %ebp
  801938:	89 e5                	mov    %esp,%ebp
  80193a:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80193d:	8b 45 08             	mov    0x8(%ebp),%eax
  801940:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801943:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801946:	85 c0                	test   %eax,%eax
  801948:	0f 89 fd 01 00 00    	jns    801b4b <free+0x214>
  80194e:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801953:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801956:	0f 83 ef 01 00 00    	jae    801b4b <free+0x214>
  80195c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801960:	0f 84 e5 01 00 00    	je     801b4b <free+0x214>
	uint32 index = ugetindex((void*)va);
  801966:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801969:	50                   	push   %eax
  80196a:	e8 b4 fb ff ff       	call   801523 <ugetindex>
  80196f:	83 c4 04             	add    $0x4,%esp
  801972:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801975:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801978:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  80197f:	85 c0                	test   %eax,%eax
  801981:	74 13                	je     801996 <free+0x5f>
		free_block(virtual_address);
  801983:	83 ec 0c             	sub    $0xc,%esp
  801986:	ff 75 08             	pushl  0x8(%ebp)
  801989:	e8 12 0e 00 00       	call   8027a0 <free_block>
  80198e:	83 c4 10             	add    $0x10,%esp
		return;
  801991:	e9 b9 01 00 00       	jmp    801b4f <free+0x218>
	}
	uint32 size = usz[index];
  801996:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801999:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019a0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8019a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019a6:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8019a9:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8019b0:	a1 08 40 80 00       	mov    0x804008,%eax
  8019b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019b8:	eb 1b                	jmp    8019d5 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8019ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019bd:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8019c0:	73 1e                	jae    8019e0 <free+0xa9>
  8019c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8019c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019cb:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8019d2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019d5:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8019dc:	75 dc                	jne    8019ba <free+0x83>
  8019de:	eb 01                	jmp    8019e1 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8019e0:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8019e1:	83 ec 08             	sub    $0x8,%esp
  8019e4:	ff 75 e0             	pushl  -0x20(%ebp)
  8019e7:	ff 75 f0             	pushl  -0x10(%ebp)
  8019ea:	e8 ff fb ff ff       	call   8015ee <uaddgap>
  8019ef:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8019f2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019f5:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8019fc:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8019ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a02:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801a09:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801a0c:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801a13:	74 55                	je     801a6a <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801a15:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a18:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a1f:	c1 e8 0c             	shr    $0xc,%eax
  801a22:	89 c2                	mov    %eax,%edx
  801a24:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a27:	01 d0                	add    %edx,%eax
  801a29:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a2c:	75 3c                	jne    801a6a <free+0x133>
			usz[cur] += usz[nxt];
  801a2e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a31:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801a38:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a3b:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a42:	01 c2                	add    %eax,%edx
  801a44:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a47:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801a4e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a51:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801a58:	00 00 00 00 
			uremgap(nxt);
  801a5c:	83 ec 0c             	sub    $0xc,%esp
  801a5f:	ff 75 dc             	pushl  -0x24(%ebp)
  801a62:	e8 eb fa ff ff       	call   801552 <uremgap>
  801a67:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801a6a:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801a71:	74 5b                	je     801ace <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801a73:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a76:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a7d:	c1 e8 0c             	shr    $0xc,%eax
  801a80:	89 c2                	mov    %eax,%edx
  801a82:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a85:	01 d0                	add    %edx,%eax
  801a87:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a8a:	75 42                	jne    801ace <free+0x197>
			usz[prv] += usz[cur];
  801a8c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a8f:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801a96:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a99:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801aa0:	01 c2                	add    %eax,%edx
  801aa2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801aa5:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801aac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801aaf:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801ab6:	00 00 00 00 
			uremgap(cur);
  801aba:	83 ec 0c             	sub    $0xc,%esp
  801abd:	ff 75 e0             	pushl  -0x20(%ebp)
  801ac0:	e8 8d fa ff ff       	call   801552 <uremgap>
  801ac5:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801ac8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801acb:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801ace:	83 ec 08             	sub    $0x8,%esp
  801ad1:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ad4:	ff 75 ec             	pushl  -0x14(%ebp)
  801ad7:	e8 1c 07 00 00       	call   8021f8 <sys_free_user_mem>
  801adc:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801adf:	eb 5c                	jmp    801b3d <free+0x206>
		uint32 tmp = ULastGap;
  801ae1:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801ae6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801ae9:	83 ec 0c             	sub    $0xc,%esp
  801aec:	ff 75 d4             	pushl  -0x2c(%ebp)
  801aef:	e8 4e fa ff ff       	call   801542 <ugetaddr>
  801af4:	83 c4 10             	add    $0x10,%esp
  801af7:	89 c2                	mov    %eax,%edx
  801af9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801afc:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b03:	01 c2                	add    %eax,%edx
  801b05:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801b0a:	39 c2                	cmp    %eax,%edx
  801b0c:	75 40                	jne    801b4e <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801b0e:	83 ec 0c             	sub    $0xc,%esp
  801b11:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b14:	e8 29 fa ff ff       	call   801542 <ugetaddr>
  801b19:	83 c4 10             	add    $0x10,%esp
  801b1c:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801b21:	83 ec 0c             	sub    $0xc,%esp
  801b24:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b27:	e8 26 fa ff ff       	call   801552 <uremgap>
  801b2c:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801b2f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b32:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b39:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801b3d:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b42:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b47:	75 98                	jne    801ae1 <free+0x1aa>
  801b49:	eb 04                	jmp    801b4f <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801b4b:	90                   	nop
  801b4c:	eb 01                	jmp    801b4f <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801b4e:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801b4f:	c9                   	leave  
  801b50:	c3                   	ret    

00801b51 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801b51:	55                   	push   %ebp
  801b52:	89 e5                	mov    %esp,%ebp
  801b54:	83 ec 38             	sub    $0x38,%esp
  801b57:	8b 45 10             	mov    0x10(%ebp),%eax
  801b5a:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801b5d:	e8 82 f9 ff ff       	call   8014e4 <uheap_init>
	if (size == 0) return NULL ;
  801b62:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b66:	75 0a                	jne    801b72 <smalloc+0x21>
  801b68:	b8 00 00 00 00       	mov    $0x0,%eax
  801b6d:	e9 87 00 00 00       	jmp    801bf9 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801b72:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801b79:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b7f:	01 d0                	add    %edx,%eax
  801b81:	48                   	dec    %eax
  801b82:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801b85:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b88:	ba 00 00 00 00       	mov    $0x0,%edx
  801b8d:	f7 75 f4             	divl   -0xc(%ebp)
  801b90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b93:	29 d0                	sub    %edx,%eax
  801b95:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801b98:	83 ec 0c             	sub    $0xc,%esp
  801b9b:	ff 75 ec             	pushl  -0x14(%ebp)
  801b9e:	e8 4e fb ff ff       	call   8016f1 <malloc>
  801ba3:	83 c4 10             	add    $0x10,%esp
  801ba6:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801ba9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801bad:	75 07                	jne    801bb6 <smalloc+0x65>
  801baf:	b8 00 00 00 00       	mov    $0x0,%eax
  801bb4:	eb 43                	jmp    801bf9 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801bb6:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801bba:	ff 75 e8             	pushl  -0x18(%ebp)
  801bbd:	50                   	push   %eax
  801bbe:	ff 75 0c             	pushl  0xc(%ebp)
  801bc1:	ff 75 08             	pushl  0x8(%ebp)
  801bc4:	e8 eb 02 00 00       	call   801eb4 <sys_create_shared_object>
  801bc9:	83 c4 10             	add    $0x10,%esp
  801bcc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801bcf:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801bd3:	74 0c                	je     801be1 <smalloc+0x90>
  801bd5:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801bd9:	74 06                	je     801be1 <smalloc+0x90>
  801bdb:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801bdf:	75 15                	jne    801bf6 <smalloc+0xa5>
		free(va);
  801be1:	83 ec 0c             	sub    $0xc,%esp
  801be4:	ff 75 e8             	pushl  -0x18(%ebp)
  801be7:	e8 4b fd ff ff       	call   801937 <free>
  801bec:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801bef:	b8 00 00 00 00       	mov    $0x0,%eax
  801bf4:	eb 03                	jmp    801bf9 <smalloc+0xa8>
	}
	return va;
  801bf6:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801bf9:	c9                   	leave  
  801bfa:	c3                   	ret    

00801bfb <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801bfb:	55                   	push   %ebp
  801bfc:	89 e5                	mov    %esp,%ebp
  801bfe:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c01:	e8 de f8 ff ff       	call   8014e4 <uheap_init>
	//==============================================================
	int size = 0;
  801c06:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c10:	83 ec 04             	sub    $0x4,%esp
  801c13:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801c16:	52                   	push   %edx
  801c17:	ff 75 0c             	pushl  0xc(%ebp)
  801c1a:	50                   	push   %eax
  801c1b:	e8 be 02 00 00       	call   801ede <sys_get_share_info>
  801c20:	83 c4 10             	add    $0x10,%esp
  801c23:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801c26:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801c2a:	75 07                	jne    801c33 <sget+0x38>
  801c2c:	b8 00 00 00 00       	mov    $0x0,%eax
  801c31:	eb 6b                	jmp    801c9e <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801c33:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801c3a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c3d:	89 c2                	mov    %eax,%edx
  801c3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c42:	01 d0                	add    %edx,%eax
  801c44:	48                   	dec    %eax
  801c45:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801c48:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c4b:	ba 00 00 00 00       	mov    $0x0,%edx
  801c50:	f7 75 f0             	divl   -0x10(%ebp)
  801c53:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c56:	29 d0                	sub    %edx,%eax
  801c58:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801c5b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c5e:	83 ec 0c             	sub    $0xc,%esp
  801c61:	50                   	push   %eax
  801c62:	e8 8a fa ff ff       	call   8016f1 <malloc>
  801c67:	83 c4 10             	add    $0x10,%esp
  801c6a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c6d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c71:	75 07                	jne    801c7a <sget+0x7f>
  801c73:	b8 00 00 00 00       	mov    $0x0,%eax
  801c78:	eb 24                	jmp    801c9e <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801c7a:	83 ec 08             	sub    $0x8,%esp
  801c7d:	ff 75 e8             	pushl  -0x18(%ebp)
  801c80:	ff 75 f4             	pushl  -0xc(%ebp)
  801c83:	e8 74 02 00 00       	call   801efc <sys_get_shared_object>
  801c88:	83 c4 10             	add    $0x10,%esp
  801c8b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801c8e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801c92:	75 05                	jne    801c99 <sget+0x9e>
  801c94:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c97:	eb 05                	jmp    801c9e <sget+0xa3>
	else return NULL;
  801c99:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801c9e:	c9                   	leave  
  801c9f:	c3                   	ret    

00801ca0 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801ca0:	55                   	push   %ebp
  801ca1:	89 e5                	mov    %esp,%ebp
  801ca3:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801ca6:	83 ec 04             	sub    $0x4,%esp
  801ca9:	68 a8 39 80 00       	push   $0x8039a8
  801cae:	68 0f 01 00 00       	push   $0x10f
  801cb3:	68 cc 39 80 00       	push   $0x8039cc
  801cb8:	e8 69 12 00 00       	call   802f26 <_panic>

00801cbd <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801cbd:	55                   	push   %ebp
  801cbe:	89 e5                	mov    %esp,%ebp
  801cc0:	57                   	push   %edi
  801cc1:	56                   	push   %esi
  801cc2:	53                   	push   %ebx
  801cc3:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801cc6:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ccc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ccf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801cd2:	8b 7d 18             	mov    0x18(%ebp),%edi
  801cd5:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801cd8:	cd 30                	int    $0x30
  801cda:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801cdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ce0:	83 c4 10             	add    $0x10,%esp
  801ce3:	5b                   	pop    %ebx
  801ce4:	5e                   	pop    %esi
  801ce5:	5f                   	pop    %edi
  801ce6:	5d                   	pop    %ebp
  801ce7:	c3                   	ret    

00801ce8 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801ce8:	55                   	push   %ebp
  801ce9:	89 e5                	mov    %esp,%ebp
  801ceb:	83 ec 04             	sub    $0x4,%esp
  801cee:	8b 45 10             	mov    0x10(%ebp),%eax
  801cf1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801cf4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801cf7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cfe:	6a 00                	push   $0x0
  801d00:	51                   	push   %ecx
  801d01:	52                   	push   %edx
  801d02:	ff 75 0c             	pushl  0xc(%ebp)
  801d05:	50                   	push   %eax
  801d06:	6a 00                	push   $0x0
  801d08:	e8 b0 ff ff ff       	call   801cbd <syscall>
  801d0d:	83 c4 18             	add    $0x18,%esp
}
  801d10:	90                   	nop
  801d11:	c9                   	leave  
  801d12:	c3                   	ret    

00801d13 <sys_cgetc>:

int
sys_cgetc(void)
{
  801d13:	55                   	push   %ebp
  801d14:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801d16:	6a 00                	push   $0x0
  801d18:	6a 00                	push   $0x0
  801d1a:	6a 00                	push   $0x0
  801d1c:	6a 00                	push   $0x0
  801d1e:	6a 00                	push   $0x0
  801d20:	6a 02                	push   $0x2
  801d22:	e8 96 ff ff ff       	call   801cbd <syscall>
  801d27:	83 c4 18             	add    $0x18,%esp
}
  801d2a:	c9                   	leave  
  801d2b:	c3                   	ret    

00801d2c <sys_lock_cons>:

void sys_lock_cons(void)
{
  801d2c:	55                   	push   %ebp
  801d2d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801d2f:	6a 00                	push   $0x0
  801d31:	6a 00                	push   $0x0
  801d33:	6a 00                	push   $0x0
  801d35:	6a 00                	push   $0x0
  801d37:	6a 00                	push   $0x0
  801d39:	6a 03                	push   $0x3
  801d3b:	e8 7d ff ff ff       	call   801cbd <syscall>
  801d40:	83 c4 18             	add    $0x18,%esp
}
  801d43:	90                   	nop
  801d44:	c9                   	leave  
  801d45:	c3                   	ret    

00801d46 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801d46:	55                   	push   %ebp
  801d47:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801d49:	6a 00                	push   $0x0
  801d4b:	6a 00                	push   $0x0
  801d4d:	6a 00                	push   $0x0
  801d4f:	6a 00                	push   $0x0
  801d51:	6a 00                	push   $0x0
  801d53:	6a 04                	push   $0x4
  801d55:	e8 63 ff ff ff       	call   801cbd <syscall>
  801d5a:	83 c4 18             	add    $0x18,%esp
}
  801d5d:	90                   	nop
  801d5e:	c9                   	leave  
  801d5f:	c3                   	ret    

00801d60 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d60:	55                   	push   %ebp
  801d61:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d63:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d66:	8b 45 08             	mov    0x8(%ebp),%eax
  801d69:	6a 00                	push   $0x0
  801d6b:	6a 00                	push   $0x0
  801d6d:	6a 00                	push   $0x0
  801d6f:	52                   	push   %edx
  801d70:	50                   	push   %eax
  801d71:	6a 08                	push   $0x8
  801d73:	e8 45 ff ff ff       	call   801cbd <syscall>
  801d78:	83 c4 18             	add    $0x18,%esp
}
  801d7b:	c9                   	leave  
  801d7c:	c3                   	ret    

00801d7d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d7d:	55                   	push   %ebp
  801d7e:	89 e5                	mov    %esp,%ebp
  801d80:	56                   	push   %esi
  801d81:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801d82:	8b 75 18             	mov    0x18(%ebp),%esi
  801d85:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d88:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d8b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d91:	56                   	push   %esi
  801d92:	53                   	push   %ebx
  801d93:	51                   	push   %ecx
  801d94:	52                   	push   %edx
  801d95:	50                   	push   %eax
  801d96:	6a 09                	push   $0x9
  801d98:	e8 20 ff ff ff       	call   801cbd <syscall>
  801d9d:	83 c4 18             	add    $0x18,%esp
}
  801da0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801da3:	5b                   	pop    %ebx
  801da4:	5e                   	pop    %esi
  801da5:	5d                   	pop    %ebp
  801da6:	c3                   	ret    

00801da7 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801da7:	55                   	push   %ebp
  801da8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801daa:	6a 00                	push   $0x0
  801dac:	6a 00                	push   $0x0
  801dae:	6a 00                	push   $0x0
  801db0:	6a 00                	push   $0x0
  801db2:	ff 75 08             	pushl  0x8(%ebp)
  801db5:	6a 0a                	push   $0xa
  801db7:	e8 01 ff ff ff       	call   801cbd <syscall>
  801dbc:	83 c4 18             	add    $0x18,%esp
}
  801dbf:	c9                   	leave  
  801dc0:	c3                   	ret    

00801dc1 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801dc1:	55                   	push   %ebp
  801dc2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801dc4:	6a 00                	push   $0x0
  801dc6:	6a 00                	push   $0x0
  801dc8:	6a 00                	push   $0x0
  801dca:	ff 75 0c             	pushl  0xc(%ebp)
  801dcd:	ff 75 08             	pushl  0x8(%ebp)
  801dd0:	6a 0b                	push   $0xb
  801dd2:	e8 e6 fe ff ff       	call   801cbd <syscall>
  801dd7:	83 c4 18             	add    $0x18,%esp
}
  801dda:	c9                   	leave  
  801ddb:	c3                   	ret    

00801ddc <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801ddc:	55                   	push   %ebp
  801ddd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801ddf:	6a 00                	push   $0x0
  801de1:	6a 00                	push   $0x0
  801de3:	6a 00                	push   $0x0
  801de5:	6a 00                	push   $0x0
  801de7:	6a 00                	push   $0x0
  801de9:	6a 0c                	push   $0xc
  801deb:	e8 cd fe ff ff       	call   801cbd <syscall>
  801df0:	83 c4 18             	add    $0x18,%esp
}
  801df3:	c9                   	leave  
  801df4:	c3                   	ret    

00801df5 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801df5:	55                   	push   %ebp
  801df6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801df8:	6a 00                	push   $0x0
  801dfa:	6a 00                	push   $0x0
  801dfc:	6a 00                	push   $0x0
  801dfe:	6a 00                	push   $0x0
  801e00:	6a 00                	push   $0x0
  801e02:	6a 0d                	push   $0xd
  801e04:	e8 b4 fe ff ff       	call   801cbd <syscall>
  801e09:	83 c4 18             	add    $0x18,%esp
}
  801e0c:	c9                   	leave  
  801e0d:	c3                   	ret    

00801e0e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801e0e:	55                   	push   %ebp
  801e0f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801e11:	6a 00                	push   $0x0
  801e13:	6a 00                	push   $0x0
  801e15:	6a 00                	push   $0x0
  801e17:	6a 00                	push   $0x0
  801e19:	6a 00                	push   $0x0
  801e1b:	6a 0e                	push   $0xe
  801e1d:	e8 9b fe ff ff       	call   801cbd <syscall>
  801e22:	83 c4 18             	add    $0x18,%esp
}
  801e25:	c9                   	leave  
  801e26:	c3                   	ret    

00801e27 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801e27:	55                   	push   %ebp
  801e28:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	6a 00                	push   $0x0
  801e30:	6a 00                	push   $0x0
  801e32:	6a 00                	push   $0x0
  801e34:	6a 0f                	push   $0xf
  801e36:	e8 82 fe ff ff       	call   801cbd <syscall>
  801e3b:	83 c4 18             	add    $0x18,%esp
}
  801e3e:	c9                   	leave  
  801e3f:	c3                   	ret    

00801e40 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801e40:	55                   	push   %ebp
  801e41:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801e43:	6a 00                	push   $0x0
  801e45:	6a 00                	push   $0x0
  801e47:	6a 00                	push   $0x0
  801e49:	6a 00                	push   $0x0
  801e4b:	ff 75 08             	pushl  0x8(%ebp)
  801e4e:	6a 10                	push   $0x10
  801e50:	e8 68 fe ff ff       	call   801cbd <syscall>
  801e55:	83 c4 18             	add    $0x18,%esp
}
  801e58:	c9                   	leave  
  801e59:	c3                   	ret    

00801e5a <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e5a:	55                   	push   %ebp
  801e5b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e5d:	6a 00                	push   $0x0
  801e5f:	6a 00                	push   $0x0
  801e61:	6a 00                	push   $0x0
  801e63:	6a 00                	push   $0x0
  801e65:	6a 00                	push   $0x0
  801e67:	6a 11                	push   $0x11
  801e69:	e8 4f fe ff ff       	call   801cbd <syscall>
  801e6e:	83 c4 18             	add    $0x18,%esp
}
  801e71:	90                   	nop
  801e72:	c9                   	leave  
  801e73:	c3                   	ret    

00801e74 <sys_cputc>:

void
sys_cputc(const char c)
{
  801e74:	55                   	push   %ebp
  801e75:	89 e5                	mov    %esp,%ebp
  801e77:	83 ec 04             	sub    $0x4,%esp
  801e7a:	8b 45 08             	mov    0x8(%ebp),%eax
  801e7d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801e80:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	6a 00                	push   $0x0
  801e8c:	50                   	push   %eax
  801e8d:	6a 01                	push   $0x1
  801e8f:	e8 29 fe ff ff       	call   801cbd <syscall>
  801e94:	83 c4 18             	add    $0x18,%esp
}
  801e97:	90                   	nop
  801e98:	c9                   	leave  
  801e99:	c3                   	ret    

00801e9a <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801e9a:	55                   	push   %ebp
  801e9b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801e9d:	6a 00                	push   $0x0
  801e9f:	6a 00                	push   $0x0
  801ea1:	6a 00                	push   $0x0
  801ea3:	6a 00                	push   $0x0
  801ea5:	6a 00                	push   $0x0
  801ea7:	6a 14                	push   $0x14
  801ea9:	e8 0f fe ff ff       	call   801cbd <syscall>
  801eae:	83 c4 18             	add    $0x18,%esp
}
  801eb1:	90                   	nop
  801eb2:	c9                   	leave  
  801eb3:	c3                   	ret    

00801eb4 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801eb4:	55                   	push   %ebp
  801eb5:	89 e5                	mov    %esp,%ebp
  801eb7:	83 ec 04             	sub    $0x4,%esp
  801eba:	8b 45 10             	mov    0x10(%ebp),%eax
  801ebd:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801ec0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ec3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801ec7:	8b 45 08             	mov    0x8(%ebp),%eax
  801eca:	6a 00                	push   $0x0
  801ecc:	51                   	push   %ecx
  801ecd:	52                   	push   %edx
  801ece:	ff 75 0c             	pushl  0xc(%ebp)
  801ed1:	50                   	push   %eax
  801ed2:	6a 15                	push   $0x15
  801ed4:	e8 e4 fd ff ff       	call   801cbd <syscall>
  801ed9:	83 c4 18             	add    $0x18,%esp
}
  801edc:	c9                   	leave  
  801edd:	c3                   	ret    

00801ede <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801ede:	55                   	push   %ebp
  801edf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801ee1:	8b 55 10             	mov    0x10(%ebp),%edx
  801ee4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ee7:	6a 00                	push   $0x0
  801ee9:	6a 00                	push   $0x0
  801eeb:	52                   	push   %edx
  801eec:	50                   	push   %eax
  801eed:	ff 75 08             	pushl  0x8(%ebp)
  801ef0:	6a 16                	push   $0x16
  801ef2:	e8 c6 fd ff ff       	call   801cbd <syscall>
  801ef7:	83 c4 18             	add    $0x18,%esp
}
  801efa:	c9                   	leave  
  801efb:	c3                   	ret    

00801efc <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801efc:	55                   	push   %ebp
  801efd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801eff:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f02:	8b 45 08             	mov    0x8(%ebp),%eax
  801f05:	6a 00                	push   $0x0
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	52                   	push   %edx
  801f0c:	50                   	push   %eax
  801f0d:	6a 17                	push   $0x17
  801f0f:	e8 a9 fd ff ff       	call   801cbd <syscall>
  801f14:	83 c4 18             	add    $0x18,%esp
}
  801f17:	c9                   	leave  
  801f18:	c3                   	ret    

00801f19 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801f19:	55                   	push   %ebp
  801f1a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f1c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f1f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f22:	6a 00                	push   $0x0
  801f24:	6a 00                	push   $0x0
  801f26:	6a 00                	push   $0x0
  801f28:	52                   	push   %edx
  801f29:	50                   	push   %eax
  801f2a:	6a 18                	push   $0x18
  801f2c:	e8 8c fd ff ff       	call   801cbd <syscall>
  801f31:	83 c4 18             	add    $0x18,%esp
}
  801f34:	c9                   	leave  
  801f35:	c3                   	ret    

00801f36 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f36:	55                   	push   %ebp
  801f37:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f39:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3c:	6a 00                	push   $0x0
  801f3e:	ff 75 14             	pushl  0x14(%ebp)
  801f41:	ff 75 10             	pushl  0x10(%ebp)
  801f44:	ff 75 0c             	pushl  0xc(%ebp)
  801f47:	50                   	push   %eax
  801f48:	6a 19                	push   $0x19
  801f4a:	e8 6e fd ff ff       	call   801cbd <syscall>
  801f4f:	83 c4 18             	add    $0x18,%esp
}
  801f52:	c9                   	leave  
  801f53:	c3                   	ret    

00801f54 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f54:	55                   	push   %ebp
  801f55:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f57:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5a:	6a 00                	push   $0x0
  801f5c:	6a 00                	push   $0x0
  801f5e:	6a 00                	push   $0x0
  801f60:	6a 00                	push   $0x0
  801f62:	50                   	push   %eax
  801f63:	6a 1a                	push   $0x1a
  801f65:	e8 53 fd ff ff       	call   801cbd <syscall>
  801f6a:	83 c4 18             	add    $0x18,%esp
}
  801f6d:	90                   	nop
  801f6e:	c9                   	leave  
  801f6f:	c3                   	ret    

00801f70 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f70:	55                   	push   %ebp
  801f71:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f73:	8b 45 08             	mov    0x8(%ebp),%eax
  801f76:	6a 00                	push   $0x0
  801f78:	6a 00                	push   $0x0
  801f7a:	6a 00                	push   $0x0
  801f7c:	6a 00                	push   $0x0
  801f7e:	50                   	push   %eax
  801f7f:	6a 1b                	push   $0x1b
  801f81:	e8 37 fd ff ff       	call   801cbd <syscall>
  801f86:	83 c4 18             	add    $0x18,%esp
}
  801f89:	c9                   	leave  
  801f8a:	c3                   	ret    

00801f8b <sys_getenvid>:

int32 sys_getenvid(void)
{
  801f8b:	55                   	push   %ebp
  801f8c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801f8e:	6a 00                	push   $0x0
  801f90:	6a 00                	push   $0x0
  801f92:	6a 00                	push   $0x0
  801f94:	6a 00                	push   $0x0
  801f96:	6a 00                	push   $0x0
  801f98:	6a 05                	push   $0x5
  801f9a:	e8 1e fd ff ff       	call   801cbd <syscall>
  801f9f:	83 c4 18             	add    $0x18,%esp
}
  801fa2:	c9                   	leave  
  801fa3:	c3                   	ret    

00801fa4 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801fa4:	55                   	push   %ebp
  801fa5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801fa7:	6a 00                	push   $0x0
  801fa9:	6a 00                	push   $0x0
  801fab:	6a 00                	push   $0x0
  801fad:	6a 00                	push   $0x0
  801faf:	6a 00                	push   $0x0
  801fb1:	6a 06                	push   $0x6
  801fb3:	e8 05 fd ff ff       	call   801cbd <syscall>
  801fb8:	83 c4 18             	add    $0x18,%esp
}
  801fbb:	c9                   	leave  
  801fbc:	c3                   	ret    

00801fbd <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801fbd:	55                   	push   %ebp
  801fbe:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801fc0:	6a 00                	push   $0x0
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 00                	push   $0x0
  801fc6:	6a 00                	push   $0x0
  801fc8:	6a 00                	push   $0x0
  801fca:	6a 07                	push   $0x7
  801fcc:	e8 ec fc ff ff       	call   801cbd <syscall>
  801fd1:	83 c4 18             	add    $0x18,%esp
}
  801fd4:	c9                   	leave  
  801fd5:	c3                   	ret    

00801fd6 <sys_exit_env>:


void sys_exit_env(void)
{
  801fd6:	55                   	push   %ebp
  801fd7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801fd9:	6a 00                	push   $0x0
  801fdb:	6a 00                	push   $0x0
  801fdd:	6a 00                	push   $0x0
  801fdf:	6a 00                	push   $0x0
  801fe1:	6a 00                	push   $0x0
  801fe3:	6a 1c                	push   $0x1c
  801fe5:	e8 d3 fc ff ff       	call   801cbd <syscall>
  801fea:	83 c4 18             	add    $0x18,%esp
}
  801fed:	90                   	nop
  801fee:	c9                   	leave  
  801fef:	c3                   	ret    

00801ff0 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801ff0:	55                   	push   %ebp
  801ff1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801ff3:	6a 00                	push   $0x0
  801ff5:	6a 00                	push   $0x0
  801ff7:	ff 75 10             	pushl  0x10(%ebp)
  801ffa:	ff 75 0c             	pushl  0xc(%ebp)
  801ffd:	ff 75 08             	pushl  0x8(%ebp)
  802000:	6a 13                	push   $0x13
  802002:	e8 b6 fc ff ff       	call   801cbd <syscall>
  802007:	83 c4 18             	add    $0x18,%esp
	return ;
  80200a:	90                   	nop
}
  80200b:	c9                   	leave  
  80200c:	c3                   	ret    

0080200d <sys_rcr2>:
uint32 sys_rcr2()
{
  80200d:	55                   	push   %ebp
  80200e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802010:	6a 00                	push   $0x0
  802012:	6a 00                	push   $0x0
  802014:	6a 00                	push   $0x0
  802016:	6a 00                	push   $0x0
  802018:	6a 00                	push   $0x0
  80201a:	6a 1e                	push   $0x1e
  80201c:	e8 9c fc ff ff       	call   801cbd <syscall>
  802021:	83 c4 18             	add    $0x18,%esp
}
  802024:	c9                   	leave  
  802025:	c3                   	ret    

00802026 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802026:	55                   	push   %ebp
  802027:	89 e5                	mov    %esp,%ebp
  802029:	83 ec 04             	sub    $0x4,%esp
  80202c:	8b 45 08             	mov    0x8(%ebp),%eax
  80202f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802032:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802036:	6a 00                	push   $0x0
  802038:	6a 00                	push   $0x0
  80203a:	6a 00                	push   $0x0
  80203c:	6a 00                	push   $0x0
  80203e:	50                   	push   %eax
  80203f:	6a 1f                	push   $0x1f
  802041:	e8 77 fc ff ff       	call   801cbd <syscall>
  802046:	83 c4 18             	add    $0x18,%esp
	return ;
  802049:	90                   	nop
}
  80204a:	c9                   	leave  
  80204b:	c3                   	ret    

0080204c <rsttst>:
void rsttst()
{
  80204c:	55                   	push   %ebp
  80204d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80204f:	6a 00                	push   $0x0
  802051:	6a 00                	push   $0x0
  802053:	6a 00                	push   $0x0
  802055:	6a 00                	push   $0x0
  802057:	6a 00                	push   $0x0
  802059:	6a 21                	push   $0x21
  80205b:	e8 5d fc ff ff       	call   801cbd <syscall>
  802060:	83 c4 18             	add    $0x18,%esp
	return ;
  802063:	90                   	nop
}
  802064:	c9                   	leave  
  802065:	c3                   	ret    

00802066 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802066:	55                   	push   %ebp
  802067:	89 e5                	mov    %esp,%ebp
  802069:	83 ec 04             	sub    $0x4,%esp
  80206c:	8b 45 14             	mov    0x14(%ebp),%eax
  80206f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802072:	8b 55 18             	mov    0x18(%ebp),%edx
  802075:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802079:	52                   	push   %edx
  80207a:	50                   	push   %eax
  80207b:	ff 75 10             	pushl  0x10(%ebp)
  80207e:	ff 75 0c             	pushl  0xc(%ebp)
  802081:	ff 75 08             	pushl  0x8(%ebp)
  802084:	6a 20                	push   $0x20
  802086:	e8 32 fc ff ff       	call   801cbd <syscall>
  80208b:	83 c4 18             	add    $0x18,%esp
	return ;
  80208e:	90                   	nop
}
  80208f:	c9                   	leave  
  802090:	c3                   	ret    

00802091 <chktst>:
void chktst(uint32 n)
{
  802091:	55                   	push   %ebp
  802092:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802094:	6a 00                	push   $0x0
  802096:	6a 00                	push   $0x0
  802098:	6a 00                	push   $0x0
  80209a:	6a 00                	push   $0x0
  80209c:	ff 75 08             	pushl  0x8(%ebp)
  80209f:	6a 22                	push   $0x22
  8020a1:	e8 17 fc ff ff       	call   801cbd <syscall>
  8020a6:	83 c4 18             	add    $0x18,%esp
	return ;
  8020a9:	90                   	nop
}
  8020aa:	c9                   	leave  
  8020ab:	c3                   	ret    

008020ac <inctst>:

void inctst()
{
  8020ac:	55                   	push   %ebp
  8020ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8020af:	6a 00                	push   $0x0
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 00                	push   $0x0
  8020b9:	6a 23                	push   $0x23
  8020bb:	e8 fd fb ff ff       	call   801cbd <syscall>
  8020c0:	83 c4 18             	add    $0x18,%esp
	return ;
  8020c3:	90                   	nop
}
  8020c4:	c9                   	leave  
  8020c5:	c3                   	ret    

008020c6 <gettst>:
uint32 gettst()
{
  8020c6:	55                   	push   %ebp
  8020c7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8020c9:	6a 00                	push   $0x0
  8020cb:	6a 00                	push   $0x0
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 00                	push   $0x0
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 24                	push   $0x24
  8020d5:	e8 e3 fb ff ff       	call   801cbd <syscall>
  8020da:	83 c4 18             	add    $0x18,%esp
}
  8020dd:	c9                   	leave  
  8020de:	c3                   	ret    

008020df <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8020df:	55                   	push   %ebp
  8020e0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8020e2:	6a 00                	push   $0x0
  8020e4:	6a 00                	push   $0x0
  8020e6:	6a 00                	push   $0x0
  8020e8:	6a 00                	push   $0x0
  8020ea:	6a 00                	push   $0x0
  8020ec:	6a 25                	push   $0x25
  8020ee:	e8 ca fb ff ff       	call   801cbd <syscall>
  8020f3:	83 c4 18             	add    $0x18,%esp
  8020f6:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8020fb:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802100:	c9                   	leave  
  802101:	c3                   	ret    

00802102 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802102:	55                   	push   %ebp
  802103:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802105:	8b 45 08             	mov    0x8(%ebp),%eax
  802108:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80210d:	6a 00                	push   $0x0
  80210f:	6a 00                	push   $0x0
  802111:	6a 00                	push   $0x0
  802113:	6a 00                	push   $0x0
  802115:	ff 75 08             	pushl  0x8(%ebp)
  802118:	6a 26                	push   $0x26
  80211a:	e8 9e fb ff ff       	call   801cbd <syscall>
  80211f:	83 c4 18             	add    $0x18,%esp
	return ;
  802122:	90                   	nop
}
  802123:	c9                   	leave  
  802124:	c3                   	ret    

00802125 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802125:	55                   	push   %ebp
  802126:	89 e5                	mov    %esp,%ebp
  802128:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802129:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80212c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80212f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802132:	8b 45 08             	mov    0x8(%ebp),%eax
  802135:	6a 00                	push   $0x0
  802137:	53                   	push   %ebx
  802138:	51                   	push   %ecx
  802139:	52                   	push   %edx
  80213a:	50                   	push   %eax
  80213b:	6a 27                	push   $0x27
  80213d:	e8 7b fb ff ff       	call   801cbd <syscall>
  802142:	83 c4 18             	add    $0x18,%esp
}
  802145:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802148:	c9                   	leave  
  802149:	c3                   	ret    

0080214a <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80214a:	55                   	push   %ebp
  80214b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80214d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802150:	8b 45 08             	mov    0x8(%ebp),%eax
  802153:	6a 00                	push   $0x0
  802155:	6a 00                	push   $0x0
  802157:	6a 00                	push   $0x0
  802159:	52                   	push   %edx
  80215a:	50                   	push   %eax
  80215b:	6a 28                	push   $0x28
  80215d:	e8 5b fb ff ff       	call   801cbd <syscall>
  802162:	83 c4 18             	add    $0x18,%esp
}
  802165:	c9                   	leave  
  802166:	c3                   	ret    

00802167 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802167:	55                   	push   %ebp
  802168:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80216a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80216d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802170:	8b 45 08             	mov    0x8(%ebp),%eax
  802173:	6a 00                	push   $0x0
  802175:	51                   	push   %ecx
  802176:	ff 75 10             	pushl  0x10(%ebp)
  802179:	52                   	push   %edx
  80217a:	50                   	push   %eax
  80217b:	6a 29                	push   $0x29
  80217d:	e8 3b fb ff ff       	call   801cbd <syscall>
  802182:	83 c4 18             	add    $0x18,%esp
}
  802185:	c9                   	leave  
  802186:	c3                   	ret    

00802187 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802187:	55                   	push   %ebp
  802188:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80218a:	6a 00                	push   $0x0
  80218c:	6a 00                	push   $0x0
  80218e:	ff 75 10             	pushl  0x10(%ebp)
  802191:	ff 75 0c             	pushl  0xc(%ebp)
  802194:	ff 75 08             	pushl  0x8(%ebp)
  802197:	6a 12                	push   $0x12
  802199:	e8 1f fb ff ff       	call   801cbd <syscall>
  80219e:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a1:	90                   	nop
}
  8021a2:	c9                   	leave  
  8021a3:	c3                   	ret    

008021a4 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8021a4:	55                   	push   %ebp
  8021a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8021a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ad:	6a 00                	push   $0x0
  8021af:	6a 00                	push   $0x0
  8021b1:	6a 00                	push   $0x0
  8021b3:	52                   	push   %edx
  8021b4:	50                   	push   %eax
  8021b5:	6a 2a                	push   $0x2a
  8021b7:	e8 01 fb ff ff       	call   801cbd <syscall>
  8021bc:	83 c4 18             	add    $0x18,%esp
	return;
  8021bf:	90                   	nop
}
  8021c0:	c9                   	leave  
  8021c1:	c3                   	ret    

008021c2 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8021c2:	55                   	push   %ebp
  8021c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8021c5:	6a 00                	push   $0x0
  8021c7:	6a 00                	push   $0x0
  8021c9:	6a 00                	push   $0x0
  8021cb:	6a 00                	push   $0x0
  8021cd:	6a 00                	push   $0x0
  8021cf:	6a 2b                	push   $0x2b
  8021d1:	e8 e7 fa ff ff       	call   801cbd <syscall>
  8021d6:	83 c4 18             	add    $0x18,%esp
}
  8021d9:	c9                   	leave  
  8021da:	c3                   	ret    

008021db <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8021db:	55                   	push   %ebp
  8021dc:	89 e5                	mov    %esp,%ebp
  8021de:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8021e1:	83 ec 04             	sub    $0x4,%esp
  8021e4:	68 d8 39 80 00       	push   $0x8039d8
  8021e9:	68 0a 01 00 00       	push   $0x10a
  8021ee:	68 e8 39 80 00       	push   $0x8039e8
  8021f3:	e8 2e 0d 00 00       	call   802f26 <_panic>

008021f8 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8021f8:	55                   	push   %ebp
  8021f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8021fb:	6a 00                	push   $0x0
  8021fd:	6a 00                	push   $0x0
  8021ff:	6a 00                	push   $0x0
  802201:	ff 75 0c             	pushl  0xc(%ebp)
  802204:	ff 75 08             	pushl  0x8(%ebp)
  802207:	6a 33                	push   $0x33
  802209:	e8 af fa ff ff       	call   801cbd <syscall>
  80220e:	83 c4 18             	add    $0x18,%esp
	return;
  802211:	90                   	nop
}
  802212:	c9                   	leave  
  802213:	c3                   	ret    

00802214 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802214:	55                   	push   %ebp
  802215:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802217:	6a 00                	push   $0x0
  802219:	6a 00                	push   $0x0
  80221b:	6a 00                	push   $0x0
  80221d:	ff 75 0c             	pushl  0xc(%ebp)
  802220:	ff 75 08             	pushl  0x8(%ebp)
  802223:	6a 34                	push   $0x34
  802225:	e8 93 fa ff ff       	call   801cbd <syscall>
  80222a:	83 c4 18             	add    $0x18,%esp
	return ;
  80222d:	90                   	nop
}
  80222e:	c9                   	leave  
  80222f:	c3                   	ret    

00802230 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802230:	55                   	push   %ebp
  802231:	89 e5                	mov    %esp,%ebp
  802233:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802236:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80223d:	eb 36                	jmp    802275 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80223f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802242:	c1 e0 04             	shl    $0x4,%eax
  802245:	05 60 40 80 00       	add    $0x804060,%eax
  80224a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802250:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802253:	c1 e0 04             	shl    $0x4,%eax
  802256:	05 64 40 80 00       	add    $0x804064,%eax
  80225b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802261:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802264:	c1 e0 04             	shl    $0x4,%eax
  802267:	05 6c 40 80 00       	add    $0x80406c,%eax
  80226c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802272:	ff 45 fc             	incl   -0x4(%ebp)
  802275:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802279:	7e c4                	jle    80223f <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80227b:	90                   	nop
  80227c:	c9                   	leave  
  80227d:	c3                   	ret    

0080227e <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80227e:	55                   	push   %ebp
  80227f:	89 e5                	mov    %esp,%ebp
  802281:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802284:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80228b:	eb 24                	jmp    8022b1 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80228d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802290:	c1 e0 04             	shl    $0x4,%eax
  802293:	05 6c 40 80 00       	add    $0x80406c,%eax
  802298:	8b 00                	mov    (%eax),%eax
  80229a:	83 ec 04             	sub    $0x4,%esp
  80229d:	50                   	push   %eax
  80229e:	ff 75 f4             	pushl  -0xc(%ebp)
  8022a1:	68 f8 39 80 00       	push   $0x8039f8
  8022a6:	e8 54 e3 ff ff       	call   8005ff <cprintf>
  8022ab:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8022ae:	ff 45 f4             	incl   -0xc(%ebp)
  8022b1:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8022b5:	7e d6                	jle    80228d <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8022b7:	90                   	nop
  8022b8:	c9                   	leave  
  8022b9:	c3                   	ret    

008022ba <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8022ba:	55                   	push   %ebp
  8022bb:	89 e5                	mov    %esp,%ebp
  8022bd:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8022c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c3:	83 e8 0a             	sub    $0xa,%eax
  8022c6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8022c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022cc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8022cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8022d2:	8a 00                	mov    (%eax),%al
  8022d4:	0f b6 c0             	movzbl %al,%eax
  8022d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8022da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022dd:	ba 01 00 00 00       	mov    $0x1,%edx
  8022e2:	88 c1                	mov    %al,%cl
  8022e4:	d3 e2                	shl    %cl,%edx
  8022e6:	89 d0                	mov    %edx,%eax

}
  8022e8:	c9                   	leave  
  8022e9:	c3                   	ret    

008022ea <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8022ea:	55                   	push   %ebp
  8022eb:	89 e5                	mov    %esp,%ebp
  8022ed:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8022f0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022f4:	75 0a                	jne    802300 <alloc_block+0x16>
  8022f6:	b8 00 00 00 00       	mov    $0x0,%eax
  8022fb:	e9 9e 04 00 00       	jmp    80279e <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802300:	8b 45 08             	mov    0x8(%ebp),%eax
  802303:	83 c0 0a             	add    $0xa,%eax
  802306:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802309:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802310:	eb 1e                	jmp    802330 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802312:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802315:	ba 01 00 00 00       	mov    $0x1,%edx
  80231a:	88 c1                	mov    %al,%cl
  80231c:	d3 e2                	shl    %cl,%edx
  80231e:	89 d0                	mov    %edx,%eax
  802320:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802323:	72 08                	jb     80232d <alloc_block+0x43>
			level=i;
  802325:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802328:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80232b:	eb 09                	jmp    802336 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80232d:	ff 45 f0             	incl   -0x10(%ebp)
  802330:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802334:	7e dc                	jle    802312 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802336:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80233d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802340:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802343:	eb 23                	jmp    802368 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802345:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802348:	c1 e0 04             	shl    $0x4,%eax
  80234b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802350:	8b 00                	mov    (%eax),%eax
  802352:	85 c0                	test   %eax,%eax
  802354:	74 0f                	je     802365 <alloc_block+0x7b>
			found = 1;
  802356:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80235d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802360:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802363:	eb 09                	jmp    80236e <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802365:	ff 45 e4             	incl   -0x1c(%ebp)
  802368:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80236c:	7e d7                	jle    802345 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80236e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802372:	0f 85 4e 03 00 00    	jne    8026c6 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802378:	e8 f7 f2 ff ff       	call   801674 <create_buddy_space>
  80237d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802380:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802384:	75 0a                	jne    802390 <alloc_block+0xa6>
  802386:	b8 00 00 00 00       	mov    $0x0,%eax
  80238b:	e9 0e 04 00 00       	jmp    80279e <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802390:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802393:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802396:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802399:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80239c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80239f:	05 00 08 00 00       	add    $0x800,%eax
  8023a4:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8023a7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8023aa:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8023ad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023b0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8023b4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023b7:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8023ba:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023bd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8023c1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023c4:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8023c7:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8023cb:	75 14                	jne    8023e1 <alloc_block+0xf7>
  8023cd:	83 ec 04             	sub    $0x4,%esp
  8023d0:	68 08 3a 80 00       	push   $0x803a08
  8023d5:	6a 5a                	push   $0x5a
  8023d7:	68 2b 3a 80 00       	push   $0x803a2b
  8023dc:	e8 45 0b 00 00       	call   802f26 <_panic>
  8023e1:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8023e7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023ea:	89 50 02             	mov    %edx,0x2(%eax)
  8023ed:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023f0:	8b 40 02             	mov    0x2(%eax),%eax
  8023f3:	85 c0                	test   %eax,%eax
  8023f5:	74 0d                	je     802404 <alloc_block+0x11a>
  8023f7:	a1 10 41 80 00       	mov    0x804110,%eax
  8023fc:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8023ff:	89 50 06             	mov    %edx,0x6(%eax)
  802402:	eb 08                	jmp    80240c <alloc_block+0x122>
  802404:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802407:	a3 14 41 80 00       	mov    %eax,0x804114
  80240c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80240f:	a3 10 41 80 00       	mov    %eax,0x804110
  802414:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802417:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80241e:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802423:	40                   	inc    %eax
  802424:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802429:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80242d:	75 14                	jne    802443 <alloc_block+0x159>
  80242f:	83 ec 04             	sub    $0x4,%esp
  802432:	68 08 3a 80 00       	push   $0x803a08
  802437:	6a 5b                	push   $0x5b
  802439:	68 2b 3a 80 00       	push   $0x803a2b
  80243e:	e8 e3 0a 00 00       	call   802f26 <_panic>
  802443:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802449:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80244c:	89 50 02             	mov    %edx,0x2(%eax)
  80244f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802452:	8b 40 02             	mov    0x2(%eax),%eax
  802455:	85 c0                	test   %eax,%eax
  802457:	74 0d                	je     802466 <alloc_block+0x17c>
  802459:	a1 10 41 80 00       	mov    0x804110,%eax
  80245e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802461:	89 50 06             	mov    %edx,0x6(%eax)
  802464:	eb 08                	jmp    80246e <alloc_block+0x184>
  802466:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802469:	a3 14 41 80 00       	mov    %eax,0x804114
  80246e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802471:	a3 10 41 80 00       	mov    %eax,0x804110
  802476:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802479:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802480:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802485:	40                   	inc    %eax
  802486:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  80248b:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802492:	e9 2f 02 00 00       	jmp    8026c6 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802497:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80249a:	c1 e0 04             	shl    $0x4,%eax
  80249d:	05 60 40 80 00       	add    $0x804060,%eax
  8024a2:	8b 00                	mov    (%eax),%eax
  8024a4:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8024a7:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8024ab:	75 14                	jne    8024c1 <alloc_block+0x1d7>
  8024ad:	83 ec 04             	sub    $0x4,%esp
  8024b0:	68 43 3a 80 00       	push   $0x803a43
  8024b5:	6a 62                	push   $0x62
  8024b7:	68 2b 3a 80 00       	push   $0x803a2b
  8024bc:	e8 65 0a 00 00       	call   802f26 <_panic>
  8024c1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024c4:	8b 40 02             	mov    0x2(%eax),%eax
  8024c7:	85 c0                	test   %eax,%eax
  8024c9:	74 11                	je     8024dc <alloc_block+0x1f2>
  8024cb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024ce:	8b 40 02             	mov    0x2(%eax),%eax
  8024d1:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8024d4:	8b 52 06             	mov    0x6(%edx),%edx
  8024d7:	89 50 06             	mov    %edx,0x6(%eax)
  8024da:	eb 14                	jmp    8024f0 <alloc_block+0x206>
  8024dc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024df:	8b 40 06             	mov    0x6(%eax),%eax
  8024e2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8024e5:	c1 e2 04             	shl    $0x4,%edx
  8024e8:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8024ee:	89 02                	mov    %eax,(%edx)
  8024f0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024f3:	8b 40 06             	mov    0x6(%eax),%eax
  8024f6:	85 c0                	test   %eax,%eax
  8024f8:	74 11                	je     80250b <alloc_block+0x221>
  8024fa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024fd:	8b 40 06             	mov    0x6(%eax),%eax
  802500:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802503:	8b 52 02             	mov    0x2(%edx),%edx
  802506:	89 50 02             	mov    %edx,0x2(%eax)
  802509:	eb 14                	jmp    80251f <alloc_block+0x235>
  80250b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80250e:	8b 40 02             	mov    0x2(%eax),%eax
  802511:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802514:	c1 e2 04             	shl    $0x4,%edx
  802517:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80251d:	89 02                	mov    %eax,(%edx)
  80251f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802522:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802529:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80252c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802533:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802536:	c1 e0 04             	shl    $0x4,%eax
  802539:	05 6c 40 80 00       	add    $0x80406c,%eax
  80253e:	8b 00                	mov    (%eax),%eax
  802540:	8d 50 ff             	lea    -0x1(%eax),%edx
  802543:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802546:	c1 e0 04             	shl    $0x4,%eax
  802549:	05 6c 40 80 00       	add    $0x80406c,%eax
  80254e:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802550:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802553:	48                   	dec    %eax
  802554:	ba 01 00 00 00       	mov    $0x1,%edx
  802559:	88 c1                	mov    %al,%cl
  80255b:	d3 e2                	shl    %cl,%edx
  80255d:	89 d0                	mov    %edx,%eax
  80255f:	89 c2                	mov    %eax,%edx
  802561:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802564:	31 d0                	xor    %edx,%eax
  802566:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802569:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80256c:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80256f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802572:	8d 50 ff             	lea    -0x1(%eax),%edx
  802575:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802578:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80257a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80257d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802581:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802584:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802588:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80258b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80258e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802591:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802593:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802597:	75 14                	jne    8025ad <alloc_block+0x2c3>
  802599:	83 ec 04             	sub    $0x4,%esp
  80259c:	68 08 3a 80 00       	push   $0x803a08
  8025a1:	6a 69                	push   $0x69
  8025a3:	68 2b 3a 80 00       	push   $0x803a2b
  8025a8:	e8 79 09 00 00       	call   802f26 <_panic>
  8025ad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b0:	48                   	dec    %eax
  8025b1:	c1 e0 04             	shl    $0x4,%eax
  8025b4:	05 60 40 80 00       	add    $0x804060,%eax
  8025b9:	8b 10                	mov    (%eax),%edx
  8025bb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025be:	89 50 02             	mov    %edx,0x2(%eax)
  8025c1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025c4:	8b 40 02             	mov    0x2(%eax),%eax
  8025c7:	85 c0                	test   %eax,%eax
  8025c9:	74 16                	je     8025e1 <alloc_block+0x2f7>
  8025cb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ce:	48                   	dec    %eax
  8025cf:	c1 e0 04             	shl    $0x4,%eax
  8025d2:	05 60 40 80 00       	add    $0x804060,%eax
  8025d7:	8b 00                	mov    (%eax),%eax
  8025d9:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8025dc:	89 50 06             	mov    %edx,0x6(%eax)
  8025df:	eb 12                	jmp    8025f3 <alloc_block+0x309>
  8025e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025e4:	48                   	dec    %eax
  8025e5:	c1 e0 04             	shl    $0x4,%eax
  8025e8:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8025ee:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025f1:	89 02                	mov    %eax,(%edx)
  8025f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f6:	48                   	dec    %eax
  8025f7:	c1 e0 04             	shl    $0x4,%eax
  8025fa:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802600:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802603:	89 02                	mov    %eax,(%edx)
  802605:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802608:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80260f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802612:	48                   	dec    %eax
  802613:	89 c2                	mov    %eax,%edx
  802615:	c1 e2 04             	shl    $0x4,%edx
  802618:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80261e:	8b 12                	mov    (%edx),%edx
  802620:	42                   	inc    %edx
  802621:	c1 e0 04             	shl    $0x4,%eax
  802624:	05 6c 40 80 00       	add    $0x80406c,%eax
  802629:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  80262b:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80262f:	75 14                	jne    802645 <alloc_block+0x35b>
  802631:	83 ec 04             	sub    $0x4,%esp
  802634:	68 08 3a 80 00       	push   $0x803a08
  802639:	6a 6a                	push   $0x6a
  80263b:	68 2b 3a 80 00       	push   $0x803a2b
  802640:	e8 e1 08 00 00       	call   802f26 <_panic>
  802645:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802648:	48                   	dec    %eax
  802649:	c1 e0 04             	shl    $0x4,%eax
  80264c:	05 60 40 80 00       	add    $0x804060,%eax
  802651:	8b 10                	mov    (%eax),%edx
  802653:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802656:	89 50 02             	mov    %edx,0x2(%eax)
  802659:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80265c:	8b 40 02             	mov    0x2(%eax),%eax
  80265f:	85 c0                	test   %eax,%eax
  802661:	74 16                	je     802679 <alloc_block+0x38f>
  802663:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802666:	48                   	dec    %eax
  802667:	c1 e0 04             	shl    $0x4,%eax
  80266a:	05 60 40 80 00       	add    $0x804060,%eax
  80266f:	8b 00                	mov    (%eax),%eax
  802671:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802674:	89 50 06             	mov    %edx,0x6(%eax)
  802677:	eb 12                	jmp    80268b <alloc_block+0x3a1>
  802679:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80267c:	48                   	dec    %eax
  80267d:	c1 e0 04             	shl    $0x4,%eax
  802680:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802686:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802689:	89 02                	mov    %eax,(%edx)
  80268b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268e:	48                   	dec    %eax
  80268f:	c1 e0 04             	shl    $0x4,%eax
  802692:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802698:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80269b:	89 02                	mov    %eax,(%edx)
  80269d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026a0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026aa:	48                   	dec    %eax
  8026ab:	89 c2                	mov    %eax,%edx
  8026ad:	c1 e2 04             	shl    $0x4,%edx
  8026b0:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8026b6:	8b 12                	mov    (%edx),%edx
  8026b8:	42                   	inc    %edx
  8026b9:	c1 e0 04             	shl    $0x4,%eax
  8026bc:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026c1:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8026c3:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8026c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026c9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8026cc:	0f 87 c5 fd ff ff    	ja     802497 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8026d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026d5:	c1 e0 04             	shl    $0x4,%eax
  8026d8:	05 60 40 80 00       	add    $0x804060,%eax
  8026dd:	8b 00                	mov    (%eax),%eax
  8026df:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8026e2:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8026e6:	75 14                	jne    8026fc <alloc_block+0x412>
  8026e8:	83 ec 04             	sub    $0x4,%esp
  8026eb:	68 43 3a 80 00       	push   $0x803a43
  8026f0:	6a 6e                	push   $0x6e
  8026f2:	68 2b 3a 80 00       	push   $0x803a2b
  8026f7:	e8 2a 08 00 00       	call   802f26 <_panic>
  8026fc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026ff:	8b 40 02             	mov    0x2(%eax),%eax
  802702:	85 c0                	test   %eax,%eax
  802704:	74 11                	je     802717 <alloc_block+0x42d>
  802706:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802709:	8b 40 02             	mov    0x2(%eax),%eax
  80270c:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80270f:	8b 52 06             	mov    0x6(%edx),%edx
  802712:	89 50 06             	mov    %edx,0x6(%eax)
  802715:	eb 14                	jmp    80272b <alloc_block+0x441>
  802717:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80271a:	8b 40 06             	mov    0x6(%eax),%eax
  80271d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802720:	c1 e2 04             	shl    $0x4,%edx
  802723:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802729:	89 02                	mov    %eax,(%edx)
  80272b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80272e:	8b 40 06             	mov    0x6(%eax),%eax
  802731:	85 c0                	test   %eax,%eax
  802733:	74 11                	je     802746 <alloc_block+0x45c>
  802735:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802738:	8b 40 06             	mov    0x6(%eax),%eax
  80273b:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80273e:	8b 52 02             	mov    0x2(%edx),%edx
  802741:	89 50 02             	mov    %edx,0x2(%eax)
  802744:	eb 14                	jmp    80275a <alloc_block+0x470>
  802746:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802749:	8b 40 02             	mov    0x2(%eax),%eax
  80274c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80274f:	c1 e2 04             	shl    $0x4,%edx
  802752:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802758:	89 02                	mov    %eax,(%edx)
  80275a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80275d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802764:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802767:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80276e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802771:	c1 e0 04             	shl    $0x4,%eax
  802774:	05 6c 40 80 00       	add    $0x80406c,%eax
  802779:	8b 00                	mov    (%eax),%eax
  80277b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80277e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802781:	c1 e0 04             	shl    $0x4,%eax
  802784:	05 6c 40 80 00       	add    $0x80406c,%eax
  802789:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80278b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80278e:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802792:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802795:	83 c0 0a             	add    $0xa,%eax
  802798:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80279b:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80279e:	c9                   	leave  
  80279f:	c3                   	ret    

008027a0 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8027a0:	55                   	push   %ebp
  8027a1:	89 e5                	mov    %esp,%ebp
  8027a3:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8027a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a9:	83 e8 0a             	sub    $0xa,%eax
  8027ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8027af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8027b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027b8:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8027bc:	e9 1a 01 00 00       	jmp    8028db <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8027c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027c4:	83 c0 0a             	add    $0xa,%eax
  8027c7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8027ca:	ff 75 ec             	pushl  -0x14(%ebp)
  8027cd:	e8 e8 fa ff ff       	call   8022ba <get_block_size>
  8027d2:	83 c4 04             	add    $0x4,%esp
  8027d5:	33 45 f4             	xor    -0xc(%ebp),%eax
  8027d8:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8027db:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027de:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8027e1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027e4:	8a 40 01             	mov    0x1(%eax),%al
  8027e7:	3c 01                	cmp    $0x1,%al
  8027e9:	0f 85 f9 00 00 00    	jne    8028e8 <free_block+0x148>
  8027ef:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027f2:	8a 10                	mov    (%eax),%dl
  8027f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027f7:	8a 00                	mov    (%eax),%al
  8027f9:	38 c2                	cmp    %al,%dl
  8027fb:	0f 85 e7 00 00 00    	jne    8028e8 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802801:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802804:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802807:	73 06                	jae    80280f <free_block+0x6f>
  802809:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80280c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80280f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802813:	75 17                	jne    80282c <free_block+0x8c>
  802815:	83 ec 04             	sub    $0x4,%esp
  802818:	68 43 3a 80 00       	push   $0x803a43
  80281d:	68 83 00 00 00       	push   $0x83
  802822:	68 2b 3a 80 00       	push   $0x803a2b
  802827:	e8 fa 06 00 00       	call   802f26 <_panic>
  80282c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80282f:	8b 40 02             	mov    0x2(%eax),%eax
  802832:	85 c0                	test   %eax,%eax
  802834:	74 11                	je     802847 <free_block+0xa7>
  802836:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802839:	8b 40 02             	mov    0x2(%eax),%eax
  80283c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80283f:	8b 52 06             	mov    0x6(%edx),%edx
  802842:	89 50 06             	mov    %edx,0x6(%eax)
  802845:	eb 19                	jmp    802860 <free_block+0xc0>
  802847:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80284a:	8a 00                	mov    (%eax),%al
  80284c:	0f b6 d0             	movzbl %al,%edx
  80284f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802852:	8b 40 06             	mov    0x6(%eax),%eax
  802855:	c1 e2 04             	shl    $0x4,%edx
  802858:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80285e:	89 02                	mov    %eax,(%edx)
  802860:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802863:	8b 40 06             	mov    0x6(%eax),%eax
  802866:	85 c0                	test   %eax,%eax
  802868:	74 11                	je     80287b <free_block+0xdb>
  80286a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80286d:	8b 40 06             	mov    0x6(%eax),%eax
  802870:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802873:	8b 52 02             	mov    0x2(%edx),%edx
  802876:	89 50 02             	mov    %edx,0x2(%eax)
  802879:	eb 19                	jmp    802894 <free_block+0xf4>
  80287b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80287e:	8a 00                	mov    (%eax),%al
  802880:	0f b6 d0             	movzbl %al,%edx
  802883:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802886:	8b 40 02             	mov    0x2(%eax),%eax
  802889:	c1 e2 04             	shl    $0x4,%edx
  80288c:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802892:	89 02                	mov    %eax,(%edx)
  802894:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802897:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80289e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028a1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028a8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ab:	8a 00                	mov    (%eax),%al
  8028ad:	0f b6 c0             	movzbl %al,%eax
  8028b0:	89 c2                	mov    %eax,%edx
  8028b2:	c1 e2 04             	shl    $0x4,%edx
  8028b5:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8028bb:	8b 12                	mov    (%edx),%edx
  8028bd:	4a                   	dec    %edx
  8028be:	c1 e0 04             	shl    $0x4,%eax
  8028c1:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028c6:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8028c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8028ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028d1:	8a 00                	mov    (%eax),%al
  8028d3:	8d 50 01             	lea    0x1(%eax),%edx
  8028d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d9:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8028db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028de:	8a 00                	mov    (%eax),%al
  8028e0:	3c 0b                	cmp    $0xb,%al
  8028e2:	0f 86 d9 fe ff ff    	jbe    8027c1 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8028e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028eb:	8a 00                	mov    (%eax),%al
  8028ed:	3c 0b                	cmp    $0xb,%al
  8028ef:	76 1c                	jbe    80290d <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028f4:	83 c0 0a             	add    $0xa,%eax
  8028f7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8028fa:	83 ec 0c             	sub    $0xc,%esp
  8028fd:	ff 75 e0             	pushl  -0x20(%ebp)
  802900:	e8 b9 ed ff ff       	call   8016be <delete_buddy_space>
  802905:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802908:	e9 af 00 00 00       	jmp    8029bc <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80290d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802911:	75 17                	jne    80292a <free_block+0x18a>
  802913:	83 ec 04             	sub    $0x4,%esp
  802916:	68 08 3a 80 00       	push   $0x803a08
  80291b:	68 8d 00 00 00       	push   $0x8d
  802920:	68 2b 3a 80 00       	push   $0x803a2b
  802925:	e8 fc 05 00 00       	call   802f26 <_panic>
  80292a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80292d:	8a 00                	mov    (%eax),%al
  80292f:	0f b6 c0             	movzbl %al,%eax
  802932:	c1 e0 04             	shl    $0x4,%eax
  802935:	05 60 40 80 00       	add    $0x804060,%eax
  80293a:	8b 10                	mov    (%eax),%edx
  80293c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80293f:	89 50 02             	mov    %edx,0x2(%eax)
  802942:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802945:	8b 40 02             	mov    0x2(%eax),%eax
  802948:	85 c0                	test   %eax,%eax
  80294a:	74 1a                	je     802966 <free_block+0x1c6>
  80294c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80294f:	8a 00                	mov    (%eax),%al
  802951:	0f b6 c0             	movzbl %al,%eax
  802954:	c1 e0 04             	shl    $0x4,%eax
  802957:	05 60 40 80 00       	add    $0x804060,%eax
  80295c:	8b 00                	mov    (%eax),%eax
  80295e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802961:	89 50 06             	mov    %edx,0x6(%eax)
  802964:	eb 16                	jmp    80297c <free_block+0x1dc>
  802966:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802969:	8a 00                	mov    (%eax),%al
  80296b:	0f b6 c0             	movzbl %al,%eax
  80296e:	c1 e0 04             	shl    $0x4,%eax
  802971:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802977:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80297a:	89 02                	mov    %eax,(%edx)
  80297c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80297f:	8a 00                	mov    (%eax),%al
  802981:	0f b6 c0             	movzbl %al,%eax
  802984:	c1 e0 04             	shl    $0x4,%eax
  802987:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80298d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802990:	89 02                	mov    %eax,(%edx)
  802992:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802995:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80299c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80299f:	8a 00                	mov    (%eax),%al
  8029a1:	0f b6 c0             	movzbl %al,%eax
  8029a4:	89 c2                	mov    %eax,%edx
  8029a6:	c1 e2 04             	shl    $0x4,%edx
  8029a9:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8029af:	8b 12                	mov    (%edx),%edx
  8029b1:	42                   	inc    %edx
  8029b2:	c1 e0 04             	shl    $0x4,%eax
  8029b5:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029ba:	89 10                	mov    %edx,(%eax)
}
  8029bc:	90                   	nop
  8029bd:	c9                   	leave  
  8029be:	c3                   	ret    

008029bf <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8029bf:	55                   	push   %ebp
  8029c0:	89 e5                	mov    %esp,%ebp
  8029c2:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  8029c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c8:	83 e8 0a             	sub    $0xa,%eax
  8029cb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  8029ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029d1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8029d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029d7:	83 c0 0a             	add    $0xa,%eax
  8029da:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8029dd:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8029e4:	eb 1e                	jmp    802a04 <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  8029e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e9:	ba 01 00 00 00       	mov    $0x1,%edx
  8029ee:	88 c1                	mov    %al,%cl
  8029f0:	d3 e2                	shl    %cl,%edx
  8029f2:	89 d0                	mov    %edx,%eax
  8029f4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8029f7:	72 08                	jb     802a01 <realloc_block+0x42>
			needed_level=i;
  8029f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8029ff:	eb 09                	jmp    802a0a <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802a01:	ff 45 f0             	incl   -0x10(%ebp)
  802a04:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a08:	7e dc                	jle    8029e6 <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  802a0a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a0d:	8a 00                	mov    (%eax),%al
  802a0f:	0f b6 c0             	movzbl %al,%eax
  802a12:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802a15:	0f 8c 0b 01 00 00    	jl     802b26 <realloc_block+0x167>
		while(cur->level>needed_level){
  802a1b:	e9 ed 00 00 00       	jmp    802b0d <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  802a20:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a23:	8a 00                	mov    (%eax),%al
  802a25:	0f b6 c0             	movzbl %al,%eax
  802a28:	48                   	dec    %eax
  802a29:	ba 01 00 00 00       	mov    $0x1,%edx
  802a2e:	88 c1                	mov    %al,%cl
  802a30:	d3 e2                	shl    %cl,%edx
  802a32:	89 d0                	mov    %edx,%eax
  802a34:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802a37:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802a3a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a3d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802a40:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a43:	8a 00                	mov    (%eax),%al
  802a45:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a48:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a4b:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802a4d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a50:	8a 10                	mov    (%eax),%dl
  802a52:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a55:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802a57:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a5a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802a5e:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802a62:	75 17                	jne    802a7b <realloc_block+0xbc>
  802a64:	83 ec 04             	sub    $0x4,%esp
  802a67:	68 08 3a 80 00       	push   $0x803a08
  802a6c:	68 ae 00 00 00       	push   $0xae
  802a71:	68 2b 3a 80 00       	push   $0x803a2b
  802a76:	e8 ab 04 00 00       	call   802f26 <_panic>
  802a7b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a7e:	8a 00                	mov    (%eax),%al
  802a80:	0f b6 c0             	movzbl %al,%eax
  802a83:	c1 e0 04             	shl    $0x4,%eax
  802a86:	05 60 40 80 00       	add    $0x804060,%eax
  802a8b:	8b 10                	mov    (%eax),%edx
  802a8d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a90:	89 50 02             	mov    %edx,0x2(%eax)
  802a93:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a96:	8b 40 02             	mov    0x2(%eax),%eax
  802a99:	85 c0                	test   %eax,%eax
  802a9b:	74 1a                	je     802ab7 <realloc_block+0xf8>
  802a9d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802aa0:	8a 00                	mov    (%eax),%al
  802aa2:	0f b6 c0             	movzbl %al,%eax
  802aa5:	c1 e0 04             	shl    $0x4,%eax
  802aa8:	05 60 40 80 00       	add    $0x804060,%eax
  802aad:	8b 00                	mov    (%eax),%eax
  802aaf:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ab2:	89 50 06             	mov    %edx,0x6(%eax)
  802ab5:	eb 16                	jmp    802acd <realloc_block+0x10e>
  802ab7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802aba:	8a 00                	mov    (%eax),%al
  802abc:	0f b6 c0             	movzbl %al,%eax
  802abf:	c1 e0 04             	shl    $0x4,%eax
  802ac2:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802ac8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802acb:	89 02                	mov    %eax,(%edx)
  802acd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ad0:	8a 00                	mov    (%eax),%al
  802ad2:	0f b6 c0             	movzbl %al,%eax
  802ad5:	c1 e0 04             	shl    $0x4,%eax
  802ad8:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802ade:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ae1:	89 02                	mov    %eax,(%edx)
  802ae3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ae6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802aed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802af0:	8a 00                	mov    (%eax),%al
  802af2:	0f b6 c0             	movzbl %al,%eax
  802af5:	89 c2                	mov    %eax,%edx
  802af7:	c1 e2 04             	shl    $0x4,%edx
  802afa:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b00:	8b 12                	mov    (%edx),%edx
  802b02:	42                   	inc    %edx
  802b03:	c1 e0 04             	shl    $0x4,%eax
  802b06:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b0b:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802b0d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b10:	8a 00                	mov    (%eax),%al
  802b12:	0f b6 c0             	movzbl %al,%eax
  802b15:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b18:	0f 8f 02 ff ff ff    	jg     802a20 <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802b1e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b21:	e9 11 02 00 00       	jmp    802d37 <realloc_block+0x378>
	}
	uint32 check_address=address;
  802b26:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b29:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802b2c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b2f:	8a 00                	mov    (%eax),%al
  802b31:	0f b6 c0             	movzbl %al,%eax
  802b34:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802b37:	eb 42                	jmp    802b7b <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802b39:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b3c:	ba 01 00 00 00       	mov    $0x1,%edx
  802b41:	88 c1                	mov    %al,%cl
  802b43:	d3 e2                	shl    %cl,%edx
  802b45:	89 d0                	mov    %edx,%eax
  802b47:	33 45 ec             	xor    -0x14(%ebp),%eax
  802b4a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802b4d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b50:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802b53:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b56:	8a 40 01             	mov    0x1(%eax),%al
  802b59:	3c 01                	cmp    $0x1,%al
  802b5b:	75 26                	jne    802b83 <realloc_block+0x1c4>
  802b5d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b60:	8a 00                	mov    (%eax),%al
  802b62:	0f b6 c0             	movzbl %al,%eax
  802b65:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802b68:	75 19                	jne    802b83 <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  802b6a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b6d:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802b70:	73 06                	jae    802b78 <realloc_block+0x1b9>
  802b72:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b75:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802b78:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802b7b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b7e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b81:	7c b6                	jl     802b39 <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802b83:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b86:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b89:	0f 85 56 01 00 00    	jne    802ce5 <realloc_block+0x326>
		check_address=address;
  802b8f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b92:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802b95:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b98:	8a 00                	mov    (%eax),%al
  802b9a:	0f b6 c0             	movzbl %al,%eax
  802b9d:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802ba0:	e9 e4 00 00 00       	jmp    802c89 <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802ba5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ba8:	ba 01 00 00 00       	mov    $0x1,%edx
  802bad:	88 c1                	mov    %al,%cl
  802baf:	d3 e2                	shl    %cl,%edx
  802bb1:	89 d0                	mov    %edx,%eax
  802bb3:	33 45 ec             	xor    -0x14(%ebp),%eax
  802bb6:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802bb9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bbc:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802bbf:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802bc3:	75 17                	jne    802bdc <realloc_block+0x21d>
  802bc5:	83 ec 04             	sub    $0x4,%esp
  802bc8:	68 43 3a 80 00       	push   $0x803a43
  802bcd:	68 c4 00 00 00       	push   $0xc4
  802bd2:	68 2b 3a 80 00       	push   $0x803a2b
  802bd7:	e8 4a 03 00 00       	call   802f26 <_panic>
  802bdc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bdf:	8b 40 02             	mov    0x2(%eax),%eax
  802be2:	85 c0                	test   %eax,%eax
  802be4:	74 11                	je     802bf7 <realloc_block+0x238>
  802be6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802be9:	8b 40 02             	mov    0x2(%eax),%eax
  802bec:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802bef:	8b 52 06             	mov    0x6(%edx),%edx
  802bf2:	89 50 06             	mov    %edx,0x6(%eax)
  802bf5:	eb 19                	jmp    802c10 <realloc_block+0x251>
  802bf7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bfa:	8a 00                	mov    (%eax),%al
  802bfc:	0f b6 d0             	movzbl %al,%edx
  802bff:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c02:	8b 40 06             	mov    0x6(%eax),%eax
  802c05:	c1 e2 04             	shl    $0x4,%edx
  802c08:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802c0e:	89 02                	mov    %eax,(%edx)
  802c10:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c13:	8b 40 06             	mov    0x6(%eax),%eax
  802c16:	85 c0                	test   %eax,%eax
  802c18:	74 11                	je     802c2b <realloc_block+0x26c>
  802c1a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c1d:	8b 40 06             	mov    0x6(%eax),%eax
  802c20:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802c23:	8b 52 02             	mov    0x2(%edx),%edx
  802c26:	89 50 02             	mov    %edx,0x2(%eax)
  802c29:	eb 19                	jmp    802c44 <realloc_block+0x285>
  802c2b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c2e:	8a 00                	mov    (%eax),%al
  802c30:	0f b6 d0             	movzbl %al,%edx
  802c33:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c36:	8b 40 02             	mov    0x2(%eax),%eax
  802c39:	c1 e2 04             	shl    $0x4,%edx
  802c3c:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802c42:	89 02                	mov    %eax,(%edx)
  802c44:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c47:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c4e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c51:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c58:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c5b:	8a 00                	mov    (%eax),%al
  802c5d:	0f b6 c0             	movzbl %al,%eax
  802c60:	89 c2                	mov    %eax,%edx
  802c62:	c1 e2 04             	shl    $0x4,%edx
  802c65:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802c6b:	8b 12                	mov    (%edx),%edx
  802c6d:	4a                   	dec    %edx
  802c6e:	c1 e0 04             	shl    $0x4,%eax
  802c71:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c76:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802c78:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c7b:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c7e:	73 06                	jae    802c86 <realloc_block+0x2c7>
  802c80:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c83:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c86:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802c89:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c8c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c8f:	0f 8c 10 ff ff ff    	jl     802ba5 <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802c95:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c98:	83 c0 0a             	add    $0xa,%eax
  802c9b:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802c9e:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca1:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802ca4:	74 23                	je     802cc9 <realloc_block+0x30a>
  802ca6:	83 ec 0c             	sub    $0xc,%esp
  802ca9:	ff 75 08             	pushl  0x8(%ebp)
  802cac:	e8 09 f6 ff ff       	call   8022ba <get_block_size>
  802cb1:	83 c4 10             	add    $0x10,%esp
  802cb4:	83 e8 0a             	sub    $0xa,%eax
  802cb7:	83 ec 04             	sub    $0x4,%esp
  802cba:	50                   	push   %eax
  802cbb:	ff 75 08             	pushl  0x8(%ebp)
  802cbe:	ff 75 c0             	pushl  -0x40(%ebp)
  802cc1:	e8 1b e3 ff ff       	call   800fe1 <memmove>
  802cc6:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802cc9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ccc:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802ccf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cd2:	88 c2                	mov    %al,%dl
  802cd4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cd7:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802cd9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cdc:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802ce0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ce3:	eb 52                	jmp    802d37 <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  802ce5:	83 ec 0c             	sub    $0xc,%esp
  802ce8:	ff 75 0c             	pushl  0xc(%ebp)
  802ceb:	e8 fa f5 ff ff       	call   8022ea <alloc_block>
  802cf0:	83 c4 10             	add    $0x10,%esp
  802cf3:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802cf6:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802cfa:	74 36                	je     802d32 <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802cfc:	83 ec 0c             	sub    $0xc,%esp
  802cff:	ff 75 08             	pushl  0x8(%ebp)
  802d02:	e8 b3 f5 ff ff       	call   8022ba <get_block_size>
  802d07:	83 c4 10             	add    $0x10,%esp
  802d0a:	83 e8 0a             	sub    $0xa,%eax
  802d0d:	83 ec 04             	sub    $0x4,%esp
  802d10:	50                   	push   %eax
  802d11:	ff 75 08             	pushl  0x8(%ebp)
  802d14:	ff 75 b8             	pushl  -0x48(%ebp)
  802d17:	e8 4d e2 ff ff       	call   800f69 <memcpy>
  802d1c:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802d1f:	83 ec 0c             	sub    $0xc,%esp
  802d22:	ff 75 08             	pushl  0x8(%ebp)
  802d25:	e8 76 fa ff ff       	call   8027a0 <free_block>
  802d2a:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802d2d:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802d30:	eb 05                	jmp    802d37 <realloc_block+0x378>
	}
	return NULL;
  802d32:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802d37:	c9                   	leave  
  802d38:	c3                   	ret    

00802d39 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802d39:	55                   	push   %ebp
  802d3a:	89 e5                	mov    %esp,%ebp
  802d3c:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802d3f:	83 ec 04             	sub    $0x4,%esp
  802d42:	68 64 3a 80 00       	push   $0x803a64
  802d47:	6a 07                	push   $0x7
  802d49:	68 93 3a 80 00       	push   $0x803a93
  802d4e:	e8 d3 01 00 00       	call   802f26 <_panic>

00802d53 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802d53:	55                   	push   %ebp
  802d54:	89 e5                	mov    %esp,%ebp
  802d56:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802d59:	83 ec 04             	sub    $0x4,%esp
  802d5c:	68 a4 3a 80 00       	push   $0x803aa4
  802d61:	6a 0b                	push   $0xb
  802d63:	68 93 3a 80 00       	push   $0x803a93
  802d68:	e8 b9 01 00 00       	call   802f26 <_panic>

00802d6d <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802d6d:	55                   	push   %ebp
  802d6e:	89 e5                	mov    %esp,%ebp
  802d70:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802d73:	83 ec 04             	sub    $0x4,%esp
  802d76:	68 d0 3a 80 00       	push   $0x803ad0
  802d7b:	6a 10                	push   $0x10
  802d7d:	68 93 3a 80 00       	push   $0x803a93
  802d82:	e8 9f 01 00 00       	call   802f26 <_panic>

00802d87 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802d87:	55                   	push   %ebp
  802d88:	89 e5                	mov    %esp,%ebp
  802d8a:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802d8d:	83 ec 04             	sub    $0x4,%esp
  802d90:	68 00 3b 80 00       	push   $0x803b00
  802d95:	6a 15                	push   $0x15
  802d97:	68 93 3a 80 00       	push   $0x803a93
  802d9c:	e8 85 01 00 00       	call   802f26 <_panic>

00802da1 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802da1:	55                   	push   %ebp
  802da2:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802da4:	8b 45 08             	mov    0x8(%ebp),%eax
  802da7:	8b 40 10             	mov    0x10(%eax),%eax
}
  802daa:	5d                   	pop    %ebp
  802dab:	c3                   	ret    

00802dac <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  802dac:	55                   	push   %ebp
  802dad:	89 e5                	mov    %esp,%ebp
  802daf:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802db2:	8b 55 08             	mov    0x8(%ebp),%edx
  802db5:	89 d0                	mov    %edx,%eax
  802db7:	c1 e0 02             	shl    $0x2,%eax
  802dba:	01 d0                	add    %edx,%eax
  802dbc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dc3:	01 d0                	add    %edx,%eax
  802dc5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dcc:	01 d0                	add    %edx,%eax
  802dce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dd5:	01 d0                	add    %edx,%eax
  802dd7:	c1 e0 04             	shl    $0x4,%eax
  802dda:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  802ddd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802de4:	0f 31                	rdtsc  
  802de6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802de9:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802dec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802def:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802df2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802df5:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802df8:	eb 46                	jmp    802e40 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802dfa:	0f 31                	rdtsc  
  802dfc:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802dff:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802e02:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802e05:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802e08:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802e0b:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  802e0e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802e11:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e14:	29 c2                	sub    %eax,%edx
  802e16:	89 d0                	mov    %edx,%eax
  802e18:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  802e1b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e21:	89 d1                	mov    %edx,%ecx
  802e23:	29 c1                	sub    %eax,%ecx
  802e25:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802e28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e2b:	39 c2                	cmp    %eax,%edx
  802e2d:	0f 97 c0             	seta   %al
  802e30:	0f b6 c0             	movzbl %al,%eax
  802e33:	29 c1                	sub    %eax,%ecx
  802e35:	89 c8                	mov    %ecx,%eax
  802e37:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  802e3a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802e3d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802e40:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e43:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802e46:	72 b2                	jb     802dfa <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  802e48:	90                   	nop
  802e49:	c9                   	leave  
  802e4a:	c3                   	ret    

00802e4b <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  802e4b:	55                   	push   %ebp
  802e4c:	89 e5                	mov    %esp,%ebp
  802e4e:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  802e51:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  802e58:	eb 03                	jmp    802e5d <busy_wait+0x12>
  802e5a:	ff 45 fc             	incl   -0x4(%ebp)
  802e5d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e60:	3b 45 08             	cmp    0x8(%ebp),%eax
  802e63:	72 f5                	jb     802e5a <busy_wait+0xf>
	return i;
  802e65:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802e68:	c9                   	leave  
  802e69:	c3                   	ret    

00802e6a <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802e6a:	55                   	push   %ebp
  802e6b:	89 e5                	mov    %esp,%ebp
  802e6d:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802e70:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e74:	74 1c                	je     802e92 <init_uspinlock+0x28>
  802e76:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802e7a:	74 16                	je     802e92 <init_uspinlock+0x28>
  802e7c:	68 30 3b 80 00       	push   $0x803b30
  802e81:	68 4f 3b 80 00       	push   $0x803b4f
  802e86:	6a 15                	push   $0x15
  802e88:	68 64 3b 80 00       	push   $0x803b64
  802e8d:	e8 94 00 00 00       	call   802f26 <_panic>
	strcpy(lk->name, name);
  802e92:	8b 45 08             	mov    0x8(%ebp),%eax
  802e95:	83 c0 04             	add    $0x4,%eax
  802e98:	83 ec 08             	sub    $0x8,%esp
  802e9b:	ff 75 0c             	pushl  0xc(%ebp)
  802e9e:	50                   	push   %eax
  802e9f:	e8 83 de ff ff       	call   800d27 <strcpy>
  802ea4:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802ea7:	b8 01 00 00 00       	mov    $0x1,%eax
  802eac:	2b 45 10             	sub    0x10(%ebp),%eax
  802eaf:	89 c2                	mov    %eax,%edx
  802eb1:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb4:	89 10                	mov    %edx,(%eax)
}
  802eb6:	90                   	nop
  802eb7:	c9                   	leave  
  802eb8:	c3                   	ret    

00802eb9 <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802eb9:	55                   	push   %ebp
  802eba:	89 e5                	mov    %esp,%ebp
  802ebc:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802ebf:	90                   	nop
  802ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec3:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802ec6:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802ecd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ed0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ed3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802ed6:	f0 87 02             	lock xchg %eax,(%edx)
  802ed9:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802edc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802edf:	85 c0                	test   %eax,%eax
  802ee1:	75 dd                	jne    802ec0 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802ee3:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802ee8:	90                   	nop
  802ee9:	c9                   	leave  
  802eea:	c3                   	ret    

00802eeb <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802eeb:	55                   	push   %ebp
  802eec:	89 e5                	mov    %esp,%ebp
  802eee:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802ef1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef4:	8b 00                	mov    (%eax),%eax
  802ef6:	85 c0                	test   %eax,%eax
  802ef8:	75 18                	jne    802f12 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802efa:	8b 45 08             	mov    0x8(%ebp),%eax
  802efd:	83 c0 04             	add    $0x4,%eax
  802f00:	50                   	push   %eax
  802f01:	68 74 3b 80 00       	push   $0x803b74
  802f06:	6a 30                	push   $0x30
  802f08:	68 64 3b 80 00       	push   $0x803b64
  802f0d:	e8 14 00 00 00       	call   802f26 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802f12:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802f17:	8b 45 08             	mov    0x8(%ebp),%eax
  802f1a:	8b 55 08             	mov    0x8(%ebp),%edx
  802f1d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802f23:	90                   	nop
  802f24:	c9                   	leave  
  802f25:	c3                   	ret    

00802f26 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802f26:	55                   	push   %ebp
  802f27:	89 e5                	mov    %esp,%ebp
  802f29:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802f2c:	8d 45 10             	lea    0x10(%ebp),%eax
  802f2f:	83 c0 04             	add    $0x4,%eax
  802f32:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802f35:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802f3a:	85 c0                	test   %eax,%eax
  802f3c:	74 16                	je     802f54 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802f3e:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802f43:	83 ec 08             	sub    $0x8,%esp
  802f46:	50                   	push   %eax
  802f47:	68 94 3b 80 00       	push   $0x803b94
  802f4c:	e8 ae d6 ff ff       	call   8005ff <cprintf>
  802f51:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802f54:	a1 04 40 80 00       	mov    0x804004,%eax
  802f59:	83 ec 0c             	sub    $0xc,%esp
  802f5c:	ff 75 0c             	pushl  0xc(%ebp)
  802f5f:	ff 75 08             	pushl  0x8(%ebp)
  802f62:	50                   	push   %eax
  802f63:	68 9c 3b 80 00       	push   $0x803b9c
  802f68:	6a 74                	push   $0x74
  802f6a:	e8 bd d6 ff ff       	call   80062c <cprintf_colored>
  802f6f:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802f72:	8b 45 10             	mov    0x10(%ebp),%eax
  802f75:	83 ec 08             	sub    $0x8,%esp
  802f78:	ff 75 f4             	pushl  -0xc(%ebp)
  802f7b:	50                   	push   %eax
  802f7c:	e8 0f d6 ff ff       	call   800590 <vcprintf>
  802f81:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802f84:	83 ec 08             	sub    $0x8,%esp
  802f87:	6a 00                	push   $0x0
  802f89:	68 c4 3b 80 00       	push   $0x803bc4
  802f8e:	e8 fd d5 ff ff       	call   800590 <vcprintf>
  802f93:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802f96:	e8 76 d5 ff ff       	call   800511 <exit>

	// should not return here
	while (1) ;
  802f9b:	eb fe                	jmp    802f9b <_panic+0x75>

00802f9d <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802f9d:	55                   	push   %ebp
  802f9e:	89 e5                	mov    %esp,%ebp
  802fa0:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802fa3:	a1 20 40 80 00       	mov    0x804020,%eax
  802fa8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802fae:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fb1:	39 c2                	cmp    %eax,%edx
  802fb3:	74 14                	je     802fc9 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802fb5:	83 ec 04             	sub    $0x4,%esp
  802fb8:	68 c8 3b 80 00       	push   $0x803bc8
  802fbd:	6a 26                	push   $0x26
  802fbf:	68 14 3c 80 00       	push   $0x803c14
  802fc4:	e8 5d ff ff ff       	call   802f26 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802fc9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802fd0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802fd7:	e9 c5 00 00 00       	jmp    8030a1 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802fdc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fdf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802fe6:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe9:	01 d0                	add    %edx,%eax
  802feb:	8b 00                	mov    (%eax),%eax
  802fed:	85 c0                	test   %eax,%eax
  802fef:	75 08                	jne    802ff9 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802ff1:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802ff4:	e9 a5 00 00 00       	jmp    80309e <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802ff9:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803000:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803007:	eb 69                	jmp    803072 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803009:	a1 20 40 80 00       	mov    0x804020,%eax
  80300e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803014:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803017:	89 d0                	mov    %edx,%eax
  803019:	01 c0                	add    %eax,%eax
  80301b:	01 d0                	add    %edx,%eax
  80301d:	c1 e0 03             	shl    $0x3,%eax
  803020:	01 c8                	add    %ecx,%eax
  803022:	8a 40 04             	mov    0x4(%eax),%al
  803025:	84 c0                	test   %al,%al
  803027:	75 46                	jne    80306f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803029:	a1 20 40 80 00       	mov    0x804020,%eax
  80302e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803034:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803037:	89 d0                	mov    %edx,%eax
  803039:	01 c0                	add    %eax,%eax
  80303b:	01 d0                	add    %edx,%eax
  80303d:	c1 e0 03             	shl    $0x3,%eax
  803040:	01 c8                	add    %ecx,%eax
  803042:	8b 00                	mov    (%eax),%eax
  803044:	89 45 dc             	mov    %eax,-0x24(%ebp)
  803047:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80304a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80304f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  803051:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803054:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80305b:	8b 45 08             	mov    0x8(%ebp),%eax
  80305e:	01 c8                	add    %ecx,%eax
  803060:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803062:	39 c2                	cmp    %eax,%edx
  803064:	75 09                	jne    80306f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  803066:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80306d:	eb 15                	jmp    803084 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80306f:	ff 45 e8             	incl   -0x18(%ebp)
  803072:	a1 20 40 80 00       	mov    0x804020,%eax
  803077:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80307d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803080:	39 c2                	cmp    %eax,%edx
  803082:	77 85                	ja     803009 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803084:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803088:	75 14                	jne    80309e <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80308a:	83 ec 04             	sub    $0x4,%esp
  80308d:	68 20 3c 80 00       	push   $0x803c20
  803092:	6a 3a                	push   $0x3a
  803094:	68 14 3c 80 00       	push   $0x803c14
  803099:	e8 88 fe ff ff       	call   802f26 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80309e:	ff 45 f0             	incl   -0x10(%ebp)
  8030a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8030a7:	0f 8c 2f ff ff ff    	jl     802fdc <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8030ad:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030b4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8030bb:	eb 26                	jmp    8030e3 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8030bd:	a1 20 40 80 00       	mov    0x804020,%eax
  8030c2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8030c8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8030cb:	89 d0                	mov    %edx,%eax
  8030cd:	01 c0                	add    %eax,%eax
  8030cf:	01 d0                	add    %edx,%eax
  8030d1:	c1 e0 03             	shl    $0x3,%eax
  8030d4:	01 c8                	add    %ecx,%eax
  8030d6:	8a 40 04             	mov    0x4(%eax),%al
  8030d9:	3c 01                	cmp    $0x1,%al
  8030db:	75 03                	jne    8030e0 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8030dd:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030e0:	ff 45 e0             	incl   -0x20(%ebp)
  8030e3:	a1 20 40 80 00       	mov    0x804020,%eax
  8030e8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8030ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030f1:	39 c2                	cmp    %eax,%edx
  8030f3:	77 c8                	ja     8030bd <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8030f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030f8:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8030fb:	74 14                	je     803111 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8030fd:	83 ec 04             	sub    $0x4,%esp
  803100:	68 74 3c 80 00       	push   $0x803c74
  803105:	6a 44                	push   $0x44
  803107:	68 14 3c 80 00       	push   $0x803c14
  80310c:	e8 15 fe ff ff       	call   802f26 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803111:	90                   	nop
  803112:	c9                   	leave  
  803113:	c3                   	ret    

00803114 <__udivdi3>:
  803114:	55                   	push   %ebp
  803115:	57                   	push   %edi
  803116:	56                   	push   %esi
  803117:	53                   	push   %ebx
  803118:	83 ec 1c             	sub    $0x1c,%esp
  80311b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80311f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803123:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803127:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80312b:	89 ca                	mov    %ecx,%edx
  80312d:	89 f8                	mov    %edi,%eax
  80312f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803133:	85 f6                	test   %esi,%esi
  803135:	75 2d                	jne    803164 <__udivdi3+0x50>
  803137:	39 cf                	cmp    %ecx,%edi
  803139:	77 65                	ja     8031a0 <__udivdi3+0x8c>
  80313b:	89 fd                	mov    %edi,%ebp
  80313d:	85 ff                	test   %edi,%edi
  80313f:	75 0b                	jne    80314c <__udivdi3+0x38>
  803141:	b8 01 00 00 00       	mov    $0x1,%eax
  803146:	31 d2                	xor    %edx,%edx
  803148:	f7 f7                	div    %edi
  80314a:	89 c5                	mov    %eax,%ebp
  80314c:	31 d2                	xor    %edx,%edx
  80314e:	89 c8                	mov    %ecx,%eax
  803150:	f7 f5                	div    %ebp
  803152:	89 c1                	mov    %eax,%ecx
  803154:	89 d8                	mov    %ebx,%eax
  803156:	f7 f5                	div    %ebp
  803158:	89 cf                	mov    %ecx,%edi
  80315a:	89 fa                	mov    %edi,%edx
  80315c:	83 c4 1c             	add    $0x1c,%esp
  80315f:	5b                   	pop    %ebx
  803160:	5e                   	pop    %esi
  803161:	5f                   	pop    %edi
  803162:	5d                   	pop    %ebp
  803163:	c3                   	ret    
  803164:	39 ce                	cmp    %ecx,%esi
  803166:	77 28                	ja     803190 <__udivdi3+0x7c>
  803168:	0f bd fe             	bsr    %esi,%edi
  80316b:	83 f7 1f             	xor    $0x1f,%edi
  80316e:	75 40                	jne    8031b0 <__udivdi3+0x9c>
  803170:	39 ce                	cmp    %ecx,%esi
  803172:	72 0a                	jb     80317e <__udivdi3+0x6a>
  803174:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803178:	0f 87 9e 00 00 00    	ja     80321c <__udivdi3+0x108>
  80317e:	b8 01 00 00 00       	mov    $0x1,%eax
  803183:	89 fa                	mov    %edi,%edx
  803185:	83 c4 1c             	add    $0x1c,%esp
  803188:	5b                   	pop    %ebx
  803189:	5e                   	pop    %esi
  80318a:	5f                   	pop    %edi
  80318b:	5d                   	pop    %ebp
  80318c:	c3                   	ret    
  80318d:	8d 76 00             	lea    0x0(%esi),%esi
  803190:	31 ff                	xor    %edi,%edi
  803192:	31 c0                	xor    %eax,%eax
  803194:	89 fa                	mov    %edi,%edx
  803196:	83 c4 1c             	add    $0x1c,%esp
  803199:	5b                   	pop    %ebx
  80319a:	5e                   	pop    %esi
  80319b:	5f                   	pop    %edi
  80319c:	5d                   	pop    %ebp
  80319d:	c3                   	ret    
  80319e:	66 90                	xchg   %ax,%ax
  8031a0:	89 d8                	mov    %ebx,%eax
  8031a2:	f7 f7                	div    %edi
  8031a4:	31 ff                	xor    %edi,%edi
  8031a6:	89 fa                	mov    %edi,%edx
  8031a8:	83 c4 1c             	add    $0x1c,%esp
  8031ab:	5b                   	pop    %ebx
  8031ac:	5e                   	pop    %esi
  8031ad:	5f                   	pop    %edi
  8031ae:	5d                   	pop    %ebp
  8031af:	c3                   	ret    
  8031b0:	bd 20 00 00 00       	mov    $0x20,%ebp
  8031b5:	89 eb                	mov    %ebp,%ebx
  8031b7:	29 fb                	sub    %edi,%ebx
  8031b9:	89 f9                	mov    %edi,%ecx
  8031bb:	d3 e6                	shl    %cl,%esi
  8031bd:	89 c5                	mov    %eax,%ebp
  8031bf:	88 d9                	mov    %bl,%cl
  8031c1:	d3 ed                	shr    %cl,%ebp
  8031c3:	89 e9                	mov    %ebp,%ecx
  8031c5:	09 f1                	or     %esi,%ecx
  8031c7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8031cb:	89 f9                	mov    %edi,%ecx
  8031cd:	d3 e0                	shl    %cl,%eax
  8031cf:	89 c5                	mov    %eax,%ebp
  8031d1:	89 d6                	mov    %edx,%esi
  8031d3:	88 d9                	mov    %bl,%cl
  8031d5:	d3 ee                	shr    %cl,%esi
  8031d7:	89 f9                	mov    %edi,%ecx
  8031d9:	d3 e2                	shl    %cl,%edx
  8031db:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031df:	88 d9                	mov    %bl,%cl
  8031e1:	d3 e8                	shr    %cl,%eax
  8031e3:	09 c2                	or     %eax,%edx
  8031e5:	89 d0                	mov    %edx,%eax
  8031e7:	89 f2                	mov    %esi,%edx
  8031e9:	f7 74 24 0c          	divl   0xc(%esp)
  8031ed:	89 d6                	mov    %edx,%esi
  8031ef:	89 c3                	mov    %eax,%ebx
  8031f1:	f7 e5                	mul    %ebp
  8031f3:	39 d6                	cmp    %edx,%esi
  8031f5:	72 19                	jb     803210 <__udivdi3+0xfc>
  8031f7:	74 0b                	je     803204 <__udivdi3+0xf0>
  8031f9:	89 d8                	mov    %ebx,%eax
  8031fb:	31 ff                	xor    %edi,%edi
  8031fd:	e9 58 ff ff ff       	jmp    80315a <__udivdi3+0x46>
  803202:	66 90                	xchg   %ax,%ax
  803204:	8b 54 24 08          	mov    0x8(%esp),%edx
  803208:	89 f9                	mov    %edi,%ecx
  80320a:	d3 e2                	shl    %cl,%edx
  80320c:	39 c2                	cmp    %eax,%edx
  80320e:	73 e9                	jae    8031f9 <__udivdi3+0xe5>
  803210:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803213:	31 ff                	xor    %edi,%edi
  803215:	e9 40 ff ff ff       	jmp    80315a <__udivdi3+0x46>
  80321a:	66 90                	xchg   %ax,%ax
  80321c:	31 c0                	xor    %eax,%eax
  80321e:	e9 37 ff ff ff       	jmp    80315a <__udivdi3+0x46>
  803223:	90                   	nop

00803224 <__umoddi3>:
  803224:	55                   	push   %ebp
  803225:	57                   	push   %edi
  803226:	56                   	push   %esi
  803227:	53                   	push   %ebx
  803228:	83 ec 1c             	sub    $0x1c,%esp
  80322b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80322f:	8b 74 24 34          	mov    0x34(%esp),%esi
  803233:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803237:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80323b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80323f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803243:	89 f3                	mov    %esi,%ebx
  803245:	89 fa                	mov    %edi,%edx
  803247:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80324b:	89 34 24             	mov    %esi,(%esp)
  80324e:	85 c0                	test   %eax,%eax
  803250:	75 1a                	jne    80326c <__umoddi3+0x48>
  803252:	39 f7                	cmp    %esi,%edi
  803254:	0f 86 a2 00 00 00    	jbe    8032fc <__umoddi3+0xd8>
  80325a:	89 c8                	mov    %ecx,%eax
  80325c:	89 f2                	mov    %esi,%edx
  80325e:	f7 f7                	div    %edi
  803260:	89 d0                	mov    %edx,%eax
  803262:	31 d2                	xor    %edx,%edx
  803264:	83 c4 1c             	add    $0x1c,%esp
  803267:	5b                   	pop    %ebx
  803268:	5e                   	pop    %esi
  803269:	5f                   	pop    %edi
  80326a:	5d                   	pop    %ebp
  80326b:	c3                   	ret    
  80326c:	39 f0                	cmp    %esi,%eax
  80326e:	0f 87 ac 00 00 00    	ja     803320 <__umoddi3+0xfc>
  803274:	0f bd e8             	bsr    %eax,%ebp
  803277:	83 f5 1f             	xor    $0x1f,%ebp
  80327a:	0f 84 ac 00 00 00    	je     80332c <__umoddi3+0x108>
  803280:	bf 20 00 00 00       	mov    $0x20,%edi
  803285:	29 ef                	sub    %ebp,%edi
  803287:	89 fe                	mov    %edi,%esi
  803289:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80328d:	89 e9                	mov    %ebp,%ecx
  80328f:	d3 e0                	shl    %cl,%eax
  803291:	89 d7                	mov    %edx,%edi
  803293:	89 f1                	mov    %esi,%ecx
  803295:	d3 ef                	shr    %cl,%edi
  803297:	09 c7                	or     %eax,%edi
  803299:	89 e9                	mov    %ebp,%ecx
  80329b:	d3 e2                	shl    %cl,%edx
  80329d:	89 14 24             	mov    %edx,(%esp)
  8032a0:	89 d8                	mov    %ebx,%eax
  8032a2:	d3 e0                	shl    %cl,%eax
  8032a4:	89 c2                	mov    %eax,%edx
  8032a6:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032aa:	d3 e0                	shl    %cl,%eax
  8032ac:	89 44 24 04          	mov    %eax,0x4(%esp)
  8032b0:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032b4:	89 f1                	mov    %esi,%ecx
  8032b6:	d3 e8                	shr    %cl,%eax
  8032b8:	09 d0                	or     %edx,%eax
  8032ba:	d3 eb                	shr    %cl,%ebx
  8032bc:	89 da                	mov    %ebx,%edx
  8032be:	f7 f7                	div    %edi
  8032c0:	89 d3                	mov    %edx,%ebx
  8032c2:	f7 24 24             	mull   (%esp)
  8032c5:	89 c6                	mov    %eax,%esi
  8032c7:	89 d1                	mov    %edx,%ecx
  8032c9:	39 d3                	cmp    %edx,%ebx
  8032cb:	0f 82 87 00 00 00    	jb     803358 <__umoddi3+0x134>
  8032d1:	0f 84 91 00 00 00    	je     803368 <__umoddi3+0x144>
  8032d7:	8b 54 24 04          	mov    0x4(%esp),%edx
  8032db:	29 f2                	sub    %esi,%edx
  8032dd:	19 cb                	sbb    %ecx,%ebx
  8032df:	89 d8                	mov    %ebx,%eax
  8032e1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8032e5:	d3 e0                	shl    %cl,%eax
  8032e7:	89 e9                	mov    %ebp,%ecx
  8032e9:	d3 ea                	shr    %cl,%edx
  8032eb:	09 d0                	or     %edx,%eax
  8032ed:	89 e9                	mov    %ebp,%ecx
  8032ef:	d3 eb                	shr    %cl,%ebx
  8032f1:	89 da                	mov    %ebx,%edx
  8032f3:	83 c4 1c             	add    $0x1c,%esp
  8032f6:	5b                   	pop    %ebx
  8032f7:	5e                   	pop    %esi
  8032f8:	5f                   	pop    %edi
  8032f9:	5d                   	pop    %ebp
  8032fa:	c3                   	ret    
  8032fb:	90                   	nop
  8032fc:	89 fd                	mov    %edi,%ebp
  8032fe:	85 ff                	test   %edi,%edi
  803300:	75 0b                	jne    80330d <__umoddi3+0xe9>
  803302:	b8 01 00 00 00       	mov    $0x1,%eax
  803307:	31 d2                	xor    %edx,%edx
  803309:	f7 f7                	div    %edi
  80330b:	89 c5                	mov    %eax,%ebp
  80330d:	89 f0                	mov    %esi,%eax
  80330f:	31 d2                	xor    %edx,%edx
  803311:	f7 f5                	div    %ebp
  803313:	89 c8                	mov    %ecx,%eax
  803315:	f7 f5                	div    %ebp
  803317:	89 d0                	mov    %edx,%eax
  803319:	e9 44 ff ff ff       	jmp    803262 <__umoddi3+0x3e>
  80331e:	66 90                	xchg   %ax,%ax
  803320:	89 c8                	mov    %ecx,%eax
  803322:	89 f2                	mov    %esi,%edx
  803324:	83 c4 1c             	add    $0x1c,%esp
  803327:	5b                   	pop    %ebx
  803328:	5e                   	pop    %esi
  803329:	5f                   	pop    %edi
  80332a:	5d                   	pop    %ebp
  80332b:	c3                   	ret    
  80332c:	3b 04 24             	cmp    (%esp),%eax
  80332f:	72 06                	jb     803337 <__umoddi3+0x113>
  803331:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803335:	77 0f                	ja     803346 <__umoddi3+0x122>
  803337:	89 f2                	mov    %esi,%edx
  803339:	29 f9                	sub    %edi,%ecx
  80333b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80333f:	89 14 24             	mov    %edx,(%esp)
  803342:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803346:	8b 44 24 04          	mov    0x4(%esp),%eax
  80334a:	8b 14 24             	mov    (%esp),%edx
  80334d:	83 c4 1c             	add    $0x1c,%esp
  803350:	5b                   	pop    %ebx
  803351:	5e                   	pop    %esi
  803352:	5f                   	pop    %edi
  803353:	5d                   	pop    %ebp
  803354:	c3                   	ret    
  803355:	8d 76 00             	lea    0x0(%esi),%esi
  803358:	2b 04 24             	sub    (%esp),%eax
  80335b:	19 fa                	sbb    %edi,%edx
  80335d:	89 d1                	mov    %edx,%ecx
  80335f:	89 c6                	mov    %eax,%esi
  803361:	e9 71 ff ff ff       	jmp    8032d7 <__umoddi3+0xb3>
  803366:	66 90                	xchg   %ax,%ax
  803368:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80336c:	72 ea                	jb     803358 <__umoddi3+0x134>
  80336e:	89 d9                	mov    %ebx,%ecx
  803370:	e9 62 ff ff ff       	jmp    8032d7 <__umoddi3+0xb3>
