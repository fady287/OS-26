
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
  800048:	e8 53 1f 00 00       	call   801fa0 <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 00 30 80 00       	push   $0x803000
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 7e 1b 00 00       	call   801bde <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 02 30 80 00       	push   $0x803002
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 68 1b 00 00       	call   801bde <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int * finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 0b 30 80 00       	push   $0x80300b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 52 1b 00 00       	call   801bde <sget>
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
  8000ab:	e8 29 29 00 00       	call   8029d9 <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 1b 30 80 00       	push   $0x80301b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 12 29 00 00       	call   8029d9 <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 24 30 80 00       	push   $0x803024
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 fb 28 00 00       	call   8029d9 <get_semaphore>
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
  8000f8:	e8 e1 1a 00 00       	call   801bde <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 24 30 80 00       	push   $0x803024
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 cb 1a 00 00       	call   801bde <sget>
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
  800129:	e8 c5 28 00 00       	call   8029f3 <wait_semaphore>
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
  800143:	e8 f7 29 00 00       	call   802b3f <acquire_uspinlock>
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
  80017f:	e8 ae 28 00 00       	call   802a32 <env_sleep>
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
  8001c4:	e8 69 28 00 00       	call   802a32 <env_sleep>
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
  800208:	e8 25 28 00 00       	call   802a32 <env_sleep>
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
  800220:	e8 e8 27 00 00       	call   802a0d <signal_semaphore>
  800225:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800228:	83 ec 0c             	sub    $0xc,%esp
  80022b:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022e:	e8 c0 27 00 00       	call   8029f3 <wait_semaphore>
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
  800249:	e8 bf 27 00 00       	call   802a0d <signal_semaphore>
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
  800263:	e8 d7 28 00 00       	call   802b3f <acquire_uspinlock>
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
  80027e:	e8 ee 28 00 00       	call   802b71 <release_uspinlock>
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
  800288:	e8 82 1a 00 00       	call   801d0f <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800290:	8b 00                	mov    (%eax),%eax
  800292:	8d 50 01             	lea    0x1(%eax),%edx
  800295:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800298:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029a:	e8 8a 1a 00 00       	call   801d29 <sys_unlock_cons>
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
  8002ae:	e8 d4 1c 00 00       	call   801f87 <sys_getenvindex>
  8002b3:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002b6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002b9:	89 d0                	mov    %edx,%eax
  8002bb:	c1 e0 03             	shl    $0x3,%eax
  8002be:	01 d0                	add    %edx,%eax
  8002c0:	c1 e0 07             	shl    $0x7,%eax
  8002c3:	29 d0                	sub    %edx,%eax
  8002c5:	c1 e0 02             	shl    $0x2,%eax
  8002c8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002cd:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d7:	8a 40 10             	mov    0x10(%eax),%al
  8002da:	84 c0                	test   %al,%al
  8002dc:	74 0d                	je     8002eb <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002de:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e3:	83 c0 10             	add    $0x10,%eax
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
  800313:	0f 84 b7 01 00 00    	je     8004d0 <libmain+0x22e>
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
  800357:	e8 2b 1e 00 00       	call   802187 <sys_utilities>
  80035c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80035f:	e8 ab 19 00 00       	call   801d0f <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 50 30 80 00       	push   $0x803050
  80036c:	e8 71 02 00 00       	call   8005e2 <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800374:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800377:	85 c0                	test   %eax,%eax
  800379:	74 58                	je     8003d3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037b:	e8 25 1e 00 00       	call   8021a5 <sys_get_optimal_num_faults>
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
  8003b6:	e8 cc 1d 00 00       	call   802187 <sys_utilities>
  8003bb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c4:	68 78 30 80 00       	push   $0x803078
  8003c9:	e8 14 02 00 00       	call   8005e2 <cprintf>
  8003ce:	83 c4 10             	add    $0x10,%esp
  8003d1:	eb 59                	jmp    80042c <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d8:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8003de:	a1 20 40 80 00       	mov    0x804020,%eax
  8003e3:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  8003e9:	83 ec 04             	sub    $0x4,%esp
  8003ec:	52                   	push   %edx
  8003ed:	50                   	push   %eax
  8003ee:	68 9c 30 80 00       	push   $0x80309c
  8003f3:	e8 ea 01 00 00       	call   8005e2 <cprintf>
  8003f8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fb:	a1 20 40 80 00       	mov    0x804020,%eax
  800400:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800406:	a1 20 40 80 00       	mov    0x804020,%eax
  80040b:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  800411:	a1 20 40 80 00       	mov    0x804020,%eax
  800416:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80041c:	51                   	push   %ecx
  80041d:	52                   	push   %edx
  80041e:	50                   	push   %eax
  80041f:	68 c4 30 80 00       	push   $0x8030c4
  800424:	e8 b9 01 00 00       	call   8005e2 <cprintf>
  800429:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80042c:	a1 20 40 80 00       	mov    0x804020,%eax
  800431:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	50                   	push   %eax
  80043b:	68 1c 31 80 00       	push   $0x80311c
  800440:	e8 9d 01 00 00       	call   8005e2 <cprintf>
  800445:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800448:	83 ec 0c             	sub    $0xc,%esp
  80044b:	68 30 31 80 00       	push   $0x803130
  800450:	e8 8d 01 00 00       	call   8005e2 <cprintf>
  800455:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800458:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80045f:	eb 28                	jmp    800489 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800461:	a1 20 40 80 00       	mov    0x804020,%eax
  800466:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800469:	81 c2 74 04 00 00    	add    $0x474,%edx
  80046f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800472:	83 ec 04             	sub    $0x4,%esp
  800475:	50                   	push   %eax
  800476:	ff 75 e4             	pushl  -0x1c(%ebp)
  800479:	68 47 31 80 00       	push   $0x803147
  80047e:	e8 5f 01 00 00       	call   8005e2 <cprintf>
  800483:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800486:	ff 45 e4             	incl   -0x1c(%ebp)
  800489:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80048d:	7e d2                	jle    800461 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80048f:	83 ec 0c             	sub    $0xc,%esp
  800492:	68 56 31 80 00       	push   $0x803156
  800497:	e8 46 01 00 00       	call   8005e2 <cprintf>
  80049c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  80049f:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a4:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8004aa:	83 ec 08             	sub    $0x8,%esp
  8004ad:	50                   	push   %eax
  8004ae:	68 5a 31 80 00       	push   $0x80315a
  8004b3:	e8 2a 01 00 00       	call   8005e2 <cprintf>
  8004b8:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004bb:	83 ec 0c             	sub    $0xc,%esp
  8004be:	68 50 30 80 00       	push   $0x803050
  8004c3:	e8 1a 01 00 00       	call   8005e2 <cprintf>
  8004c8:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004cb:	e8 59 18 00 00       	call   801d29 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004d0:	e8 1f 00 00 00       	call   8004f4 <exit>
}
  8004d5:	90                   	nop
  8004d6:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004d9:	5b                   	pop    %ebx
  8004da:	5e                   	pop    %esi
  8004db:	5f                   	pop    %edi
  8004dc:	5d                   	pop    %ebp
  8004dd:	c3                   	ret    

008004de <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004de:	55                   	push   %ebp
  8004df:	89 e5                	mov    %esp,%ebp
  8004e1:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004e4:	83 ec 0c             	sub    $0xc,%esp
  8004e7:	6a 00                	push   $0x0
  8004e9:	e8 65 1a 00 00       	call   801f53 <sys_destroy_env>
  8004ee:	83 c4 10             	add    $0x10,%esp
}
  8004f1:	90                   	nop
  8004f2:	c9                   	leave  
  8004f3:	c3                   	ret    

008004f4 <exit>:

void
exit(void)
{
  8004f4:	55                   	push   %ebp
  8004f5:	89 e5                	mov    %esp,%ebp
  8004f7:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004fa:	e8 ba 1a 00 00       	call   801fb9 <sys_exit_env>
}
  8004ff:	90                   	nop
  800500:	c9                   	leave  
  800501:	c3                   	ret    

00800502 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800502:	55                   	push   %ebp
  800503:	89 e5                	mov    %esp,%ebp
  800505:	53                   	push   %ebx
  800506:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800509:	8b 45 0c             	mov    0xc(%ebp),%eax
  80050c:	8b 00                	mov    (%eax),%eax
  80050e:	8d 48 01             	lea    0x1(%eax),%ecx
  800511:	8b 55 0c             	mov    0xc(%ebp),%edx
  800514:	89 0a                	mov    %ecx,(%edx)
  800516:	8b 55 08             	mov    0x8(%ebp),%edx
  800519:	88 d1                	mov    %dl,%cl
  80051b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80051e:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800522:	8b 45 0c             	mov    0xc(%ebp),%eax
  800525:	8b 00                	mov    (%eax),%eax
  800527:	3d ff 00 00 00       	cmp    $0xff,%eax
  80052c:	75 30                	jne    80055e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80052e:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800534:	a0 40 40 80 00       	mov    0x804040,%al
  800539:	0f b6 c0             	movzbl %al,%eax
  80053c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80053f:	8b 09                	mov    (%ecx),%ecx
  800541:	89 cb                	mov    %ecx,%ebx
  800543:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800546:	83 c1 08             	add    $0x8,%ecx
  800549:	52                   	push   %edx
  80054a:	50                   	push   %eax
  80054b:	53                   	push   %ebx
  80054c:	51                   	push   %ecx
  80054d:	e8 79 17 00 00       	call   801ccb <sys_cputs>
  800552:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800555:	8b 45 0c             	mov    0xc(%ebp),%eax
  800558:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80055e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800561:	8b 40 04             	mov    0x4(%eax),%eax
  800564:	8d 50 01             	lea    0x1(%eax),%edx
  800567:	8b 45 0c             	mov    0xc(%ebp),%eax
  80056a:	89 50 04             	mov    %edx,0x4(%eax)
}
  80056d:	90                   	nop
  80056e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800571:	c9                   	leave  
  800572:	c3                   	ret    

00800573 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800573:	55                   	push   %ebp
  800574:	89 e5                	mov    %esp,%ebp
  800576:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80057c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800583:	00 00 00 
	b.cnt = 0;
  800586:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80058d:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800590:	ff 75 0c             	pushl  0xc(%ebp)
  800593:	ff 75 08             	pushl  0x8(%ebp)
  800596:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80059c:	50                   	push   %eax
  80059d:	68 02 05 80 00       	push   $0x800502
  8005a2:	e8 5a 02 00 00       	call   800801 <vprintfmt>
  8005a7:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005aa:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8005b0:	a0 40 40 80 00       	mov    0x804040,%al
  8005b5:	0f b6 c0             	movzbl %al,%eax
  8005b8:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005be:	52                   	push   %edx
  8005bf:	50                   	push   %eax
  8005c0:	51                   	push   %ecx
  8005c1:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005c7:	83 c0 08             	add    $0x8,%eax
  8005ca:	50                   	push   %eax
  8005cb:	e8 fb 16 00 00       	call   801ccb <sys_cputs>
  8005d0:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005d3:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8005da:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005e0:	c9                   	leave  
  8005e1:	c3                   	ret    

008005e2 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005e2:	55                   	push   %ebp
  8005e3:	89 e5                	mov    %esp,%ebp
  8005e5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005e8:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8005ef:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f8:	83 ec 08             	sub    $0x8,%esp
  8005fb:	ff 75 f4             	pushl  -0xc(%ebp)
  8005fe:	50                   	push   %eax
  8005ff:	e8 6f ff ff ff       	call   800573 <vcprintf>
  800604:	83 c4 10             	add    $0x10,%esp
  800607:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80060a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80060d:	c9                   	leave  
  80060e:	c3                   	ret    

0080060f <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80060f:	55                   	push   %ebp
  800610:	89 e5                	mov    %esp,%ebp
  800612:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800615:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80061c:	8b 45 08             	mov    0x8(%ebp),%eax
  80061f:	c1 e0 08             	shl    $0x8,%eax
  800622:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  800627:	8d 45 0c             	lea    0xc(%ebp),%eax
  80062a:	83 c0 04             	add    $0x4,%eax
  80062d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800630:	8b 45 0c             	mov    0xc(%ebp),%eax
  800633:	83 ec 08             	sub    $0x8,%esp
  800636:	ff 75 f4             	pushl  -0xc(%ebp)
  800639:	50                   	push   %eax
  80063a:	e8 34 ff ff ff       	call   800573 <vcprintf>
  80063f:	83 c4 10             	add    $0x10,%esp
  800642:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800645:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  80064c:	07 00 00 

	return cnt;
  80064f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800652:	c9                   	leave  
  800653:	c3                   	ret    

00800654 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800654:	55                   	push   %ebp
  800655:	89 e5                	mov    %esp,%ebp
  800657:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80065a:	e8 b0 16 00 00       	call   801d0f <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80065f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800662:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800665:	8b 45 08             	mov    0x8(%ebp),%eax
  800668:	83 ec 08             	sub    $0x8,%esp
  80066b:	ff 75 f4             	pushl  -0xc(%ebp)
  80066e:	50                   	push   %eax
  80066f:	e8 ff fe ff ff       	call   800573 <vcprintf>
  800674:	83 c4 10             	add    $0x10,%esp
  800677:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80067a:	e8 aa 16 00 00       	call   801d29 <sys_unlock_cons>
	return cnt;
  80067f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800682:	c9                   	leave  
  800683:	c3                   	ret    

00800684 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800684:	55                   	push   %ebp
  800685:	89 e5                	mov    %esp,%ebp
  800687:	53                   	push   %ebx
  800688:	83 ec 14             	sub    $0x14,%esp
  80068b:	8b 45 10             	mov    0x10(%ebp),%eax
  80068e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800691:	8b 45 14             	mov    0x14(%ebp),%eax
  800694:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800697:	8b 45 18             	mov    0x18(%ebp),%eax
  80069a:	ba 00 00 00 00       	mov    $0x0,%edx
  80069f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006a2:	77 55                	ja     8006f9 <printnum+0x75>
  8006a4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006a7:	72 05                	jb     8006ae <printnum+0x2a>
  8006a9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006ac:	77 4b                	ja     8006f9 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006ae:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006b1:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006b4:	8b 45 18             	mov    0x18(%ebp),%eax
  8006b7:	ba 00 00 00 00       	mov    $0x0,%edx
  8006bc:	52                   	push   %edx
  8006bd:	50                   	push   %eax
  8006be:	ff 75 f4             	pushl  -0xc(%ebp)
  8006c1:	ff 75 f0             	pushl  -0x10(%ebp)
  8006c4:	e8 d3 26 00 00       	call   802d9c <__udivdi3>
  8006c9:	83 c4 10             	add    $0x10,%esp
  8006cc:	83 ec 04             	sub    $0x4,%esp
  8006cf:	ff 75 20             	pushl  0x20(%ebp)
  8006d2:	53                   	push   %ebx
  8006d3:	ff 75 18             	pushl  0x18(%ebp)
  8006d6:	52                   	push   %edx
  8006d7:	50                   	push   %eax
  8006d8:	ff 75 0c             	pushl  0xc(%ebp)
  8006db:	ff 75 08             	pushl  0x8(%ebp)
  8006de:	e8 a1 ff ff ff       	call   800684 <printnum>
  8006e3:	83 c4 20             	add    $0x20,%esp
  8006e6:	eb 1a                	jmp    800702 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8006e8:	83 ec 08             	sub    $0x8,%esp
  8006eb:	ff 75 0c             	pushl  0xc(%ebp)
  8006ee:	ff 75 20             	pushl  0x20(%ebp)
  8006f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f4:	ff d0                	call   *%eax
  8006f6:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8006f9:	ff 4d 1c             	decl   0x1c(%ebp)
  8006fc:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800700:	7f e6                	jg     8006e8 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800702:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800705:	bb 00 00 00 00       	mov    $0x0,%ebx
  80070a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80070d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800710:	53                   	push   %ebx
  800711:	51                   	push   %ecx
  800712:	52                   	push   %edx
  800713:	50                   	push   %eax
  800714:	e8 93 27 00 00       	call   802eac <__umoddi3>
  800719:	83 c4 10             	add    $0x10,%esp
  80071c:	05 54 34 80 00       	add    $0x803454,%eax
  800721:	8a 00                	mov    (%eax),%al
  800723:	0f be c0             	movsbl %al,%eax
  800726:	83 ec 08             	sub    $0x8,%esp
  800729:	ff 75 0c             	pushl  0xc(%ebp)
  80072c:	50                   	push   %eax
  80072d:	8b 45 08             	mov    0x8(%ebp),%eax
  800730:	ff d0                	call   *%eax
  800732:	83 c4 10             	add    $0x10,%esp
}
  800735:	90                   	nop
  800736:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800739:	c9                   	leave  
  80073a:	c3                   	ret    

0080073b <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80073b:	55                   	push   %ebp
  80073c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80073e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800742:	7e 1c                	jle    800760 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800744:	8b 45 08             	mov    0x8(%ebp),%eax
  800747:	8b 00                	mov    (%eax),%eax
  800749:	8d 50 08             	lea    0x8(%eax),%edx
  80074c:	8b 45 08             	mov    0x8(%ebp),%eax
  80074f:	89 10                	mov    %edx,(%eax)
  800751:	8b 45 08             	mov    0x8(%ebp),%eax
  800754:	8b 00                	mov    (%eax),%eax
  800756:	83 e8 08             	sub    $0x8,%eax
  800759:	8b 50 04             	mov    0x4(%eax),%edx
  80075c:	8b 00                	mov    (%eax),%eax
  80075e:	eb 40                	jmp    8007a0 <getuint+0x65>
	else if (lflag)
  800760:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800764:	74 1e                	je     800784 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800766:	8b 45 08             	mov    0x8(%ebp),%eax
  800769:	8b 00                	mov    (%eax),%eax
  80076b:	8d 50 04             	lea    0x4(%eax),%edx
  80076e:	8b 45 08             	mov    0x8(%ebp),%eax
  800771:	89 10                	mov    %edx,(%eax)
  800773:	8b 45 08             	mov    0x8(%ebp),%eax
  800776:	8b 00                	mov    (%eax),%eax
  800778:	83 e8 04             	sub    $0x4,%eax
  80077b:	8b 00                	mov    (%eax),%eax
  80077d:	ba 00 00 00 00       	mov    $0x0,%edx
  800782:	eb 1c                	jmp    8007a0 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800784:	8b 45 08             	mov    0x8(%ebp),%eax
  800787:	8b 00                	mov    (%eax),%eax
  800789:	8d 50 04             	lea    0x4(%eax),%edx
  80078c:	8b 45 08             	mov    0x8(%ebp),%eax
  80078f:	89 10                	mov    %edx,(%eax)
  800791:	8b 45 08             	mov    0x8(%ebp),%eax
  800794:	8b 00                	mov    (%eax),%eax
  800796:	83 e8 04             	sub    $0x4,%eax
  800799:	8b 00                	mov    (%eax),%eax
  80079b:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007a0:	5d                   	pop    %ebp
  8007a1:	c3                   	ret    

008007a2 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007a2:	55                   	push   %ebp
  8007a3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007a5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007a9:	7e 1c                	jle    8007c7 <getint+0x25>
		return va_arg(*ap, long long);
  8007ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ae:	8b 00                	mov    (%eax),%eax
  8007b0:	8d 50 08             	lea    0x8(%eax),%edx
  8007b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b6:	89 10                	mov    %edx,(%eax)
  8007b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bb:	8b 00                	mov    (%eax),%eax
  8007bd:	83 e8 08             	sub    $0x8,%eax
  8007c0:	8b 50 04             	mov    0x4(%eax),%edx
  8007c3:	8b 00                	mov    (%eax),%eax
  8007c5:	eb 38                	jmp    8007ff <getint+0x5d>
	else if (lflag)
  8007c7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007cb:	74 1a                	je     8007e7 <getint+0x45>
		return va_arg(*ap, long);
  8007cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d0:	8b 00                	mov    (%eax),%eax
  8007d2:	8d 50 04             	lea    0x4(%eax),%edx
  8007d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d8:	89 10                	mov    %edx,(%eax)
  8007da:	8b 45 08             	mov    0x8(%ebp),%eax
  8007dd:	8b 00                	mov    (%eax),%eax
  8007df:	83 e8 04             	sub    $0x4,%eax
  8007e2:	8b 00                	mov    (%eax),%eax
  8007e4:	99                   	cltd   
  8007e5:	eb 18                	jmp    8007ff <getint+0x5d>
	else
		return va_arg(*ap, int);
  8007e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ea:	8b 00                	mov    (%eax),%eax
  8007ec:	8d 50 04             	lea    0x4(%eax),%edx
  8007ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f2:	89 10                	mov    %edx,(%eax)
  8007f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f7:	8b 00                	mov    (%eax),%eax
  8007f9:	83 e8 04             	sub    $0x4,%eax
  8007fc:	8b 00                	mov    (%eax),%eax
  8007fe:	99                   	cltd   
}
  8007ff:	5d                   	pop    %ebp
  800800:	c3                   	ret    

00800801 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800801:	55                   	push   %ebp
  800802:	89 e5                	mov    %esp,%ebp
  800804:	56                   	push   %esi
  800805:	53                   	push   %ebx
  800806:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800809:	eb 17                	jmp    800822 <vprintfmt+0x21>
			if (ch == '\0')
  80080b:	85 db                	test   %ebx,%ebx
  80080d:	0f 84 c1 03 00 00    	je     800bd4 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800813:	83 ec 08             	sub    $0x8,%esp
  800816:	ff 75 0c             	pushl  0xc(%ebp)
  800819:	53                   	push   %ebx
  80081a:	8b 45 08             	mov    0x8(%ebp),%eax
  80081d:	ff d0                	call   *%eax
  80081f:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800822:	8b 45 10             	mov    0x10(%ebp),%eax
  800825:	8d 50 01             	lea    0x1(%eax),%edx
  800828:	89 55 10             	mov    %edx,0x10(%ebp)
  80082b:	8a 00                	mov    (%eax),%al
  80082d:	0f b6 d8             	movzbl %al,%ebx
  800830:	83 fb 25             	cmp    $0x25,%ebx
  800833:	75 d6                	jne    80080b <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800835:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800839:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800840:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800847:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80084e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800855:	8b 45 10             	mov    0x10(%ebp),%eax
  800858:	8d 50 01             	lea    0x1(%eax),%edx
  80085b:	89 55 10             	mov    %edx,0x10(%ebp)
  80085e:	8a 00                	mov    (%eax),%al
  800860:	0f b6 d8             	movzbl %al,%ebx
  800863:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800866:	83 f8 5b             	cmp    $0x5b,%eax
  800869:	0f 87 3d 03 00 00    	ja     800bac <vprintfmt+0x3ab>
  80086f:	8b 04 85 78 34 80 00 	mov    0x803478(,%eax,4),%eax
  800876:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800878:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80087c:	eb d7                	jmp    800855 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80087e:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800882:	eb d1                	jmp    800855 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800884:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80088b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80088e:	89 d0                	mov    %edx,%eax
  800890:	c1 e0 02             	shl    $0x2,%eax
  800893:	01 d0                	add    %edx,%eax
  800895:	01 c0                	add    %eax,%eax
  800897:	01 d8                	add    %ebx,%eax
  800899:	83 e8 30             	sub    $0x30,%eax
  80089c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80089f:	8b 45 10             	mov    0x10(%ebp),%eax
  8008a2:	8a 00                	mov    (%eax),%al
  8008a4:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008a7:	83 fb 2f             	cmp    $0x2f,%ebx
  8008aa:	7e 3e                	jle    8008ea <vprintfmt+0xe9>
  8008ac:	83 fb 39             	cmp    $0x39,%ebx
  8008af:	7f 39                	jg     8008ea <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008b1:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008b4:	eb d5                	jmp    80088b <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8008b9:	83 c0 04             	add    $0x4,%eax
  8008bc:	89 45 14             	mov    %eax,0x14(%ebp)
  8008bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c2:	83 e8 04             	sub    $0x4,%eax
  8008c5:	8b 00                	mov    (%eax),%eax
  8008c7:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008ca:	eb 1f                	jmp    8008eb <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008cc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008d0:	79 83                	jns    800855 <vprintfmt+0x54>
				width = 0;
  8008d2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008d9:	e9 77 ff ff ff       	jmp    800855 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008de:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8008e5:	e9 6b ff ff ff       	jmp    800855 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8008ea:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8008eb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008ef:	0f 89 60 ff ff ff    	jns    800855 <vprintfmt+0x54>
				width = precision, precision = -1;
  8008f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008f8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008fb:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800902:	e9 4e ff ff ff       	jmp    800855 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800907:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80090a:	e9 46 ff ff ff       	jmp    800855 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80090f:	8b 45 14             	mov    0x14(%ebp),%eax
  800912:	83 c0 04             	add    $0x4,%eax
  800915:	89 45 14             	mov    %eax,0x14(%ebp)
  800918:	8b 45 14             	mov    0x14(%ebp),%eax
  80091b:	83 e8 04             	sub    $0x4,%eax
  80091e:	8b 00                	mov    (%eax),%eax
  800920:	83 ec 08             	sub    $0x8,%esp
  800923:	ff 75 0c             	pushl  0xc(%ebp)
  800926:	50                   	push   %eax
  800927:	8b 45 08             	mov    0x8(%ebp),%eax
  80092a:	ff d0                	call   *%eax
  80092c:	83 c4 10             	add    $0x10,%esp
			break;
  80092f:	e9 9b 02 00 00       	jmp    800bcf <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800934:	8b 45 14             	mov    0x14(%ebp),%eax
  800937:	83 c0 04             	add    $0x4,%eax
  80093a:	89 45 14             	mov    %eax,0x14(%ebp)
  80093d:	8b 45 14             	mov    0x14(%ebp),%eax
  800940:	83 e8 04             	sub    $0x4,%eax
  800943:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800945:	85 db                	test   %ebx,%ebx
  800947:	79 02                	jns    80094b <vprintfmt+0x14a>
				err = -err;
  800949:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80094b:	83 fb 64             	cmp    $0x64,%ebx
  80094e:	7f 0b                	jg     80095b <vprintfmt+0x15a>
  800950:	8b 34 9d c0 32 80 00 	mov    0x8032c0(,%ebx,4),%esi
  800957:	85 f6                	test   %esi,%esi
  800959:	75 19                	jne    800974 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80095b:	53                   	push   %ebx
  80095c:	68 65 34 80 00       	push   $0x803465
  800961:	ff 75 0c             	pushl  0xc(%ebp)
  800964:	ff 75 08             	pushl  0x8(%ebp)
  800967:	e8 70 02 00 00       	call   800bdc <printfmt>
  80096c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80096f:	e9 5b 02 00 00       	jmp    800bcf <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800974:	56                   	push   %esi
  800975:	68 6e 34 80 00       	push   $0x80346e
  80097a:	ff 75 0c             	pushl  0xc(%ebp)
  80097d:	ff 75 08             	pushl  0x8(%ebp)
  800980:	e8 57 02 00 00       	call   800bdc <printfmt>
  800985:	83 c4 10             	add    $0x10,%esp
			break;
  800988:	e9 42 02 00 00       	jmp    800bcf <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80098d:	8b 45 14             	mov    0x14(%ebp),%eax
  800990:	83 c0 04             	add    $0x4,%eax
  800993:	89 45 14             	mov    %eax,0x14(%ebp)
  800996:	8b 45 14             	mov    0x14(%ebp),%eax
  800999:	83 e8 04             	sub    $0x4,%eax
  80099c:	8b 30                	mov    (%eax),%esi
  80099e:	85 f6                	test   %esi,%esi
  8009a0:	75 05                	jne    8009a7 <vprintfmt+0x1a6>
				p = "(null)";
  8009a2:	be 71 34 80 00       	mov    $0x803471,%esi
			if (width > 0 && padc != '-')
  8009a7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009ab:	7e 6d                	jle    800a1a <vprintfmt+0x219>
  8009ad:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009b1:	74 67                	je     800a1a <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009b6:	83 ec 08             	sub    $0x8,%esp
  8009b9:	50                   	push   %eax
  8009ba:	56                   	push   %esi
  8009bb:	e8 1e 03 00 00       	call   800cde <strnlen>
  8009c0:	83 c4 10             	add    $0x10,%esp
  8009c3:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009c6:	eb 16                	jmp    8009de <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009c8:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009cc:	83 ec 08             	sub    $0x8,%esp
  8009cf:	ff 75 0c             	pushl  0xc(%ebp)
  8009d2:	50                   	push   %eax
  8009d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d6:	ff d0                	call   *%eax
  8009d8:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009db:	ff 4d e4             	decl   -0x1c(%ebp)
  8009de:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009e2:	7f e4                	jg     8009c8 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009e4:	eb 34                	jmp    800a1a <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8009e6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8009ea:	74 1c                	je     800a08 <vprintfmt+0x207>
  8009ec:	83 fb 1f             	cmp    $0x1f,%ebx
  8009ef:	7e 05                	jle    8009f6 <vprintfmt+0x1f5>
  8009f1:	83 fb 7e             	cmp    $0x7e,%ebx
  8009f4:	7e 12                	jle    800a08 <vprintfmt+0x207>
					putch('?', putdat);
  8009f6:	83 ec 08             	sub    $0x8,%esp
  8009f9:	ff 75 0c             	pushl  0xc(%ebp)
  8009fc:	6a 3f                	push   $0x3f
  8009fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800a01:	ff d0                	call   *%eax
  800a03:	83 c4 10             	add    $0x10,%esp
  800a06:	eb 0f                	jmp    800a17 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a08:	83 ec 08             	sub    $0x8,%esp
  800a0b:	ff 75 0c             	pushl  0xc(%ebp)
  800a0e:	53                   	push   %ebx
  800a0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a12:	ff d0                	call   *%eax
  800a14:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a17:	ff 4d e4             	decl   -0x1c(%ebp)
  800a1a:	89 f0                	mov    %esi,%eax
  800a1c:	8d 70 01             	lea    0x1(%eax),%esi
  800a1f:	8a 00                	mov    (%eax),%al
  800a21:	0f be d8             	movsbl %al,%ebx
  800a24:	85 db                	test   %ebx,%ebx
  800a26:	74 24                	je     800a4c <vprintfmt+0x24b>
  800a28:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a2c:	78 b8                	js     8009e6 <vprintfmt+0x1e5>
  800a2e:	ff 4d e0             	decl   -0x20(%ebp)
  800a31:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a35:	79 af                	jns    8009e6 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a37:	eb 13                	jmp    800a4c <vprintfmt+0x24b>
				putch(' ', putdat);
  800a39:	83 ec 08             	sub    $0x8,%esp
  800a3c:	ff 75 0c             	pushl  0xc(%ebp)
  800a3f:	6a 20                	push   $0x20
  800a41:	8b 45 08             	mov    0x8(%ebp),%eax
  800a44:	ff d0                	call   *%eax
  800a46:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a49:	ff 4d e4             	decl   -0x1c(%ebp)
  800a4c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a50:	7f e7                	jg     800a39 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a52:	e9 78 01 00 00       	jmp    800bcf <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a57:	83 ec 08             	sub    $0x8,%esp
  800a5a:	ff 75 e8             	pushl  -0x18(%ebp)
  800a5d:	8d 45 14             	lea    0x14(%ebp),%eax
  800a60:	50                   	push   %eax
  800a61:	e8 3c fd ff ff       	call   8007a2 <getint>
  800a66:	83 c4 10             	add    $0x10,%esp
  800a69:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a6c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a72:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a75:	85 d2                	test   %edx,%edx
  800a77:	79 23                	jns    800a9c <vprintfmt+0x29b>
				putch('-', putdat);
  800a79:	83 ec 08             	sub    $0x8,%esp
  800a7c:	ff 75 0c             	pushl  0xc(%ebp)
  800a7f:	6a 2d                	push   $0x2d
  800a81:	8b 45 08             	mov    0x8(%ebp),%eax
  800a84:	ff d0                	call   *%eax
  800a86:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a8c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a8f:	f7 d8                	neg    %eax
  800a91:	83 d2 00             	adc    $0x0,%edx
  800a94:	f7 da                	neg    %edx
  800a96:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a99:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800a9c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800aa3:	e9 bc 00 00 00       	jmp    800b64 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800aa8:	83 ec 08             	sub    $0x8,%esp
  800aab:	ff 75 e8             	pushl  -0x18(%ebp)
  800aae:	8d 45 14             	lea    0x14(%ebp),%eax
  800ab1:	50                   	push   %eax
  800ab2:	e8 84 fc ff ff       	call   80073b <getuint>
  800ab7:	83 c4 10             	add    $0x10,%esp
  800aba:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800abd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ac0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ac7:	e9 98 00 00 00       	jmp    800b64 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800acc:	83 ec 08             	sub    $0x8,%esp
  800acf:	ff 75 0c             	pushl  0xc(%ebp)
  800ad2:	6a 58                	push   $0x58
  800ad4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad7:	ff d0                	call   *%eax
  800ad9:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800adc:	83 ec 08             	sub    $0x8,%esp
  800adf:	ff 75 0c             	pushl  0xc(%ebp)
  800ae2:	6a 58                	push   $0x58
  800ae4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae7:	ff d0                	call   *%eax
  800ae9:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800aec:	83 ec 08             	sub    $0x8,%esp
  800aef:	ff 75 0c             	pushl  0xc(%ebp)
  800af2:	6a 58                	push   $0x58
  800af4:	8b 45 08             	mov    0x8(%ebp),%eax
  800af7:	ff d0                	call   *%eax
  800af9:	83 c4 10             	add    $0x10,%esp
			break;
  800afc:	e9 ce 00 00 00       	jmp    800bcf <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b01:	83 ec 08             	sub    $0x8,%esp
  800b04:	ff 75 0c             	pushl  0xc(%ebp)
  800b07:	6a 30                	push   $0x30
  800b09:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0c:	ff d0                	call   *%eax
  800b0e:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b11:	83 ec 08             	sub    $0x8,%esp
  800b14:	ff 75 0c             	pushl  0xc(%ebp)
  800b17:	6a 78                	push   $0x78
  800b19:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1c:	ff d0                	call   *%eax
  800b1e:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b21:	8b 45 14             	mov    0x14(%ebp),%eax
  800b24:	83 c0 04             	add    $0x4,%eax
  800b27:	89 45 14             	mov    %eax,0x14(%ebp)
  800b2a:	8b 45 14             	mov    0x14(%ebp),%eax
  800b2d:	83 e8 04             	sub    $0x4,%eax
  800b30:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b32:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b35:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b3c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b43:	eb 1f                	jmp    800b64 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b45:	83 ec 08             	sub    $0x8,%esp
  800b48:	ff 75 e8             	pushl  -0x18(%ebp)
  800b4b:	8d 45 14             	lea    0x14(%ebp),%eax
  800b4e:	50                   	push   %eax
  800b4f:	e8 e7 fb ff ff       	call   80073b <getuint>
  800b54:	83 c4 10             	add    $0x10,%esp
  800b57:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b5a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b5d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b64:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b68:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b6b:	83 ec 04             	sub    $0x4,%esp
  800b6e:	52                   	push   %edx
  800b6f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b72:	50                   	push   %eax
  800b73:	ff 75 f4             	pushl  -0xc(%ebp)
  800b76:	ff 75 f0             	pushl  -0x10(%ebp)
  800b79:	ff 75 0c             	pushl  0xc(%ebp)
  800b7c:	ff 75 08             	pushl  0x8(%ebp)
  800b7f:	e8 00 fb ff ff       	call   800684 <printnum>
  800b84:	83 c4 20             	add    $0x20,%esp
			break;
  800b87:	eb 46                	jmp    800bcf <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b89:	83 ec 08             	sub    $0x8,%esp
  800b8c:	ff 75 0c             	pushl  0xc(%ebp)
  800b8f:	53                   	push   %ebx
  800b90:	8b 45 08             	mov    0x8(%ebp),%eax
  800b93:	ff d0                	call   *%eax
  800b95:	83 c4 10             	add    $0x10,%esp
			break;
  800b98:	eb 35                	jmp    800bcf <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800b9a:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800ba1:	eb 2c                	jmp    800bcf <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800ba3:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800baa:	eb 23                	jmp    800bcf <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bac:	83 ec 08             	sub    $0x8,%esp
  800baf:	ff 75 0c             	pushl  0xc(%ebp)
  800bb2:	6a 25                	push   $0x25
  800bb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb7:	ff d0                	call   *%eax
  800bb9:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bbc:	ff 4d 10             	decl   0x10(%ebp)
  800bbf:	eb 03                	jmp    800bc4 <vprintfmt+0x3c3>
  800bc1:	ff 4d 10             	decl   0x10(%ebp)
  800bc4:	8b 45 10             	mov    0x10(%ebp),%eax
  800bc7:	48                   	dec    %eax
  800bc8:	8a 00                	mov    (%eax),%al
  800bca:	3c 25                	cmp    $0x25,%al
  800bcc:	75 f3                	jne    800bc1 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800bce:	90                   	nop
		}
	}
  800bcf:	e9 35 fc ff ff       	jmp    800809 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bd4:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bd5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bd8:	5b                   	pop    %ebx
  800bd9:	5e                   	pop    %esi
  800bda:	5d                   	pop    %ebp
  800bdb:	c3                   	ret    

00800bdc <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bdc:	55                   	push   %ebp
  800bdd:	89 e5                	mov    %esp,%ebp
  800bdf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800be2:	8d 45 10             	lea    0x10(%ebp),%eax
  800be5:	83 c0 04             	add    $0x4,%eax
  800be8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800beb:	8b 45 10             	mov    0x10(%ebp),%eax
  800bee:	ff 75 f4             	pushl  -0xc(%ebp)
  800bf1:	50                   	push   %eax
  800bf2:	ff 75 0c             	pushl  0xc(%ebp)
  800bf5:	ff 75 08             	pushl  0x8(%ebp)
  800bf8:	e8 04 fc ff ff       	call   800801 <vprintfmt>
  800bfd:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c00:	90                   	nop
  800c01:	c9                   	leave  
  800c02:	c3                   	ret    

00800c03 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c03:	55                   	push   %ebp
  800c04:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c09:	8b 40 08             	mov    0x8(%eax),%eax
  800c0c:	8d 50 01             	lea    0x1(%eax),%edx
  800c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c12:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c18:	8b 10                	mov    (%eax),%edx
  800c1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1d:	8b 40 04             	mov    0x4(%eax),%eax
  800c20:	39 c2                	cmp    %eax,%edx
  800c22:	73 12                	jae    800c36 <sprintputch+0x33>
		*b->buf++ = ch;
  800c24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c27:	8b 00                	mov    (%eax),%eax
  800c29:	8d 48 01             	lea    0x1(%eax),%ecx
  800c2c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c2f:	89 0a                	mov    %ecx,(%edx)
  800c31:	8b 55 08             	mov    0x8(%ebp),%edx
  800c34:	88 10                	mov    %dl,(%eax)
}
  800c36:	90                   	nop
  800c37:	5d                   	pop    %ebp
  800c38:	c3                   	ret    

00800c39 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c39:	55                   	push   %ebp
  800c3a:	89 e5                	mov    %esp,%ebp
  800c3c:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c42:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c45:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c48:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4e:	01 d0                	add    %edx,%eax
  800c50:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c53:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c5a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c5e:	74 06                	je     800c66 <vsnprintf+0x2d>
  800c60:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c64:	7f 07                	jg     800c6d <vsnprintf+0x34>
		return -E_INVAL;
  800c66:	b8 03 00 00 00       	mov    $0x3,%eax
  800c6b:	eb 20                	jmp    800c8d <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c6d:	ff 75 14             	pushl  0x14(%ebp)
  800c70:	ff 75 10             	pushl  0x10(%ebp)
  800c73:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c76:	50                   	push   %eax
  800c77:	68 03 0c 80 00       	push   $0x800c03
  800c7c:	e8 80 fb ff ff       	call   800801 <vprintfmt>
  800c81:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c84:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c87:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c8a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800c8d:	c9                   	leave  
  800c8e:	c3                   	ret    

00800c8f <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800c8f:	55                   	push   %ebp
  800c90:	89 e5                	mov    %esp,%ebp
  800c92:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800c95:	8d 45 10             	lea    0x10(%ebp),%eax
  800c98:	83 c0 04             	add    $0x4,%eax
  800c9b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800c9e:	8b 45 10             	mov    0x10(%ebp),%eax
  800ca1:	ff 75 f4             	pushl  -0xc(%ebp)
  800ca4:	50                   	push   %eax
  800ca5:	ff 75 0c             	pushl  0xc(%ebp)
  800ca8:	ff 75 08             	pushl  0x8(%ebp)
  800cab:	e8 89 ff ff ff       	call   800c39 <vsnprintf>
  800cb0:	83 c4 10             	add    $0x10,%esp
  800cb3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cb6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cb9:	c9                   	leave  
  800cba:	c3                   	ret    

00800cbb <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cbb:	55                   	push   %ebp
  800cbc:	89 e5                	mov    %esp,%ebp
  800cbe:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cc1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cc8:	eb 06                	jmp    800cd0 <strlen+0x15>
		n++;
  800cca:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ccd:	ff 45 08             	incl   0x8(%ebp)
  800cd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd3:	8a 00                	mov    (%eax),%al
  800cd5:	84 c0                	test   %al,%al
  800cd7:	75 f1                	jne    800cca <strlen+0xf>
		n++;
	return n;
  800cd9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cdc:	c9                   	leave  
  800cdd:	c3                   	ret    

00800cde <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cde:	55                   	push   %ebp
  800cdf:	89 e5                	mov    %esp,%ebp
  800ce1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ce4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ceb:	eb 09                	jmp    800cf6 <strnlen+0x18>
		n++;
  800ced:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800cf0:	ff 45 08             	incl   0x8(%ebp)
  800cf3:	ff 4d 0c             	decl   0xc(%ebp)
  800cf6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cfa:	74 09                	je     800d05 <strnlen+0x27>
  800cfc:	8b 45 08             	mov    0x8(%ebp),%eax
  800cff:	8a 00                	mov    (%eax),%al
  800d01:	84 c0                	test   %al,%al
  800d03:	75 e8                	jne    800ced <strnlen+0xf>
		n++;
	return n;
  800d05:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d08:	c9                   	leave  
  800d09:	c3                   	ret    

00800d0a <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d0a:	55                   	push   %ebp
  800d0b:	89 e5                	mov    %esp,%ebp
  800d0d:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d10:	8b 45 08             	mov    0x8(%ebp),%eax
  800d13:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d16:	90                   	nop
  800d17:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1a:	8d 50 01             	lea    0x1(%eax),%edx
  800d1d:	89 55 08             	mov    %edx,0x8(%ebp)
  800d20:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d23:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d26:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d29:	8a 12                	mov    (%edx),%dl
  800d2b:	88 10                	mov    %dl,(%eax)
  800d2d:	8a 00                	mov    (%eax),%al
  800d2f:	84 c0                	test   %al,%al
  800d31:	75 e4                	jne    800d17 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d33:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d36:	c9                   	leave  
  800d37:	c3                   	ret    

00800d38 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d38:	55                   	push   %ebp
  800d39:	89 e5                	mov    %esp,%ebp
  800d3b:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d41:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d44:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d4b:	eb 1f                	jmp    800d6c <strncpy+0x34>
		*dst++ = *src;
  800d4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d50:	8d 50 01             	lea    0x1(%eax),%edx
  800d53:	89 55 08             	mov    %edx,0x8(%ebp)
  800d56:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d59:	8a 12                	mov    (%edx),%dl
  800d5b:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d60:	8a 00                	mov    (%eax),%al
  800d62:	84 c0                	test   %al,%al
  800d64:	74 03                	je     800d69 <strncpy+0x31>
			src++;
  800d66:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d69:	ff 45 fc             	incl   -0x4(%ebp)
  800d6c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d6f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d72:	72 d9                	jb     800d4d <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d74:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d77:	c9                   	leave  
  800d78:	c3                   	ret    

00800d79 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d79:	55                   	push   %ebp
  800d7a:	89 e5                	mov    %esp,%ebp
  800d7c:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d82:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d85:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d89:	74 30                	je     800dbb <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d8b:	eb 16                	jmp    800da3 <strlcpy+0x2a>
			*dst++ = *src++;
  800d8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d90:	8d 50 01             	lea    0x1(%eax),%edx
  800d93:	89 55 08             	mov    %edx,0x8(%ebp)
  800d96:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d99:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d9c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d9f:	8a 12                	mov    (%edx),%dl
  800da1:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800da3:	ff 4d 10             	decl   0x10(%ebp)
  800da6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800daa:	74 09                	je     800db5 <strlcpy+0x3c>
  800dac:	8b 45 0c             	mov    0xc(%ebp),%eax
  800daf:	8a 00                	mov    (%eax),%al
  800db1:	84 c0                	test   %al,%al
  800db3:	75 d8                	jne    800d8d <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800db5:	8b 45 08             	mov    0x8(%ebp),%eax
  800db8:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dbb:	8b 55 08             	mov    0x8(%ebp),%edx
  800dbe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dc1:	29 c2                	sub    %eax,%edx
  800dc3:	89 d0                	mov    %edx,%eax
}
  800dc5:	c9                   	leave  
  800dc6:	c3                   	ret    

00800dc7 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800dc7:	55                   	push   %ebp
  800dc8:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800dca:	eb 06                	jmp    800dd2 <strcmp+0xb>
		p++, q++;
  800dcc:	ff 45 08             	incl   0x8(%ebp)
  800dcf:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd5:	8a 00                	mov    (%eax),%al
  800dd7:	84 c0                	test   %al,%al
  800dd9:	74 0e                	je     800de9 <strcmp+0x22>
  800ddb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dde:	8a 10                	mov    (%eax),%dl
  800de0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de3:	8a 00                	mov    (%eax),%al
  800de5:	38 c2                	cmp    %al,%dl
  800de7:	74 e3                	je     800dcc <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800de9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dec:	8a 00                	mov    (%eax),%al
  800dee:	0f b6 d0             	movzbl %al,%edx
  800df1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df4:	8a 00                	mov    (%eax),%al
  800df6:	0f b6 c0             	movzbl %al,%eax
  800df9:	29 c2                	sub    %eax,%edx
  800dfb:	89 d0                	mov    %edx,%eax
}
  800dfd:	5d                   	pop    %ebp
  800dfe:	c3                   	ret    

00800dff <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800dff:	55                   	push   %ebp
  800e00:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e02:	eb 09                	jmp    800e0d <strncmp+0xe>
		n--, p++, q++;
  800e04:	ff 4d 10             	decl   0x10(%ebp)
  800e07:	ff 45 08             	incl   0x8(%ebp)
  800e0a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e0d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e11:	74 17                	je     800e2a <strncmp+0x2b>
  800e13:	8b 45 08             	mov    0x8(%ebp),%eax
  800e16:	8a 00                	mov    (%eax),%al
  800e18:	84 c0                	test   %al,%al
  800e1a:	74 0e                	je     800e2a <strncmp+0x2b>
  800e1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1f:	8a 10                	mov    (%eax),%dl
  800e21:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e24:	8a 00                	mov    (%eax),%al
  800e26:	38 c2                	cmp    %al,%dl
  800e28:	74 da                	je     800e04 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e2a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e2e:	75 07                	jne    800e37 <strncmp+0x38>
		return 0;
  800e30:	b8 00 00 00 00       	mov    $0x0,%eax
  800e35:	eb 14                	jmp    800e4b <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e37:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3a:	8a 00                	mov    (%eax),%al
  800e3c:	0f b6 d0             	movzbl %al,%edx
  800e3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e42:	8a 00                	mov    (%eax),%al
  800e44:	0f b6 c0             	movzbl %al,%eax
  800e47:	29 c2                	sub    %eax,%edx
  800e49:	89 d0                	mov    %edx,%eax
}
  800e4b:	5d                   	pop    %ebp
  800e4c:	c3                   	ret    

00800e4d <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e4d:	55                   	push   %ebp
  800e4e:	89 e5                	mov    %esp,%ebp
  800e50:	83 ec 04             	sub    $0x4,%esp
  800e53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e56:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e59:	eb 12                	jmp    800e6d <strchr+0x20>
		if (*s == c)
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	8a 00                	mov    (%eax),%al
  800e60:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e63:	75 05                	jne    800e6a <strchr+0x1d>
			return (char *) s;
  800e65:	8b 45 08             	mov    0x8(%ebp),%eax
  800e68:	eb 11                	jmp    800e7b <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e6a:	ff 45 08             	incl   0x8(%ebp)
  800e6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e70:	8a 00                	mov    (%eax),%al
  800e72:	84 c0                	test   %al,%al
  800e74:	75 e5                	jne    800e5b <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e76:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e7b:	c9                   	leave  
  800e7c:	c3                   	ret    

00800e7d <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e7d:	55                   	push   %ebp
  800e7e:	89 e5                	mov    %esp,%ebp
  800e80:	83 ec 04             	sub    $0x4,%esp
  800e83:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e86:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e89:	eb 0d                	jmp    800e98 <strfind+0x1b>
		if (*s == c)
  800e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8e:	8a 00                	mov    (%eax),%al
  800e90:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e93:	74 0e                	je     800ea3 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800e95:	ff 45 08             	incl   0x8(%ebp)
  800e98:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9b:	8a 00                	mov    (%eax),%al
  800e9d:	84 c0                	test   %al,%al
  800e9f:	75 ea                	jne    800e8b <strfind+0xe>
  800ea1:	eb 01                	jmp    800ea4 <strfind+0x27>
		if (*s == c)
			break;
  800ea3:	90                   	nop
	return (char *) s;
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ea7:	c9                   	leave  
  800ea8:	c3                   	ret    

00800ea9 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ea9:	55                   	push   %ebp
  800eaa:	89 e5                	mov    %esp,%ebp
  800eac:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800eb5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800eb9:	76 63                	jbe    800f1e <memset+0x75>
		uint64 data_block = c;
  800ebb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ebe:	99                   	cltd   
  800ebf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ec2:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ec5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ec8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ecb:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ecf:	c1 e0 08             	shl    $0x8,%eax
  800ed2:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ed5:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ed8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800edb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ede:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800ee2:	c1 e0 10             	shl    $0x10,%eax
  800ee5:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ee8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800eeb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800eee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ef1:	89 c2                	mov    %eax,%edx
  800ef3:	b8 00 00 00 00       	mov    $0x0,%eax
  800ef8:	09 45 f0             	or     %eax,-0x10(%ebp)
  800efb:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800efe:	eb 18                	jmp    800f18 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f00:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f03:	8d 41 08             	lea    0x8(%ecx),%eax
  800f06:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f0c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f0f:	89 01                	mov    %eax,(%ecx)
  800f11:	89 51 04             	mov    %edx,0x4(%ecx)
  800f14:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f18:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f1c:	77 e2                	ja     800f00 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f1e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f22:	74 23                	je     800f47 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f24:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f27:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f2a:	eb 0e                	jmp    800f3a <memset+0x91>
			*p8++ = (uint8)c;
  800f2c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f2f:	8d 50 01             	lea    0x1(%eax),%edx
  800f32:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f35:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f38:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f3a:	8b 45 10             	mov    0x10(%ebp),%eax
  800f3d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f40:	89 55 10             	mov    %edx,0x10(%ebp)
  800f43:	85 c0                	test   %eax,%eax
  800f45:	75 e5                	jne    800f2c <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f47:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f4a:	c9                   	leave  
  800f4b:	c3                   	ret    

00800f4c <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f4c:	55                   	push   %ebp
  800f4d:	89 e5                	mov    %esp,%ebp
  800f4f:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f55:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f58:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f5e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f62:	76 24                	jbe    800f88 <memcpy+0x3c>
		while(n >= 8){
  800f64:	eb 1c                	jmp    800f82 <memcpy+0x36>
			*d64 = *s64;
  800f66:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f69:	8b 50 04             	mov    0x4(%eax),%edx
  800f6c:	8b 00                	mov    (%eax),%eax
  800f6e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f71:	89 01                	mov    %eax,(%ecx)
  800f73:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f76:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f7a:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f7e:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f82:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f86:	77 de                	ja     800f66 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f88:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f8c:	74 31                	je     800fbf <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800f8e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f91:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800f94:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f97:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800f9a:	eb 16                	jmp    800fb2 <memcpy+0x66>
			*d8++ = *s8++;
  800f9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9f:	8d 50 01             	lea    0x1(%eax),%edx
  800fa2:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fa5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa8:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fab:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fae:	8a 12                	mov    (%edx),%dl
  800fb0:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fb2:	8b 45 10             	mov    0x10(%ebp),%eax
  800fb5:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fb8:	89 55 10             	mov    %edx,0x10(%ebp)
  800fbb:	85 c0                	test   %eax,%eax
  800fbd:	75 dd                	jne    800f9c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fbf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fc2:	c9                   	leave  
  800fc3:	c3                   	ret    

00800fc4 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fc4:	55                   	push   %ebp
  800fc5:	89 e5                	mov    %esp,%ebp
  800fc7:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fcd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800fd6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fd9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fdc:	73 50                	jae    80102e <memmove+0x6a>
  800fde:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800fe1:	8b 45 10             	mov    0x10(%ebp),%eax
  800fe4:	01 d0                	add    %edx,%eax
  800fe6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fe9:	76 43                	jbe    80102e <memmove+0x6a>
		s += n;
  800feb:	8b 45 10             	mov    0x10(%ebp),%eax
  800fee:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800ff1:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff4:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ff7:	eb 10                	jmp    801009 <memmove+0x45>
			*--d = *--s;
  800ff9:	ff 4d f8             	decl   -0x8(%ebp)
  800ffc:	ff 4d fc             	decl   -0x4(%ebp)
  800fff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801002:	8a 10                	mov    (%eax),%dl
  801004:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801007:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801009:	8b 45 10             	mov    0x10(%ebp),%eax
  80100c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80100f:	89 55 10             	mov    %edx,0x10(%ebp)
  801012:	85 c0                	test   %eax,%eax
  801014:	75 e3                	jne    800ff9 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801016:	eb 23                	jmp    80103b <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801018:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101b:	8d 50 01             	lea    0x1(%eax),%edx
  80101e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801021:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801024:	8d 4a 01             	lea    0x1(%edx),%ecx
  801027:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80102a:	8a 12                	mov    (%edx),%dl
  80102c:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80102e:	8b 45 10             	mov    0x10(%ebp),%eax
  801031:	8d 50 ff             	lea    -0x1(%eax),%edx
  801034:	89 55 10             	mov    %edx,0x10(%ebp)
  801037:	85 c0                	test   %eax,%eax
  801039:	75 dd                	jne    801018 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80103b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80103e:	c9                   	leave  
  80103f:	c3                   	ret    

00801040 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801040:	55                   	push   %ebp
  801041:	89 e5                	mov    %esp,%ebp
  801043:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801046:	8b 45 08             	mov    0x8(%ebp),%eax
  801049:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80104c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104f:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801052:	eb 2a                	jmp    80107e <memcmp+0x3e>
		if (*s1 != *s2)
  801054:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801057:	8a 10                	mov    (%eax),%dl
  801059:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105c:	8a 00                	mov    (%eax),%al
  80105e:	38 c2                	cmp    %al,%dl
  801060:	74 16                	je     801078 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801062:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801065:	8a 00                	mov    (%eax),%al
  801067:	0f b6 d0             	movzbl %al,%edx
  80106a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80106d:	8a 00                	mov    (%eax),%al
  80106f:	0f b6 c0             	movzbl %al,%eax
  801072:	29 c2                	sub    %eax,%edx
  801074:	89 d0                	mov    %edx,%eax
  801076:	eb 18                	jmp    801090 <memcmp+0x50>
		s1++, s2++;
  801078:	ff 45 fc             	incl   -0x4(%ebp)
  80107b:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80107e:	8b 45 10             	mov    0x10(%ebp),%eax
  801081:	8d 50 ff             	lea    -0x1(%eax),%edx
  801084:	89 55 10             	mov    %edx,0x10(%ebp)
  801087:	85 c0                	test   %eax,%eax
  801089:	75 c9                	jne    801054 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80108b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801090:	c9                   	leave  
  801091:	c3                   	ret    

00801092 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801092:	55                   	push   %ebp
  801093:	89 e5                	mov    %esp,%ebp
  801095:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801098:	8b 55 08             	mov    0x8(%ebp),%edx
  80109b:	8b 45 10             	mov    0x10(%ebp),%eax
  80109e:	01 d0                	add    %edx,%eax
  8010a0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010a3:	eb 15                	jmp    8010ba <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a8:	8a 00                	mov    (%eax),%al
  8010aa:	0f b6 d0             	movzbl %al,%edx
  8010ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b0:	0f b6 c0             	movzbl %al,%eax
  8010b3:	39 c2                	cmp    %eax,%edx
  8010b5:	74 0d                	je     8010c4 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010b7:	ff 45 08             	incl   0x8(%ebp)
  8010ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bd:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010c0:	72 e3                	jb     8010a5 <memfind+0x13>
  8010c2:	eb 01                	jmp    8010c5 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010c4:	90                   	nop
	return (void *) s;
  8010c5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010c8:	c9                   	leave  
  8010c9:	c3                   	ret    

008010ca <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010ca:	55                   	push   %ebp
  8010cb:	89 e5                	mov    %esp,%ebp
  8010cd:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010d0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010d7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010de:	eb 03                	jmp    8010e3 <strtol+0x19>
		s++;
  8010e0:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e6:	8a 00                	mov    (%eax),%al
  8010e8:	3c 20                	cmp    $0x20,%al
  8010ea:	74 f4                	je     8010e0 <strtol+0x16>
  8010ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ef:	8a 00                	mov    (%eax),%al
  8010f1:	3c 09                	cmp    $0x9,%al
  8010f3:	74 eb                	je     8010e0 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8010f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f8:	8a 00                	mov    (%eax),%al
  8010fa:	3c 2b                	cmp    $0x2b,%al
  8010fc:	75 05                	jne    801103 <strtol+0x39>
		s++;
  8010fe:	ff 45 08             	incl   0x8(%ebp)
  801101:	eb 13                	jmp    801116 <strtol+0x4c>
	else if (*s == '-')
  801103:	8b 45 08             	mov    0x8(%ebp),%eax
  801106:	8a 00                	mov    (%eax),%al
  801108:	3c 2d                	cmp    $0x2d,%al
  80110a:	75 0a                	jne    801116 <strtol+0x4c>
		s++, neg = 1;
  80110c:	ff 45 08             	incl   0x8(%ebp)
  80110f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801116:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80111a:	74 06                	je     801122 <strtol+0x58>
  80111c:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801120:	75 20                	jne    801142 <strtol+0x78>
  801122:	8b 45 08             	mov    0x8(%ebp),%eax
  801125:	8a 00                	mov    (%eax),%al
  801127:	3c 30                	cmp    $0x30,%al
  801129:	75 17                	jne    801142 <strtol+0x78>
  80112b:	8b 45 08             	mov    0x8(%ebp),%eax
  80112e:	40                   	inc    %eax
  80112f:	8a 00                	mov    (%eax),%al
  801131:	3c 78                	cmp    $0x78,%al
  801133:	75 0d                	jne    801142 <strtol+0x78>
		s += 2, base = 16;
  801135:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801139:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801140:	eb 28                	jmp    80116a <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801142:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801146:	75 15                	jne    80115d <strtol+0x93>
  801148:	8b 45 08             	mov    0x8(%ebp),%eax
  80114b:	8a 00                	mov    (%eax),%al
  80114d:	3c 30                	cmp    $0x30,%al
  80114f:	75 0c                	jne    80115d <strtol+0x93>
		s++, base = 8;
  801151:	ff 45 08             	incl   0x8(%ebp)
  801154:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80115b:	eb 0d                	jmp    80116a <strtol+0xa0>
	else if (base == 0)
  80115d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801161:	75 07                	jne    80116a <strtol+0xa0>
		base = 10;
  801163:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80116a:	8b 45 08             	mov    0x8(%ebp),%eax
  80116d:	8a 00                	mov    (%eax),%al
  80116f:	3c 2f                	cmp    $0x2f,%al
  801171:	7e 19                	jle    80118c <strtol+0xc2>
  801173:	8b 45 08             	mov    0x8(%ebp),%eax
  801176:	8a 00                	mov    (%eax),%al
  801178:	3c 39                	cmp    $0x39,%al
  80117a:	7f 10                	jg     80118c <strtol+0xc2>
			dig = *s - '0';
  80117c:	8b 45 08             	mov    0x8(%ebp),%eax
  80117f:	8a 00                	mov    (%eax),%al
  801181:	0f be c0             	movsbl %al,%eax
  801184:	83 e8 30             	sub    $0x30,%eax
  801187:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80118a:	eb 42                	jmp    8011ce <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80118c:	8b 45 08             	mov    0x8(%ebp),%eax
  80118f:	8a 00                	mov    (%eax),%al
  801191:	3c 60                	cmp    $0x60,%al
  801193:	7e 19                	jle    8011ae <strtol+0xe4>
  801195:	8b 45 08             	mov    0x8(%ebp),%eax
  801198:	8a 00                	mov    (%eax),%al
  80119a:	3c 7a                	cmp    $0x7a,%al
  80119c:	7f 10                	jg     8011ae <strtol+0xe4>
			dig = *s - 'a' + 10;
  80119e:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a1:	8a 00                	mov    (%eax),%al
  8011a3:	0f be c0             	movsbl %al,%eax
  8011a6:	83 e8 57             	sub    $0x57,%eax
  8011a9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011ac:	eb 20                	jmp    8011ce <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b1:	8a 00                	mov    (%eax),%al
  8011b3:	3c 40                	cmp    $0x40,%al
  8011b5:	7e 39                	jle    8011f0 <strtol+0x126>
  8011b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ba:	8a 00                	mov    (%eax),%al
  8011bc:	3c 5a                	cmp    $0x5a,%al
  8011be:	7f 30                	jg     8011f0 <strtol+0x126>
			dig = *s - 'A' + 10;
  8011c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c3:	8a 00                	mov    (%eax),%al
  8011c5:	0f be c0             	movsbl %al,%eax
  8011c8:	83 e8 37             	sub    $0x37,%eax
  8011cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011d1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011d4:	7d 19                	jge    8011ef <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011d6:	ff 45 08             	incl   0x8(%ebp)
  8011d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011dc:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011e0:	89 c2                	mov    %eax,%edx
  8011e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011e5:	01 d0                	add    %edx,%eax
  8011e7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8011ea:	e9 7b ff ff ff       	jmp    80116a <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8011ef:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8011f0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011f4:	74 08                	je     8011fe <strtol+0x134>
		*endptr = (char *) s;
  8011f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011f9:	8b 55 08             	mov    0x8(%ebp),%edx
  8011fc:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8011fe:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801202:	74 07                	je     80120b <strtol+0x141>
  801204:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801207:	f7 d8                	neg    %eax
  801209:	eb 03                	jmp    80120e <strtol+0x144>
  80120b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80120e:	c9                   	leave  
  80120f:	c3                   	ret    

00801210 <ltostr>:

void
ltostr(long value, char *str)
{
  801210:	55                   	push   %ebp
  801211:	89 e5                	mov    %esp,%ebp
  801213:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801216:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80121d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801224:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801228:	79 13                	jns    80123d <ltostr+0x2d>
	{
		neg = 1;
  80122a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801231:	8b 45 0c             	mov    0xc(%ebp),%eax
  801234:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801237:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80123a:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80123d:	8b 45 08             	mov    0x8(%ebp),%eax
  801240:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801245:	99                   	cltd   
  801246:	f7 f9                	idiv   %ecx
  801248:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80124b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80124e:	8d 50 01             	lea    0x1(%eax),%edx
  801251:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801254:	89 c2                	mov    %eax,%edx
  801256:	8b 45 0c             	mov    0xc(%ebp),%eax
  801259:	01 d0                	add    %edx,%eax
  80125b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80125e:	83 c2 30             	add    $0x30,%edx
  801261:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801263:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801266:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80126b:	f7 e9                	imul   %ecx
  80126d:	c1 fa 02             	sar    $0x2,%edx
  801270:	89 c8                	mov    %ecx,%eax
  801272:	c1 f8 1f             	sar    $0x1f,%eax
  801275:	29 c2                	sub    %eax,%edx
  801277:	89 d0                	mov    %edx,%eax
  801279:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80127c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801280:	75 bb                	jne    80123d <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801282:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801289:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80128c:	48                   	dec    %eax
  80128d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801290:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801294:	74 3d                	je     8012d3 <ltostr+0xc3>
		start = 1 ;
  801296:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80129d:	eb 34                	jmp    8012d3 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80129f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a5:	01 d0                	add    %edx,%eax
  8012a7:	8a 00                	mov    (%eax),%al
  8012a9:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012ac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b2:	01 c2                	add    %eax,%edx
  8012b4:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ba:	01 c8                	add    %ecx,%eax
  8012bc:	8a 00                	mov    (%eax),%al
  8012be:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012c0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c6:	01 c2                	add    %eax,%edx
  8012c8:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012cb:	88 02                	mov    %al,(%edx)
		start++ ;
  8012cd:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012d0:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012d6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012d9:	7c c4                	jl     80129f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012db:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e1:	01 d0                	add    %edx,%eax
  8012e3:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8012e6:	90                   	nop
  8012e7:	c9                   	leave  
  8012e8:	c3                   	ret    

008012e9 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8012e9:	55                   	push   %ebp
  8012ea:	89 e5                	mov    %esp,%ebp
  8012ec:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8012ef:	ff 75 08             	pushl  0x8(%ebp)
  8012f2:	e8 c4 f9 ff ff       	call   800cbb <strlen>
  8012f7:	83 c4 04             	add    $0x4,%esp
  8012fa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8012fd:	ff 75 0c             	pushl  0xc(%ebp)
  801300:	e8 b6 f9 ff ff       	call   800cbb <strlen>
  801305:	83 c4 04             	add    $0x4,%esp
  801308:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80130b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801312:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801319:	eb 17                	jmp    801332 <strcconcat+0x49>
		final[s] = str1[s] ;
  80131b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80131e:	8b 45 10             	mov    0x10(%ebp),%eax
  801321:	01 c2                	add    %eax,%edx
  801323:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801326:	8b 45 08             	mov    0x8(%ebp),%eax
  801329:	01 c8                	add    %ecx,%eax
  80132b:	8a 00                	mov    (%eax),%al
  80132d:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80132f:	ff 45 fc             	incl   -0x4(%ebp)
  801332:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801335:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801338:	7c e1                	jl     80131b <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80133a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801341:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801348:	eb 1f                	jmp    801369 <strcconcat+0x80>
		final[s++] = str2[i] ;
  80134a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80134d:	8d 50 01             	lea    0x1(%eax),%edx
  801350:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801353:	89 c2                	mov    %eax,%edx
  801355:	8b 45 10             	mov    0x10(%ebp),%eax
  801358:	01 c2                	add    %eax,%edx
  80135a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80135d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801360:	01 c8                	add    %ecx,%eax
  801362:	8a 00                	mov    (%eax),%al
  801364:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801366:	ff 45 f8             	incl   -0x8(%ebp)
  801369:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80136c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80136f:	7c d9                	jl     80134a <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801371:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801374:	8b 45 10             	mov    0x10(%ebp),%eax
  801377:	01 d0                	add    %edx,%eax
  801379:	c6 00 00             	movb   $0x0,(%eax)
}
  80137c:	90                   	nop
  80137d:	c9                   	leave  
  80137e:	c3                   	ret    

0080137f <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80137f:	55                   	push   %ebp
  801380:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801382:	8b 45 14             	mov    0x14(%ebp),%eax
  801385:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80138b:	8b 45 14             	mov    0x14(%ebp),%eax
  80138e:	8b 00                	mov    (%eax),%eax
  801390:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801397:	8b 45 10             	mov    0x10(%ebp),%eax
  80139a:	01 d0                	add    %edx,%eax
  80139c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013a2:	eb 0c                	jmp    8013b0 <strsplit+0x31>
			*string++ = 0;
  8013a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a7:	8d 50 01             	lea    0x1(%eax),%edx
  8013aa:	89 55 08             	mov    %edx,0x8(%ebp)
  8013ad:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b3:	8a 00                	mov    (%eax),%al
  8013b5:	84 c0                	test   %al,%al
  8013b7:	74 18                	je     8013d1 <strsplit+0x52>
  8013b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bc:	8a 00                	mov    (%eax),%al
  8013be:	0f be c0             	movsbl %al,%eax
  8013c1:	50                   	push   %eax
  8013c2:	ff 75 0c             	pushl  0xc(%ebp)
  8013c5:	e8 83 fa ff ff       	call   800e4d <strchr>
  8013ca:	83 c4 08             	add    $0x8,%esp
  8013cd:	85 c0                	test   %eax,%eax
  8013cf:	75 d3                	jne    8013a4 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d4:	8a 00                	mov    (%eax),%al
  8013d6:	84 c0                	test   %al,%al
  8013d8:	74 5a                	je     801434 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013da:	8b 45 14             	mov    0x14(%ebp),%eax
  8013dd:	8b 00                	mov    (%eax),%eax
  8013df:	83 f8 0f             	cmp    $0xf,%eax
  8013e2:	75 07                	jne    8013eb <strsplit+0x6c>
		{
			return 0;
  8013e4:	b8 00 00 00 00       	mov    $0x0,%eax
  8013e9:	eb 66                	jmp    801451 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8013eb:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ee:	8b 00                	mov    (%eax),%eax
  8013f0:	8d 48 01             	lea    0x1(%eax),%ecx
  8013f3:	8b 55 14             	mov    0x14(%ebp),%edx
  8013f6:	89 0a                	mov    %ecx,(%edx)
  8013f8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013ff:	8b 45 10             	mov    0x10(%ebp),%eax
  801402:	01 c2                	add    %eax,%edx
  801404:	8b 45 08             	mov    0x8(%ebp),%eax
  801407:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801409:	eb 03                	jmp    80140e <strsplit+0x8f>
			string++;
  80140b:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80140e:	8b 45 08             	mov    0x8(%ebp),%eax
  801411:	8a 00                	mov    (%eax),%al
  801413:	84 c0                	test   %al,%al
  801415:	74 8b                	je     8013a2 <strsplit+0x23>
  801417:	8b 45 08             	mov    0x8(%ebp),%eax
  80141a:	8a 00                	mov    (%eax),%al
  80141c:	0f be c0             	movsbl %al,%eax
  80141f:	50                   	push   %eax
  801420:	ff 75 0c             	pushl  0xc(%ebp)
  801423:	e8 25 fa ff ff       	call   800e4d <strchr>
  801428:	83 c4 08             	add    $0x8,%esp
  80142b:	85 c0                	test   %eax,%eax
  80142d:	74 dc                	je     80140b <strsplit+0x8c>
			string++;
	}
  80142f:	e9 6e ff ff ff       	jmp    8013a2 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801434:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801435:	8b 45 14             	mov    0x14(%ebp),%eax
  801438:	8b 00                	mov    (%eax),%eax
  80143a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801441:	8b 45 10             	mov    0x10(%ebp),%eax
  801444:	01 d0                	add    %edx,%eax
  801446:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80144c:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801451:	c9                   	leave  
  801452:	c3                   	ret    

00801453 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801453:	55                   	push   %ebp
  801454:	89 e5                	mov    %esp,%ebp
  801456:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801459:	8b 45 08             	mov    0x8(%ebp),%eax
  80145c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80145f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801466:	eb 4a                	jmp    8014b2 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801468:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	01 c2                	add    %eax,%edx
  801470:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801473:	8b 45 0c             	mov    0xc(%ebp),%eax
  801476:	01 c8                	add    %ecx,%eax
  801478:	8a 00                	mov    (%eax),%al
  80147a:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80147c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80147f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801482:	01 d0                	add    %edx,%eax
  801484:	8a 00                	mov    (%eax),%al
  801486:	3c 40                	cmp    $0x40,%al
  801488:	7e 25                	jle    8014af <str2lower+0x5c>
  80148a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80148d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801490:	01 d0                	add    %edx,%eax
  801492:	8a 00                	mov    (%eax),%al
  801494:	3c 5a                	cmp    $0x5a,%al
  801496:	7f 17                	jg     8014af <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801498:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80149b:	8b 45 08             	mov    0x8(%ebp),%eax
  80149e:	01 d0                	add    %edx,%eax
  8014a0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014a3:	8b 55 08             	mov    0x8(%ebp),%edx
  8014a6:	01 ca                	add    %ecx,%edx
  8014a8:	8a 12                	mov    (%edx),%dl
  8014aa:	83 c2 20             	add    $0x20,%edx
  8014ad:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014af:	ff 45 fc             	incl   -0x4(%ebp)
  8014b2:	ff 75 0c             	pushl  0xc(%ebp)
  8014b5:	e8 01 f8 ff ff       	call   800cbb <strlen>
  8014ba:	83 c4 04             	add    $0x4,%esp
  8014bd:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014c0:	7f a6                	jg     801468 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014c2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014c5:	c9                   	leave  
  8014c6:	c3                   	ret    

008014c7 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8014c7:	55                   	push   %ebp
  8014c8:	89 e5                	mov    %esp,%ebp
  8014ca:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8014cd:	a1 10 40 80 00       	mov    0x804010,%eax
  8014d2:	85 c0                	test   %eax,%eax
  8014d4:	74 2d                	je     801503 <uheap_init+0x3c>
	{
		buddy_init();
  8014d6:	e8 38 0d 00 00       	call   802213 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014db:	e8 e2 0b 00 00       	call   8020c2 <sys_get_uheap_strategy>
  8014e0:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  8014e5:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  8014ec:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8014ef:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  8014f6:	00 00 80 
		__firstTimeFlag = 0;
  8014f9:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801500:	00 00 00 
	}
}
  801503:	90                   	nop
  801504:	c9                   	leave  
  801505:	c3                   	ret    

00801506 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801506:	55                   	push   %ebp
  801507:	89 e5                	mov    %esp,%ebp
  801509:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  80150c:	8b 45 08             	mov    0x8(%ebp),%eax
  80150f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801512:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801515:	05 00 00 00 80       	add    $0x80000000,%eax
  80151a:	c1 e8 0c             	shr    $0xc,%eax
  80151d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801520:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801523:	c9                   	leave  
  801524:	c3                   	ret    

00801525 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801525:	55                   	push   %ebp
  801526:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801528:	8b 45 08             	mov    0x8(%ebp),%eax
  80152b:	05 00 00 08 00       	add    $0x80000,%eax
  801530:	c1 e0 0c             	shl    $0xc,%eax
}
  801533:	5d                   	pop    %ebp
  801534:	c3                   	ret    

00801535 <uremgap>:

void uremgap(uint32 curgap)
{
  801535:	55                   	push   %ebp
  801536:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801538:	8b 45 08             	mov    0x8(%ebp),%eax
  80153b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801542:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801547:	74 1d                	je     801566 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801549:	8b 45 08             	mov    0x8(%ebp),%eax
  80154c:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801553:	8b 55 08             	mov    0x8(%ebp),%edx
  801556:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  80155d:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801564:	eb 0f                	jmp    801575 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801566:	8b 45 08             	mov    0x8(%ebp),%eax
  801569:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801570:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801575:	8b 45 08             	mov    0x8(%ebp),%eax
  801578:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80157f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801584:	74 1d                	je     8015a3 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801586:	8b 45 08             	mov    0x8(%ebp),%eax
  801589:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801590:	8b 55 08             	mov    0x8(%ebp),%edx
  801593:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  80159a:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  8015a1:	eb 0f                	jmp    8015b2 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8015a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8015ad:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8015b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b5:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  8015bc:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8015c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c3:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  8015ca:	00 00 00 a0 
}
  8015ce:	90                   	nop
  8015cf:	5d                   	pop    %ebp
  8015d0:	c3                   	ret    

008015d1 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8015d1:	55                   	push   %ebp
  8015d2:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8015d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d7:	8b 55 08             	mov    0x8(%ebp),%edx
  8015da:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  8015e1:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8015e8:	75 1a                	jne    801604 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8015ea:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8015f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f3:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  8015fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015fd:	a3 08 40 80 00       	mov    %eax,0x804008
  801602:	eb 21                	jmp    801625 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801604:	8b 45 08             	mov    0x8(%ebp),%eax
  801607:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  80160e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801611:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  801618:	8b 45 08             	mov    0x8(%ebp),%eax
  80161b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80161e:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801625:	8b 45 0c             	mov    0xc(%ebp),%eax
  801628:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80162f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801634:	74 16                	je     80164c <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801636:	8b 45 0c             	mov    0xc(%ebp),%eax
  801639:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801640:	8b 55 0c             	mov    0xc(%ebp),%edx
  801643:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  80164a:	eb 08                	jmp    801654 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  80164c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80164f:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801654:	90                   	nop
  801655:	5d                   	pop    %ebp
  801656:	c3                   	ret    

00801657 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801657:	55                   	push   %ebp
  801658:	89 e5                	mov    %esp,%ebp
  80165a:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80165d:	83 ec 0c             	sub    $0xc,%esp
  801660:	68 00 10 00 00       	push   $0x1000
  801665:	e8 6a 00 00 00       	call   8016d4 <malloc>
  80166a:	83 c4 10             	add    $0x10,%esp
  80166d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801670:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801674:	75 07                	jne    80167d <create_buddy_space+0x26>
  801676:	b8 00 00 00 00       	mov    $0x0,%eax
  80167b:	eb 22                	jmp    80169f <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80167d:	83 ec 0c             	sub    $0xc,%esp
  801680:	ff 75 f4             	pushl  -0xc(%ebp)
  801683:	e8 7e fe ff ff       	call   801506 <ugetindex>
  801688:	83 c4 10             	add    $0x10,%esp
  80168b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80168e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801691:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  801698:	01 00 00 00 
	return va;
  80169c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80169f:	c9                   	leave  
  8016a0:	c3                   	ret    

008016a1 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8016a1:	55                   	push   %ebp
  8016a2:	89 e5                	mov    %esp,%ebp
  8016a4:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8016a7:	ff 75 08             	pushl  0x8(%ebp)
  8016aa:	e8 57 fe ff ff       	call   801506 <ugetindex>
  8016af:	83 c4 04             	add    $0x4,%esp
  8016b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8016b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016b8:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  8016bf:	00 00 00 00 
	free(va);
  8016c3:	83 ec 0c             	sub    $0xc,%esp
  8016c6:	ff 75 08             	pushl  0x8(%ebp)
  8016c9:	e8 4c 02 00 00       	call   80191a <free>
  8016ce:	83 c4 10             	add    $0x10,%esp
}
  8016d1:	90                   	nop
  8016d2:	c9                   	leave  
  8016d3:	c3                   	ret    

008016d4 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8016d4:	55                   	push   %ebp
  8016d5:	89 e5                	mov    %esp,%ebp
  8016d7:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8016da:	e8 e8 fd ff ff       	call   8014c7 <uheap_init>
	if (size == 0) return NULL ;
  8016df:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8016e3:	75 0a                	jne    8016ef <malloc+0x1b>
  8016e5:	b8 00 00 00 00       	mov    $0x0,%eax
  8016ea:	e9 29 02 00 00       	jmp    801918 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8016ef:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8016f6:	77 13                	ja     80170b <malloc+0x37>
  8016f8:	83 ec 0c             	sub    $0xc,%esp
  8016fb:	ff 75 08             	pushl  0x8(%ebp)
  8016fe:	e8 ca 0b 00 00       	call   8022cd <alloc_block>
  801703:	83 c4 10             	add    $0x10,%esp
  801706:	e9 0d 02 00 00       	jmp    801918 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80170b:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801712:	76 0a                	jbe    80171e <malloc+0x4a>
  801714:	b8 00 00 00 00       	mov    $0x0,%eax
  801719:	e9 fa 01 00 00       	jmp    801918 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  80171e:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801725:	8b 55 08             	mov    0x8(%ebp),%edx
  801728:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80172b:	01 d0                	add    %edx,%eax
  80172d:	48                   	dec    %eax
  80172e:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801731:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801734:	ba 00 00 00 00       	mov    $0x0,%edx
  801739:	f7 75 ec             	divl   -0x14(%ebp)
  80173c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80173f:	29 d0                	sub    %edx,%eax
  801741:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801744:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80174b:	a1 08 40 80 00       	mov    0x804008,%eax
  801750:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801753:	eb 4b                	jmp    8017a0 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801755:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801758:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80175f:	3b 45 08             	cmp    0x8(%ebp),%eax
  801762:	75 08                	jne    80176c <malloc+0x98>
			mx = cur;
  801764:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801767:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80176a:	eb 3d                	jmp    8017a9 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80176c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801773:	74 18                	je     80178d <malloc+0xb9>
  801775:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801778:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  80177f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801782:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801789:	39 c2                	cmp    %eax,%edx
  80178b:	73 06                	jae    801793 <malloc+0xbf>
  80178d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801790:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801793:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801796:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80179d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017a0:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8017a7:	75 ac                	jne    801755 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8017a9:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8017b0:	0f 84 a3 00 00 00    	je     801859 <malloc+0x185>
  8017b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017b9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017c0:	3b 45 08             	cmp    0x8(%ebp),%eax
  8017c3:	0f 86 90 00 00 00    	jbe    801859 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8017c9:	83 ec 0c             	sub    $0xc,%esp
  8017cc:	ff 75 f0             	pushl  -0x10(%ebp)
  8017cf:	e8 51 fd ff ff       	call   801525 <ugetaddr>
  8017d4:	83 c4 10             	add    $0x10,%esp
  8017d7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8017da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017dd:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017e4:	2b 45 08             	sub    0x8(%ebp),%eax
  8017e7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8017ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ed:	c1 e8 0c             	shr    $0xc,%eax
  8017f0:	89 c2                	mov    %eax,%edx
  8017f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017f5:	01 d0                	add    %edx,%eax
  8017f7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8017fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017fd:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801804:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801807:	83 ec 0c             	sub    $0xc,%esp
  80180a:	ff 75 f0             	pushl  -0x10(%ebp)
  80180d:	e8 23 fd ff ff       	call   801535 <uremgap>
  801812:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801815:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801818:	8b 55 08             	mov    0x8(%ebp),%edx
  80181b:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  801822:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801825:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801828:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  80182f:	83 ec 08             	sub    $0x8,%esp
  801832:	ff 75 dc             	pushl  -0x24(%ebp)
  801835:	ff 75 d8             	pushl  -0x28(%ebp)
  801838:	e8 94 fd ff ff       	call   8015d1 <uaddgap>
  80183d:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801840:	83 ec 08             	sub    $0x8,%esp
  801843:	ff 75 08             	pushl  0x8(%ebp)
  801846:	ff 75 e4             	pushl  -0x1c(%ebp)
  801849:	e8 a9 09 00 00       	call   8021f7 <sys_allocate_user_mem>
  80184e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801851:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801854:	e9 bf 00 00 00       	jmp    801918 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801859:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801860:	74 51                	je     8018b3 <malloc+0x1df>
  801862:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801865:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80186c:	3b 45 08             	cmp    0x8(%ebp),%eax
  80186f:	75 42                	jne    8018b3 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801871:	83 ec 0c             	sub    $0xc,%esp
  801874:	ff 75 f0             	pushl  -0x10(%ebp)
  801877:	e8 a9 fc ff ff       	call   801525 <ugetaddr>
  80187c:	83 c4 10             	add    $0x10,%esp
  80187f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801882:	83 ec 0c             	sub    $0xc,%esp
  801885:	ff 75 f0             	pushl  -0x10(%ebp)
  801888:	e8 a8 fc ff ff       	call   801535 <uremgap>
  80188d:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801890:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801893:	8b 55 08             	mov    0x8(%ebp),%edx
  801896:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80189d:	83 ec 08             	sub    $0x8,%esp
  8018a0:	ff 75 08             	pushl  0x8(%ebp)
  8018a3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018a6:	e8 4c 09 00 00       	call   8021f7 <sys_allocate_user_mem>
  8018ab:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8018ae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8018b1:	eb 65                	jmp    801918 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8018b3:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8018b8:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8018bd:	29 c2                	sub    %eax,%edx
  8018bf:	89 d0                	mov    %edx,%eax
  8018c1:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018c4:	73 07                	jae    8018cd <malloc+0x1f9>
  8018c6:	b8 00 00 00 00       	mov    $0x0,%eax
  8018cb:	eb 4b                	jmp    801918 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8018cd:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8018d2:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8018d5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8018d8:	83 ec 0c             	sub    $0xc,%esp
  8018db:	50                   	push   %eax
  8018dc:	e8 25 fc ff ff       	call   801506 <ugetindex>
  8018e1:	83 c4 10             	add    $0x10,%esp
  8018e4:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8018e7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018ea:	8b 55 08             	mov    0x8(%ebp),%edx
  8018ed:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  8018f4:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8018fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fd:	01 d0                	add    %edx,%eax
  8018ff:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801904:	83 ec 08             	sub    $0x8,%esp
  801907:	ff 75 08             	pushl  0x8(%ebp)
  80190a:	ff 75 d0             	pushl  -0x30(%ebp)
  80190d:	e8 e5 08 00 00       	call   8021f7 <sys_allocate_user_mem>
  801912:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801915:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801918:	c9                   	leave  
  801919:	c3                   	ret    

0080191a <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80191a:	55                   	push   %ebp
  80191b:	89 e5                	mov    %esp,%ebp
  80191d:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801920:	8b 45 08             	mov    0x8(%ebp),%eax
  801923:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801926:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801929:	85 c0                	test   %eax,%eax
  80192b:	0f 89 fd 01 00 00    	jns    801b2e <free+0x214>
  801931:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801936:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801939:	0f 83 ef 01 00 00    	jae    801b2e <free+0x214>
  80193f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801943:	0f 84 e5 01 00 00    	je     801b2e <free+0x214>
	uint32 index = ugetindex((void*)va);
  801949:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80194c:	50                   	push   %eax
  80194d:	e8 b4 fb ff ff       	call   801506 <ugetindex>
  801952:	83 c4 04             	add    $0x4,%esp
  801955:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801958:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80195b:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801962:	85 c0                	test   %eax,%eax
  801964:	74 13                	je     801979 <free+0x5f>
		free_block(virtual_address);
  801966:	83 ec 0c             	sub    $0xc,%esp
  801969:	ff 75 08             	pushl  0x8(%ebp)
  80196c:	e8 12 0e 00 00       	call   802783 <free_block>
  801971:	83 c4 10             	add    $0x10,%esp
		return;
  801974:	e9 b9 01 00 00       	jmp    801b32 <free+0x218>
	}
	uint32 size = usz[index];
  801979:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80197c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801983:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801986:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801989:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80198c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801993:	a1 08 40 80 00       	mov    0x804008,%eax
  801998:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80199b:	eb 1b                	jmp    8019b8 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80199d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a0:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8019a3:	73 1e                	jae    8019c3 <free+0xa9>
  8019a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8019ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019ae:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8019b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019b8:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8019bf:	75 dc                	jne    80199d <free+0x83>
  8019c1:	eb 01                	jmp    8019c4 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8019c3:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8019c4:	83 ec 08             	sub    $0x8,%esp
  8019c7:	ff 75 e0             	pushl  -0x20(%ebp)
  8019ca:	ff 75 f0             	pushl  -0x10(%ebp)
  8019cd:	e8 ff fb ff ff       	call   8015d1 <uaddgap>
  8019d2:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8019d5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019d8:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8019df:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8019e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019e5:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8019ec:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8019ef:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8019f6:	74 55                	je     801a4d <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8019f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019fb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a02:	c1 e8 0c             	shr    $0xc,%eax
  801a05:	89 c2                	mov    %eax,%edx
  801a07:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a0a:	01 d0                	add    %edx,%eax
  801a0c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a0f:	75 3c                	jne    801a4d <free+0x133>
			usz[cur] += usz[nxt];
  801a11:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a14:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801a1b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a1e:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a25:	01 c2                	add    %eax,%edx
  801a27:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a2a:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801a31:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a34:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801a3b:	00 00 00 00 
			uremgap(nxt);
  801a3f:	83 ec 0c             	sub    $0xc,%esp
  801a42:	ff 75 dc             	pushl  -0x24(%ebp)
  801a45:	e8 eb fa ff ff       	call   801535 <uremgap>
  801a4a:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801a4d:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801a54:	74 5b                	je     801ab1 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801a56:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a59:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a60:	c1 e8 0c             	shr    $0xc,%eax
  801a63:	89 c2                	mov    %eax,%edx
  801a65:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a68:	01 d0                	add    %edx,%eax
  801a6a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a6d:	75 42                	jne    801ab1 <free+0x197>
			usz[prv] += usz[cur];
  801a6f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a72:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801a79:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a7c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a83:	01 c2                	add    %eax,%edx
  801a85:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a88:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801a8f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a92:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801a99:	00 00 00 00 
			uremgap(cur);
  801a9d:	83 ec 0c             	sub    $0xc,%esp
  801aa0:	ff 75 e0             	pushl  -0x20(%ebp)
  801aa3:	e8 8d fa ff ff       	call   801535 <uremgap>
  801aa8:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801aab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801aae:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801ab1:	83 ec 08             	sub    $0x8,%esp
  801ab4:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ab7:	ff 75 ec             	pushl  -0x14(%ebp)
  801aba:	e8 1c 07 00 00       	call   8021db <sys_free_user_mem>
  801abf:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801ac2:	eb 5c                	jmp    801b20 <free+0x206>
		uint32 tmp = ULastGap;
  801ac4:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801ac9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801acc:	83 ec 0c             	sub    $0xc,%esp
  801acf:	ff 75 d4             	pushl  -0x2c(%ebp)
  801ad2:	e8 4e fa ff ff       	call   801525 <ugetaddr>
  801ad7:	83 c4 10             	add    $0x10,%esp
  801ada:	89 c2                	mov    %eax,%edx
  801adc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801adf:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ae6:	01 c2                	add    %eax,%edx
  801ae8:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801aed:	39 c2                	cmp    %eax,%edx
  801aef:	75 40                	jne    801b31 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801af1:	83 ec 0c             	sub    $0xc,%esp
  801af4:	ff 75 d4             	pushl  -0x2c(%ebp)
  801af7:	e8 29 fa ff ff       	call   801525 <ugetaddr>
  801afc:	83 c4 10             	add    $0x10,%esp
  801aff:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801b04:	83 ec 0c             	sub    $0xc,%esp
  801b07:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b0a:	e8 26 fa ff ff       	call   801535 <uremgap>
  801b0f:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801b12:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b15:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b1c:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801b20:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b25:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b2a:	75 98                	jne    801ac4 <free+0x1aa>
  801b2c:	eb 04                	jmp    801b32 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801b2e:	90                   	nop
  801b2f:	eb 01                	jmp    801b32 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801b31:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801b32:	c9                   	leave  
  801b33:	c3                   	ret    

00801b34 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801b34:	55                   	push   %ebp
  801b35:	89 e5                	mov    %esp,%ebp
  801b37:	83 ec 38             	sub    $0x38,%esp
  801b3a:	8b 45 10             	mov    0x10(%ebp),%eax
  801b3d:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801b40:	e8 82 f9 ff ff       	call   8014c7 <uheap_init>
	if (size == 0) return NULL ;
  801b45:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b49:	75 0a                	jne    801b55 <smalloc+0x21>
  801b4b:	b8 00 00 00 00       	mov    $0x0,%eax
  801b50:	e9 87 00 00 00       	jmp    801bdc <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801b55:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801b5c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b5f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b62:	01 d0                	add    %edx,%eax
  801b64:	48                   	dec    %eax
  801b65:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801b68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b6b:	ba 00 00 00 00       	mov    $0x0,%edx
  801b70:	f7 75 f4             	divl   -0xc(%ebp)
  801b73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b76:	29 d0                	sub    %edx,%eax
  801b78:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801b7b:	83 ec 0c             	sub    $0xc,%esp
  801b7e:	ff 75 ec             	pushl  -0x14(%ebp)
  801b81:	e8 4e fb ff ff       	call   8016d4 <malloc>
  801b86:	83 c4 10             	add    $0x10,%esp
  801b89:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801b8c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801b90:	75 07                	jne    801b99 <smalloc+0x65>
  801b92:	b8 00 00 00 00       	mov    $0x0,%eax
  801b97:	eb 43                	jmp    801bdc <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801b99:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801b9d:	ff 75 e8             	pushl  -0x18(%ebp)
  801ba0:	50                   	push   %eax
  801ba1:	ff 75 0c             	pushl  0xc(%ebp)
  801ba4:	ff 75 08             	pushl  0x8(%ebp)
  801ba7:	e8 eb 02 00 00       	call   801e97 <sys_create_shared_object>
  801bac:	83 c4 10             	add    $0x10,%esp
  801baf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801bb2:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801bb6:	74 0c                	je     801bc4 <smalloc+0x90>
  801bb8:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801bbc:	74 06                	je     801bc4 <smalloc+0x90>
  801bbe:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801bc2:	75 15                	jne    801bd9 <smalloc+0xa5>
		free(va);
  801bc4:	83 ec 0c             	sub    $0xc,%esp
  801bc7:	ff 75 e8             	pushl  -0x18(%ebp)
  801bca:	e8 4b fd ff ff       	call   80191a <free>
  801bcf:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801bd2:	b8 00 00 00 00       	mov    $0x0,%eax
  801bd7:	eb 03                	jmp    801bdc <smalloc+0xa8>
	}
	return va;
  801bd9:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801bdc:	c9                   	leave  
  801bdd:	c3                   	ret    

00801bde <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801bde:	55                   	push   %ebp
  801bdf:	89 e5                	mov    %esp,%ebp
  801be1:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801be4:	e8 de f8 ff ff       	call   8014c7 <uheap_init>
	//==============================================================
	int size = 0;
  801be9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801bf0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf3:	83 ec 04             	sub    $0x4,%esp
  801bf6:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801bf9:	52                   	push   %edx
  801bfa:	ff 75 0c             	pushl  0xc(%ebp)
  801bfd:	50                   	push   %eax
  801bfe:	e8 be 02 00 00       	call   801ec1 <sys_get_share_info>
  801c03:	83 c4 10             	add    $0x10,%esp
  801c06:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801c09:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801c0d:	75 07                	jne    801c16 <sget+0x38>
  801c0f:	b8 00 00 00 00       	mov    $0x0,%eax
  801c14:	eb 6b                	jmp    801c81 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801c16:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801c1d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c20:	89 c2                	mov    %eax,%edx
  801c22:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c25:	01 d0                	add    %edx,%eax
  801c27:	48                   	dec    %eax
  801c28:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801c2b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c2e:	ba 00 00 00 00       	mov    $0x0,%edx
  801c33:	f7 75 f0             	divl   -0x10(%ebp)
  801c36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c39:	29 d0                	sub    %edx,%eax
  801c3b:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801c3e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c41:	83 ec 0c             	sub    $0xc,%esp
  801c44:	50                   	push   %eax
  801c45:	e8 8a fa ff ff       	call   8016d4 <malloc>
  801c4a:	83 c4 10             	add    $0x10,%esp
  801c4d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c50:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c54:	75 07                	jne    801c5d <sget+0x7f>
  801c56:	b8 00 00 00 00       	mov    $0x0,%eax
  801c5b:	eb 24                	jmp    801c81 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801c5d:	83 ec 08             	sub    $0x8,%esp
  801c60:	ff 75 e8             	pushl  -0x18(%ebp)
  801c63:	ff 75 f4             	pushl  -0xc(%ebp)
  801c66:	e8 74 02 00 00       	call   801edf <sys_get_shared_object>
  801c6b:	83 c4 10             	add    $0x10,%esp
  801c6e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801c71:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801c75:	75 05                	jne    801c7c <sget+0x9e>
  801c77:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c7a:	eb 05                	jmp    801c81 <sget+0xa3>
	else return NULL;
  801c7c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801c81:	c9                   	leave  
  801c82:	c3                   	ret    

00801c83 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801c83:	55                   	push   %ebp
  801c84:	89 e5                	mov    %esp,%ebp
  801c86:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801c89:	83 ec 04             	sub    $0x4,%esp
  801c8c:	68 e8 35 80 00       	push   $0x8035e8
  801c91:	68 10 01 00 00       	push   $0x110
  801c96:	68 0c 36 80 00       	push   $0x80360c
  801c9b:	e8 0c 0f 00 00       	call   802bac <_panic>

00801ca0 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801ca0:	55                   	push   %ebp
  801ca1:	89 e5                	mov    %esp,%ebp
  801ca3:	57                   	push   %edi
  801ca4:	56                   	push   %esi
  801ca5:	53                   	push   %ebx
  801ca6:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801ca9:	8b 45 08             	mov    0x8(%ebp),%eax
  801cac:	8b 55 0c             	mov    0xc(%ebp),%edx
  801caf:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801cb2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801cb5:	8b 7d 18             	mov    0x18(%ebp),%edi
  801cb8:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801cbb:	cd 30                	int    $0x30
  801cbd:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801cc0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801cc3:	83 c4 10             	add    $0x10,%esp
  801cc6:	5b                   	pop    %ebx
  801cc7:	5e                   	pop    %esi
  801cc8:	5f                   	pop    %edi
  801cc9:	5d                   	pop    %ebp
  801cca:	c3                   	ret    

00801ccb <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801ccb:	55                   	push   %ebp
  801ccc:	89 e5                	mov    %esp,%ebp
  801cce:	83 ec 04             	sub    $0x4,%esp
  801cd1:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801cd7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801cda:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801cde:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce1:	6a 00                	push   $0x0
  801ce3:	51                   	push   %ecx
  801ce4:	52                   	push   %edx
  801ce5:	ff 75 0c             	pushl  0xc(%ebp)
  801ce8:	50                   	push   %eax
  801ce9:	6a 00                	push   $0x0
  801ceb:	e8 b0 ff ff ff       	call   801ca0 <syscall>
  801cf0:	83 c4 18             	add    $0x18,%esp
}
  801cf3:	90                   	nop
  801cf4:	c9                   	leave  
  801cf5:	c3                   	ret    

00801cf6 <sys_cgetc>:

int
sys_cgetc(void)
{
  801cf6:	55                   	push   %ebp
  801cf7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801cf9:	6a 00                	push   $0x0
  801cfb:	6a 00                	push   $0x0
  801cfd:	6a 00                	push   $0x0
  801cff:	6a 00                	push   $0x0
  801d01:	6a 00                	push   $0x0
  801d03:	6a 02                	push   $0x2
  801d05:	e8 96 ff ff ff       	call   801ca0 <syscall>
  801d0a:	83 c4 18             	add    $0x18,%esp
}
  801d0d:	c9                   	leave  
  801d0e:	c3                   	ret    

00801d0f <sys_lock_cons>:

void sys_lock_cons(void)
{
  801d0f:	55                   	push   %ebp
  801d10:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801d12:	6a 00                	push   $0x0
  801d14:	6a 00                	push   $0x0
  801d16:	6a 00                	push   $0x0
  801d18:	6a 00                	push   $0x0
  801d1a:	6a 00                	push   $0x0
  801d1c:	6a 03                	push   $0x3
  801d1e:	e8 7d ff ff ff       	call   801ca0 <syscall>
  801d23:	83 c4 18             	add    $0x18,%esp
}
  801d26:	90                   	nop
  801d27:	c9                   	leave  
  801d28:	c3                   	ret    

00801d29 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801d29:	55                   	push   %ebp
  801d2a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801d2c:	6a 00                	push   $0x0
  801d2e:	6a 00                	push   $0x0
  801d30:	6a 00                	push   $0x0
  801d32:	6a 00                	push   $0x0
  801d34:	6a 00                	push   $0x0
  801d36:	6a 04                	push   $0x4
  801d38:	e8 63 ff ff ff       	call   801ca0 <syscall>
  801d3d:	83 c4 18             	add    $0x18,%esp
}
  801d40:	90                   	nop
  801d41:	c9                   	leave  
  801d42:	c3                   	ret    

00801d43 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d43:	55                   	push   %ebp
  801d44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d46:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d49:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4c:	6a 00                	push   $0x0
  801d4e:	6a 00                	push   $0x0
  801d50:	6a 00                	push   $0x0
  801d52:	52                   	push   %edx
  801d53:	50                   	push   %eax
  801d54:	6a 08                	push   $0x8
  801d56:	e8 45 ff ff ff       	call   801ca0 <syscall>
  801d5b:	83 c4 18             	add    $0x18,%esp
}
  801d5e:	c9                   	leave  
  801d5f:	c3                   	ret    

00801d60 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d60:	55                   	push   %ebp
  801d61:	89 e5                	mov    %esp,%ebp
  801d63:	56                   	push   %esi
  801d64:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801d65:	8b 75 18             	mov    0x18(%ebp),%esi
  801d68:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d6b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d6e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d71:	8b 45 08             	mov    0x8(%ebp),%eax
  801d74:	56                   	push   %esi
  801d75:	53                   	push   %ebx
  801d76:	51                   	push   %ecx
  801d77:	52                   	push   %edx
  801d78:	50                   	push   %eax
  801d79:	6a 09                	push   $0x9
  801d7b:	e8 20 ff ff ff       	call   801ca0 <syscall>
  801d80:	83 c4 18             	add    $0x18,%esp
}
  801d83:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d86:	5b                   	pop    %ebx
  801d87:	5e                   	pop    %esi
  801d88:	5d                   	pop    %ebp
  801d89:	c3                   	ret    

00801d8a <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801d8a:	55                   	push   %ebp
  801d8b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801d8d:	6a 00                	push   $0x0
  801d8f:	6a 00                	push   $0x0
  801d91:	6a 00                	push   $0x0
  801d93:	6a 00                	push   $0x0
  801d95:	ff 75 08             	pushl  0x8(%ebp)
  801d98:	6a 0a                	push   $0xa
  801d9a:	e8 01 ff ff ff       	call   801ca0 <syscall>
  801d9f:	83 c4 18             	add    $0x18,%esp
}
  801da2:	c9                   	leave  
  801da3:	c3                   	ret    

00801da4 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801da4:	55                   	push   %ebp
  801da5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801da7:	6a 00                	push   $0x0
  801da9:	6a 00                	push   $0x0
  801dab:	6a 00                	push   $0x0
  801dad:	ff 75 0c             	pushl  0xc(%ebp)
  801db0:	ff 75 08             	pushl  0x8(%ebp)
  801db3:	6a 0b                	push   $0xb
  801db5:	e8 e6 fe ff ff       	call   801ca0 <syscall>
  801dba:	83 c4 18             	add    $0x18,%esp
}
  801dbd:	c9                   	leave  
  801dbe:	c3                   	ret    

00801dbf <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801dbf:	55                   	push   %ebp
  801dc0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801dc2:	6a 00                	push   $0x0
  801dc4:	6a 00                	push   $0x0
  801dc6:	6a 00                	push   $0x0
  801dc8:	6a 00                	push   $0x0
  801dca:	6a 00                	push   $0x0
  801dcc:	6a 0c                	push   $0xc
  801dce:	e8 cd fe ff ff       	call   801ca0 <syscall>
  801dd3:	83 c4 18             	add    $0x18,%esp
}
  801dd6:	c9                   	leave  
  801dd7:	c3                   	ret    

00801dd8 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801dd8:	55                   	push   %ebp
  801dd9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ddb:	6a 00                	push   $0x0
  801ddd:	6a 00                	push   $0x0
  801ddf:	6a 00                	push   $0x0
  801de1:	6a 00                	push   $0x0
  801de3:	6a 00                	push   $0x0
  801de5:	6a 0d                	push   $0xd
  801de7:	e8 b4 fe ff ff       	call   801ca0 <syscall>
  801dec:	83 c4 18             	add    $0x18,%esp
}
  801def:	c9                   	leave  
  801df0:	c3                   	ret    

00801df1 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801df1:	55                   	push   %ebp
  801df2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801df4:	6a 00                	push   $0x0
  801df6:	6a 00                	push   $0x0
  801df8:	6a 00                	push   $0x0
  801dfa:	6a 00                	push   $0x0
  801dfc:	6a 00                	push   $0x0
  801dfe:	6a 0e                	push   $0xe
  801e00:	e8 9b fe ff ff       	call   801ca0 <syscall>
  801e05:	83 c4 18             	add    $0x18,%esp
}
  801e08:	c9                   	leave  
  801e09:	c3                   	ret    

00801e0a <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801e0a:	55                   	push   %ebp
  801e0b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801e0d:	6a 00                	push   $0x0
  801e0f:	6a 00                	push   $0x0
  801e11:	6a 00                	push   $0x0
  801e13:	6a 00                	push   $0x0
  801e15:	6a 00                	push   $0x0
  801e17:	6a 0f                	push   $0xf
  801e19:	e8 82 fe ff ff       	call   801ca0 <syscall>
  801e1e:	83 c4 18             	add    $0x18,%esp
}
  801e21:	c9                   	leave  
  801e22:	c3                   	ret    

00801e23 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801e23:	55                   	push   %ebp
  801e24:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801e26:	6a 00                	push   $0x0
  801e28:	6a 00                	push   $0x0
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	ff 75 08             	pushl  0x8(%ebp)
  801e31:	6a 10                	push   $0x10
  801e33:	e8 68 fe ff ff       	call   801ca0 <syscall>
  801e38:	83 c4 18             	add    $0x18,%esp
}
  801e3b:	c9                   	leave  
  801e3c:	c3                   	ret    

00801e3d <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e3d:	55                   	push   %ebp
  801e3e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e40:	6a 00                	push   $0x0
  801e42:	6a 00                	push   $0x0
  801e44:	6a 00                	push   $0x0
  801e46:	6a 00                	push   $0x0
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 11                	push   $0x11
  801e4c:	e8 4f fe ff ff       	call   801ca0 <syscall>
  801e51:	83 c4 18             	add    $0x18,%esp
}
  801e54:	90                   	nop
  801e55:	c9                   	leave  
  801e56:	c3                   	ret    

00801e57 <sys_cputc>:

void
sys_cputc(const char c)
{
  801e57:	55                   	push   %ebp
  801e58:	89 e5                	mov    %esp,%ebp
  801e5a:	83 ec 04             	sub    $0x4,%esp
  801e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e60:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801e63:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e67:	6a 00                	push   $0x0
  801e69:	6a 00                	push   $0x0
  801e6b:	6a 00                	push   $0x0
  801e6d:	6a 00                	push   $0x0
  801e6f:	50                   	push   %eax
  801e70:	6a 01                	push   $0x1
  801e72:	e8 29 fe ff ff       	call   801ca0 <syscall>
  801e77:	83 c4 18             	add    $0x18,%esp
}
  801e7a:	90                   	nop
  801e7b:	c9                   	leave  
  801e7c:	c3                   	ret    

00801e7d <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801e7d:	55                   	push   %ebp
  801e7e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801e80:	6a 00                	push   $0x0
  801e82:	6a 00                	push   $0x0
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	6a 14                	push   $0x14
  801e8c:	e8 0f fe ff ff       	call   801ca0 <syscall>
  801e91:	83 c4 18             	add    $0x18,%esp
}
  801e94:	90                   	nop
  801e95:	c9                   	leave  
  801e96:	c3                   	ret    

00801e97 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801e97:	55                   	push   %ebp
  801e98:	89 e5                	mov    %esp,%ebp
  801e9a:	83 ec 04             	sub    $0x4,%esp
  801e9d:	8b 45 10             	mov    0x10(%ebp),%eax
  801ea0:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801ea3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ea6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  801ead:	6a 00                	push   $0x0
  801eaf:	51                   	push   %ecx
  801eb0:	52                   	push   %edx
  801eb1:	ff 75 0c             	pushl  0xc(%ebp)
  801eb4:	50                   	push   %eax
  801eb5:	6a 15                	push   $0x15
  801eb7:	e8 e4 fd ff ff       	call   801ca0 <syscall>
  801ebc:	83 c4 18             	add    $0x18,%esp
}
  801ebf:	c9                   	leave  
  801ec0:	c3                   	ret    

00801ec1 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801ec1:	55                   	push   %ebp
  801ec2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801ec4:	8b 55 10             	mov    0x10(%ebp),%edx
  801ec7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eca:	6a 00                	push   $0x0
  801ecc:	6a 00                	push   $0x0
  801ece:	52                   	push   %edx
  801ecf:	50                   	push   %eax
  801ed0:	ff 75 08             	pushl  0x8(%ebp)
  801ed3:	6a 16                	push   $0x16
  801ed5:	e8 c6 fd ff ff       	call   801ca0 <syscall>
  801eda:	83 c4 18             	add    $0x18,%esp
}
  801edd:	c9                   	leave  
  801ede:	c3                   	ret    

00801edf <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801edf:	55                   	push   %ebp
  801ee0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ee2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee8:	6a 00                	push   $0x0
  801eea:	6a 00                	push   $0x0
  801eec:	6a 00                	push   $0x0
  801eee:	52                   	push   %edx
  801eef:	50                   	push   %eax
  801ef0:	6a 17                	push   $0x17
  801ef2:	e8 a9 fd ff ff       	call   801ca0 <syscall>
  801ef7:	83 c4 18             	add    $0x18,%esp
}
  801efa:	c9                   	leave  
  801efb:	c3                   	ret    

00801efc <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801efc:	55                   	push   %ebp
  801efd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801eff:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f02:	8b 45 08             	mov    0x8(%ebp),%eax
  801f05:	6a 00                	push   $0x0
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	52                   	push   %edx
  801f0c:	50                   	push   %eax
  801f0d:	6a 18                	push   $0x18
  801f0f:	e8 8c fd ff ff       	call   801ca0 <syscall>
  801f14:	83 c4 18             	add    $0x18,%esp
}
  801f17:	c9                   	leave  
  801f18:	c3                   	ret    

00801f19 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f19:	55                   	push   %ebp
  801f1a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1f:	6a 00                	push   $0x0
  801f21:	ff 75 14             	pushl  0x14(%ebp)
  801f24:	ff 75 10             	pushl  0x10(%ebp)
  801f27:	ff 75 0c             	pushl  0xc(%ebp)
  801f2a:	50                   	push   %eax
  801f2b:	6a 19                	push   $0x19
  801f2d:	e8 6e fd ff ff       	call   801ca0 <syscall>
  801f32:	83 c4 18             	add    $0x18,%esp
}
  801f35:	c9                   	leave  
  801f36:	c3                   	ret    

00801f37 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f37:	55                   	push   %ebp
  801f38:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 00                	push   $0x0
  801f41:	6a 00                	push   $0x0
  801f43:	6a 00                	push   $0x0
  801f45:	50                   	push   %eax
  801f46:	6a 1a                	push   $0x1a
  801f48:	e8 53 fd ff ff       	call   801ca0 <syscall>
  801f4d:	83 c4 18             	add    $0x18,%esp
}
  801f50:	90                   	nop
  801f51:	c9                   	leave  
  801f52:	c3                   	ret    

00801f53 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f53:	55                   	push   %ebp
  801f54:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f56:	8b 45 08             	mov    0x8(%ebp),%eax
  801f59:	6a 00                	push   $0x0
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	50                   	push   %eax
  801f62:	6a 1b                	push   $0x1b
  801f64:	e8 37 fd ff ff       	call   801ca0 <syscall>
  801f69:	83 c4 18             	add    $0x18,%esp
}
  801f6c:	c9                   	leave  
  801f6d:	c3                   	ret    

00801f6e <sys_getenvid>:

int32 sys_getenvid(void)
{
  801f6e:	55                   	push   %ebp
  801f6f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801f71:	6a 00                	push   $0x0
  801f73:	6a 00                	push   $0x0
  801f75:	6a 00                	push   $0x0
  801f77:	6a 00                	push   $0x0
  801f79:	6a 00                	push   $0x0
  801f7b:	6a 05                	push   $0x5
  801f7d:	e8 1e fd ff ff       	call   801ca0 <syscall>
  801f82:	83 c4 18             	add    $0x18,%esp
}
  801f85:	c9                   	leave  
  801f86:	c3                   	ret    

00801f87 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801f87:	55                   	push   %ebp
  801f88:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801f8a:	6a 00                	push   $0x0
  801f8c:	6a 00                	push   $0x0
  801f8e:	6a 00                	push   $0x0
  801f90:	6a 00                	push   $0x0
  801f92:	6a 00                	push   $0x0
  801f94:	6a 06                	push   $0x6
  801f96:	e8 05 fd ff ff       	call   801ca0 <syscall>
  801f9b:	83 c4 18             	add    $0x18,%esp
}
  801f9e:	c9                   	leave  
  801f9f:	c3                   	ret    

00801fa0 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801fa0:	55                   	push   %ebp
  801fa1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801fa3:	6a 00                	push   $0x0
  801fa5:	6a 00                	push   $0x0
  801fa7:	6a 00                	push   $0x0
  801fa9:	6a 00                	push   $0x0
  801fab:	6a 00                	push   $0x0
  801fad:	6a 07                	push   $0x7
  801faf:	e8 ec fc ff ff       	call   801ca0 <syscall>
  801fb4:	83 c4 18             	add    $0x18,%esp
}
  801fb7:	c9                   	leave  
  801fb8:	c3                   	ret    

00801fb9 <sys_exit_env>:


void sys_exit_env(void)
{
  801fb9:	55                   	push   %ebp
  801fba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801fbc:	6a 00                	push   $0x0
  801fbe:	6a 00                	push   $0x0
  801fc0:	6a 00                	push   $0x0
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 00                	push   $0x0
  801fc6:	6a 1c                	push   $0x1c
  801fc8:	e8 d3 fc ff ff       	call   801ca0 <syscall>
  801fcd:	83 c4 18             	add    $0x18,%esp
}
  801fd0:	90                   	nop
  801fd1:	c9                   	leave  
  801fd2:	c3                   	ret    

00801fd3 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801fd3:	55                   	push   %ebp
  801fd4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801fd6:	6a 00                	push   $0x0
  801fd8:	6a 00                	push   $0x0
  801fda:	ff 75 10             	pushl  0x10(%ebp)
  801fdd:	ff 75 0c             	pushl  0xc(%ebp)
  801fe0:	ff 75 08             	pushl  0x8(%ebp)
  801fe3:	6a 13                	push   $0x13
  801fe5:	e8 b6 fc ff ff       	call   801ca0 <syscall>
  801fea:	83 c4 18             	add    $0x18,%esp
	return ;
  801fed:	90                   	nop
}
  801fee:	c9                   	leave  
  801fef:	c3                   	ret    

00801ff0 <sys_rcr2>:
uint32 sys_rcr2()
{
  801ff0:	55                   	push   %ebp
  801ff1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801ff3:	6a 00                	push   $0x0
  801ff5:	6a 00                	push   $0x0
  801ff7:	6a 00                	push   $0x0
  801ff9:	6a 00                	push   $0x0
  801ffb:	6a 00                	push   $0x0
  801ffd:	6a 1e                	push   $0x1e
  801fff:	e8 9c fc ff ff       	call   801ca0 <syscall>
  802004:	83 c4 18             	add    $0x18,%esp
}
  802007:	c9                   	leave  
  802008:	c3                   	ret    

00802009 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802009:	55                   	push   %ebp
  80200a:	89 e5                	mov    %esp,%ebp
  80200c:	83 ec 04             	sub    $0x4,%esp
  80200f:	8b 45 08             	mov    0x8(%ebp),%eax
  802012:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802015:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802019:	6a 00                	push   $0x0
  80201b:	6a 00                	push   $0x0
  80201d:	6a 00                	push   $0x0
  80201f:	6a 00                	push   $0x0
  802021:	50                   	push   %eax
  802022:	6a 1f                	push   $0x1f
  802024:	e8 77 fc ff ff       	call   801ca0 <syscall>
  802029:	83 c4 18             	add    $0x18,%esp
	return ;
  80202c:	90                   	nop
}
  80202d:	c9                   	leave  
  80202e:	c3                   	ret    

0080202f <rsttst>:
void rsttst()
{
  80202f:	55                   	push   %ebp
  802030:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802032:	6a 00                	push   $0x0
  802034:	6a 00                	push   $0x0
  802036:	6a 00                	push   $0x0
  802038:	6a 00                	push   $0x0
  80203a:	6a 00                	push   $0x0
  80203c:	6a 21                	push   $0x21
  80203e:	e8 5d fc ff ff       	call   801ca0 <syscall>
  802043:	83 c4 18             	add    $0x18,%esp
	return ;
  802046:	90                   	nop
}
  802047:	c9                   	leave  
  802048:	c3                   	ret    

00802049 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802049:	55                   	push   %ebp
  80204a:	89 e5                	mov    %esp,%ebp
  80204c:	83 ec 04             	sub    $0x4,%esp
  80204f:	8b 45 14             	mov    0x14(%ebp),%eax
  802052:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802055:	8b 55 18             	mov    0x18(%ebp),%edx
  802058:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80205c:	52                   	push   %edx
  80205d:	50                   	push   %eax
  80205e:	ff 75 10             	pushl  0x10(%ebp)
  802061:	ff 75 0c             	pushl  0xc(%ebp)
  802064:	ff 75 08             	pushl  0x8(%ebp)
  802067:	6a 20                	push   $0x20
  802069:	e8 32 fc ff ff       	call   801ca0 <syscall>
  80206e:	83 c4 18             	add    $0x18,%esp
	return ;
  802071:	90                   	nop
}
  802072:	c9                   	leave  
  802073:	c3                   	ret    

00802074 <chktst>:
void chktst(uint32 n)
{
  802074:	55                   	push   %ebp
  802075:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802077:	6a 00                	push   $0x0
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	6a 00                	push   $0x0
  80207f:	ff 75 08             	pushl  0x8(%ebp)
  802082:	6a 22                	push   $0x22
  802084:	e8 17 fc ff ff       	call   801ca0 <syscall>
  802089:	83 c4 18             	add    $0x18,%esp
	return ;
  80208c:	90                   	nop
}
  80208d:	c9                   	leave  
  80208e:	c3                   	ret    

0080208f <inctst>:

void inctst()
{
  80208f:	55                   	push   %ebp
  802090:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802092:	6a 00                	push   $0x0
  802094:	6a 00                	push   $0x0
  802096:	6a 00                	push   $0x0
  802098:	6a 00                	push   $0x0
  80209a:	6a 00                	push   $0x0
  80209c:	6a 23                	push   $0x23
  80209e:	e8 fd fb ff ff       	call   801ca0 <syscall>
  8020a3:	83 c4 18             	add    $0x18,%esp
	return ;
  8020a6:	90                   	nop
}
  8020a7:	c9                   	leave  
  8020a8:	c3                   	ret    

008020a9 <gettst>:
uint32 gettst()
{
  8020a9:	55                   	push   %ebp
  8020aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8020ac:	6a 00                	push   $0x0
  8020ae:	6a 00                	push   $0x0
  8020b0:	6a 00                	push   $0x0
  8020b2:	6a 00                	push   $0x0
  8020b4:	6a 00                	push   $0x0
  8020b6:	6a 24                	push   $0x24
  8020b8:	e8 e3 fb ff ff       	call   801ca0 <syscall>
  8020bd:	83 c4 18             	add    $0x18,%esp
}
  8020c0:	c9                   	leave  
  8020c1:	c3                   	ret    

008020c2 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8020c2:	55                   	push   %ebp
  8020c3:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8020c5:	6a 00                	push   $0x0
  8020c7:	6a 00                	push   $0x0
  8020c9:	6a 00                	push   $0x0
  8020cb:	6a 00                	push   $0x0
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 25                	push   $0x25
  8020d1:	e8 ca fb ff ff       	call   801ca0 <syscall>
  8020d6:	83 c4 18             	add    $0x18,%esp
  8020d9:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8020de:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8020e3:	c9                   	leave  
  8020e4:	c3                   	ret    

008020e5 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8020e5:	55                   	push   %ebp
  8020e6:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8020e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8020eb:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8020f0:	6a 00                	push   $0x0
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 00                	push   $0x0
  8020f6:	6a 00                	push   $0x0
  8020f8:	ff 75 08             	pushl  0x8(%ebp)
  8020fb:	6a 26                	push   $0x26
  8020fd:	e8 9e fb ff ff       	call   801ca0 <syscall>
  802102:	83 c4 18             	add    $0x18,%esp
	return ;
  802105:	90                   	nop
}
  802106:	c9                   	leave  
  802107:	c3                   	ret    

00802108 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802108:	55                   	push   %ebp
  802109:	89 e5                	mov    %esp,%ebp
  80210b:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80210c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80210f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802112:	8b 55 0c             	mov    0xc(%ebp),%edx
  802115:	8b 45 08             	mov    0x8(%ebp),%eax
  802118:	6a 00                	push   $0x0
  80211a:	53                   	push   %ebx
  80211b:	51                   	push   %ecx
  80211c:	52                   	push   %edx
  80211d:	50                   	push   %eax
  80211e:	6a 27                	push   $0x27
  802120:	e8 7b fb ff ff       	call   801ca0 <syscall>
  802125:	83 c4 18             	add    $0x18,%esp
}
  802128:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80212b:	c9                   	leave  
  80212c:	c3                   	ret    

0080212d <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80212d:	55                   	push   %ebp
  80212e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802130:	8b 55 0c             	mov    0xc(%ebp),%edx
  802133:	8b 45 08             	mov    0x8(%ebp),%eax
  802136:	6a 00                	push   $0x0
  802138:	6a 00                	push   $0x0
  80213a:	6a 00                	push   $0x0
  80213c:	52                   	push   %edx
  80213d:	50                   	push   %eax
  80213e:	6a 28                	push   $0x28
  802140:	e8 5b fb ff ff       	call   801ca0 <syscall>
  802145:	83 c4 18             	add    $0x18,%esp
}
  802148:	c9                   	leave  
  802149:	c3                   	ret    

0080214a <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80214a:	55                   	push   %ebp
  80214b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80214d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802150:	8b 55 0c             	mov    0xc(%ebp),%edx
  802153:	8b 45 08             	mov    0x8(%ebp),%eax
  802156:	6a 00                	push   $0x0
  802158:	51                   	push   %ecx
  802159:	ff 75 10             	pushl  0x10(%ebp)
  80215c:	52                   	push   %edx
  80215d:	50                   	push   %eax
  80215e:	6a 29                	push   $0x29
  802160:	e8 3b fb ff ff       	call   801ca0 <syscall>
  802165:	83 c4 18             	add    $0x18,%esp
}
  802168:	c9                   	leave  
  802169:	c3                   	ret    

0080216a <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80216a:	55                   	push   %ebp
  80216b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80216d:	6a 00                	push   $0x0
  80216f:	6a 00                	push   $0x0
  802171:	ff 75 10             	pushl  0x10(%ebp)
  802174:	ff 75 0c             	pushl  0xc(%ebp)
  802177:	ff 75 08             	pushl  0x8(%ebp)
  80217a:	6a 12                	push   $0x12
  80217c:	e8 1f fb ff ff       	call   801ca0 <syscall>
  802181:	83 c4 18             	add    $0x18,%esp
	return ;
  802184:	90                   	nop
}
  802185:	c9                   	leave  
  802186:	c3                   	ret    

00802187 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802187:	55                   	push   %ebp
  802188:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80218a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80218d:	8b 45 08             	mov    0x8(%ebp),%eax
  802190:	6a 00                	push   $0x0
  802192:	6a 00                	push   $0x0
  802194:	6a 00                	push   $0x0
  802196:	52                   	push   %edx
  802197:	50                   	push   %eax
  802198:	6a 2a                	push   $0x2a
  80219a:	e8 01 fb ff ff       	call   801ca0 <syscall>
  80219f:	83 c4 18             	add    $0x18,%esp
	return;
  8021a2:	90                   	nop
}
  8021a3:	c9                   	leave  
  8021a4:	c3                   	ret    

008021a5 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8021a5:	55                   	push   %ebp
  8021a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8021a8:	6a 00                	push   $0x0
  8021aa:	6a 00                	push   $0x0
  8021ac:	6a 00                	push   $0x0
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 00                	push   $0x0
  8021b2:	6a 2b                	push   $0x2b
  8021b4:	e8 e7 fa ff ff       	call   801ca0 <syscall>
  8021b9:	83 c4 18             	add    $0x18,%esp
}
  8021bc:	c9                   	leave  
  8021bd:	c3                   	ret    

008021be <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8021be:	55                   	push   %ebp
  8021bf:	89 e5                	mov    %esp,%ebp
  8021c1:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8021c4:	83 ec 04             	sub    $0x4,%esp
  8021c7:	68 18 36 80 00       	push   $0x803618
  8021cc:	68 0a 01 00 00       	push   $0x10a
  8021d1:	68 28 36 80 00       	push   $0x803628
  8021d6:	e8 d1 09 00 00       	call   802bac <_panic>

008021db <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8021db:	55                   	push   %ebp
  8021dc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8021de:	6a 00                	push   $0x0
  8021e0:	6a 00                	push   $0x0
  8021e2:	6a 00                	push   $0x0
  8021e4:	ff 75 0c             	pushl  0xc(%ebp)
  8021e7:	ff 75 08             	pushl  0x8(%ebp)
  8021ea:	6a 33                	push   $0x33
  8021ec:	e8 af fa ff ff       	call   801ca0 <syscall>
  8021f1:	83 c4 18             	add    $0x18,%esp
	return;
  8021f4:	90                   	nop
}
  8021f5:	c9                   	leave  
  8021f6:	c3                   	ret    

008021f7 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8021f7:	55                   	push   %ebp
  8021f8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8021fa:	6a 00                	push   $0x0
  8021fc:	6a 00                	push   $0x0
  8021fe:	6a 00                	push   $0x0
  802200:	ff 75 0c             	pushl  0xc(%ebp)
  802203:	ff 75 08             	pushl  0x8(%ebp)
  802206:	6a 34                	push   $0x34
  802208:	e8 93 fa ff ff       	call   801ca0 <syscall>
  80220d:	83 c4 18             	add    $0x18,%esp
	return ;
  802210:	90                   	nop
}
  802211:	c9                   	leave  
  802212:	c3                   	ret    

00802213 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802213:	55                   	push   %ebp
  802214:	89 e5                	mov    %esp,%ebp
  802216:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802219:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802220:	eb 36                	jmp    802258 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802222:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802225:	c1 e0 04             	shl    $0x4,%eax
  802228:	05 60 40 80 00       	add    $0x804060,%eax
  80222d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802233:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802236:	c1 e0 04             	shl    $0x4,%eax
  802239:	05 64 40 80 00       	add    $0x804064,%eax
  80223e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802244:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802247:	c1 e0 04             	shl    $0x4,%eax
  80224a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80224f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802255:	ff 45 fc             	incl   -0x4(%ebp)
  802258:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80225c:	7e c4                	jle    802222 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80225e:	90                   	nop
  80225f:	c9                   	leave  
  802260:	c3                   	ret    

00802261 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802261:	55                   	push   %ebp
  802262:	89 e5                	mov    %esp,%ebp
  802264:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802267:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80226e:	eb 24                	jmp    802294 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802270:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802273:	c1 e0 04             	shl    $0x4,%eax
  802276:	05 6c 40 80 00       	add    $0x80406c,%eax
  80227b:	8b 00                	mov    (%eax),%eax
  80227d:	83 ec 04             	sub    $0x4,%esp
  802280:	50                   	push   %eax
  802281:	ff 75 f4             	pushl  -0xc(%ebp)
  802284:	68 38 36 80 00       	push   $0x803638
  802289:	e8 54 e3 ff ff       	call   8005e2 <cprintf>
  80228e:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802291:	ff 45 f4             	incl   -0xc(%ebp)
  802294:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802298:	7e d6                	jle    802270 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80229a:	90                   	nop
  80229b:	c9                   	leave  
  80229c:	c3                   	ret    

0080229d <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80229d:	55                   	push   %ebp
  80229e:	89 e5                	mov    %esp,%ebp
  8022a0:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8022a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a6:	83 e8 0a             	sub    $0xa,%eax
  8022a9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8022ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022af:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8022b2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8022b5:	8a 00                	mov    (%eax),%al
  8022b7:	0f b6 c0             	movzbl %al,%eax
  8022ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8022bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c0:	ba 01 00 00 00       	mov    $0x1,%edx
  8022c5:	88 c1                	mov    %al,%cl
  8022c7:	d3 e2                	shl    %cl,%edx
  8022c9:	89 d0                	mov    %edx,%eax

}
  8022cb:	c9                   	leave  
  8022cc:	c3                   	ret    

008022cd <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8022cd:	55                   	push   %ebp
  8022ce:	89 e5                	mov    %esp,%ebp
  8022d0:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8022d3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022d7:	75 0a                	jne    8022e3 <alloc_block+0x16>
  8022d9:	b8 00 00 00 00       	mov    $0x0,%eax
  8022de:	e9 9e 04 00 00       	jmp    802781 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8022e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e6:	83 c0 0a             	add    $0xa,%eax
  8022e9:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8022ec:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8022f3:	eb 1e                	jmp    802313 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8022f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022f8:	ba 01 00 00 00       	mov    $0x1,%edx
  8022fd:	88 c1                	mov    %al,%cl
  8022ff:	d3 e2                	shl    %cl,%edx
  802301:	89 d0                	mov    %edx,%eax
  802303:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802306:	72 08                	jb     802310 <alloc_block+0x43>
			level=i;
  802308:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80230b:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80230e:	eb 09                	jmp    802319 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802310:	ff 45 f0             	incl   -0x10(%ebp)
  802313:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802317:	7e dc                	jle    8022f5 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802319:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802320:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802323:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802326:	eb 23                	jmp    80234b <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802328:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80232b:	c1 e0 04             	shl    $0x4,%eax
  80232e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802333:	8b 00                	mov    (%eax),%eax
  802335:	85 c0                	test   %eax,%eax
  802337:	74 0f                	je     802348 <alloc_block+0x7b>
			found = 1;
  802339:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802340:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802343:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802346:	eb 09                	jmp    802351 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802348:	ff 45 e4             	incl   -0x1c(%ebp)
  80234b:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80234f:	7e d7                	jle    802328 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802351:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802355:	0f 85 4e 03 00 00    	jne    8026a9 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  80235b:	e8 f7 f2 ff ff       	call   801657 <create_buddy_space>
  802360:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802363:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802367:	75 0a                	jne    802373 <alloc_block+0xa6>
  802369:	b8 00 00 00 00       	mov    $0x0,%eax
  80236e:	e9 0e 04 00 00       	jmp    802781 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802373:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802376:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802379:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80237c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80237f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802382:	05 00 08 00 00       	add    $0x800,%eax
  802387:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80238a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80238d:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802390:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802393:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802397:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80239a:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80239d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023a0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8023a4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023a7:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8023aa:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8023ae:	75 14                	jne    8023c4 <alloc_block+0xf7>
  8023b0:	83 ec 04             	sub    $0x4,%esp
  8023b3:	68 48 36 80 00       	push   $0x803648
  8023b8:	6a 5a                	push   $0x5a
  8023ba:	68 6b 36 80 00       	push   $0x80366b
  8023bf:	e8 e8 07 00 00       	call   802bac <_panic>
  8023c4:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8023ca:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023cd:	89 50 02             	mov    %edx,0x2(%eax)
  8023d0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023d3:	8b 40 02             	mov    0x2(%eax),%eax
  8023d6:	85 c0                	test   %eax,%eax
  8023d8:	74 0d                	je     8023e7 <alloc_block+0x11a>
  8023da:	a1 10 41 80 00       	mov    0x804110,%eax
  8023df:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8023e2:	89 50 06             	mov    %edx,0x6(%eax)
  8023e5:	eb 08                	jmp    8023ef <alloc_block+0x122>
  8023e7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023ea:	a3 14 41 80 00       	mov    %eax,0x804114
  8023ef:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023f2:	a3 10 41 80 00       	mov    %eax,0x804110
  8023f7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023fa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802401:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802406:	40                   	inc    %eax
  802407:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80240c:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802410:	75 14                	jne    802426 <alloc_block+0x159>
  802412:	83 ec 04             	sub    $0x4,%esp
  802415:	68 48 36 80 00       	push   $0x803648
  80241a:	6a 5b                	push   $0x5b
  80241c:	68 6b 36 80 00       	push   $0x80366b
  802421:	e8 86 07 00 00       	call   802bac <_panic>
  802426:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80242c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80242f:	89 50 02             	mov    %edx,0x2(%eax)
  802432:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802435:	8b 40 02             	mov    0x2(%eax),%eax
  802438:	85 c0                	test   %eax,%eax
  80243a:	74 0d                	je     802449 <alloc_block+0x17c>
  80243c:	a1 10 41 80 00       	mov    0x804110,%eax
  802441:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802444:	89 50 06             	mov    %edx,0x6(%eax)
  802447:	eb 08                	jmp    802451 <alloc_block+0x184>
  802449:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80244c:	a3 14 41 80 00       	mov    %eax,0x804114
  802451:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802454:	a3 10 41 80 00       	mov    %eax,0x804110
  802459:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80245c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802463:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802468:	40                   	inc    %eax
  802469:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  80246e:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802475:	e9 2f 02 00 00       	jmp    8026a9 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80247a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80247d:	c1 e0 04             	shl    $0x4,%eax
  802480:	05 60 40 80 00       	add    $0x804060,%eax
  802485:	8b 00                	mov    (%eax),%eax
  802487:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80248a:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80248e:	75 14                	jne    8024a4 <alloc_block+0x1d7>
  802490:	83 ec 04             	sub    $0x4,%esp
  802493:	68 83 36 80 00       	push   $0x803683
  802498:	6a 62                	push   $0x62
  80249a:	68 6b 36 80 00       	push   $0x80366b
  80249f:	e8 08 07 00 00       	call   802bac <_panic>
  8024a4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024a7:	8b 40 02             	mov    0x2(%eax),%eax
  8024aa:	85 c0                	test   %eax,%eax
  8024ac:	74 11                	je     8024bf <alloc_block+0x1f2>
  8024ae:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024b1:	8b 40 02             	mov    0x2(%eax),%eax
  8024b4:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8024b7:	8b 52 06             	mov    0x6(%edx),%edx
  8024ba:	89 50 06             	mov    %edx,0x6(%eax)
  8024bd:	eb 14                	jmp    8024d3 <alloc_block+0x206>
  8024bf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024c2:	8b 40 06             	mov    0x6(%eax),%eax
  8024c5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8024c8:	c1 e2 04             	shl    $0x4,%edx
  8024cb:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8024d1:	89 02                	mov    %eax,(%edx)
  8024d3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024d6:	8b 40 06             	mov    0x6(%eax),%eax
  8024d9:	85 c0                	test   %eax,%eax
  8024db:	74 11                	je     8024ee <alloc_block+0x221>
  8024dd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024e0:	8b 40 06             	mov    0x6(%eax),%eax
  8024e3:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8024e6:	8b 52 02             	mov    0x2(%edx),%edx
  8024e9:	89 50 02             	mov    %edx,0x2(%eax)
  8024ec:	eb 14                	jmp    802502 <alloc_block+0x235>
  8024ee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024f1:	8b 40 02             	mov    0x2(%eax),%eax
  8024f4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8024f7:	c1 e2 04             	shl    $0x4,%edx
  8024fa:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802500:	89 02                	mov    %eax,(%edx)
  802502:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802505:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80250c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80250f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802516:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802519:	c1 e0 04             	shl    $0x4,%eax
  80251c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802521:	8b 00                	mov    (%eax),%eax
  802523:	8d 50 ff             	lea    -0x1(%eax),%edx
  802526:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802529:	c1 e0 04             	shl    $0x4,%eax
  80252c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802531:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802533:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802536:	48                   	dec    %eax
  802537:	ba 01 00 00 00       	mov    $0x1,%edx
  80253c:	88 c1                	mov    %al,%cl
  80253e:	d3 e2                	shl    %cl,%edx
  802540:	89 d0                	mov    %edx,%eax
  802542:	89 c2                	mov    %eax,%edx
  802544:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802547:	31 d0                	xor    %edx,%eax
  802549:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80254c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80254f:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802552:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802555:	8d 50 ff             	lea    -0x1(%eax),%edx
  802558:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80255b:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80255d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802560:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802564:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802567:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  80256b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80256e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802571:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802574:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802576:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80257a:	75 14                	jne    802590 <alloc_block+0x2c3>
  80257c:	83 ec 04             	sub    $0x4,%esp
  80257f:	68 48 36 80 00       	push   $0x803648
  802584:	6a 69                	push   $0x69
  802586:	68 6b 36 80 00       	push   $0x80366b
  80258b:	e8 1c 06 00 00       	call   802bac <_panic>
  802590:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802593:	48                   	dec    %eax
  802594:	c1 e0 04             	shl    $0x4,%eax
  802597:	05 60 40 80 00       	add    $0x804060,%eax
  80259c:	8b 10                	mov    (%eax),%edx
  80259e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025a1:	89 50 02             	mov    %edx,0x2(%eax)
  8025a4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025a7:	8b 40 02             	mov    0x2(%eax),%eax
  8025aa:	85 c0                	test   %eax,%eax
  8025ac:	74 16                	je     8025c4 <alloc_block+0x2f7>
  8025ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b1:	48                   	dec    %eax
  8025b2:	c1 e0 04             	shl    $0x4,%eax
  8025b5:	05 60 40 80 00       	add    $0x804060,%eax
  8025ba:	8b 00                	mov    (%eax),%eax
  8025bc:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8025bf:	89 50 06             	mov    %edx,0x6(%eax)
  8025c2:	eb 12                	jmp    8025d6 <alloc_block+0x309>
  8025c4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c7:	48                   	dec    %eax
  8025c8:	c1 e0 04             	shl    $0x4,%eax
  8025cb:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8025d1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025d4:	89 02                	mov    %eax,(%edx)
  8025d6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025d9:	48                   	dec    %eax
  8025da:	c1 e0 04             	shl    $0x4,%eax
  8025dd:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8025e3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025e6:	89 02                	mov    %eax,(%edx)
  8025e8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025eb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025f2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f5:	48                   	dec    %eax
  8025f6:	89 c2                	mov    %eax,%edx
  8025f8:	c1 e2 04             	shl    $0x4,%edx
  8025fb:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802601:	8b 12                	mov    (%edx),%edx
  802603:	42                   	inc    %edx
  802604:	c1 e0 04             	shl    $0x4,%eax
  802607:	05 6c 40 80 00       	add    $0x80406c,%eax
  80260c:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  80260e:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802612:	75 14                	jne    802628 <alloc_block+0x35b>
  802614:	83 ec 04             	sub    $0x4,%esp
  802617:	68 48 36 80 00       	push   $0x803648
  80261c:	6a 6a                	push   $0x6a
  80261e:	68 6b 36 80 00       	push   $0x80366b
  802623:	e8 84 05 00 00       	call   802bac <_panic>
  802628:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80262b:	48                   	dec    %eax
  80262c:	c1 e0 04             	shl    $0x4,%eax
  80262f:	05 60 40 80 00       	add    $0x804060,%eax
  802634:	8b 10                	mov    (%eax),%edx
  802636:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802639:	89 50 02             	mov    %edx,0x2(%eax)
  80263c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80263f:	8b 40 02             	mov    0x2(%eax),%eax
  802642:	85 c0                	test   %eax,%eax
  802644:	74 16                	je     80265c <alloc_block+0x38f>
  802646:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802649:	48                   	dec    %eax
  80264a:	c1 e0 04             	shl    $0x4,%eax
  80264d:	05 60 40 80 00       	add    $0x804060,%eax
  802652:	8b 00                	mov    (%eax),%eax
  802654:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802657:	89 50 06             	mov    %edx,0x6(%eax)
  80265a:	eb 12                	jmp    80266e <alloc_block+0x3a1>
  80265c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80265f:	48                   	dec    %eax
  802660:	c1 e0 04             	shl    $0x4,%eax
  802663:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802669:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80266c:	89 02                	mov    %eax,(%edx)
  80266e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802671:	48                   	dec    %eax
  802672:	c1 e0 04             	shl    $0x4,%eax
  802675:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80267b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80267e:	89 02                	mov    %eax,(%edx)
  802680:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802683:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80268a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268d:	48                   	dec    %eax
  80268e:	89 c2                	mov    %eax,%edx
  802690:	c1 e2 04             	shl    $0x4,%edx
  802693:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802699:	8b 12                	mov    (%edx),%edx
  80269b:	42                   	inc    %edx
  80269c:	c1 e0 04             	shl    $0x4,%eax
  80269f:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026a4:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8026a6:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8026a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ac:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8026af:	0f 87 c5 fd ff ff    	ja     80247a <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8026b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026b8:	c1 e0 04             	shl    $0x4,%eax
  8026bb:	05 60 40 80 00       	add    $0x804060,%eax
  8026c0:	8b 00                	mov    (%eax),%eax
  8026c2:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8026c5:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8026c9:	75 14                	jne    8026df <alloc_block+0x412>
  8026cb:	83 ec 04             	sub    $0x4,%esp
  8026ce:	68 83 36 80 00       	push   $0x803683
  8026d3:	6a 6e                	push   $0x6e
  8026d5:	68 6b 36 80 00       	push   $0x80366b
  8026da:	e8 cd 04 00 00       	call   802bac <_panic>
  8026df:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026e2:	8b 40 02             	mov    0x2(%eax),%eax
  8026e5:	85 c0                	test   %eax,%eax
  8026e7:	74 11                	je     8026fa <alloc_block+0x42d>
  8026e9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026ec:	8b 40 02             	mov    0x2(%eax),%eax
  8026ef:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8026f2:	8b 52 06             	mov    0x6(%edx),%edx
  8026f5:	89 50 06             	mov    %edx,0x6(%eax)
  8026f8:	eb 14                	jmp    80270e <alloc_block+0x441>
  8026fa:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026fd:	8b 40 06             	mov    0x6(%eax),%eax
  802700:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802703:	c1 e2 04             	shl    $0x4,%edx
  802706:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80270c:	89 02                	mov    %eax,(%edx)
  80270e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802711:	8b 40 06             	mov    0x6(%eax),%eax
  802714:	85 c0                	test   %eax,%eax
  802716:	74 11                	je     802729 <alloc_block+0x45c>
  802718:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80271b:	8b 40 06             	mov    0x6(%eax),%eax
  80271e:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802721:	8b 52 02             	mov    0x2(%edx),%edx
  802724:	89 50 02             	mov    %edx,0x2(%eax)
  802727:	eb 14                	jmp    80273d <alloc_block+0x470>
  802729:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80272c:	8b 40 02             	mov    0x2(%eax),%eax
  80272f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802732:	c1 e2 04             	shl    $0x4,%edx
  802735:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80273b:	89 02                	mov    %eax,(%edx)
  80273d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802740:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802747:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80274a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802751:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802754:	c1 e0 04             	shl    $0x4,%eax
  802757:	05 6c 40 80 00       	add    $0x80406c,%eax
  80275c:	8b 00                	mov    (%eax),%eax
  80275e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802761:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802764:	c1 e0 04             	shl    $0x4,%eax
  802767:	05 6c 40 80 00       	add    $0x80406c,%eax
  80276c:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80276e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802771:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802775:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802778:	83 c0 0a             	add    $0xa,%eax
  80277b:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80277e:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802781:	c9                   	leave  
  802782:	c3                   	ret    

00802783 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802783:	55                   	push   %ebp
  802784:	89 e5                	mov    %esp,%ebp
  802786:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802789:	8b 45 08             	mov    0x8(%ebp),%eax
  80278c:	83 e8 0a             	sub    $0xa,%eax
  80278f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802792:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802795:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802798:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80279b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80279f:	e9 1a 01 00 00       	jmp    8028be <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8027a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a7:	83 c0 0a             	add    $0xa,%eax
  8027aa:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8027ad:	ff 75 ec             	pushl  -0x14(%ebp)
  8027b0:	e8 e8 fa ff ff       	call   80229d <get_block_size>
  8027b5:	83 c4 04             	add    $0x4,%esp
  8027b8:	33 45 f4             	xor    -0xc(%ebp),%eax
  8027bb:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8027be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027c1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8027c4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027c7:	8a 40 01             	mov    0x1(%eax),%al
  8027ca:	3c 01                	cmp    $0x1,%al
  8027cc:	0f 85 f9 00 00 00    	jne    8028cb <free_block+0x148>
  8027d2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027d5:	8a 10                	mov    (%eax),%dl
  8027d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027da:	8a 00                	mov    (%eax),%al
  8027dc:	38 c2                	cmp    %al,%dl
  8027de:	0f 85 e7 00 00 00    	jne    8028cb <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8027e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027e7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027ea:	73 06                	jae    8027f2 <free_block+0x6f>
  8027ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027ef:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8027f2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8027f6:	75 17                	jne    80280f <free_block+0x8c>
  8027f8:	83 ec 04             	sub    $0x4,%esp
  8027fb:	68 83 36 80 00       	push   $0x803683
  802800:	68 83 00 00 00       	push   $0x83
  802805:	68 6b 36 80 00       	push   $0x80366b
  80280a:	e8 9d 03 00 00       	call   802bac <_panic>
  80280f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802812:	8b 40 02             	mov    0x2(%eax),%eax
  802815:	85 c0                	test   %eax,%eax
  802817:	74 11                	je     80282a <free_block+0xa7>
  802819:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80281c:	8b 40 02             	mov    0x2(%eax),%eax
  80281f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802822:	8b 52 06             	mov    0x6(%edx),%edx
  802825:	89 50 06             	mov    %edx,0x6(%eax)
  802828:	eb 19                	jmp    802843 <free_block+0xc0>
  80282a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80282d:	8a 00                	mov    (%eax),%al
  80282f:	0f b6 d0             	movzbl %al,%edx
  802832:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802835:	8b 40 06             	mov    0x6(%eax),%eax
  802838:	c1 e2 04             	shl    $0x4,%edx
  80283b:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802841:	89 02                	mov    %eax,(%edx)
  802843:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802846:	8b 40 06             	mov    0x6(%eax),%eax
  802849:	85 c0                	test   %eax,%eax
  80284b:	74 11                	je     80285e <free_block+0xdb>
  80284d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802850:	8b 40 06             	mov    0x6(%eax),%eax
  802853:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802856:	8b 52 02             	mov    0x2(%edx),%edx
  802859:	89 50 02             	mov    %edx,0x2(%eax)
  80285c:	eb 19                	jmp    802877 <free_block+0xf4>
  80285e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802861:	8a 00                	mov    (%eax),%al
  802863:	0f b6 d0             	movzbl %al,%edx
  802866:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802869:	8b 40 02             	mov    0x2(%eax),%eax
  80286c:	c1 e2 04             	shl    $0x4,%edx
  80286f:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802875:	89 02                	mov    %eax,(%edx)
  802877:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80287a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802881:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802884:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80288b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80288e:	8a 00                	mov    (%eax),%al
  802890:	0f b6 c0             	movzbl %al,%eax
  802893:	89 c2                	mov    %eax,%edx
  802895:	c1 e2 04             	shl    $0x4,%edx
  802898:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80289e:	8b 12                	mov    (%edx),%edx
  8028a0:	4a                   	dec    %edx
  8028a1:	c1 e0 04             	shl    $0x4,%eax
  8028a4:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028a9:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8028ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8028b1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028b4:	8a 00                	mov    (%eax),%al
  8028b6:	8d 50 01             	lea    0x1(%eax),%edx
  8028b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028bc:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8028be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c1:	8a 00                	mov    (%eax),%al
  8028c3:	3c 0b                	cmp    $0xb,%al
  8028c5:	0f 86 d9 fe ff ff    	jbe    8027a4 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8028cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028ce:	8a 00                	mov    (%eax),%al
  8028d0:	3c 0b                	cmp    $0xb,%al
  8028d2:	76 1c                	jbe    8028f0 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028d7:	83 c0 0a             	add    $0xa,%eax
  8028da:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8028dd:	83 ec 0c             	sub    $0xc,%esp
  8028e0:	ff 75 e0             	pushl  -0x20(%ebp)
  8028e3:	e8 b9 ed ff ff       	call   8016a1 <delete_buddy_space>
  8028e8:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8028eb:	e9 af 00 00 00       	jmp    80299f <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8028f0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8028f4:	75 17                	jne    80290d <free_block+0x18a>
  8028f6:	83 ec 04             	sub    $0x4,%esp
  8028f9:	68 48 36 80 00       	push   $0x803648
  8028fe:	68 8d 00 00 00       	push   $0x8d
  802903:	68 6b 36 80 00       	push   $0x80366b
  802908:	e8 9f 02 00 00       	call   802bac <_panic>
  80290d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802910:	8a 00                	mov    (%eax),%al
  802912:	0f b6 c0             	movzbl %al,%eax
  802915:	c1 e0 04             	shl    $0x4,%eax
  802918:	05 60 40 80 00       	add    $0x804060,%eax
  80291d:	8b 10                	mov    (%eax),%edx
  80291f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802922:	89 50 02             	mov    %edx,0x2(%eax)
  802925:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802928:	8b 40 02             	mov    0x2(%eax),%eax
  80292b:	85 c0                	test   %eax,%eax
  80292d:	74 1a                	je     802949 <free_block+0x1c6>
  80292f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802932:	8a 00                	mov    (%eax),%al
  802934:	0f b6 c0             	movzbl %al,%eax
  802937:	c1 e0 04             	shl    $0x4,%eax
  80293a:	05 60 40 80 00       	add    $0x804060,%eax
  80293f:	8b 00                	mov    (%eax),%eax
  802941:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802944:	89 50 06             	mov    %edx,0x6(%eax)
  802947:	eb 16                	jmp    80295f <free_block+0x1dc>
  802949:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80294c:	8a 00                	mov    (%eax),%al
  80294e:	0f b6 c0             	movzbl %al,%eax
  802951:	c1 e0 04             	shl    $0x4,%eax
  802954:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80295a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80295d:	89 02                	mov    %eax,(%edx)
  80295f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802962:	8a 00                	mov    (%eax),%al
  802964:	0f b6 c0             	movzbl %al,%eax
  802967:	c1 e0 04             	shl    $0x4,%eax
  80296a:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802970:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802973:	89 02                	mov    %eax,(%edx)
  802975:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802978:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80297f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802982:	8a 00                	mov    (%eax),%al
  802984:	0f b6 c0             	movzbl %al,%eax
  802987:	89 c2                	mov    %eax,%edx
  802989:	c1 e2 04             	shl    $0x4,%edx
  80298c:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802992:	8b 12                	mov    (%edx),%edx
  802994:	42                   	inc    %edx
  802995:	c1 e0 04             	shl    $0x4,%eax
  802998:	05 6c 40 80 00       	add    $0x80406c,%eax
  80299d:	89 10                	mov    %edx,(%eax)
}
  80299f:	90                   	nop
  8029a0:	c9                   	leave  
  8029a1:	c3                   	ret    

008029a2 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8029a2:	55                   	push   %ebp
  8029a3:	89 e5                	mov    %esp,%ebp
  8029a5:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8029a8:	83 ec 04             	sub    $0x4,%esp
  8029ab:	68 a4 36 80 00       	push   $0x8036a4
  8029b0:	68 9c 00 00 00       	push   $0x9c
  8029b5:	68 6b 36 80 00       	push   $0x80366b
  8029ba:	e8 ed 01 00 00       	call   802bac <_panic>

008029bf <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  8029bf:	55                   	push   %ebp
  8029c0:	89 e5                	mov    %esp,%ebp
  8029c2:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  8029c5:	83 ec 04             	sub    $0x4,%esp
  8029c8:	68 c8 36 80 00       	push   $0x8036c8
  8029cd:	6a 07                	push   $0x7
  8029cf:	68 f7 36 80 00       	push   $0x8036f7
  8029d4:	e8 d3 01 00 00       	call   802bac <_panic>

008029d9 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  8029d9:	55                   	push   %ebp
  8029da:	89 e5                	mov    %esp,%ebp
  8029dc:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  8029df:	83 ec 04             	sub    $0x4,%esp
  8029e2:	68 08 37 80 00       	push   $0x803708
  8029e7:	6a 0b                	push   $0xb
  8029e9:	68 f7 36 80 00       	push   $0x8036f7
  8029ee:	e8 b9 01 00 00       	call   802bac <_panic>

008029f3 <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  8029f3:	55                   	push   %ebp
  8029f4:	89 e5                	mov    %esp,%ebp
  8029f6:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  8029f9:	83 ec 04             	sub    $0x4,%esp
  8029fc:	68 34 37 80 00       	push   $0x803734
  802a01:	6a 10                	push   $0x10
  802a03:	68 f7 36 80 00       	push   $0x8036f7
  802a08:	e8 9f 01 00 00       	call   802bac <_panic>

00802a0d <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802a0d:	55                   	push   %ebp
  802a0e:	89 e5                	mov    %esp,%ebp
  802a10:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802a13:	83 ec 04             	sub    $0x4,%esp
  802a16:	68 64 37 80 00       	push   $0x803764
  802a1b:	6a 15                	push   $0x15
  802a1d:	68 f7 36 80 00       	push   $0x8036f7
  802a22:	e8 85 01 00 00       	call   802bac <_panic>

00802a27 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802a27:	55                   	push   %ebp
  802a28:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802a2a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2d:	8b 40 10             	mov    0x10(%eax),%eax
}
  802a30:	5d                   	pop    %ebp
  802a31:	c3                   	ret    

00802a32 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  802a32:	55                   	push   %ebp
  802a33:	89 e5                	mov    %esp,%ebp
  802a35:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802a38:	8b 55 08             	mov    0x8(%ebp),%edx
  802a3b:	89 d0                	mov    %edx,%eax
  802a3d:	c1 e0 02             	shl    $0x2,%eax
  802a40:	01 d0                	add    %edx,%eax
  802a42:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802a49:	01 d0                	add    %edx,%eax
  802a4b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802a52:	01 d0                	add    %edx,%eax
  802a54:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802a5b:	01 d0                	add    %edx,%eax
  802a5d:	c1 e0 04             	shl    $0x4,%eax
  802a60:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  802a63:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802a6a:	0f 31                	rdtsc  
  802a6c:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802a6f:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802a72:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a75:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a78:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a7b:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802a7e:	eb 46                	jmp    802ac6 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802a80:	0f 31                	rdtsc  
  802a82:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802a85:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802a88:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a8b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802a8e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802a91:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  802a94:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802a97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a9a:	29 c2                	sub    %eax,%edx
  802a9c:	89 d0                	mov    %edx,%eax
  802a9e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  802aa1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802aa4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aa7:	89 d1                	mov    %edx,%ecx
  802aa9:	29 c1                	sub    %eax,%ecx
  802aab:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802aae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ab1:	39 c2                	cmp    %eax,%edx
  802ab3:	0f 97 c0             	seta   %al
  802ab6:	0f b6 c0             	movzbl %al,%eax
  802ab9:	29 c1                	sub    %eax,%ecx
  802abb:	89 c8                	mov    %ecx,%eax
  802abd:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  802ac0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ac3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802ac6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ac9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802acc:	72 b2                	jb     802a80 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  802ace:	90                   	nop
  802acf:	c9                   	leave  
  802ad0:	c3                   	ret    

00802ad1 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  802ad1:	55                   	push   %ebp
  802ad2:	89 e5                	mov    %esp,%ebp
  802ad4:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  802ad7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  802ade:	eb 03                	jmp    802ae3 <busy_wait+0x12>
  802ae0:	ff 45 fc             	incl   -0x4(%ebp)
  802ae3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ae6:	3b 45 08             	cmp    0x8(%ebp),%eax
  802ae9:	72 f5                	jb     802ae0 <busy_wait+0xf>
	return i;
  802aeb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802aee:	c9                   	leave  
  802aef:	c3                   	ret    

00802af0 <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802af0:	55                   	push   %ebp
  802af1:	89 e5                	mov    %esp,%ebp
  802af3:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802af6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802afa:	74 1c                	je     802b18 <init_uspinlock+0x28>
  802afc:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802b00:	74 16                	je     802b18 <init_uspinlock+0x28>
  802b02:	68 94 37 80 00       	push   $0x803794
  802b07:	68 b3 37 80 00       	push   $0x8037b3
  802b0c:	6a 15                	push   $0x15
  802b0e:	68 c8 37 80 00       	push   $0x8037c8
  802b13:	e8 94 00 00 00       	call   802bac <_panic>
	strcpy(lk->name, name);
  802b18:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1b:	83 c0 04             	add    $0x4,%eax
  802b1e:	83 ec 08             	sub    $0x8,%esp
  802b21:	ff 75 0c             	pushl  0xc(%ebp)
  802b24:	50                   	push   %eax
  802b25:	e8 e0 e1 ff ff       	call   800d0a <strcpy>
  802b2a:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802b2d:	b8 01 00 00 00       	mov    $0x1,%eax
  802b32:	2b 45 10             	sub    0x10(%ebp),%eax
  802b35:	89 c2                	mov    %eax,%edx
  802b37:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3a:	89 10                	mov    %edx,(%eax)
}
  802b3c:	90                   	nop
  802b3d:	c9                   	leave  
  802b3e:	c3                   	ret    

00802b3f <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802b3f:	55                   	push   %ebp
  802b40:	89 e5                	mov    %esp,%ebp
  802b42:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802b45:	90                   	nop
  802b46:	8b 45 08             	mov    0x8(%ebp),%eax
  802b49:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802b4c:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802b53:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b56:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b59:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802b5c:	f0 87 02             	lock xchg %eax,(%edx)
  802b5f:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802b62:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b65:	85 c0                	test   %eax,%eax
  802b67:	75 dd                	jne    802b46 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802b69:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802b6e:	90                   	nop
  802b6f:	c9                   	leave  
  802b70:	c3                   	ret    

00802b71 <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802b71:	55                   	push   %ebp
  802b72:	89 e5                	mov    %esp,%ebp
  802b74:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802b77:	8b 45 08             	mov    0x8(%ebp),%eax
  802b7a:	8b 00                	mov    (%eax),%eax
  802b7c:	85 c0                	test   %eax,%eax
  802b7e:	75 18                	jne    802b98 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802b80:	8b 45 08             	mov    0x8(%ebp),%eax
  802b83:	83 c0 04             	add    $0x4,%eax
  802b86:	50                   	push   %eax
  802b87:	68 d8 37 80 00       	push   $0x8037d8
  802b8c:	6a 30                	push   $0x30
  802b8e:	68 c8 37 80 00       	push   $0x8037c8
  802b93:	e8 14 00 00 00       	call   802bac <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802b98:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802b9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba0:	8b 55 08             	mov    0x8(%ebp),%edx
  802ba3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802ba9:	90                   	nop
  802baa:	c9                   	leave  
  802bab:	c3                   	ret    

00802bac <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802bac:	55                   	push   %ebp
  802bad:	89 e5                	mov    %esp,%ebp
  802baf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802bb2:	8d 45 10             	lea    0x10(%ebp),%eax
  802bb5:	83 c0 04             	add    $0x4,%eax
  802bb8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802bbb:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802bc0:	85 c0                	test   %eax,%eax
  802bc2:	74 16                	je     802bda <_panic+0x2e>
		cprintf("%s: ", argv0);
  802bc4:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802bc9:	83 ec 08             	sub    $0x8,%esp
  802bcc:	50                   	push   %eax
  802bcd:	68 f8 37 80 00       	push   $0x8037f8
  802bd2:	e8 0b da ff ff       	call   8005e2 <cprintf>
  802bd7:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802bda:	a1 04 40 80 00       	mov    0x804004,%eax
  802bdf:	83 ec 0c             	sub    $0xc,%esp
  802be2:	ff 75 0c             	pushl  0xc(%ebp)
  802be5:	ff 75 08             	pushl  0x8(%ebp)
  802be8:	50                   	push   %eax
  802be9:	68 00 38 80 00       	push   $0x803800
  802bee:	6a 74                	push   $0x74
  802bf0:	e8 1a da ff ff       	call   80060f <cprintf_colored>
  802bf5:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802bf8:	8b 45 10             	mov    0x10(%ebp),%eax
  802bfb:	83 ec 08             	sub    $0x8,%esp
  802bfe:	ff 75 f4             	pushl  -0xc(%ebp)
  802c01:	50                   	push   %eax
  802c02:	e8 6c d9 ff ff       	call   800573 <vcprintf>
  802c07:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802c0a:	83 ec 08             	sub    $0x8,%esp
  802c0d:	6a 00                	push   $0x0
  802c0f:	68 28 38 80 00       	push   $0x803828
  802c14:	e8 5a d9 ff ff       	call   800573 <vcprintf>
  802c19:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802c1c:	e8 d3 d8 ff ff       	call   8004f4 <exit>

	// should not return here
	while (1) ;
  802c21:	eb fe                	jmp    802c21 <_panic+0x75>

00802c23 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802c23:	55                   	push   %ebp
  802c24:	89 e5                	mov    %esp,%ebp
  802c26:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802c29:	a1 20 40 80 00       	mov    0x804020,%eax
  802c2e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802c34:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c37:	39 c2                	cmp    %eax,%edx
  802c39:	74 14                	je     802c4f <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802c3b:	83 ec 04             	sub    $0x4,%esp
  802c3e:	68 2c 38 80 00       	push   $0x80382c
  802c43:	6a 26                	push   $0x26
  802c45:	68 78 38 80 00       	push   $0x803878
  802c4a:	e8 5d ff ff ff       	call   802bac <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802c4f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802c56:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802c5d:	e9 c5 00 00 00       	jmp    802d27 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802c62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c65:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c6c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c6f:	01 d0                	add    %edx,%eax
  802c71:	8b 00                	mov    (%eax),%eax
  802c73:	85 c0                	test   %eax,%eax
  802c75:	75 08                	jne    802c7f <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802c77:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802c7a:	e9 a5 00 00 00       	jmp    802d24 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802c7f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c86:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802c8d:	eb 69                	jmp    802cf8 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802c8f:	a1 20 40 80 00       	mov    0x804020,%eax
  802c94:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802c9a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802c9d:	89 d0                	mov    %edx,%eax
  802c9f:	01 c0                	add    %eax,%eax
  802ca1:	01 d0                	add    %edx,%eax
  802ca3:	c1 e0 03             	shl    $0x3,%eax
  802ca6:	01 c8                	add    %ecx,%eax
  802ca8:	8a 40 04             	mov    0x4(%eax),%al
  802cab:	84 c0                	test   %al,%al
  802cad:	75 46                	jne    802cf5 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802caf:	a1 20 40 80 00       	mov    0x804020,%eax
  802cb4:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802cba:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802cbd:	89 d0                	mov    %edx,%eax
  802cbf:	01 c0                	add    %eax,%eax
  802cc1:	01 d0                	add    %edx,%eax
  802cc3:	c1 e0 03             	shl    $0x3,%eax
  802cc6:	01 c8                	add    %ecx,%eax
  802cc8:	8b 00                	mov    (%eax),%eax
  802cca:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802ccd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cd0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802cd5:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802cd7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cda:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802ce1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce4:	01 c8                	add    %ecx,%eax
  802ce6:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802ce8:	39 c2                	cmp    %eax,%edx
  802cea:	75 09                	jne    802cf5 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802cec:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802cf3:	eb 15                	jmp    802d0a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802cf5:	ff 45 e8             	incl   -0x18(%ebp)
  802cf8:	a1 20 40 80 00       	mov    0x804020,%eax
  802cfd:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802d03:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d06:	39 c2                	cmp    %eax,%edx
  802d08:	77 85                	ja     802c8f <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802d0a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802d0e:	75 14                	jne    802d24 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802d10:	83 ec 04             	sub    $0x4,%esp
  802d13:	68 84 38 80 00       	push   $0x803884
  802d18:	6a 3a                	push   $0x3a
  802d1a:	68 78 38 80 00       	push   $0x803878
  802d1f:	e8 88 fe ff ff       	call   802bac <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802d24:	ff 45 f0             	incl   -0x10(%ebp)
  802d27:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d2a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802d2d:	0f 8c 2f ff ff ff    	jl     802c62 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802d33:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802d3a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802d41:	eb 26                	jmp    802d69 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802d43:	a1 20 40 80 00       	mov    0x804020,%eax
  802d48:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802d4e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802d51:	89 d0                	mov    %edx,%eax
  802d53:	01 c0                	add    %eax,%eax
  802d55:	01 d0                	add    %edx,%eax
  802d57:	c1 e0 03             	shl    $0x3,%eax
  802d5a:	01 c8                	add    %ecx,%eax
  802d5c:	8a 40 04             	mov    0x4(%eax),%al
  802d5f:	3c 01                	cmp    $0x1,%al
  802d61:	75 03                	jne    802d66 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802d63:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802d66:	ff 45 e0             	incl   -0x20(%ebp)
  802d69:	a1 20 40 80 00       	mov    0x804020,%eax
  802d6e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802d74:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d77:	39 c2                	cmp    %eax,%edx
  802d79:	77 c8                	ja     802d43 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802d7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d7e:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802d81:	74 14                	je     802d97 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802d83:	83 ec 04             	sub    $0x4,%esp
  802d86:	68 d8 38 80 00       	push   $0x8038d8
  802d8b:	6a 44                	push   $0x44
  802d8d:	68 78 38 80 00       	push   $0x803878
  802d92:	e8 15 fe ff ff       	call   802bac <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802d97:	90                   	nop
  802d98:	c9                   	leave  
  802d99:	c3                   	ret    
  802d9a:	66 90                	xchg   %ax,%ax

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
