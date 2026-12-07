
obj/user/MidTermEx_ProcessA:     file format elf32-i386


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
  800031:	e8 6d 02 00 00       	call   8002a3 <libmain>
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
  800048:	e8 11 20 00 00       	call   80205e <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 80 34 80 00       	push   $0x803480
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 ac 1b 00 00       	call   801c0c <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 82 34 80 00       	push   $0x803482
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 96 1b 00 00       	call   801c0c <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int *finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 8b 34 80 00       	push   $0x80348b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 80 1b 00 00       	call   801c0c <sget>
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
  8000ab:	e8 92 2d 00 00       	call   802e42 <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 9b 34 80 00       	push   $0x80349b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 7b 2d 00 00       	call   802e42 <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 a4 34 80 00       	push   $0x8034a4
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 64 2d 00 00       	call   802e42 <get_semaphore>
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
  8000f8:	e8 0f 1b 00 00       	call   801c0c <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 a4 34 80 00       	push   $0x8034a4
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 f9 1a 00 00       	call   801c0c <sget>
  800113:	83 c4 10             	add    $0x10,%esp
  800116:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800119:	0f 31                	rdtsc  
  80011b:	89 45 ac             	mov    %eax,-0x54(%ebp)
  80011e:	89 55 b0             	mov    %edx,-0x50(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800121:	8b 45 ac             	mov    -0x54(%ebp),%eax
  800124:	8b 55 b0             	mov    -0x50(%ebp),%edx
  800127:	89 45 c0             	mov    %eax,-0x40(%ebp)
  80012a:	89 55 c4             	mov    %edx,-0x3c(%ebp)
	}

	/*[2] DO THE JOB*/
	int Y ;
	//random delay
	delay = RAND(2000, 10000);
  80012d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  800130:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  800135:	ba 00 00 00 00       	mov    $0x0,%edx
  80013a:	f7 f1                	div    %ecx
  80013c:	89 d0                	mov    %edx,%eax
  80013e:	05 d0 07 00 00       	add    $0x7d0,%eax
  800143:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  800146:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800149:	83 ec 0c             	sub    $0xc,%esp
  80014c:	50                   	push   %eax
  80014d:	e8 49 2d 00 00       	call   802e9b <env_sleep>
  800152:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	Y = (*X) * 2 ;
  800155:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800158:	8b 00                	mov    (%eax),%eax
  80015a:	01 c0                	add    %eax,%eax
  80015c:	89 45 d8             	mov    %eax,-0x28(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80015f:	0f 31                	rdtsc  
  800161:	89 45 a4             	mov    %eax,-0x5c(%ebp)
  800164:	89 55 a8             	mov    %edx,-0x58(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800167:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  80016a:	8b 55 a8             	mov    -0x58(%ebp),%edx
  80016d:	89 45 c8             	mov    %eax,-0x38(%ebp)
  800170:	89 55 cc             	mov    %edx,-0x34(%ebp)

	//random delay
	delay = RAND(2000, 10000);
  800173:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800176:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  80017b:	ba 00 00 00 00       	mov    $0x0,%edx
  800180:	f7 f1                	div    %ecx
  800182:	89 d0                	mov    %edx,%eax
  800184:	05 d0 07 00 00       	add    $0x7d0,%eax
  800189:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  80018c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80018f:	83 ec 0c             	sub    $0xc,%esp
  800192:	50                   	push   %eax
  800193:	e8 03 2d 00 00       	call   802e9b <env_sleep>
  800198:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	(*X) = Y ;
  80019b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80019e:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8001a1:	89 10                	mov    %edx,(%eax)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  8001a3:	0f 31                	rdtsc  
  8001a5:	89 45 9c             	mov    %eax,-0x64(%ebp)
  8001a8:	89 55 a0             	mov    %edx,-0x60(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  8001ab:	8b 45 9c             	mov    -0x64(%ebp),%eax
  8001ae:	8b 55 a0             	mov    -0x60(%ebp),%edx
  8001b1:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8001b4:	89 55 d4             	mov    %edx,-0x2c(%ebp)

	//random delay
	delay = RAND(2000, 10000);
  8001b7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8001ba:	b9 40 1f 00 00       	mov    $0x1f40,%ecx
  8001bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8001c4:	f7 f1                	div    %ecx
  8001c6:	89 d0                	mov    %edx,%eax
  8001c8:	05 d0 07 00 00       	add    $0x7d0,%eax
  8001cd:	89 45 dc             	mov    %eax,-0x24(%ebp)
	env_sleep(delay);
  8001d0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001d3:	83 ec 0c             	sub    $0xc,%esp
  8001d6:	50                   	push   %eax
  8001d7:	e8 bf 2c 00 00       	call   802e9b <env_sleep>
  8001dc:	83 c4 10             	add    $0x10,%esp
	//	cprintf("delay = %d\n", delay);

	if (*protType == 1)
  8001df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001e2:	8b 00                	mov    (%eax),%eax
  8001e4:	83 f8 01             	cmp    $0x1,%eax
  8001e7:	75 10                	jne    8001f9 <_main+0x1c1>
	{
		signal_semaphore(T);
  8001e9:	83 ec 0c             	sub    $0xc,%esp
  8001ec:	ff 75 bc             	pushl  -0x44(%ebp)
  8001ef:	e8 82 2c 00 00       	call   802e76 <signal_semaphore>
  8001f4:	83 c4 10             	add    $0x10,%esp
  8001f7:	eb 18                	jmp    800211 <_main+0x1d9>
	}
	else if (*protType == 2)
  8001f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001fc:	8b 00                	mov    (%eax),%eax
  8001fe:	83 f8 02             	cmp    $0x2,%eax
  800201:	75 0e                	jne    800211 <_main+0x1d9>
	{
		release_uspinlock(sT);
  800203:	83 ec 0c             	sub    $0xc,%esp
  800206:	ff 75 f4             	pushl  -0xc(%ebp)
  800209:	e8 cc 2d 00 00       	call   802fda <release_uspinlock>
  80020e:	83 c4 10             	add    $0x10,%esp
	}
	/*[3] DECLARE FINISHING*/
	if (*protType == 1)
  800211:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800214:	8b 00                	mov    (%eax),%eax
  800216:	83 f8 01             	cmp    $0x1,%eax
  800219:	75 39                	jne    800254 <_main+0x21c>
	{
		signal_semaphore(finished);
  80021b:	83 ec 0c             	sub    $0xc,%esp
  80021e:	ff 75 b8             	pushl  -0x48(%ebp)
  800221:	e8 50 2c 00 00       	call   802e76 <signal_semaphore>
  800226:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800229:	83 ec 0c             	sub    $0xc,%esp
  80022c:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022f:	e8 28 2c 00 00       	call   802e5c <wait_semaphore>
  800234:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
  800237:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80023a:	8b 00                	mov    (%eax),%eax
  80023c:	8d 50 01             	lea    0x1(%eax),%edx
  80023f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800242:	89 10                	mov    %edx,(%eax)
		}
		signal_semaphore(finishedCountMutex);
  800244:	83 ec 0c             	sub    $0xc,%esp
  800247:	ff 75 b4             	pushl  -0x4c(%ebp)
  80024a:	e8 27 2c 00 00       	call   802e76 <signal_semaphore>
  80024f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
	}


}
  800252:	eb 4c                	jmp    8002a0 <_main+0x268>
		{
			(*finishedCount)++ ;
		}
		signal_semaphore(finishedCountMutex);
	}
	else if (*protType == 2)
  800254:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800257:	8b 00                	mov    (%eax),%eax
  800259:	83 f8 02             	cmp    $0x2,%eax
  80025c:	75 2b                	jne    800289 <_main+0x251>
	{
		acquire_uspinlock(sfinishedCountMutex);
  80025e:	83 ec 0c             	sub    $0xc,%esp
  800261:	ff 75 f0             	pushl  -0x10(%ebp)
  800264:	e8 3f 2d 00 00       	call   802fa8 <acquire_uspinlock>
  800269:	83 c4 10             	add    $0x10,%esp
		{
			(*finishedCount)++ ;
  80026c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80026f:	8b 00                	mov    (%eax),%eax
  800271:	8d 50 01             	lea    0x1(%eax),%edx
  800274:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800277:	89 10                	mov    %edx,(%eax)
		}
		release_uspinlock(sfinishedCountMutex);
  800279:	83 ec 0c             	sub    $0xc,%esp
  80027c:	ff 75 f0             	pushl  -0x10(%ebp)
  80027f:	e8 56 2d 00 00       	call   802fda <release_uspinlock>
  800284:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
	}


}
  800287:	eb 17                	jmp    8002a0 <_main+0x268>
		}
		release_uspinlock(sfinishedCountMutex);
	}
	else
	{
		sys_lock_cons();
  800289:	e8 3f 1b 00 00       	call   801dcd <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800291:	8b 00                	mov    (%eax),%eax
  800293:	8d 50 01             	lea    0x1(%eax),%edx
  800296:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800299:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029b:	e8 47 1b 00 00       	call   801de7 <sys_unlock_cons>
	}


}
  8002a0:	90                   	nop
  8002a1:	c9                   	leave  
  8002a2:	c3                   	ret    

008002a3 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002a3:	55                   	push   %ebp
  8002a4:	89 e5                	mov    %esp,%ebp
  8002a6:	57                   	push   %edi
  8002a7:	56                   	push   %esi
  8002a8:	53                   	push   %ebx
  8002a9:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002af:	e8 91 1d 00 00       	call   802045 <sys_getenvindex>
  8002b4:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002b7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002ba:	89 d0                	mov    %edx,%eax
  8002bc:	c1 e0 03             	shl    $0x3,%eax
  8002bf:	01 d0                	add    %edx,%eax
  8002c1:	c1 e0 07             	shl    $0x7,%eax
  8002c4:	01 d0                	add    %edx,%eax
  8002c6:	c1 e0 02             	shl    $0x2,%eax
  8002c9:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002ce:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d8:	8a 40 18             	mov    0x18(%eax),%al
  8002db:	84 c0                	test   %al,%al
  8002dd:	74 0d                	je     8002ec <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002df:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e4:	83 c0 18             	add    $0x18,%eax
  8002e7:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002ec:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002f0:	7e 0a                	jle    8002fc <libmain+0x59>
		binaryname = argv[0];
  8002f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f5:	8b 00                	mov    (%eax),%eax
  8002f7:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8002fc:	83 ec 08             	sub    $0x8,%esp
  8002ff:	ff 75 0c             	pushl  0xc(%ebp)
  800302:	ff 75 08             	pushl  0x8(%ebp)
  800305:	e8 2e fd ff ff       	call   800038 <_main>
  80030a:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80030d:	a1 00 40 80 00       	mov    0x804000,%eax
  800312:	85 c0                	test   %eax,%eax
  800314:	0f 84 d4 01 00 00    	je     8004ee <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80031a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800320:	bb 33 36 80 00       	mov    $0x803633,%ebx
  800325:	ba 0e 00 00 00       	mov    $0xe,%edx
  80032a:	89 c7                	mov    %eax,%edi
  80032c:	89 de                	mov    %ebx,%esi
  80032e:	89 d1                	mov    %edx,%ecx
  800330:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800332:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800338:	b9 56 00 00 00       	mov    $0x56,%ecx
  80033d:	b0 00                	mov    $0x0,%al
  80033f:	89 d7                	mov    %edx,%edi
  800341:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800343:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80034a:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80034d:	83 ec 08             	sub    $0x8,%esp
  800350:	50                   	push   %eax
  800351:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800357:	50                   	push   %eax
  800358:	e8 e8 1e 00 00       	call   802245 <sys_utilities>
  80035d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800360:	e8 68 1a 00 00       	call   801dcd <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800365:	83 ec 0c             	sub    $0xc,%esp
  800368:	68 d0 34 80 00       	push   $0x8034d0
  80036d:	e8 8e 02 00 00       	call   800600 <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800375:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800378:	85 c0                	test   %eax,%eax
  80037a:	74 58                	je     8003d4 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037c:	e8 e2 1e 00 00       	call   802263 <sys_get_optimal_num_faults>
  800381:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800384:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80038a:	bb 97 36 80 00       	mov    $0x803697,%ebx
  80038f:	ba 11 00 00 00       	mov    $0x11,%edx
  800394:	89 c7                	mov    %eax,%edi
  800396:	89 de                	mov    %ebx,%esi
  800398:	89 d1                	mov    %edx,%ecx
  80039a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80039c:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80039f:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003a4:	b0 00                	mov    $0x0,%al
  8003a6:	89 d7                	mov    %edx,%edi
  8003a8:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003aa:	83 ec 08             	sub    $0x8,%esp
  8003ad:	ff 75 dc             	pushl  -0x24(%ebp)
  8003b0:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003b6:	50                   	push   %eax
  8003b7:	e8 89 1e 00 00       	call   802245 <sys_utilities>
  8003bc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003bf:	83 ec 08             	sub    $0x8,%esp
  8003c2:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c5:	68 f8 34 80 00       	push   $0x8034f8
  8003ca:	e8 31 02 00 00       	call   800600 <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
  8003d2:	eb 59                	jmp    80042d <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d4:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d9:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8003df:	a1 20 40 80 00       	mov    0x804020,%eax
  8003e4:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003ea:	83 ec 04             	sub    $0x4,%esp
  8003ed:	52                   	push   %edx
  8003ee:	50                   	push   %eax
  8003ef:	68 1c 35 80 00       	push   $0x80351c
  8003f4:	e8 07 02 00 00       	call   800600 <cprintf>
  8003f9:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fc:	a1 20 40 80 00       	mov    0x804020,%eax
  800401:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800407:	a1 20 40 80 00       	mov    0x804020,%eax
  80040c:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800412:	a1 20 40 80 00       	mov    0x804020,%eax
  800417:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80041d:	51                   	push   %ecx
  80041e:	52                   	push   %edx
  80041f:	50                   	push   %eax
  800420:	68 48 35 80 00       	push   $0x803548
  800425:	e8 d6 01 00 00       	call   800600 <cprintf>
  80042a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80042d:	a1 20 40 80 00       	mov    0x804020,%eax
  800432:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800438:	83 ec 08             	sub    $0x8,%esp
  80043b:	50                   	push   %eax
  80043c:	68 a5 35 80 00       	push   $0x8035a5
  800441:	e8 ba 01 00 00       	call   800600 <cprintf>
  800446:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800449:	83 ec 0c             	sub    $0xc,%esp
  80044c:	68 be 35 80 00       	push   $0x8035be
  800451:	e8 aa 01 00 00       	call   800600 <cprintf>
  800456:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800459:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800460:	eb 29                	jmp    80048b <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800462:	a1 20 40 80 00       	mov    0x804020,%eax
  800467:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80046a:	81 c2 74 04 00 00    	add    $0x474,%edx
  800470:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800474:	83 ec 04             	sub    $0x4,%esp
  800477:	50                   	push   %eax
  800478:	ff 75 e4             	pushl  -0x1c(%ebp)
  80047b:	68 da 35 80 00       	push   $0x8035da
  800480:	e8 7b 01 00 00       	call   800600 <cprintf>
  800485:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800488:	ff 45 e4             	incl   -0x1c(%ebp)
  80048b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80048f:	7e d1                	jle    800462 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800491:	83 ec 0c             	sub    $0xc,%esp
  800494:	68 e9 35 80 00       	push   $0x8035e9
  800499:	e8 62 01 00 00       	call   800600 <cprintf>
  80049e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004a1:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a6:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004ac:	83 ec 08             	sub    $0x8,%esp
  8004af:	50                   	push   %eax
  8004b0:	68 f0 35 80 00       	push   $0x8035f0
  8004b5:	e8 46 01 00 00       	call   800600 <cprintf>
  8004ba:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004bd:	a1 20 40 80 00       	mov    0x804020,%eax
  8004c2:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8004c8:	83 ec 08             	sub    $0x8,%esp
  8004cb:	50                   	push   %eax
  8004cc:	68 10 36 80 00       	push   $0x803610
  8004d1:	e8 2a 01 00 00       	call   800600 <cprintf>
  8004d6:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d9:	83 ec 0c             	sub    $0xc,%esp
  8004dc:	68 d0 34 80 00       	push   $0x8034d0
  8004e1:	e8 1a 01 00 00       	call   800600 <cprintf>
  8004e6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e9:	e8 f9 18 00 00       	call   801de7 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004ee:	e8 1f 00 00 00       	call   800512 <exit>
}
  8004f3:	90                   	nop
  8004f4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004f7:	5b                   	pop    %ebx
  8004f8:	5e                   	pop    %esi
  8004f9:	5f                   	pop    %edi
  8004fa:	5d                   	pop    %ebp
  8004fb:	c3                   	ret    

008004fc <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004fc:	55                   	push   %ebp
  8004fd:	89 e5                	mov    %esp,%ebp
  8004ff:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800502:	83 ec 0c             	sub    $0xc,%esp
  800505:	6a 00                	push   $0x0
  800507:	e8 05 1b 00 00       	call   802011 <sys_destroy_env>
  80050c:	83 c4 10             	add    $0x10,%esp
}
  80050f:	90                   	nop
  800510:	c9                   	leave  
  800511:	c3                   	ret    

00800512 <exit>:

void
exit(void)
{
  800512:	55                   	push   %ebp
  800513:	89 e5                	mov    %esp,%ebp
  800515:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800518:	e8 5a 1b 00 00       	call   802077 <sys_exit_env>
}
  80051d:	90                   	nop
  80051e:	c9                   	leave  
  80051f:	c3                   	ret    

00800520 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800520:	55                   	push   %ebp
  800521:	89 e5                	mov    %esp,%ebp
  800523:	53                   	push   %ebx
  800524:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800527:	8b 45 0c             	mov    0xc(%ebp),%eax
  80052a:	8b 00                	mov    (%eax),%eax
  80052c:	8d 48 01             	lea    0x1(%eax),%ecx
  80052f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800532:	89 0a                	mov    %ecx,(%edx)
  800534:	8b 55 08             	mov    0x8(%ebp),%edx
  800537:	88 d1                	mov    %dl,%cl
  800539:	8b 55 0c             	mov    0xc(%ebp),%edx
  80053c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800540:	8b 45 0c             	mov    0xc(%ebp),%eax
  800543:	8b 00                	mov    (%eax),%eax
  800545:	3d ff 00 00 00       	cmp    $0xff,%eax
  80054a:	75 30                	jne    80057c <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80054c:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800552:	a0 40 40 80 00       	mov    0x804040,%al
  800557:	0f b6 c0             	movzbl %al,%eax
  80055a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80055d:	8b 09                	mov    (%ecx),%ecx
  80055f:	89 cb                	mov    %ecx,%ebx
  800561:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800564:	83 c1 08             	add    $0x8,%ecx
  800567:	52                   	push   %edx
  800568:	50                   	push   %eax
  800569:	53                   	push   %ebx
  80056a:	51                   	push   %ecx
  80056b:	e8 19 18 00 00       	call   801d89 <sys_cputs>
  800570:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800573:	8b 45 0c             	mov    0xc(%ebp),%eax
  800576:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80057c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057f:	8b 40 04             	mov    0x4(%eax),%eax
  800582:	8d 50 01             	lea    0x1(%eax),%edx
  800585:	8b 45 0c             	mov    0xc(%ebp),%eax
  800588:	89 50 04             	mov    %edx,0x4(%eax)
}
  80058b:	90                   	nop
  80058c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80058f:	c9                   	leave  
  800590:	c3                   	ret    

00800591 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800591:	55                   	push   %ebp
  800592:	89 e5                	mov    %esp,%ebp
  800594:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80059a:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005a1:	00 00 00 
	b.cnt = 0;
  8005a4:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005ab:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005ae:	ff 75 0c             	pushl  0xc(%ebp)
  8005b1:	ff 75 08             	pushl  0x8(%ebp)
  8005b4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005ba:	50                   	push   %eax
  8005bb:	68 20 05 80 00       	push   $0x800520
  8005c0:	e8 5a 02 00 00       	call   80081f <vprintfmt>
  8005c5:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005c8:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8005ce:	a0 40 40 80 00       	mov    0x804040,%al
  8005d3:	0f b6 c0             	movzbl %al,%eax
  8005d6:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005dc:	52                   	push   %edx
  8005dd:	50                   	push   %eax
  8005de:	51                   	push   %ecx
  8005df:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005e5:	83 c0 08             	add    $0x8,%eax
  8005e8:	50                   	push   %eax
  8005e9:	e8 9b 17 00 00       	call   801d89 <sys_cputs>
  8005ee:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005f1:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8005f8:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005fe:	c9                   	leave  
  8005ff:	c3                   	ret    

00800600 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800600:	55                   	push   %ebp
  800601:	89 e5                	mov    %esp,%ebp
  800603:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800606:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  80060d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800610:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800613:	8b 45 08             	mov    0x8(%ebp),%eax
  800616:	83 ec 08             	sub    $0x8,%esp
  800619:	ff 75 f4             	pushl  -0xc(%ebp)
  80061c:	50                   	push   %eax
  80061d:	e8 6f ff ff ff       	call   800591 <vcprintf>
  800622:	83 c4 10             	add    $0x10,%esp
  800625:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800628:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80062b:	c9                   	leave  
  80062c:	c3                   	ret    

0080062d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80062d:	55                   	push   %ebp
  80062e:	89 e5                	mov    %esp,%ebp
  800630:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800633:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80063a:	8b 45 08             	mov    0x8(%ebp),%eax
  80063d:	c1 e0 08             	shl    $0x8,%eax
  800640:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  800645:	8d 45 0c             	lea    0xc(%ebp),%eax
  800648:	83 c0 04             	add    $0x4,%eax
  80064b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80064e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800651:	83 ec 08             	sub    $0x8,%esp
  800654:	ff 75 f4             	pushl  -0xc(%ebp)
  800657:	50                   	push   %eax
  800658:	e8 34 ff ff ff       	call   800591 <vcprintf>
  80065d:	83 c4 10             	add    $0x10,%esp
  800660:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800663:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  80066a:	07 00 00 

	return cnt;
  80066d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800670:	c9                   	leave  
  800671:	c3                   	ret    

00800672 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800672:	55                   	push   %ebp
  800673:	89 e5                	mov    %esp,%ebp
  800675:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800678:	e8 50 17 00 00       	call   801dcd <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80067d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800680:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800683:	8b 45 08             	mov    0x8(%ebp),%eax
  800686:	83 ec 08             	sub    $0x8,%esp
  800689:	ff 75 f4             	pushl  -0xc(%ebp)
  80068c:	50                   	push   %eax
  80068d:	e8 ff fe ff ff       	call   800591 <vcprintf>
  800692:	83 c4 10             	add    $0x10,%esp
  800695:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800698:	e8 4a 17 00 00       	call   801de7 <sys_unlock_cons>
	return cnt;
  80069d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006a0:	c9                   	leave  
  8006a1:	c3                   	ret    

008006a2 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006a2:	55                   	push   %ebp
  8006a3:	89 e5                	mov    %esp,%ebp
  8006a5:	53                   	push   %ebx
  8006a6:	83 ec 14             	sub    $0x14,%esp
  8006a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006af:	8b 45 14             	mov    0x14(%ebp),%eax
  8006b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006b5:	8b 45 18             	mov    0x18(%ebp),%eax
  8006b8:	ba 00 00 00 00       	mov    $0x0,%edx
  8006bd:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006c0:	77 55                	ja     800717 <printnum+0x75>
  8006c2:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006c5:	72 05                	jb     8006cc <printnum+0x2a>
  8006c7:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006ca:	77 4b                	ja     800717 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006cc:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006cf:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006d2:	8b 45 18             	mov    0x18(%ebp),%eax
  8006d5:	ba 00 00 00 00       	mov    $0x0,%edx
  8006da:	52                   	push   %edx
  8006db:	50                   	push   %eax
  8006dc:	ff 75 f4             	pushl  -0xc(%ebp)
  8006df:	ff 75 f0             	pushl  -0x10(%ebp)
  8006e2:	e8 1d 2b 00 00       	call   803204 <__udivdi3>
  8006e7:	83 c4 10             	add    $0x10,%esp
  8006ea:	83 ec 04             	sub    $0x4,%esp
  8006ed:	ff 75 20             	pushl  0x20(%ebp)
  8006f0:	53                   	push   %ebx
  8006f1:	ff 75 18             	pushl  0x18(%ebp)
  8006f4:	52                   	push   %edx
  8006f5:	50                   	push   %eax
  8006f6:	ff 75 0c             	pushl  0xc(%ebp)
  8006f9:	ff 75 08             	pushl  0x8(%ebp)
  8006fc:	e8 a1 ff ff ff       	call   8006a2 <printnum>
  800701:	83 c4 20             	add    $0x20,%esp
  800704:	eb 1a                	jmp    800720 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800706:	83 ec 08             	sub    $0x8,%esp
  800709:	ff 75 0c             	pushl  0xc(%ebp)
  80070c:	ff 75 20             	pushl  0x20(%ebp)
  80070f:	8b 45 08             	mov    0x8(%ebp),%eax
  800712:	ff d0                	call   *%eax
  800714:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800717:	ff 4d 1c             	decl   0x1c(%ebp)
  80071a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80071e:	7f e6                	jg     800706 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800720:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800723:	bb 00 00 00 00       	mov    $0x0,%ebx
  800728:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80072b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80072e:	53                   	push   %ebx
  80072f:	51                   	push   %ecx
  800730:	52                   	push   %edx
  800731:	50                   	push   %eax
  800732:	e8 dd 2b 00 00       	call   803314 <__umoddi3>
  800737:	83 c4 10             	add    $0x10,%esp
  80073a:	05 14 39 80 00       	add    $0x803914,%eax
  80073f:	8a 00                	mov    (%eax),%al
  800741:	0f be c0             	movsbl %al,%eax
  800744:	83 ec 08             	sub    $0x8,%esp
  800747:	ff 75 0c             	pushl  0xc(%ebp)
  80074a:	50                   	push   %eax
  80074b:	8b 45 08             	mov    0x8(%ebp),%eax
  80074e:	ff d0                	call   *%eax
  800750:	83 c4 10             	add    $0x10,%esp
}
  800753:	90                   	nop
  800754:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800757:	c9                   	leave  
  800758:	c3                   	ret    

00800759 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800759:	55                   	push   %ebp
  80075a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80075c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800760:	7e 1c                	jle    80077e <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800762:	8b 45 08             	mov    0x8(%ebp),%eax
  800765:	8b 00                	mov    (%eax),%eax
  800767:	8d 50 08             	lea    0x8(%eax),%edx
  80076a:	8b 45 08             	mov    0x8(%ebp),%eax
  80076d:	89 10                	mov    %edx,(%eax)
  80076f:	8b 45 08             	mov    0x8(%ebp),%eax
  800772:	8b 00                	mov    (%eax),%eax
  800774:	83 e8 08             	sub    $0x8,%eax
  800777:	8b 50 04             	mov    0x4(%eax),%edx
  80077a:	8b 00                	mov    (%eax),%eax
  80077c:	eb 40                	jmp    8007be <getuint+0x65>
	else if (lflag)
  80077e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800782:	74 1e                	je     8007a2 <getuint+0x49>
		return va_arg(*ap, unsigned long);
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
  8007a0:	eb 1c                	jmp    8007be <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a5:	8b 00                	mov    (%eax),%eax
  8007a7:	8d 50 04             	lea    0x4(%eax),%edx
  8007aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ad:	89 10                	mov    %edx,(%eax)
  8007af:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b2:	8b 00                	mov    (%eax),%eax
  8007b4:	83 e8 04             	sub    $0x4,%eax
  8007b7:	8b 00                	mov    (%eax),%eax
  8007b9:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007be:	5d                   	pop    %ebp
  8007bf:	c3                   	ret    

008007c0 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007c0:	55                   	push   %ebp
  8007c1:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007c3:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007c7:	7e 1c                	jle    8007e5 <getint+0x25>
		return va_arg(*ap, long long);
  8007c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cc:	8b 00                	mov    (%eax),%eax
  8007ce:	8d 50 08             	lea    0x8(%eax),%edx
  8007d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d4:	89 10                	mov    %edx,(%eax)
  8007d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d9:	8b 00                	mov    (%eax),%eax
  8007db:	83 e8 08             	sub    $0x8,%eax
  8007de:	8b 50 04             	mov    0x4(%eax),%edx
  8007e1:	8b 00                	mov    (%eax),%eax
  8007e3:	eb 38                	jmp    80081d <getint+0x5d>
	else if (lflag)
  8007e5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007e9:	74 1a                	je     800805 <getint+0x45>
		return va_arg(*ap, long);
  8007eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ee:	8b 00                	mov    (%eax),%eax
  8007f0:	8d 50 04             	lea    0x4(%eax),%edx
  8007f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f6:	89 10                	mov    %edx,(%eax)
  8007f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fb:	8b 00                	mov    (%eax),%eax
  8007fd:	83 e8 04             	sub    $0x4,%eax
  800800:	8b 00                	mov    (%eax),%eax
  800802:	99                   	cltd   
  800803:	eb 18                	jmp    80081d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800805:	8b 45 08             	mov    0x8(%ebp),%eax
  800808:	8b 00                	mov    (%eax),%eax
  80080a:	8d 50 04             	lea    0x4(%eax),%edx
  80080d:	8b 45 08             	mov    0x8(%ebp),%eax
  800810:	89 10                	mov    %edx,(%eax)
  800812:	8b 45 08             	mov    0x8(%ebp),%eax
  800815:	8b 00                	mov    (%eax),%eax
  800817:	83 e8 04             	sub    $0x4,%eax
  80081a:	8b 00                	mov    (%eax),%eax
  80081c:	99                   	cltd   
}
  80081d:	5d                   	pop    %ebp
  80081e:	c3                   	ret    

0080081f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80081f:	55                   	push   %ebp
  800820:	89 e5                	mov    %esp,%ebp
  800822:	56                   	push   %esi
  800823:	53                   	push   %ebx
  800824:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800827:	eb 17                	jmp    800840 <vprintfmt+0x21>
			if (ch == '\0')
  800829:	85 db                	test   %ebx,%ebx
  80082b:	0f 84 c1 03 00 00    	je     800bf2 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800831:	83 ec 08             	sub    $0x8,%esp
  800834:	ff 75 0c             	pushl  0xc(%ebp)
  800837:	53                   	push   %ebx
  800838:	8b 45 08             	mov    0x8(%ebp),%eax
  80083b:	ff d0                	call   *%eax
  80083d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800840:	8b 45 10             	mov    0x10(%ebp),%eax
  800843:	8d 50 01             	lea    0x1(%eax),%edx
  800846:	89 55 10             	mov    %edx,0x10(%ebp)
  800849:	8a 00                	mov    (%eax),%al
  80084b:	0f b6 d8             	movzbl %al,%ebx
  80084e:	83 fb 25             	cmp    $0x25,%ebx
  800851:	75 d6                	jne    800829 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800853:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800857:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80085e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800865:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80086c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800873:	8b 45 10             	mov    0x10(%ebp),%eax
  800876:	8d 50 01             	lea    0x1(%eax),%edx
  800879:	89 55 10             	mov    %edx,0x10(%ebp)
  80087c:	8a 00                	mov    (%eax),%al
  80087e:	0f b6 d8             	movzbl %al,%ebx
  800881:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800884:	83 f8 5b             	cmp    $0x5b,%eax
  800887:	0f 87 3d 03 00 00    	ja     800bca <vprintfmt+0x3ab>
  80088d:	8b 04 85 38 39 80 00 	mov    0x803938(,%eax,4),%eax
  800894:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800896:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80089a:	eb d7                	jmp    800873 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80089c:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8008a0:	eb d1                	jmp    800873 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008a2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008a9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008ac:	89 d0                	mov    %edx,%eax
  8008ae:	c1 e0 02             	shl    $0x2,%eax
  8008b1:	01 d0                	add    %edx,%eax
  8008b3:	01 c0                	add    %eax,%eax
  8008b5:	01 d8                	add    %ebx,%eax
  8008b7:	83 e8 30             	sub    $0x30,%eax
  8008ba:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8008c0:	8a 00                	mov    (%eax),%al
  8008c2:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008c5:	83 fb 2f             	cmp    $0x2f,%ebx
  8008c8:	7e 3e                	jle    800908 <vprintfmt+0xe9>
  8008ca:	83 fb 39             	cmp    $0x39,%ebx
  8008cd:	7f 39                	jg     800908 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008cf:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008d2:	eb d5                	jmp    8008a9 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d7:	83 c0 04             	add    $0x4,%eax
  8008da:	89 45 14             	mov    %eax,0x14(%ebp)
  8008dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8008e0:	83 e8 04             	sub    $0x4,%eax
  8008e3:	8b 00                	mov    (%eax),%eax
  8008e5:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008e8:	eb 1f                	jmp    800909 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008ea:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008ee:	79 83                	jns    800873 <vprintfmt+0x54>
				width = 0;
  8008f0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008f7:	e9 77 ff ff ff       	jmp    800873 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008fc:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800903:	e9 6b ff ff ff       	jmp    800873 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800908:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800909:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80090d:	0f 89 60 ff ff ff    	jns    800873 <vprintfmt+0x54>
				width = precision, precision = -1;
  800913:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800916:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800919:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800920:	e9 4e ff ff ff       	jmp    800873 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800925:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800928:	e9 46 ff ff ff       	jmp    800873 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80092d:	8b 45 14             	mov    0x14(%ebp),%eax
  800930:	83 c0 04             	add    $0x4,%eax
  800933:	89 45 14             	mov    %eax,0x14(%ebp)
  800936:	8b 45 14             	mov    0x14(%ebp),%eax
  800939:	83 e8 04             	sub    $0x4,%eax
  80093c:	8b 00                	mov    (%eax),%eax
  80093e:	83 ec 08             	sub    $0x8,%esp
  800941:	ff 75 0c             	pushl  0xc(%ebp)
  800944:	50                   	push   %eax
  800945:	8b 45 08             	mov    0x8(%ebp),%eax
  800948:	ff d0                	call   *%eax
  80094a:	83 c4 10             	add    $0x10,%esp
			break;
  80094d:	e9 9b 02 00 00       	jmp    800bed <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800952:	8b 45 14             	mov    0x14(%ebp),%eax
  800955:	83 c0 04             	add    $0x4,%eax
  800958:	89 45 14             	mov    %eax,0x14(%ebp)
  80095b:	8b 45 14             	mov    0x14(%ebp),%eax
  80095e:	83 e8 04             	sub    $0x4,%eax
  800961:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800963:	85 db                	test   %ebx,%ebx
  800965:	79 02                	jns    800969 <vprintfmt+0x14a>
				err = -err;
  800967:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800969:	83 fb 64             	cmp    $0x64,%ebx
  80096c:	7f 0b                	jg     800979 <vprintfmt+0x15a>
  80096e:	8b 34 9d 80 37 80 00 	mov    0x803780(,%ebx,4),%esi
  800975:	85 f6                	test   %esi,%esi
  800977:	75 19                	jne    800992 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800979:	53                   	push   %ebx
  80097a:	68 25 39 80 00       	push   $0x803925
  80097f:	ff 75 0c             	pushl  0xc(%ebp)
  800982:	ff 75 08             	pushl  0x8(%ebp)
  800985:	e8 70 02 00 00       	call   800bfa <printfmt>
  80098a:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80098d:	e9 5b 02 00 00       	jmp    800bed <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800992:	56                   	push   %esi
  800993:	68 2e 39 80 00       	push   $0x80392e
  800998:	ff 75 0c             	pushl  0xc(%ebp)
  80099b:	ff 75 08             	pushl  0x8(%ebp)
  80099e:	e8 57 02 00 00       	call   800bfa <printfmt>
  8009a3:	83 c4 10             	add    $0x10,%esp
			break;
  8009a6:	e9 42 02 00 00       	jmp    800bed <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ae:	83 c0 04             	add    $0x4,%eax
  8009b1:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b7:	83 e8 04             	sub    $0x4,%eax
  8009ba:	8b 30                	mov    (%eax),%esi
  8009bc:	85 f6                	test   %esi,%esi
  8009be:	75 05                	jne    8009c5 <vprintfmt+0x1a6>
				p = "(null)";
  8009c0:	be 31 39 80 00       	mov    $0x803931,%esi
			if (width > 0 && padc != '-')
  8009c5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c9:	7e 6d                	jle    800a38 <vprintfmt+0x219>
  8009cb:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009cf:	74 67                	je     800a38 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009d1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009d4:	83 ec 08             	sub    $0x8,%esp
  8009d7:	50                   	push   %eax
  8009d8:	56                   	push   %esi
  8009d9:	e8 1e 03 00 00       	call   800cfc <strnlen>
  8009de:	83 c4 10             	add    $0x10,%esp
  8009e1:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009e4:	eb 16                	jmp    8009fc <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009e6:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009ea:	83 ec 08             	sub    $0x8,%esp
  8009ed:	ff 75 0c             	pushl  0xc(%ebp)
  8009f0:	50                   	push   %eax
  8009f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f4:	ff d0                	call   *%eax
  8009f6:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009f9:	ff 4d e4             	decl   -0x1c(%ebp)
  8009fc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a00:	7f e4                	jg     8009e6 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a02:	eb 34                	jmp    800a38 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a04:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a08:	74 1c                	je     800a26 <vprintfmt+0x207>
  800a0a:	83 fb 1f             	cmp    $0x1f,%ebx
  800a0d:	7e 05                	jle    800a14 <vprintfmt+0x1f5>
  800a0f:	83 fb 7e             	cmp    $0x7e,%ebx
  800a12:	7e 12                	jle    800a26 <vprintfmt+0x207>
					putch('?', putdat);
  800a14:	83 ec 08             	sub    $0x8,%esp
  800a17:	ff 75 0c             	pushl  0xc(%ebp)
  800a1a:	6a 3f                	push   $0x3f
  800a1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1f:	ff d0                	call   *%eax
  800a21:	83 c4 10             	add    $0x10,%esp
  800a24:	eb 0f                	jmp    800a35 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a26:	83 ec 08             	sub    $0x8,%esp
  800a29:	ff 75 0c             	pushl  0xc(%ebp)
  800a2c:	53                   	push   %ebx
  800a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a30:	ff d0                	call   *%eax
  800a32:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a35:	ff 4d e4             	decl   -0x1c(%ebp)
  800a38:	89 f0                	mov    %esi,%eax
  800a3a:	8d 70 01             	lea    0x1(%eax),%esi
  800a3d:	8a 00                	mov    (%eax),%al
  800a3f:	0f be d8             	movsbl %al,%ebx
  800a42:	85 db                	test   %ebx,%ebx
  800a44:	74 24                	je     800a6a <vprintfmt+0x24b>
  800a46:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a4a:	78 b8                	js     800a04 <vprintfmt+0x1e5>
  800a4c:	ff 4d e0             	decl   -0x20(%ebp)
  800a4f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a53:	79 af                	jns    800a04 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a55:	eb 13                	jmp    800a6a <vprintfmt+0x24b>
				putch(' ', putdat);
  800a57:	83 ec 08             	sub    $0x8,%esp
  800a5a:	ff 75 0c             	pushl  0xc(%ebp)
  800a5d:	6a 20                	push   $0x20
  800a5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a62:	ff d0                	call   *%eax
  800a64:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a67:	ff 4d e4             	decl   -0x1c(%ebp)
  800a6a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a6e:	7f e7                	jg     800a57 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a70:	e9 78 01 00 00       	jmp    800bed <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a75:	83 ec 08             	sub    $0x8,%esp
  800a78:	ff 75 e8             	pushl  -0x18(%ebp)
  800a7b:	8d 45 14             	lea    0x14(%ebp),%eax
  800a7e:	50                   	push   %eax
  800a7f:	e8 3c fd ff ff       	call   8007c0 <getint>
  800a84:	83 c4 10             	add    $0x10,%esp
  800a87:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a8a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a90:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a93:	85 d2                	test   %edx,%edx
  800a95:	79 23                	jns    800aba <vprintfmt+0x29b>
				putch('-', putdat);
  800a97:	83 ec 08             	sub    $0x8,%esp
  800a9a:	ff 75 0c             	pushl  0xc(%ebp)
  800a9d:	6a 2d                	push   $0x2d
  800a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa2:	ff d0                	call   *%eax
  800aa4:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800aa7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aaa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800aad:	f7 d8                	neg    %eax
  800aaf:	83 d2 00             	adc    $0x0,%edx
  800ab2:	f7 da                	neg    %edx
  800ab4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ab7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800aba:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ac1:	e9 bc 00 00 00       	jmp    800b82 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ac6:	83 ec 08             	sub    $0x8,%esp
  800ac9:	ff 75 e8             	pushl  -0x18(%ebp)
  800acc:	8d 45 14             	lea    0x14(%ebp),%eax
  800acf:	50                   	push   %eax
  800ad0:	e8 84 fc ff ff       	call   800759 <getuint>
  800ad5:	83 c4 10             	add    $0x10,%esp
  800ad8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800adb:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ade:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ae5:	e9 98 00 00 00       	jmp    800b82 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800aea:	83 ec 08             	sub    $0x8,%esp
  800aed:	ff 75 0c             	pushl  0xc(%ebp)
  800af0:	6a 58                	push   $0x58
  800af2:	8b 45 08             	mov    0x8(%ebp),%eax
  800af5:	ff d0                	call   *%eax
  800af7:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800afa:	83 ec 08             	sub    $0x8,%esp
  800afd:	ff 75 0c             	pushl  0xc(%ebp)
  800b00:	6a 58                	push   $0x58
  800b02:	8b 45 08             	mov    0x8(%ebp),%eax
  800b05:	ff d0                	call   *%eax
  800b07:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b0a:	83 ec 08             	sub    $0x8,%esp
  800b0d:	ff 75 0c             	pushl  0xc(%ebp)
  800b10:	6a 58                	push   $0x58
  800b12:	8b 45 08             	mov    0x8(%ebp),%eax
  800b15:	ff d0                	call   *%eax
  800b17:	83 c4 10             	add    $0x10,%esp
			break;
  800b1a:	e9 ce 00 00 00       	jmp    800bed <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b1f:	83 ec 08             	sub    $0x8,%esp
  800b22:	ff 75 0c             	pushl  0xc(%ebp)
  800b25:	6a 30                	push   $0x30
  800b27:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2a:	ff d0                	call   *%eax
  800b2c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b2f:	83 ec 08             	sub    $0x8,%esp
  800b32:	ff 75 0c             	pushl  0xc(%ebp)
  800b35:	6a 78                	push   $0x78
  800b37:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3a:	ff d0                	call   *%eax
  800b3c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b3f:	8b 45 14             	mov    0x14(%ebp),%eax
  800b42:	83 c0 04             	add    $0x4,%eax
  800b45:	89 45 14             	mov    %eax,0x14(%ebp)
  800b48:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4b:	83 e8 04             	sub    $0x4,%eax
  800b4e:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b50:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b53:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b5a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b61:	eb 1f                	jmp    800b82 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b63:	83 ec 08             	sub    $0x8,%esp
  800b66:	ff 75 e8             	pushl  -0x18(%ebp)
  800b69:	8d 45 14             	lea    0x14(%ebp),%eax
  800b6c:	50                   	push   %eax
  800b6d:	e8 e7 fb ff ff       	call   800759 <getuint>
  800b72:	83 c4 10             	add    $0x10,%esp
  800b75:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b78:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b7b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b82:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b86:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b89:	83 ec 04             	sub    $0x4,%esp
  800b8c:	52                   	push   %edx
  800b8d:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b90:	50                   	push   %eax
  800b91:	ff 75 f4             	pushl  -0xc(%ebp)
  800b94:	ff 75 f0             	pushl  -0x10(%ebp)
  800b97:	ff 75 0c             	pushl  0xc(%ebp)
  800b9a:	ff 75 08             	pushl  0x8(%ebp)
  800b9d:	e8 00 fb ff ff       	call   8006a2 <printnum>
  800ba2:	83 c4 20             	add    $0x20,%esp
			break;
  800ba5:	eb 46                	jmp    800bed <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ba7:	83 ec 08             	sub    $0x8,%esp
  800baa:	ff 75 0c             	pushl  0xc(%ebp)
  800bad:	53                   	push   %ebx
  800bae:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb1:	ff d0                	call   *%eax
  800bb3:	83 c4 10             	add    $0x10,%esp
			break;
  800bb6:	eb 35                	jmp    800bed <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bb8:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800bbf:	eb 2c                	jmp    800bed <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bc1:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800bc8:	eb 23                	jmp    800bed <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bca:	83 ec 08             	sub    $0x8,%esp
  800bcd:	ff 75 0c             	pushl  0xc(%ebp)
  800bd0:	6a 25                	push   $0x25
  800bd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd5:	ff d0                	call   *%eax
  800bd7:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bda:	ff 4d 10             	decl   0x10(%ebp)
  800bdd:	eb 03                	jmp    800be2 <vprintfmt+0x3c3>
  800bdf:	ff 4d 10             	decl   0x10(%ebp)
  800be2:	8b 45 10             	mov    0x10(%ebp),%eax
  800be5:	48                   	dec    %eax
  800be6:	8a 00                	mov    (%eax),%al
  800be8:	3c 25                	cmp    $0x25,%al
  800bea:	75 f3                	jne    800bdf <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800bec:	90                   	nop
		}
	}
  800bed:	e9 35 fc ff ff       	jmp    800827 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bf2:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bf3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bf6:	5b                   	pop    %ebx
  800bf7:	5e                   	pop    %esi
  800bf8:	5d                   	pop    %ebp
  800bf9:	c3                   	ret    

00800bfa <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bfa:	55                   	push   %ebp
  800bfb:	89 e5                	mov    %esp,%ebp
  800bfd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c00:	8d 45 10             	lea    0x10(%ebp),%eax
  800c03:	83 c0 04             	add    $0x4,%eax
  800c06:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c09:	8b 45 10             	mov    0x10(%ebp),%eax
  800c0c:	ff 75 f4             	pushl  -0xc(%ebp)
  800c0f:	50                   	push   %eax
  800c10:	ff 75 0c             	pushl  0xc(%ebp)
  800c13:	ff 75 08             	pushl  0x8(%ebp)
  800c16:	e8 04 fc ff ff       	call   80081f <vprintfmt>
  800c1b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c1e:	90                   	nop
  800c1f:	c9                   	leave  
  800c20:	c3                   	ret    

00800c21 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c21:	55                   	push   %ebp
  800c22:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c27:	8b 40 08             	mov    0x8(%eax),%eax
  800c2a:	8d 50 01             	lea    0x1(%eax),%edx
  800c2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c30:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c33:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c36:	8b 10                	mov    (%eax),%edx
  800c38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3b:	8b 40 04             	mov    0x4(%eax),%eax
  800c3e:	39 c2                	cmp    %eax,%edx
  800c40:	73 12                	jae    800c54 <sprintputch+0x33>
		*b->buf++ = ch;
  800c42:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c45:	8b 00                	mov    (%eax),%eax
  800c47:	8d 48 01             	lea    0x1(%eax),%ecx
  800c4a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c4d:	89 0a                	mov    %ecx,(%edx)
  800c4f:	8b 55 08             	mov    0x8(%ebp),%edx
  800c52:	88 10                	mov    %dl,(%eax)
}
  800c54:	90                   	nop
  800c55:	5d                   	pop    %ebp
  800c56:	c3                   	ret    

00800c57 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c57:	55                   	push   %ebp
  800c58:	89 e5                	mov    %esp,%ebp
  800c5a:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c60:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c66:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c69:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6c:	01 d0                	add    %edx,%eax
  800c6e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c71:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c78:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c7c:	74 06                	je     800c84 <vsnprintf+0x2d>
  800c7e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c82:	7f 07                	jg     800c8b <vsnprintf+0x34>
		return -E_INVAL;
  800c84:	b8 03 00 00 00       	mov    $0x3,%eax
  800c89:	eb 20                	jmp    800cab <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c8b:	ff 75 14             	pushl  0x14(%ebp)
  800c8e:	ff 75 10             	pushl  0x10(%ebp)
  800c91:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c94:	50                   	push   %eax
  800c95:	68 21 0c 80 00       	push   $0x800c21
  800c9a:	e8 80 fb ff ff       	call   80081f <vprintfmt>
  800c9f:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ca2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ca5:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ca8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800cab:	c9                   	leave  
  800cac:	c3                   	ret    

00800cad <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800cad:	55                   	push   %ebp
  800cae:	89 e5                	mov    %esp,%ebp
  800cb0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cb3:	8d 45 10             	lea    0x10(%ebp),%eax
  800cb6:	83 c0 04             	add    $0x4,%eax
  800cb9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cbc:	8b 45 10             	mov    0x10(%ebp),%eax
  800cbf:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc2:	50                   	push   %eax
  800cc3:	ff 75 0c             	pushl  0xc(%ebp)
  800cc6:	ff 75 08             	pushl  0x8(%ebp)
  800cc9:	e8 89 ff ff ff       	call   800c57 <vsnprintf>
  800cce:	83 c4 10             	add    $0x10,%esp
  800cd1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cd4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cd7:	c9                   	leave  
  800cd8:	c3                   	ret    

00800cd9 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cd9:	55                   	push   %ebp
  800cda:	89 e5                	mov    %esp,%ebp
  800cdc:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cdf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ce6:	eb 06                	jmp    800cee <strlen+0x15>
		n++;
  800ce8:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ceb:	ff 45 08             	incl   0x8(%ebp)
  800cee:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf1:	8a 00                	mov    (%eax),%al
  800cf3:	84 c0                	test   %al,%al
  800cf5:	75 f1                	jne    800ce8 <strlen+0xf>
		n++;
	return n;
  800cf7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cfa:	c9                   	leave  
  800cfb:	c3                   	ret    

00800cfc <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cfc:	55                   	push   %ebp
  800cfd:	89 e5                	mov    %esp,%ebp
  800cff:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d02:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d09:	eb 09                	jmp    800d14 <strnlen+0x18>
		n++;
  800d0b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d0e:	ff 45 08             	incl   0x8(%ebp)
  800d11:	ff 4d 0c             	decl   0xc(%ebp)
  800d14:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d18:	74 09                	je     800d23 <strnlen+0x27>
  800d1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1d:	8a 00                	mov    (%eax),%al
  800d1f:	84 c0                	test   %al,%al
  800d21:	75 e8                	jne    800d0b <strnlen+0xf>
		n++;
	return n;
  800d23:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d26:	c9                   	leave  
  800d27:	c3                   	ret    

00800d28 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d28:	55                   	push   %ebp
  800d29:	89 e5                	mov    %esp,%ebp
  800d2b:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d31:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d34:	90                   	nop
  800d35:	8b 45 08             	mov    0x8(%ebp),%eax
  800d38:	8d 50 01             	lea    0x1(%eax),%edx
  800d3b:	89 55 08             	mov    %edx,0x8(%ebp)
  800d3e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d41:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d44:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d47:	8a 12                	mov    (%edx),%dl
  800d49:	88 10                	mov    %dl,(%eax)
  800d4b:	8a 00                	mov    (%eax),%al
  800d4d:	84 c0                	test   %al,%al
  800d4f:	75 e4                	jne    800d35 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d51:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d54:	c9                   	leave  
  800d55:	c3                   	ret    

00800d56 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d56:	55                   	push   %ebp
  800d57:	89 e5                	mov    %esp,%ebp
  800d59:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d62:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d69:	eb 1f                	jmp    800d8a <strncpy+0x34>
		*dst++ = *src;
  800d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6e:	8d 50 01             	lea    0x1(%eax),%edx
  800d71:	89 55 08             	mov    %edx,0x8(%ebp)
  800d74:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d77:	8a 12                	mov    (%edx),%dl
  800d79:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7e:	8a 00                	mov    (%eax),%al
  800d80:	84 c0                	test   %al,%al
  800d82:	74 03                	je     800d87 <strncpy+0x31>
			src++;
  800d84:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d87:	ff 45 fc             	incl   -0x4(%ebp)
  800d8a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d8d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d90:	72 d9                	jb     800d6b <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d92:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d95:	c9                   	leave  
  800d96:	c3                   	ret    

00800d97 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d97:	55                   	push   %ebp
  800d98:	89 e5                	mov    %esp,%ebp
  800d9a:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800da0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800da3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800da7:	74 30                	je     800dd9 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800da9:	eb 16                	jmp    800dc1 <strlcpy+0x2a>
			*dst++ = *src++;
  800dab:	8b 45 08             	mov    0x8(%ebp),%eax
  800dae:	8d 50 01             	lea    0x1(%eax),%edx
  800db1:	89 55 08             	mov    %edx,0x8(%ebp)
  800db4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dba:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dbd:	8a 12                	mov    (%edx),%dl
  800dbf:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800dc1:	ff 4d 10             	decl   0x10(%ebp)
  800dc4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dc8:	74 09                	je     800dd3 <strlcpy+0x3c>
  800dca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dcd:	8a 00                	mov    (%eax),%al
  800dcf:	84 c0                	test   %al,%al
  800dd1:	75 d8                	jne    800dab <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd6:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dd9:	8b 55 08             	mov    0x8(%ebp),%edx
  800ddc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ddf:	29 c2                	sub    %eax,%edx
  800de1:	89 d0                	mov    %edx,%eax
}
  800de3:	c9                   	leave  
  800de4:	c3                   	ret    

00800de5 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800de5:	55                   	push   %ebp
  800de6:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800de8:	eb 06                	jmp    800df0 <strcmp+0xb>
		p++, q++;
  800dea:	ff 45 08             	incl   0x8(%ebp)
  800ded:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800df0:	8b 45 08             	mov    0x8(%ebp),%eax
  800df3:	8a 00                	mov    (%eax),%al
  800df5:	84 c0                	test   %al,%al
  800df7:	74 0e                	je     800e07 <strcmp+0x22>
  800df9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfc:	8a 10                	mov    (%eax),%dl
  800dfe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e01:	8a 00                	mov    (%eax),%al
  800e03:	38 c2                	cmp    %al,%dl
  800e05:	74 e3                	je     800dea <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e07:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0a:	8a 00                	mov    (%eax),%al
  800e0c:	0f b6 d0             	movzbl %al,%edx
  800e0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e12:	8a 00                	mov    (%eax),%al
  800e14:	0f b6 c0             	movzbl %al,%eax
  800e17:	29 c2                	sub    %eax,%edx
  800e19:	89 d0                	mov    %edx,%eax
}
  800e1b:	5d                   	pop    %ebp
  800e1c:	c3                   	ret    

00800e1d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e1d:	55                   	push   %ebp
  800e1e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e20:	eb 09                	jmp    800e2b <strncmp+0xe>
		n--, p++, q++;
  800e22:	ff 4d 10             	decl   0x10(%ebp)
  800e25:	ff 45 08             	incl   0x8(%ebp)
  800e28:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e2b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e2f:	74 17                	je     800e48 <strncmp+0x2b>
  800e31:	8b 45 08             	mov    0x8(%ebp),%eax
  800e34:	8a 00                	mov    (%eax),%al
  800e36:	84 c0                	test   %al,%al
  800e38:	74 0e                	je     800e48 <strncmp+0x2b>
  800e3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3d:	8a 10                	mov    (%eax),%dl
  800e3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e42:	8a 00                	mov    (%eax),%al
  800e44:	38 c2                	cmp    %al,%dl
  800e46:	74 da                	je     800e22 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e48:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e4c:	75 07                	jne    800e55 <strncmp+0x38>
		return 0;
  800e4e:	b8 00 00 00 00       	mov    $0x0,%eax
  800e53:	eb 14                	jmp    800e69 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e55:	8b 45 08             	mov    0x8(%ebp),%eax
  800e58:	8a 00                	mov    (%eax),%al
  800e5a:	0f b6 d0             	movzbl %al,%edx
  800e5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e60:	8a 00                	mov    (%eax),%al
  800e62:	0f b6 c0             	movzbl %al,%eax
  800e65:	29 c2                	sub    %eax,%edx
  800e67:	89 d0                	mov    %edx,%eax
}
  800e69:	5d                   	pop    %ebp
  800e6a:	c3                   	ret    

00800e6b <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e6b:	55                   	push   %ebp
  800e6c:	89 e5                	mov    %esp,%ebp
  800e6e:	83 ec 04             	sub    $0x4,%esp
  800e71:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e74:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e77:	eb 12                	jmp    800e8b <strchr+0x20>
		if (*s == c)
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	8a 00                	mov    (%eax),%al
  800e7e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e81:	75 05                	jne    800e88 <strchr+0x1d>
			return (char *) s;
  800e83:	8b 45 08             	mov    0x8(%ebp),%eax
  800e86:	eb 11                	jmp    800e99 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e88:	ff 45 08             	incl   0x8(%ebp)
  800e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8e:	8a 00                	mov    (%eax),%al
  800e90:	84 c0                	test   %al,%al
  800e92:	75 e5                	jne    800e79 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e94:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e99:	c9                   	leave  
  800e9a:	c3                   	ret    

00800e9b <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e9b:	55                   	push   %ebp
  800e9c:	89 e5                	mov    %esp,%ebp
  800e9e:	83 ec 04             	sub    $0x4,%esp
  800ea1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ea7:	eb 0d                	jmp    800eb6 <strfind+0x1b>
		if (*s == c)
  800ea9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eac:	8a 00                	mov    (%eax),%al
  800eae:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eb1:	74 0e                	je     800ec1 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800eb3:	ff 45 08             	incl   0x8(%ebp)
  800eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb9:	8a 00                	mov    (%eax),%al
  800ebb:	84 c0                	test   %al,%al
  800ebd:	75 ea                	jne    800ea9 <strfind+0xe>
  800ebf:	eb 01                	jmp    800ec2 <strfind+0x27>
		if (*s == c)
			break;
  800ec1:	90                   	nop
	return (char *) s;
  800ec2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ec5:	c9                   	leave  
  800ec6:	c3                   	ret    

00800ec7 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ec7:	55                   	push   %ebp
  800ec8:	89 e5                	mov    %esp,%ebp
  800eca:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ecd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ed3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ed7:	76 63                	jbe    800f3c <memset+0x75>
		uint64 data_block = c;
  800ed9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edc:	99                   	cltd   
  800edd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ee0:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ee3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ee6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ee9:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800eed:	c1 e0 08             	shl    $0x8,%eax
  800ef0:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ef3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ef6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ef9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800efc:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f00:	c1 e0 10             	shl    $0x10,%eax
  800f03:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f06:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f0c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f0f:	89 c2                	mov    %eax,%edx
  800f11:	b8 00 00 00 00       	mov    $0x0,%eax
  800f16:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f19:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f1c:	eb 18                	jmp    800f36 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f1e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f21:	8d 41 08             	lea    0x8(%ecx),%eax
  800f24:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f27:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f2a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f2d:	89 01                	mov    %eax,(%ecx)
  800f2f:	89 51 04             	mov    %edx,0x4(%ecx)
  800f32:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f36:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f3a:	77 e2                	ja     800f1e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f3c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f40:	74 23                	je     800f65 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f42:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f45:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f48:	eb 0e                	jmp    800f58 <memset+0x91>
			*p8++ = (uint8)c;
  800f4a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f4d:	8d 50 01             	lea    0x1(%eax),%edx
  800f50:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f53:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f56:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f58:	8b 45 10             	mov    0x10(%ebp),%eax
  800f5b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f5e:	89 55 10             	mov    %edx,0x10(%ebp)
  800f61:	85 c0                	test   %eax,%eax
  800f63:	75 e5                	jne    800f4a <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f65:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f68:	c9                   	leave  
  800f69:	c3                   	ret    

00800f6a <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f6a:	55                   	push   %ebp
  800f6b:	89 e5                	mov    %esp,%ebp
  800f6d:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f73:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f76:	8b 45 08             	mov    0x8(%ebp),%eax
  800f79:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f7c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f80:	76 24                	jbe    800fa6 <memcpy+0x3c>
		while(n >= 8){
  800f82:	eb 1c                	jmp    800fa0 <memcpy+0x36>
			*d64 = *s64;
  800f84:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f87:	8b 50 04             	mov    0x4(%eax),%edx
  800f8a:	8b 00                	mov    (%eax),%eax
  800f8c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f8f:	89 01                	mov    %eax,(%ecx)
  800f91:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f94:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f98:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f9c:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fa0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fa4:	77 de                	ja     800f84 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fa6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800faa:	74 31                	je     800fdd <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800faf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fb2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fb5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fb8:	eb 16                	jmp    800fd0 <memcpy+0x66>
			*d8++ = *s8++;
  800fba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fbd:	8d 50 01             	lea    0x1(%eax),%edx
  800fc0:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fc3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fc9:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fcc:	8a 12                	mov    (%edx),%dl
  800fce:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fd0:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd3:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fd6:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd9:	85 c0                	test   %eax,%eax
  800fdb:	75 dd                	jne    800fba <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fdd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fe0:	c9                   	leave  
  800fe1:	c3                   	ret    

00800fe2 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fe2:	55                   	push   %ebp
  800fe3:	89 e5                	mov    %esp,%ebp
  800fe5:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fe8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800feb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800ff4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800ffa:	73 50                	jae    80104c <memmove+0x6a>
  800ffc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800fff:	8b 45 10             	mov    0x10(%ebp),%eax
  801002:	01 d0                	add    %edx,%eax
  801004:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801007:	76 43                	jbe    80104c <memmove+0x6a>
		s += n;
  801009:	8b 45 10             	mov    0x10(%ebp),%eax
  80100c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80100f:	8b 45 10             	mov    0x10(%ebp),%eax
  801012:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801015:	eb 10                	jmp    801027 <memmove+0x45>
			*--d = *--s;
  801017:	ff 4d f8             	decl   -0x8(%ebp)
  80101a:	ff 4d fc             	decl   -0x4(%ebp)
  80101d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801020:	8a 10                	mov    (%eax),%dl
  801022:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801025:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801027:	8b 45 10             	mov    0x10(%ebp),%eax
  80102a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80102d:	89 55 10             	mov    %edx,0x10(%ebp)
  801030:	85 c0                	test   %eax,%eax
  801032:	75 e3                	jne    801017 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801034:	eb 23                	jmp    801059 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801036:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801039:	8d 50 01             	lea    0x1(%eax),%edx
  80103c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80103f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801042:	8d 4a 01             	lea    0x1(%edx),%ecx
  801045:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801048:	8a 12                	mov    (%edx),%dl
  80104a:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80104c:	8b 45 10             	mov    0x10(%ebp),%eax
  80104f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801052:	89 55 10             	mov    %edx,0x10(%ebp)
  801055:	85 c0                	test   %eax,%eax
  801057:	75 dd                	jne    801036 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801059:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80105c:	c9                   	leave  
  80105d:	c3                   	ret    

0080105e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80105e:	55                   	push   %ebp
  80105f:	89 e5                	mov    %esp,%ebp
  801061:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801064:	8b 45 08             	mov    0x8(%ebp),%eax
  801067:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80106a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106d:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801070:	eb 2a                	jmp    80109c <memcmp+0x3e>
		if (*s1 != *s2)
  801072:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801075:	8a 10                	mov    (%eax),%dl
  801077:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80107a:	8a 00                	mov    (%eax),%al
  80107c:	38 c2                	cmp    %al,%dl
  80107e:	74 16                	je     801096 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801080:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801083:	8a 00                	mov    (%eax),%al
  801085:	0f b6 d0             	movzbl %al,%edx
  801088:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108b:	8a 00                	mov    (%eax),%al
  80108d:	0f b6 c0             	movzbl %al,%eax
  801090:	29 c2                	sub    %eax,%edx
  801092:	89 d0                	mov    %edx,%eax
  801094:	eb 18                	jmp    8010ae <memcmp+0x50>
		s1++, s2++;
  801096:	ff 45 fc             	incl   -0x4(%ebp)
  801099:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80109c:	8b 45 10             	mov    0x10(%ebp),%eax
  80109f:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a2:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a5:	85 c0                	test   %eax,%eax
  8010a7:	75 c9                	jne    801072 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010a9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010ae:	c9                   	leave  
  8010af:	c3                   	ret    

008010b0 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010b0:	55                   	push   %ebp
  8010b1:	89 e5                	mov    %esp,%ebp
  8010b3:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010b6:	8b 55 08             	mov    0x8(%ebp),%edx
  8010b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010bc:	01 d0                	add    %edx,%eax
  8010be:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010c1:	eb 15                	jmp    8010d8 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c6:	8a 00                	mov    (%eax),%al
  8010c8:	0f b6 d0             	movzbl %al,%edx
  8010cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ce:	0f b6 c0             	movzbl %al,%eax
  8010d1:	39 c2                	cmp    %eax,%edx
  8010d3:	74 0d                	je     8010e2 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010d5:	ff 45 08             	incl   0x8(%ebp)
  8010d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010db:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010de:	72 e3                	jb     8010c3 <memfind+0x13>
  8010e0:	eb 01                	jmp    8010e3 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010e2:	90                   	nop
	return (void *) s;
  8010e3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010e6:	c9                   	leave  
  8010e7:	c3                   	ret    

008010e8 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010e8:	55                   	push   %ebp
  8010e9:	89 e5                	mov    %esp,%ebp
  8010eb:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010ee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010f5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010fc:	eb 03                	jmp    801101 <strtol+0x19>
		s++;
  8010fe:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801101:	8b 45 08             	mov    0x8(%ebp),%eax
  801104:	8a 00                	mov    (%eax),%al
  801106:	3c 20                	cmp    $0x20,%al
  801108:	74 f4                	je     8010fe <strtol+0x16>
  80110a:	8b 45 08             	mov    0x8(%ebp),%eax
  80110d:	8a 00                	mov    (%eax),%al
  80110f:	3c 09                	cmp    $0x9,%al
  801111:	74 eb                	je     8010fe <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801113:	8b 45 08             	mov    0x8(%ebp),%eax
  801116:	8a 00                	mov    (%eax),%al
  801118:	3c 2b                	cmp    $0x2b,%al
  80111a:	75 05                	jne    801121 <strtol+0x39>
		s++;
  80111c:	ff 45 08             	incl   0x8(%ebp)
  80111f:	eb 13                	jmp    801134 <strtol+0x4c>
	else if (*s == '-')
  801121:	8b 45 08             	mov    0x8(%ebp),%eax
  801124:	8a 00                	mov    (%eax),%al
  801126:	3c 2d                	cmp    $0x2d,%al
  801128:	75 0a                	jne    801134 <strtol+0x4c>
		s++, neg = 1;
  80112a:	ff 45 08             	incl   0x8(%ebp)
  80112d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801134:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801138:	74 06                	je     801140 <strtol+0x58>
  80113a:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80113e:	75 20                	jne    801160 <strtol+0x78>
  801140:	8b 45 08             	mov    0x8(%ebp),%eax
  801143:	8a 00                	mov    (%eax),%al
  801145:	3c 30                	cmp    $0x30,%al
  801147:	75 17                	jne    801160 <strtol+0x78>
  801149:	8b 45 08             	mov    0x8(%ebp),%eax
  80114c:	40                   	inc    %eax
  80114d:	8a 00                	mov    (%eax),%al
  80114f:	3c 78                	cmp    $0x78,%al
  801151:	75 0d                	jne    801160 <strtol+0x78>
		s += 2, base = 16;
  801153:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801157:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80115e:	eb 28                	jmp    801188 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801160:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801164:	75 15                	jne    80117b <strtol+0x93>
  801166:	8b 45 08             	mov    0x8(%ebp),%eax
  801169:	8a 00                	mov    (%eax),%al
  80116b:	3c 30                	cmp    $0x30,%al
  80116d:	75 0c                	jne    80117b <strtol+0x93>
		s++, base = 8;
  80116f:	ff 45 08             	incl   0x8(%ebp)
  801172:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801179:	eb 0d                	jmp    801188 <strtol+0xa0>
	else if (base == 0)
  80117b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80117f:	75 07                	jne    801188 <strtol+0xa0>
		base = 10;
  801181:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801188:	8b 45 08             	mov    0x8(%ebp),%eax
  80118b:	8a 00                	mov    (%eax),%al
  80118d:	3c 2f                	cmp    $0x2f,%al
  80118f:	7e 19                	jle    8011aa <strtol+0xc2>
  801191:	8b 45 08             	mov    0x8(%ebp),%eax
  801194:	8a 00                	mov    (%eax),%al
  801196:	3c 39                	cmp    $0x39,%al
  801198:	7f 10                	jg     8011aa <strtol+0xc2>
			dig = *s - '0';
  80119a:	8b 45 08             	mov    0x8(%ebp),%eax
  80119d:	8a 00                	mov    (%eax),%al
  80119f:	0f be c0             	movsbl %al,%eax
  8011a2:	83 e8 30             	sub    $0x30,%eax
  8011a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011a8:	eb 42                	jmp    8011ec <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ad:	8a 00                	mov    (%eax),%al
  8011af:	3c 60                	cmp    $0x60,%al
  8011b1:	7e 19                	jle    8011cc <strtol+0xe4>
  8011b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b6:	8a 00                	mov    (%eax),%al
  8011b8:	3c 7a                	cmp    $0x7a,%al
  8011ba:	7f 10                	jg     8011cc <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bf:	8a 00                	mov    (%eax),%al
  8011c1:	0f be c0             	movsbl %al,%eax
  8011c4:	83 e8 57             	sub    $0x57,%eax
  8011c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011ca:	eb 20                	jmp    8011ec <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cf:	8a 00                	mov    (%eax),%al
  8011d1:	3c 40                	cmp    $0x40,%al
  8011d3:	7e 39                	jle    80120e <strtol+0x126>
  8011d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d8:	8a 00                	mov    (%eax),%al
  8011da:	3c 5a                	cmp    $0x5a,%al
  8011dc:	7f 30                	jg     80120e <strtol+0x126>
			dig = *s - 'A' + 10;
  8011de:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e1:	8a 00                	mov    (%eax),%al
  8011e3:	0f be c0             	movsbl %al,%eax
  8011e6:	83 e8 37             	sub    $0x37,%eax
  8011e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011ef:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011f2:	7d 19                	jge    80120d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011f4:	ff 45 08             	incl   0x8(%ebp)
  8011f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011fa:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011fe:	89 c2                	mov    %eax,%edx
  801200:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801203:	01 d0                	add    %edx,%eax
  801205:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801208:	e9 7b ff ff ff       	jmp    801188 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80120d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80120e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801212:	74 08                	je     80121c <strtol+0x134>
		*endptr = (char *) s;
  801214:	8b 45 0c             	mov    0xc(%ebp),%eax
  801217:	8b 55 08             	mov    0x8(%ebp),%edx
  80121a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80121c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801220:	74 07                	je     801229 <strtol+0x141>
  801222:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801225:	f7 d8                	neg    %eax
  801227:	eb 03                	jmp    80122c <strtol+0x144>
  801229:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80122c:	c9                   	leave  
  80122d:	c3                   	ret    

0080122e <ltostr>:

void
ltostr(long value, char *str)
{
  80122e:	55                   	push   %ebp
  80122f:	89 e5                	mov    %esp,%ebp
  801231:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801234:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80123b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801242:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801246:	79 13                	jns    80125b <ltostr+0x2d>
	{
		neg = 1;
  801248:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80124f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801252:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801255:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801258:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80125b:	8b 45 08             	mov    0x8(%ebp),%eax
  80125e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801263:	99                   	cltd   
  801264:	f7 f9                	idiv   %ecx
  801266:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801269:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80126c:	8d 50 01             	lea    0x1(%eax),%edx
  80126f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801272:	89 c2                	mov    %eax,%edx
  801274:	8b 45 0c             	mov    0xc(%ebp),%eax
  801277:	01 d0                	add    %edx,%eax
  801279:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80127c:	83 c2 30             	add    $0x30,%edx
  80127f:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801281:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801284:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801289:	f7 e9                	imul   %ecx
  80128b:	c1 fa 02             	sar    $0x2,%edx
  80128e:	89 c8                	mov    %ecx,%eax
  801290:	c1 f8 1f             	sar    $0x1f,%eax
  801293:	29 c2                	sub    %eax,%edx
  801295:	89 d0                	mov    %edx,%eax
  801297:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80129a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80129e:	75 bb                	jne    80125b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012a0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012a7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012aa:	48                   	dec    %eax
  8012ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012ae:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012b2:	74 3d                	je     8012f1 <ltostr+0xc3>
		start = 1 ;
  8012b4:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012bb:	eb 34                	jmp    8012f1 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c3:	01 d0                	add    %edx,%eax
  8012c5:	8a 00                	mov    (%eax),%al
  8012c7:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012ca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d0:	01 c2                	add    %eax,%edx
  8012d2:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d8:	01 c8                	add    %ecx,%eax
  8012da:	8a 00                	mov    (%eax),%al
  8012dc:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012de:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e4:	01 c2                	add    %eax,%edx
  8012e6:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012e9:	88 02                	mov    %al,(%edx)
		start++ ;
  8012eb:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012ee:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012f4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012f7:	7c c4                	jl     8012bd <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012f9:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ff:	01 d0                	add    %edx,%eax
  801301:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801304:	90                   	nop
  801305:	c9                   	leave  
  801306:	c3                   	ret    

00801307 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801307:	55                   	push   %ebp
  801308:	89 e5                	mov    %esp,%ebp
  80130a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80130d:	ff 75 08             	pushl  0x8(%ebp)
  801310:	e8 c4 f9 ff ff       	call   800cd9 <strlen>
  801315:	83 c4 04             	add    $0x4,%esp
  801318:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80131b:	ff 75 0c             	pushl  0xc(%ebp)
  80131e:	e8 b6 f9 ff ff       	call   800cd9 <strlen>
  801323:	83 c4 04             	add    $0x4,%esp
  801326:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801329:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801330:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801337:	eb 17                	jmp    801350 <strcconcat+0x49>
		final[s] = str1[s] ;
  801339:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80133c:	8b 45 10             	mov    0x10(%ebp),%eax
  80133f:	01 c2                	add    %eax,%edx
  801341:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801344:	8b 45 08             	mov    0x8(%ebp),%eax
  801347:	01 c8                	add    %ecx,%eax
  801349:	8a 00                	mov    (%eax),%al
  80134b:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80134d:	ff 45 fc             	incl   -0x4(%ebp)
  801350:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801353:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801356:	7c e1                	jl     801339 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801358:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80135f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801366:	eb 1f                	jmp    801387 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801368:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80136b:	8d 50 01             	lea    0x1(%eax),%edx
  80136e:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801371:	89 c2                	mov    %eax,%edx
  801373:	8b 45 10             	mov    0x10(%ebp),%eax
  801376:	01 c2                	add    %eax,%edx
  801378:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80137b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137e:	01 c8                	add    %ecx,%eax
  801380:	8a 00                	mov    (%eax),%al
  801382:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801384:	ff 45 f8             	incl   -0x8(%ebp)
  801387:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80138a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80138d:	7c d9                	jl     801368 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80138f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801392:	8b 45 10             	mov    0x10(%ebp),%eax
  801395:	01 d0                	add    %edx,%eax
  801397:	c6 00 00             	movb   $0x0,(%eax)
}
  80139a:	90                   	nop
  80139b:	c9                   	leave  
  80139c:	c3                   	ret    

0080139d <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80139d:	55                   	push   %ebp
  80139e:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ac:	8b 00                	mov    (%eax),%eax
  8013ae:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b8:	01 d0                	add    %edx,%eax
  8013ba:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013c0:	eb 0c                	jmp    8013ce <strsplit+0x31>
			*string++ = 0;
  8013c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c5:	8d 50 01             	lea    0x1(%eax),%edx
  8013c8:	89 55 08             	mov    %edx,0x8(%ebp)
  8013cb:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d1:	8a 00                	mov    (%eax),%al
  8013d3:	84 c0                	test   %al,%al
  8013d5:	74 18                	je     8013ef <strsplit+0x52>
  8013d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013da:	8a 00                	mov    (%eax),%al
  8013dc:	0f be c0             	movsbl %al,%eax
  8013df:	50                   	push   %eax
  8013e0:	ff 75 0c             	pushl  0xc(%ebp)
  8013e3:	e8 83 fa ff ff       	call   800e6b <strchr>
  8013e8:	83 c4 08             	add    $0x8,%esp
  8013eb:	85 c0                	test   %eax,%eax
  8013ed:	75 d3                	jne    8013c2 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f2:	8a 00                	mov    (%eax),%al
  8013f4:	84 c0                	test   %al,%al
  8013f6:	74 5a                	je     801452 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8013fb:	8b 00                	mov    (%eax),%eax
  8013fd:	83 f8 0f             	cmp    $0xf,%eax
  801400:	75 07                	jne    801409 <strsplit+0x6c>
		{
			return 0;
  801402:	b8 00 00 00 00       	mov    $0x0,%eax
  801407:	eb 66                	jmp    80146f <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801409:	8b 45 14             	mov    0x14(%ebp),%eax
  80140c:	8b 00                	mov    (%eax),%eax
  80140e:	8d 48 01             	lea    0x1(%eax),%ecx
  801411:	8b 55 14             	mov    0x14(%ebp),%edx
  801414:	89 0a                	mov    %ecx,(%edx)
  801416:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80141d:	8b 45 10             	mov    0x10(%ebp),%eax
  801420:	01 c2                	add    %eax,%edx
  801422:	8b 45 08             	mov    0x8(%ebp),%eax
  801425:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801427:	eb 03                	jmp    80142c <strsplit+0x8f>
			string++;
  801429:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80142c:	8b 45 08             	mov    0x8(%ebp),%eax
  80142f:	8a 00                	mov    (%eax),%al
  801431:	84 c0                	test   %al,%al
  801433:	74 8b                	je     8013c0 <strsplit+0x23>
  801435:	8b 45 08             	mov    0x8(%ebp),%eax
  801438:	8a 00                	mov    (%eax),%al
  80143a:	0f be c0             	movsbl %al,%eax
  80143d:	50                   	push   %eax
  80143e:	ff 75 0c             	pushl  0xc(%ebp)
  801441:	e8 25 fa ff ff       	call   800e6b <strchr>
  801446:	83 c4 08             	add    $0x8,%esp
  801449:	85 c0                	test   %eax,%eax
  80144b:	74 dc                	je     801429 <strsplit+0x8c>
			string++;
	}
  80144d:	e9 6e ff ff ff       	jmp    8013c0 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801452:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801453:	8b 45 14             	mov    0x14(%ebp),%eax
  801456:	8b 00                	mov    (%eax),%eax
  801458:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80145f:	8b 45 10             	mov    0x10(%ebp),%eax
  801462:	01 d0                	add    %edx,%eax
  801464:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80146a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80146f:	c9                   	leave  
  801470:	c3                   	ret    

00801471 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801471:	55                   	push   %ebp
  801472:	89 e5                	mov    %esp,%ebp
  801474:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801477:	8b 45 08             	mov    0x8(%ebp),%eax
  80147a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80147d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801484:	eb 4a                	jmp    8014d0 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801486:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801489:	8b 45 08             	mov    0x8(%ebp),%eax
  80148c:	01 c2                	add    %eax,%edx
  80148e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801491:	8b 45 0c             	mov    0xc(%ebp),%eax
  801494:	01 c8                	add    %ecx,%eax
  801496:	8a 00                	mov    (%eax),%al
  801498:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80149a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80149d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a0:	01 d0                	add    %edx,%eax
  8014a2:	8a 00                	mov    (%eax),%al
  8014a4:	3c 40                	cmp    $0x40,%al
  8014a6:	7e 25                	jle    8014cd <str2lower+0x5c>
  8014a8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ae:	01 d0                	add    %edx,%eax
  8014b0:	8a 00                	mov    (%eax),%al
  8014b2:	3c 5a                	cmp    $0x5a,%al
  8014b4:	7f 17                	jg     8014cd <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014b6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bc:	01 d0                	add    %edx,%eax
  8014be:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014c1:	8b 55 08             	mov    0x8(%ebp),%edx
  8014c4:	01 ca                	add    %ecx,%edx
  8014c6:	8a 12                	mov    (%edx),%dl
  8014c8:	83 c2 20             	add    $0x20,%edx
  8014cb:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014cd:	ff 45 fc             	incl   -0x4(%ebp)
  8014d0:	ff 75 0c             	pushl  0xc(%ebp)
  8014d3:	e8 01 f8 ff ff       	call   800cd9 <strlen>
  8014d8:	83 c4 04             	add    $0x4,%esp
  8014db:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014de:	7f a6                	jg     801486 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014e0:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014e3:	c9                   	leave  
  8014e4:	c3                   	ret    

008014e5 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8014e5:	55                   	push   %ebp
  8014e6:	89 e5                	mov    %esp,%ebp
  8014e8:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8014eb:	a1 10 40 80 00       	mov    0x804010,%eax
  8014f0:	85 c0                	test   %eax,%eax
  8014f2:	74 2d                	je     801521 <uheap_init+0x3c>
	{
		buddy_init();
  8014f4:	e8 d8 0d 00 00       	call   8022d1 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014f9:	e8 82 0c 00 00       	call   802180 <sys_get_uheap_strategy>
  8014fe:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801503:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  80150a:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80150d:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801514:	00 00 80 
		__firstTimeFlag = 0;
  801517:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  80151e:	00 00 00 
	}
}
  801521:	90                   	nop
  801522:	c9                   	leave  
  801523:	c3                   	ret    

00801524 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801524:	55                   	push   %ebp
  801525:	89 e5                	mov    %esp,%ebp
  801527:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  80152a:	8b 45 08             	mov    0x8(%ebp),%eax
  80152d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801530:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801533:	05 00 00 00 80       	add    $0x80000000,%eax
  801538:	c1 e8 0c             	shr    $0xc,%eax
  80153b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  80153e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801541:	c9                   	leave  
  801542:	c3                   	ret    

00801543 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801543:	55                   	push   %ebp
  801544:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801546:	8b 45 08             	mov    0x8(%ebp),%eax
  801549:	05 00 00 08 00       	add    $0x80000,%eax
  80154e:	c1 e0 0c             	shl    $0xc,%eax
}
  801551:	5d                   	pop    %ebp
  801552:	c3                   	ret    

00801553 <uremgap>:

void uremgap(uint32 curgap)
{
  801553:	55                   	push   %ebp
  801554:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801556:	8b 45 08             	mov    0x8(%ebp),%eax
  801559:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801560:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801565:	74 1d                	je     801584 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801567:	8b 45 08             	mov    0x8(%ebp),%eax
  80156a:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801571:	8b 55 08             	mov    0x8(%ebp),%edx
  801574:	8b 14 95 a0 41 98 00 	mov    0x9841a0(,%edx,4),%edx
  80157b:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
  801582:	eb 0f                	jmp    801593 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801584:	8b 45 08             	mov    0x8(%ebp),%eax
  801587:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  80158e:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801593:	8b 45 08             	mov    0x8(%ebp),%eax
  801596:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  80159d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8015a2:	74 1d                	je     8015c1 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  8015a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a7:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8015ae:	8b 55 08             	mov    0x8(%ebp),%edx
  8015b1:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  8015b8:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  8015bf:	eb 0f                	jmp    8015d0 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8015c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c4:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8015cb:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8015d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d3:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  8015da:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8015de:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e1:	c7 04 85 a0 41 98 00 	movl   $0xa0000000,0x9841a0(,%eax,4)
  8015e8:	00 00 00 a0 
}
  8015ec:	90                   	nop
  8015ed:	5d                   	pop    %ebp
  8015ee:	c3                   	ret    

008015ef <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8015ef:	55                   	push   %ebp
  8015f0:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8015f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f5:	8b 55 08             	mov    0x8(%ebp),%edx
  8015f8:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)

    if (idxafter == UMAXXING)
  8015ff:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801606:	75 1a                	jne    801622 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801608:	8b 15 08 40 80 00    	mov    0x804008,%edx
  80160e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801611:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        UFirstGap = curgap;
  801618:	8b 45 0c             	mov    0xc(%ebp),%eax
  80161b:	a3 08 40 80 00       	mov    %eax,0x804008
  801620:	eb 21                	jmp    801643 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801622:	8b 45 08             	mov    0x8(%ebp),%eax
  801625:	8b 14 85 80 41 90 00 	mov    0x904180(,%eax,4),%edx
  80162c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80162f:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        unext[idxafter] = curgap;
  801636:	8b 45 08             	mov    0x8(%ebp),%eax
  801639:	8b 55 0c             	mov    0xc(%ebp),%edx
  80163c:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801643:	8b 45 0c             	mov    0xc(%ebp),%eax
  801646:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80164d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801652:	74 16                	je     80166a <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801654:	8b 45 0c             	mov    0xc(%ebp),%eax
  801657:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80165e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801661:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801668:	eb 08                	jmp    801672 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  80166a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80166d:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801672:	90                   	nop
  801673:	5d                   	pop    %ebp
  801674:	c3                   	ret    

00801675 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801675:	55                   	push   %ebp
  801676:	89 e5                	mov    %esp,%ebp
  801678:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80167b:	83 ec 0c             	sub    $0xc,%esp
  80167e:	68 00 10 00 00       	push   $0x1000
  801683:	e8 6a 00 00 00       	call   8016f2 <malloc>
  801688:	83 c4 10             	add    $0x10,%esp
  80168b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80168e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801692:	75 07                	jne    80169b <create_buddy_space+0x26>
  801694:	b8 00 00 00 00       	mov    $0x0,%eax
  801699:	eb 22                	jmp    8016bd <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80169b:	83 ec 0c             	sub    $0xc,%esp
  80169e:	ff 75 f4             	pushl  -0xc(%ebp)
  8016a1:	e8 7e fe ff ff       	call   801524 <ugetindex>
  8016a6:	83 c4 10             	add    $0x10,%esp
  8016a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  8016ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016af:	c7 04 85 c0 41 a0 00 	movl   $0x1,0xa041c0(,%eax,4)
  8016b6:	01 00 00 00 
	return va;
  8016ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8016bd:	c9                   	leave  
  8016be:	c3                   	ret    

008016bf <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8016bf:	55                   	push   %ebp
  8016c0:	89 e5                	mov    %esp,%ebp
  8016c2:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8016c5:	ff 75 08             	pushl  0x8(%ebp)
  8016c8:	e8 57 fe ff ff       	call   801524 <ugetindex>
  8016cd:	83 c4 04             	add    $0x4,%esp
  8016d0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8016d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016d6:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
  8016dd:	00 00 00 00 
	free(va);
  8016e1:	83 ec 0c             	sub    $0xc,%esp
  8016e4:	ff 75 08             	pushl  0x8(%ebp)
  8016e7:	e8 50 02 00 00       	call   80193c <free>
  8016ec:	83 c4 10             	add    $0x10,%esp
}
  8016ef:	90                   	nop
  8016f0:	c9                   	leave  
  8016f1:	c3                   	ret    

008016f2 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8016f2:	55                   	push   %ebp
  8016f3:	89 e5                	mov    %esp,%ebp
  8016f5:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8016f8:	e8 e8 fd ff ff       	call   8014e5 <uheap_init>
	if (size == 0) return NULL ;
  8016fd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801701:	75 0a                	jne    80170d <malloc+0x1b>
  801703:	b8 00 00 00 00       	mov    $0x0,%eax
  801708:	e9 2d 02 00 00       	jmp    80193a <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80170d:	8b 45 08             	mov    0x8(%ebp),%eax
  801710:	83 c0 0a             	add    $0xa,%eax
  801713:	3d 00 08 00 00       	cmp    $0x800,%eax
  801718:	77 13                	ja     80172d <malloc+0x3b>
  80171a:	83 ec 0c             	sub    $0xc,%esp
  80171d:	ff 75 08             	pushl  0x8(%ebp)
  801720:	e8 66 0c 00 00       	call   80238b <alloc_block>
  801725:	83 c4 10             	add    $0x10,%esp
  801728:	e9 0d 02 00 00       	jmp    80193a <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  80172d:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801734:	8b 55 08             	mov    0x8(%ebp),%edx
  801737:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80173a:	01 d0                	add    %edx,%eax
  80173c:	48                   	dec    %eax
  80173d:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801740:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801743:	ba 00 00 00 00       	mov    $0x0,%edx
  801748:	f7 75 ec             	divl   -0x14(%ebp)
  80174b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80174e:	29 d0                	sub    %edx,%eax
  801750:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801753:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80175a:	76 0a                	jbe    801766 <malloc+0x74>
  80175c:	b8 00 00 00 00       	mov    $0x0,%eax
  801761:	e9 d4 01 00 00       	jmp    80193a <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801766:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80176d:	a1 08 40 80 00       	mov    0x804008,%eax
  801772:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801775:	eb 4b                	jmp    8017c2 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801777:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80177a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801781:	3b 45 08             	cmp    0x8(%ebp),%eax
  801784:	75 08                	jne    80178e <malloc+0x9c>
			mx = cur;
  801786:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801789:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80178c:	eb 3d                	jmp    8017cb <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80178e:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801795:	74 18                	je     8017af <malloc+0xbd>
  801797:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80179a:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  8017a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017a4:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8017ab:	39 c2                	cmp    %eax,%edx
  8017ad:	73 06                	jae    8017b5 <malloc+0xc3>
  8017af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8017b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017b8:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8017bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017c2:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8017c9:	75 ac                	jne    801777 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8017cb:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8017d2:	0f 84 a3 00 00 00    	je     80187b <malloc+0x189>
  8017d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017db:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8017e2:	3b 45 08             	cmp    0x8(%ebp),%eax
  8017e5:	0f 86 90 00 00 00    	jbe    80187b <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8017eb:	83 ec 0c             	sub    $0xc,%esp
  8017ee:	ff 75 f0             	pushl  -0x10(%ebp)
  8017f1:	e8 4d fd ff ff       	call   801543 <ugetaddr>
  8017f6:	83 c4 10             	add    $0x10,%esp
  8017f9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8017fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017ff:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801806:	2b 45 08             	sub    0x8(%ebp),%eax
  801809:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  80180c:	8b 45 08             	mov    0x8(%ebp),%eax
  80180f:	c1 e8 0c             	shr    $0xc,%eax
  801812:	89 c2                	mov    %eax,%edx
  801814:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801817:	01 d0                	add    %edx,%eax
  801819:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80181c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80181f:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801826:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801829:	83 ec 0c             	sub    $0xc,%esp
  80182c:	ff 75 f0             	pushl  -0x10(%ebp)
  80182f:	e8 1f fd ff ff       	call   801553 <uremgap>
  801834:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801837:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80183a:	8b 55 08             	mov    0x8(%ebp),%edx
  80183d:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  801844:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801847:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80184a:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uaddgap(prv, newadd);
  801851:	83 ec 08             	sub    $0x8,%esp
  801854:	ff 75 dc             	pushl  -0x24(%ebp)
  801857:	ff 75 d8             	pushl  -0x28(%ebp)
  80185a:	e8 90 fd ff ff       	call   8015ef <uaddgap>
  80185f:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801862:	83 ec 08             	sub    $0x8,%esp
  801865:	ff 75 08             	pushl  0x8(%ebp)
  801868:	ff 75 e4             	pushl  -0x1c(%ebp)
  80186b:	e8 45 0a 00 00       	call   8022b5 <sys_allocate_user_mem>
  801870:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801873:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801876:	e9 bf 00 00 00       	jmp    80193a <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80187b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801882:	74 51                	je     8018d5 <malloc+0x1e3>
  801884:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801887:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80188e:	3b 45 08             	cmp    0x8(%ebp),%eax
  801891:	75 42                	jne    8018d5 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801893:	83 ec 0c             	sub    $0xc,%esp
  801896:	ff 75 f0             	pushl  -0x10(%ebp)
  801899:	e8 a5 fc ff ff       	call   801543 <ugetaddr>
  80189e:	83 c4 10             	add    $0x10,%esp
  8018a1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8018a4:	83 ec 0c             	sub    $0xc,%esp
  8018a7:	ff 75 f0             	pushl  -0x10(%ebp)
  8018aa:	e8 a4 fc ff ff       	call   801553 <uremgap>
  8018af:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b5:	8b 55 08             	mov    0x8(%ebp),%edx
  8018b8:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8018bf:	83 ec 08             	sub    $0x8,%esp
  8018c2:	ff 75 08             	pushl  0x8(%ebp)
  8018c5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018c8:	e8 e8 09 00 00       	call   8022b5 <sys_allocate_user_mem>
  8018cd:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8018d0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8018d3:	eb 65                	jmp    80193a <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8018d5:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8018da:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8018df:	29 c2                	sub    %eax,%edx
  8018e1:	89 d0                	mov    %edx,%eax
  8018e3:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018e6:	73 07                	jae    8018ef <malloc+0x1fd>
  8018e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8018ed:	eb 4b                	jmp    80193a <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8018ef:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8018f4:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8018f7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8018fa:	83 ec 0c             	sub    $0xc,%esp
  8018fd:	50                   	push   %eax
  8018fe:	e8 21 fc ff ff       	call   801524 <ugetindex>
  801903:	83 c4 10             	add    $0x10,%esp
  801906:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801909:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80190c:	8b 55 08             	mov    0x8(%ebp),%edx
  80190f:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  801916:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  80191c:	8b 45 08             	mov    0x8(%ebp),%eax
  80191f:	01 d0                	add    %edx,%eax
  801921:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801926:	83 ec 08             	sub    $0x8,%esp
  801929:	ff 75 08             	pushl  0x8(%ebp)
  80192c:	ff 75 d0             	pushl  -0x30(%ebp)
  80192f:	e8 81 09 00 00       	call   8022b5 <sys_allocate_user_mem>
  801934:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801937:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80193a:	c9                   	leave  
  80193b:	c3                   	ret    

0080193c <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80193c:	55                   	push   %ebp
  80193d:	89 e5                	mov    %esp,%ebp
  80193f:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801942:	8b 45 08             	mov    0x8(%ebp),%eax
  801945:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801948:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80194b:	85 c0                	test   %eax,%eax
  80194d:	0f 89 fd 01 00 00    	jns    801b50 <free+0x214>
  801953:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801958:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80195b:	0f 83 ef 01 00 00    	jae    801b50 <free+0x214>
  801961:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801965:	0f 84 e5 01 00 00    	je     801b50 <free+0x214>
	uint32 index = ugetindex((void*)va);
  80196b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80196e:	50                   	push   %eax
  80196f:	e8 b0 fb ff ff       	call   801524 <ugetindex>
  801974:	83 c4 04             	add    $0x4,%esp
  801977:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80197a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80197d:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  801984:	85 c0                	test   %eax,%eax
  801986:	74 13                	je     80199b <free+0x5f>
		free_block(virtual_address);
  801988:	83 ec 0c             	sub    $0xc,%esp
  80198b:	ff 75 08             	pushl  0x8(%ebp)
  80198e:	e8 ae 0e 00 00       	call   802841 <free_block>
  801993:	83 c4 10             	add    $0x10,%esp
		return;
  801996:	e9 b9 01 00 00       	jmp    801b54 <free+0x218>
	}
	uint32 size = usz[index];
  80199b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80199e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8019a5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8019a8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019ab:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8019ae:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8019b5:	a1 08 40 80 00       	mov    0x804008,%eax
  8019ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019bd:	eb 1b                	jmp    8019da <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8019bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019c2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8019c5:	73 1e                	jae    8019e5 <free+0xa9>
  8019c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8019cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019d0:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8019d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019da:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8019e1:	75 dc                	jne    8019bf <free+0x83>
  8019e3:	eb 01                	jmp    8019e6 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8019e5:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8019e6:	83 ec 08             	sub    $0x8,%esp
  8019e9:	ff 75 e0             	pushl  -0x20(%ebp)
  8019ec:	ff 75 f0             	pushl  -0x10(%ebp)
  8019ef:	e8 fb fb ff ff       	call   8015ef <uaddgap>
  8019f4:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8019f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019fa:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801a01:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801a04:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a07:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801a0e:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801a11:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801a18:	74 55                	je     801a6f <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801a1a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a1d:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a24:	c1 e8 0c             	shr    $0xc,%eax
  801a27:	89 c2                	mov    %eax,%edx
  801a29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a2c:	01 d0                	add    %edx,%eax
  801a2e:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a31:	75 3c                	jne    801a6f <free+0x133>
			usz[cur] += usz[nxt];
  801a33:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a36:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801a3d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a40:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a47:	01 c2                	add    %eax,%edx
  801a49:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a4c:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  801a53:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a56:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801a5d:	00 00 00 00 
			uremgap(nxt);
  801a61:	83 ec 0c             	sub    $0xc,%esp
  801a64:	ff 75 dc             	pushl  -0x24(%ebp)
  801a67:	e8 e7 fa ff ff       	call   801553 <uremgap>
  801a6c:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801a6f:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801a76:	74 5b                	je     801ad3 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801a78:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a7b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a82:	c1 e8 0c             	shr    $0xc,%eax
  801a85:	89 c2                	mov    %eax,%edx
  801a87:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a8a:	01 d0                	add    %edx,%eax
  801a8c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a8f:	75 42                	jne    801ad3 <free+0x197>
			usz[prv] += usz[cur];
  801a91:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a94:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801a9b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a9e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801aa5:	01 c2                	add    %eax,%edx
  801aa7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801aaa:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801ab1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ab4:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801abb:	00 00 00 00 
			uremgap(cur);
  801abf:	83 ec 0c             	sub    $0xc,%esp
  801ac2:	ff 75 e0             	pushl  -0x20(%ebp)
  801ac5:	e8 89 fa ff ff       	call   801553 <uremgap>
  801aca:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801acd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ad0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801ad3:	83 ec 08             	sub    $0x8,%esp
  801ad6:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ad9:	ff 75 ec             	pushl  -0x14(%ebp)
  801adc:	e8 b8 07 00 00       	call   802299 <sys_free_user_mem>
  801ae1:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801ae4:	eb 5c                	jmp    801b42 <free+0x206>
		uint32 tmp = ULastGap;
  801ae6:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801aeb:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801aee:	83 ec 0c             	sub    $0xc,%esp
  801af1:	ff 75 d4             	pushl  -0x2c(%ebp)
  801af4:	e8 4a fa ff ff       	call   801543 <ugetaddr>
  801af9:	83 c4 10             	add    $0x10,%esp
  801afc:	89 c2                	mov    %eax,%edx
  801afe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b01:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b08:	01 c2                	add    %eax,%edx
  801b0a:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801b0f:	39 c2                	cmp    %eax,%edx
  801b11:	75 40                	jne    801b53 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801b13:	83 ec 0c             	sub    $0xc,%esp
  801b16:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b19:	e8 25 fa ff ff       	call   801543 <ugetaddr>
  801b1e:	83 c4 10             	add    $0x10,%esp
  801b21:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801b26:	83 ec 0c             	sub    $0xc,%esp
  801b29:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b2c:	e8 22 fa ff ff       	call   801553 <uremgap>
  801b31:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801b34:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b37:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801b3e:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801b42:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b47:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b4c:	75 98                	jne    801ae6 <free+0x1aa>
  801b4e:	eb 04                	jmp    801b54 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801b50:	90                   	nop
  801b51:	eb 01                	jmp    801b54 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801b53:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801b54:	c9                   	leave  
  801b55:	c3                   	ret    

00801b56 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801b56:	55                   	push   %ebp
  801b57:	89 e5                	mov    %esp,%ebp
  801b59:	83 ec 38             	sub    $0x38,%esp
  801b5c:	8b 45 10             	mov    0x10(%ebp),%eax
  801b5f:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801b62:	e8 7e f9 ff ff       	call   8014e5 <uheap_init>
	if (size == 0) return NULL ;
  801b67:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b6b:	75 0a                	jne    801b77 <smalloc+0x21>
  801b6d:	b8 00 00 00 00       	mov    $0x0,%eax
  801b72:	e9 93 00 00 00       	jmp    801c0a <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801b77:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801b7e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b81:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b84:	01 d0                	add    %edx,%eax
  801b86:	48                   	dec    %eax
  801b87:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801b8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b8d:	ba 00 00 00 00       	mov    $0x0,%edx
  801b92:	f7 75 f4             	divl   -0xc(%ebp)
  801b95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b98:	29 d0                	sub    %edx,%eax
  801b9a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801b9d:	83 ec 0c             	sub    $0xc,%esp
  801ba0:	ff 75 ec             	pushl  -0x14(%ebp)
  801ba3:	e8 4a fb ff ff       	call   8016f2 <malloc>
  801ba8:	83 c4 10             	add    $0x10,%esp
  801bab:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801bae:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801bb2:	75 07                	jne    801bbb <smalloc+0x65>
  801bb4:	b8 00 00 00 00       	mov    $0x0,%eax
  801bb9:	eb 4f                	jmp    801c0a <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801bbb:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801bbf:	ff 75 e8             	pushl  -0x18(%ebp)
  801bc2:	50                   	push   %eax
  801bc3:	ff 75 0c             	pushl  0xc(%ebp)
  801bc6:	ff 75 08             	pushl  0x8(%ebp)
  801bc9:	e8 87 03 00 00       	call   801f55 <sys_create_shared_object>
  801bce:	83 c4 10             	add    $0x10,%esp
  801bd1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801bd4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801bd8:	7f 15                	jg     801bef <smalloc+0x99>
		free(va);
  801bda:	83 ec 0c             	sub    $0xc,%esp
  801bdd:	ff 75 e8             	pushl  -0x18(%ebp)
  801be0:	e8 57 fd ff ff       	call   80193c <free>
  801be5:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801be8:	b8 00 00 00 00       	mov    $0x0,%eax
  801bed:	eb 1b                	jmp    801c0a <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801bef:	83 ec 0c             	sub    $0xc,%esp
  801bf2:	ff 75 e8             	pushl  -0x18(%ebp)
  801bf5:	e8 2a f9 ff ff       	call   801524 <ugetindex>
  801bfa:	83 c4 10             	add    $0x10,%esp
  801bfd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c00:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801c07:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801c0a:	c9                   	leave  
  801c0b:	c3                   	ret    

00801c0c <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c0c:	55                   	push   %ebp
  801c0d:	89 e5                	mov    %esp,%ebp
  801c0f:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c12:	e8 ce f8 ff ff       	call   8014e5 <uheap_init>
	//==============================================================
	int size = 0;
  801c17:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801c1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c21:	83 ec 04             	sub    $0x4,%esp
  801c24:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801c27:	52                   	push   %edx
  801c28:	ff 75 0c             	pushl  0xc(%ebp)
  801c2b:	50                   	push   %eax
  801c2c:	e8 4e 03 00 00       	call   801f7f <sys_get_share_info>
  801c31:	83 c4 10             	add    $0x10,%esp
  801c34:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801c37:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c3b:	7f 0a                	jg     801c47 <sget+0x3b>
  801c3d:	b8 00 00 00 00       	mov    $0x0,%eax
  801c42:	e9 91 00 00 00       	jmp    801cd8 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801c47:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801c4e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c51:	89 c2                	mov    %eax,%edx
  801c53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c56:	01 d0                	add    %edx,%eax
  801c58:	48                   	dec    %eax
  801c59:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801c5c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c5f:	ba 00 00 00 00       	mov    $0x0,%edx
  801c64:	f7 75 f0             	divl   -0x10(%ebp)
  801c67:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c6a:	29 d0                	sub    %edx,%eax
  801c6c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801c6f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c72:	83 ec 0c             	sub    $0xc,%esp
  801c75:	50                   	push   %eax
  801c76:	e8 77 fa ff ff       	call   8016f2 <malloc>
  801c7b:	83 c4 10             	add    $0x10,%esp
  801c7e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c81:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c85:	75 07                	jne    801c8e <sget+0x82>
  801c87:	b8 00 00 00 00       	mov    $0x0,%eax
  801c8c:	eb 4a                	jmp    801cd8 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801c8e:	83 ec 08             	sub    $0x8,%esp
  801c91:	ff 75 e8             	pushl  -0x18(%ebp)
  801c94:	ff 75 f4             	pushl  -0xc(%ebp)
  801c97:	e8 01 03 00 00       	call   801f9d <sys_get_shared_object>
  801c9c:	83 c4 10             	add    $0x10,%esp
  801c9f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801ca2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801ca6:	74 15                	je     801cbd <sget+0xb1>
		free(va);
  801ca8:	83 ec 0c             	sub    $0xc,%esp
  801cab:	ff 75 e8             	pushl  -0x18(%ebp)
  801cae:	e8 89 fc ff ff       	call   80193c <free>
  801cb3:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801cb6:	b8 00 00 00 00       	mov    $0x0,%eax
  801cbb:	eb 1b                	jmp    801cd8 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801cbd:	83 ec 0c             	sub    $0xc,%esp
  801cc0:	ff 75 e8             	pushl  -0x18(%ebp)
  801cc3:	e8 5c f8 ff ff       	call   801524 <ugetindex>
  801cc8:	83 c4 10             	add    $0x10,%esp
  801ccb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801cce:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801cd5:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cd8:	c9                   	leave  
  801cd9:	c3                   	ret    

00801cda <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801cda:	55                   	push   %ebp
  801cdb:	89 e5                	mov    %esp,%ebp
  801cdd:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801ce6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ce9:	85 c0                	test   %eax,%eax
  801ceb:	79 6b                	jns    801d58 <sfree+0x7e>
  801ced:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801cf2:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801cf5:	73 61                	jae    801d58 <sfree+0x7e>
  801cf7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cfa:	25 ff 0f 00 00       	and    $0xfff,%eax
  801cff:	85 c0                	test   %eax,%eax
  801d01:	75 55                	jne    801d58 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801d03:	ff 75 08             	pushl  0x8(%ebp)
  801d06:	e8 19 f8 ff ff       	call   801524 <ugetindex>
  801d0b:	83 c4 04             	add    $0x4,%esp
  801d0e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801d11:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d14:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d1b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801d1e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801d22:	74 37                	je     801d5b <sfree+0x81>
  801d24:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d27:	83 ec 08             	sub    $0x8,%esp
  801d2a:	ff 75 08             	pushl  0x8(%ebp)
  801d2d:	50                   	push   %eax
  801d2e:	e8 87 02 00 00       	call   801fba <sys_delete_shared_object>
  801d33:	83 c4 10             	add    $0x10,%esp
  801d36:	85 c0                	test   %eax,%eax
  801d38:	75 21                	jne    801d5b <sfree+0x81>
	Shared_ID[i]=0;
  801d3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d3d:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801d44:	00 00 00 00 
	free(virtual_address);
  801d48:	83 ec 0c             	sub    $0xc,%esp
  801d4b:	ff 75 08             	pushl  0x8(%ebp)
  801d4e:	e8 e9 fb ff ff       	call   80193c <free>
  801d53:	83 c4 10             	add    $0x10,%esp
  801d56:	eb 04                	jmp    801d5c <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801d58:	90                   	nop
  801d59:	eb 01                	jmp    801d5c <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801d5b:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801d5c:	c9                   	leave  
  801d5d:	c3                   	ret    

00801d5e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d5e:	55                   	push   %ebp
  801d5f:	89 e5                	mov    %esp,%ebp
  801d61:	57                   	push   %edi
  801d62:	56                   	push   %esi
  801d63:	53                   	push   %ebx
  801d64:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d67:	8b 45 08             	mov    0x8(%ebp),%eax
  801d6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d6d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d70:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d73:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d76:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d79:	cd 30                	int    $0x30
  801d7b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d81:	83 c4 10             	add    $0x10,%esp
  801d84:	5b                   	pop    %ebx
  801d85:	5e                   	pop    %esi
  801d86:	5f                   	pop    %edi
  801d87:	5d                   	pop    %ebp
  801d88:	c3                   	ret    

00801d89 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d89:	55                   	push   %ebp
  801d8a:	89 e5                	mov    %esp,%ebp
  801d8c:	83 ec 04             	sub    $0x4,%esp
  801d8f:	8b 45 10             	mov    0x10(%ebp),%eax
  801d92:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d95:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d98:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9f:	6a 00                	push   $0x0
  801da1:	51                   	push   %ecx
  801da2:	52                   	push   %edx
  801da3:	ff 75 0c             	pushl  0xc(%ebp)
  801da6:	50                   	push   %eax
  801da7:	6a 00                	push   $0x0
  801da9:	e8 b0 ff ff ff       	call   801d5e <syscall>
  801dae:	83 c4 18             	add    $0x18,%esp
}
  801db1:	90                   	nop
  801db2:	c9                   	leave  
  801db3:	c3                   	ret    

00801db4 <sys_cgetc>:

int
sys_cgetc(void)
{
  801db4:	55                   	push   %ebp
  801db5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801db7:	6a 00                	push   $0x0
  801db9:	6a 00                	push   $0x0
  801dbb:	6a 00                	push   $0x0
  801dbd:	6a 00                	push   $0x0
  801dbf:	6a 00                	push   $0x0
  801dc1:	6a 02                	push   $0x2
  801dc3:	e8 96 ff ff ff       	call   801d5e <syscall>
  801dc8:	83 c4 18             	add    $0x18,%esp
}
  801dcb:	c9                   	leave  
  801dcc:	c3                   	ret    

00801dcd <sys_lock_cons>:

void sys_lock_cons(void)
{
  801dcd:	55                   	push   %ebp
  801dce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801dd0:	6a 00                	push   $0x0
  801dd2:	6a 00                	push   $0x0
  801dd4:	6a 00                	push   $0x0
  801dd6:	6a 00                	push   $0x0
  801dd8:	6a 00                	push   $0x0
  801dda:	6a 03                	push   $0x3
  801ddc:	e8 7d ff ff ff       	call   801d5e <syscall>
  801de1:	83 c4 18             	add    $0x18,%esp
}
  801de4:	90                   	nop
  801de5:	c9                   	leave  
  801de6:	c3                   	ret    

00801de7 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801de7:	55                   	push   %ebp
  801de8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801dea:	6a 00                	push   $0x0
  801dec:	6a 00                	push   $0x0
  801dee:	6a 00                	push   $0x0
  801df0:	6a 00                	push   $0x0
  801df2:	6a 00                	push   $0x0
  801df4:	6a 04                	push   $0x4
  801df6:	e8 63 ff ff ff       	call   801d5e <syscall>
  801dfb:	83 c4 18             	add    $0x18,%esp
}
  801dfe:	90                   	nop
  801dff:	c9                   	leave  
  801e00:	c3                   	ret    

00801e01 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e01:	55                   	push   %ebp
  801e02:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e04:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e07:	8b 45 08             	mov    0x8(%ebp),%eax
  801e0a:	6a 00                	push   $0x0
  801e0c:	6a 00                	push   $0x0
  801e0e:	6a 00                	push   $0x0
  801e10:	52                   	push   %edx
  801e11:	50                   	push   %eax
  801e12:	6a 08                	push   $0x8
  801e14:	e8 45 ff ff ff       	call   801d5e <syscall>
  801e19:	83 c4 18             	add    $0x18,%esp
}
  801e1c:	c9                   	leave  
  801e1d:	c3                   	ret    

00801e1e <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e1e:	55                   	push   %ebp
  801e1f:	89 e5                	mov    %esp,%ebp
  801e21:	56                   	push   %esi
  801e22:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e23:	8b 75 18             	mov    0x18(%ebp),%esi
  801e26:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e29:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e2c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e32:	56                   	push   %esi
  801e33:	53                   	push   %ebx
  801e34:	51                   	push   %ecx
  801e35:	52                   	push   %edx
  801e36:	50                   	push   %eax
  801e37:	6a 09                	push   $0x9
  801e39:	e8 20 ff ff ff       	call   801d5e <syscall>
  801e3e:	83 c4 18             	add    $0x18,%esp
}
  801e41:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e44:	5b                   	pop    %ebx
  801e45:	5e                   	pop    %esi
  801e46:	5d                   	pop    %ebp
  801e47:	c3                   	ret    

00801e48 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e48:	55                   	push   %ebp
  801e49:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e4b:	6a 00                	push   $0x0
  801e4d:	6a 00                	push   $0x0
  801e4f:	6a 00                	push   $0x0
  801e51:	6a 00                	push   $0x0
  801e53:	ff 75 08             	pushl  0x8(%ebp)
  801e56:	6a 0a                	push   $0xa
  801e58:	e8 01 ff ff ff       	call   801d5e <syscall>
  801e5d:	83 c4 18             	add    $0x18,%esp
}
  801e60:	c9                   	leave  
  801e61:	c3                   	ret    

00801e62 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e62:	55                   	push   %ebp
  801e63:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e65:	6a 00                	push   $0x0
  801e67:	6a 00                	push   $0x0
  801e69:	6a 00                	push   $0x0
  801e6b:	ff 75 0c             	pushl  0xc(%ebp)
  801e6e:	ff 75 08             	pushl  0x8(%ebp)
  801e71:	6a 0b                	push   $0xb
  801e73:	e8 e6 fe ff ff       	call   801d5e <syscall>
  801e78:	83 c4 18             	add    $0x18,%esp
}
  801e7b:	c9                   	leave  
  801e7c:	c3                   	ret    

00801e7d <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e7d:	55                   	push   %ebp
  801e7e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e80:	6a 00                	push   $0x0
  801e82:	6a 00                	push   $0x0
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	6a 0c                	push   $0xc
  801e8c:	e8 cd fe ff ff       	call   801d5e <syscall>
  801e91:	83 c4 18             	add    $0x18,%esp
}
  801e94:	c9                   	leave  
  801e95:	c3                   	ret    

00801e96 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e96:	55                   	push   %ebp
  801e97:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e99:	6a 00                	push   $0x0
  801e9b:	6a 00                	push   $0x0
  801e9d:	6a 00                	push   $0x0
  801e9f:	6a 00                	push   $0x0
  801ea1:	6a 00                	push   $0x0
  801ea3:	6a 0d                	push   $0xd
  801ea5:	e8 b4 fe ff ff       	call   801d5e <syscall>
  801eaa:	83 c4 18             	add    $0x18,%esp
}
  801ead:	c9                   	leave  
  801eae:	c3                   	ret    

00801eaf <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801eaf:	55                   	push   %ebp
  801eb0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801eb2:	6a 00                	push   $0x0
  801eb4:	6a 00                	push   $0x0
  801eb6:	6a 00                	push   $0x0
  801eb8:	6a 00                	push   $0x0
  801eba:	6a 00                	push   $0x0
  801ebc:	6a 0e                	push   $0xe
  801ebe:	e8 9b fe ff ff       	call   801d5e <syscall>
  801ec3:	83 c4 18             	add    $0x18,%esp
}
  801ec6:	c9                   	leave  
  801ec7:	c3                   	ret    

00801ec8 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ec8:	55                   	push   %ebp
  801ec9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ecb:	6a 00                	push   $0x0
  801ecd:	6a 00                	push   $0x0
  801ecf:	6a 00                	push   $0x0
  801ed1:	6a 00                	push   $0x0
  801ed3:	6a 00                	push   $0x0
  801ed5:	6a 0f                	push   $0xf
  801ed7:	e8 82 fe ff ff       	call   801d5e <syscall>
  801edc:	83 c4 18             	add    $0x18,%esp
}
  801edf:	c9                   	leave  
  801ee0:	c3                   	ret    

00801ee1 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801ee1:	55                   	push   %ebp
  801ee2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801ee4:	6a 00                	push   $0x0
  801ee6:	6a 00                	push   $0x0
  801ee8:	6a 00                	push   $0x0
  801eea:	6a 00                	push   $0x0
  801eec:	ff 75 08             	pushl  0x8(%ebp)
  801eef:	6a 10                	push   $0x10
  801ef1:	e8 68 fe ff ff       	call   801d5e <syscall>
  801ef6:	83 c4 18             	add    $0x18,%esp
}
  801ef9:	c9                   	leave  
  801efa:	c3                   	ret    

00801efb <sys_scarce_memory>:

void sys_scarce_memory()
{
  801efb:	55                   	push   %ebp
  801efc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801efe:	6a 00                	push   $0x0
  801f00:	6a 00                	push   $0x0
  801f02:	6a 00                	push   $0x0
  801f04:	6a 00                	push   $0x0
  801f06:	6a 00                	push   $0x0
  801f08:	6a 11                	push   $0x11
  801f0a:	e8 4f fe ff ff       	call   801d5e <syscall>
  801f0f:	83 c4 18             	add    $0x18,%esp
}
  801f12:	90                   	nop
  801f13:	c9                   	leave  
  801f14:	c3                   	ret    

00801f15 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f15:	55                   	push   %ebp
  801f16:	89 e5                	mov    %esp,%ebp
  801f18:	83 ec 04             	sub    $0x4,%esp
  801f1b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f21:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f25:	6a 00                	push   $0x0
  801f27:	6a 00                	push   $0x0
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	50                   	push   %eax
  801f2e:	6a 01                	push   $0x1
  801f30:	e8 29 fe ff ff       	call   801d5e <syscall>
  801f35:	83 c4 18             	add    $0x18,%esp
}
  801f38:	90                   	nop
  801f39:	c9                   	leave  
  801f3a:	c3                   	ret    

00801f3b <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f3b:	55                   	push   %ebp
  801f3c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 00                	push   $0x0
  801f42:	6a 00                	push   $0x0
  801f44:	6a 00                	push   $0x0
  801f46:	6a 00                	push   $0x0
  801f48:	6a 14                	push   $0x14
  801f4a:	e8 0f fe ff ff       	call   801d5e <syscall>
  801f4f:	83 c4 18             	add    $0x18,%esp
}
  801f52:	90                   	nop
  801f53:	c9                   	leave  
  801f54:	c3                   	ret    

00801f55 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f55:	55                   	push   %ebp
  801f56:	89 e5                	mov    %esp,%ebp
  801f58:	83 ec 04             	sub    $0x4,%esp
  801f5b:	8b 45 10             	mov    0x10(%ebp),%eax
  801f5e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f61:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f64:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f68:	8b 45 08             	mov    0x8(%ebp),%eax
  801f6b:	6a 00                	push   $0x0
  801f6d:	51                   	push   %ecx
  801f6e:	52                   	push   %edx
  801f6f:	ff 75 0c             	pushl  0xc(%ebp)
  801f72:	50                   	push   %eax
  801f73:	6a 15                	push   $0x15
  801f75:	e8 e4 fd ff ff       	call   801d5e <syscall>
  801f7a:	83 c4 18             	add    $0x18,%esp
}
  801f7d:	c9                   	leave  
  801f7e:	c3                   	ret    

00801f7f <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f7f:	55                   	push   %ebp
  801f80:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f82:	8b 55 10             	mov    0x10(%ebp),%edx
  801f85:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f88:	6a 00                	push   $0x0
  801f8a:	6a 00                	push   $0x0
  801f8c:	52                   	push   %edx
  801f8d:	50                   	push   %eax
  801f8e:	ff 75 08             	pushl  0x8(%ebp)
  801f91:	6a 16                	push   $0x16
  801f93:	e8 c6 fd ff ff       	call   801d5e <syscall>
  801f98:	83 c4 18             	add    $0x18,%esp
}
  801f9b:	c9                   	leave  
  801f9c:	c3                   	ret    

00801f9d <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801f9d:	55                   	push   %ebp
  801f9e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fa0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fa3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa6:	6a 00                	push   $0x0
  801fa8:	6a 00                	push   $0x0
  801faa:	6a 00                	push   $0x0
  801fac:	52                   	push   %edx
  801fad:	50                   	push   %eax
  801fae:	6a 17                	push   $0x17
  801fb0:	e8 a9 fd ff ff       	call   801d5e <syscall>
  801fb5:	83 c4 18             	add    $0x18,%esp
}
  801fb8:	c9                   	leave  
  801fb9:	c3                   	ret    

00801fba <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fba:	55                   	push   %ebp
  801fbb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fbd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fc0:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc3:	6a 00                	push   $0x0
  801fc5:	6a 00                	push   $0x0
  801fc7:	6a 00                	push   $0x0
  801fc9:	52                   	push   %edx
  801fca:	50                   	push   %eax
  801fcb:	6a 18                	push   $0x18
  801fcd:	e8 8c fd ff ff       	call   801d5e <syscall>
  801fd2:	83 c4 18             	add    $0x18,%esp
}
  801fd5:	c9                   	leave  
  801fd6:	c3                   	ret    

00801fd7 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801fd7:	55                   	push   %ebp
  801fd8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801fda:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdd:	6a 00                	push   $0x0
  801fdf:	ff 75 14             	pushl  0x14(%ebp)
  801fe2:	ff 75 10             	pushl  0x10(%ebp)
  801fe5:	ff 75 0c             	pushl  0xc(%ebp)
  801fe8:	50                   	push   %eax
  801fe9:	6a 19                	push   $0x19
  801feb:	e8 6e fd ff ff       	call   801d5e <syscall>
  801ff0:	83 c4 18             	add    $0x18,%esp
}
  801ff3:	c9                   	leave  
  801ff4:	c3                   	ret    

00801ff5 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801ff5:	55                   	push   %ebp
  801ff6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801ff8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffb:	6a 00                	push   $0x0
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 00                	push   $0x0
  802001:	6a 00                	push   $0x0
  802003:	50                   	push   %eax
  802004:	6a 1a                	push   $0x1a
  802006:	e8 53 fd ff ff       	call   801d5e <syscall>
  80200b:	83 c4 18             	add    $0x18,%esp
}
  80200e:	90                   	nop
  80200f:	c9                   	leave  
  802010:	c3                   	ret    

00802011 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802011:	55                   	push   %ebp
  802012:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802014:	8b 45 08             	mov    0x8(%ebp),%eax
  802017:	6a 00                	push   $0x0
  802019:	6a 00                	push   $0x0
  80201b:	6a 00                	push   $0x0
  80201d:	6a 00                	push   $0x0
  80201f:	50                   	push   %eax
  802020:	6a 1b                	push   $0x1b
  802022:	e8 37 fd ff ff       	call   801d5e <syscall>
  802027:	83 c4 18             	add    $0x18,%esp
}
  80202a:	c9                   	leave  
  80202b:	c3                   	ret    

0080202c <sys_getenvid>:

int32 sys_getenvid(void)
{
  80202c:	55                   	push   %ebp
  80202d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	6a 00                	push   $0x0
  802037:	6a 00                	push   $0x0
  802039:	6a 05                	push   $0x5
  80203b:	e8 1e fd ff ff       	call   801d5e <syscall>
  802040:	83 c4 18             	add    $0x18,%esp
}
  802043:	c9                   	leave  
  802044:	c3                   	ret    

00802045 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802045:	55                   	push   %ebp
  802046:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802048:	6a 00                	push   $0x0
  80204a:	6a 00                	push   $0x0
  80204c:	6a 00                	push   $0x0
  80204e:	6a 00                	push   $0x0
  802050:	6a 00                	push   $0x0
  802052:	6a 06                	push   $0x6
  802054:	e8 05 fd ff ff       	call   801d5e <syscall>
  802059:	83 c4 18             	add    $0x18,%esp
}
  80205c:	c9                   	leave  
  80205d:	c3                   	ret    

0080205e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80205e:	55                   	push   %ebp
  80205f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802061:	6a 00                	push   $0x0
  802063:	6a 00                	push   $0x0
  802065:	6a 00                	push   $0x0
  802067:	6a 00                	push   $0x0
  802069:	6a 00                	push   $0x0
  80206b:	6a 07                	push   $0x7
  80206d:	e8 ec fc ff ff       	call   801d5e <syscall>
  802072:	83 c4 18             	add    $0x18,%esp
}
  802075:	c9                   	leave  
  802076:	c3                   	ret    

00802077 <sys_exit_env>:


void sys_exit_env(void)
{
  802077:	55                   	push   %ebp
  802078:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80207a:	6a 00                	push   $0x0
  80207c:	6a 00                	push   $0x0
  80207e:	6a 00                	push   $0x0
  802080:	6a 00                	push   $0x0
  802082:	6a 00                	push   $0x0
  802084:	6a 1c                	push   $0x1c
  802086:	e8 d3 fc ff ff       	call   801d5e <syscall>
  80208b:	83 c4 18             	add    $0x18,%esp
}
  80208e:	90                   	nop
  80208f:	c9                   	leave  
  802090:	c3                   	ret    

00802091 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802091:	55                   	push   %ebp
  802092:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802094:	6a 00                	push   $0x0
  802096:	6a 00                	push   $0x0
  802098:	ff 75 10             	pushl  0x10(%ebp)
  80209b:	ff 75 0c             	pushl  0xc(%ebp)
  80209e:	ff 75 08             	pushl  0x8(%ebp)
  8020a1:	6a 13                	push   $0x13
  8020a3:	e8 b6 fc ff ff       	call   801d5e <syscall>
  8020a8:	83 c4 18             	add    $0x18,%esp
	return ;
  8020ab:	90                   	nop
}
  8020ac:	c9                   	leave  
  8020ad:	c3                   	ret    

008020ae <sys_rcr2>:
uint32 sys_rcr2()
{
  8020ae:	55                   	push   %ebp
  8020af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 00                	push   $0x0
  8020b9:	6a 00                	push   $0x0
  8020bb:	6a 1e                	push   $0x1e
  8020bd:	e8 9c fc ff ff       	call   801d5e <syscall>
  8020c2:	83 c4 18             	add    $0x18,%esp
}
  8020c5:	c9                   	leave  
  8020c6:	c3                   	ret    

008020c7 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020c7:	55                   	push   %ebp
  8020c8:	89 e5                	mov    %esp,%ebp
  8020ca:	83 ec 04             	sub    $0x4,%esp
  8020cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020d3:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020d7:	6a 00                	push   $0x0
  8020d9:	6a 00                	push   $0x0
  8020db:	6a 00                	push   $0x0
  8020dd:	6a 00                	push   $0x0
  8020df:	50                   	push   %eax
  8020e0:	6a 1f                	push   $0x1f
  8020e2:	e8 77 fc ff ff       	call   801d5e <syscall>
  8020e7:	83 c4 18             	add    $0x18,%esp
	return ;
  8020ea:	90                   	nop
}
  8020eb:	c9                   	leave  
  8020ec:	c3                   	ret    

008020ed <rsttst>:
void rsttst()
{
  8020ed:	55                   	push   %ebp
  8020ee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8020f0:	6a 00                	push   $0x0
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 00                	push   $0x0
  8020f6:	6a 00                	push   $0x0
  8020f8:	6a 00                	push   $0x0
  8020fa:	6a 21                	push   $0x21
  8020fc:	e8 5d fc ff ff       	call   801d5e <syscall>
  802101:	83 c4 18             	add    $0x18,%esp
	return ;
  802104:	90                   	nop
}
  802105:	c9                   	leave  
  802106:	c3                   	ret    

00802107 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802107:	55                   	push   %ebp
  802108:	89 e5                	mov    %esp,%ebp
  80210a:	83 ec 04             	sub    $0x4,%esp
  80210d:	8b 45 14             	mov    0x14(%ebp),%eax
  802110:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802113:	8b 55 18             	mov    0x18(%ebp),%edx
  802116:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80211a:	52                   	push   %edx
  80211b:	50                   	push   %eax
  80211c:	ff 75 10             	pushl  0x10(%ebp)
  80211f:	ff 75 0c             	pushl  0xc(%ebp)
  802122:	ff 75 08             	pushl  0x8(%ebp)
  802125:	6a 20                	push   $0x20
  802127:	e8 32 fc ff ff       	call   801d5e <syscall>
  80212c:	83 c4 18             	add    $0x18,%esp
	return ;
  80212f:	90                   	nop
}
  802130:	c9                   	leave  
  802131:	c3                   	ret    

00802132 <chktst>:
void chktst(uint32 n)
{
  802132:	55                   	push   %ebp
  802133:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802135:	6a 00                	push   $0x0
  802137:	6a 00                	push   $0x0
  802139:	6a 00                	push   $0x0
  80213b:	6a 00                	push   $0x0
  80213d:	ff 75 08             	pushl  0x8(%ebp)
  802140:	6a 22                	push   $0x22
  802142:	e8 17 fc ff ff       	call   801d5e <syscall>
  802147:	83 c4 18             	add    $0x18,%esp
	return ;
  80214a:	90                   	nop
}
  80214b:	c9                   	leave  
  80214c:	c3                   	ret    

0080214d <inctst>:

void inctst()
{
  80214d:	55                   	push   %ebp
  80214e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802150:	6a 00                	push   $0x0
  802152:	6a 00                	push   $0x0
  802154:	6a 00                	push   $0x0
  802156:	6a 00                	push   $0x0
  802158:	6a 00                	push   $0x0
  80215a:	6a 23                	push   $0x23
  80215c:	e8 fd fb ff ff       	call   801d5e <syscall>
  802161:	83 c4 18             	add    $0x18,%esp
	return ;
  802164:	90                   	nop
}
  802165:	c9                   	leave  
  802166:	c3                   	ret    

00802167 <gettst>:
uint32 gettst()
{
  802167:	55                   	push   %ebp
  802168:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80216a:	6a 00                	push   $0x0
  80216c:	6a 00                	push   $0x0
  80216e:	6a 00                	push   $0x0
  802170:	6a 00                	push   $0x0
  802172:	6a 00                	push   $0x0
  802174:	6a 24                	push   $0x24
  802176:	e8 e3 fb ff ff       	call   801d5e <syscall>
  80217b:	83 c4 18             	add    $0x18,%esp
}
  80217e:	c9                   	leave  
  80217f:	c3                   	ret    

00802180 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802180:	55                   	push   %ebp
  802181:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802183:	6a 00                	push   $0x0
  802185:	6a 00                	push   $0x0
  802187:	6a 00                	push   $0x0
  802189:	6a 00                	push   $0x0
  80218b:	6a 00                	push   $0x0
  80218d:	6a 25                	push   $0x25
  80218f:	e8 ca fb ff ff       	call   801d5e <syscall>
  802194:	83 c4 18             	add    $0x18,%esp
  802197:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  80219c:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021a1:	c9                   	leave  
  8021a2:	c3                   	ret    

008021a3 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021a3:	55                   	push   %ebp
  8021a4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a9:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 00                	push   $0x0
  8021b2:	6a 00                	push   $0x0
  8021b4:	6a 00                	push   $0x0
  8021b6:	ff 75 08             	pushl  0x8(%ebp)
  8021b9:	6a 26                	push   $0x26
  8021bb:	e8 9e fb ff ff       	call   801d5e <syscall>
  8021c0:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c3:	90                   	nop
}
  8021c4:	c9                   	leave  
  8021c5:	c3                   	ret    

008021c6 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021c6:	55                   	push   %ebp
  8021c7:	89 e5                	mov    %esp,%ebp
  8021c9:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021ca:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021cd:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d6:	6a 00                	push   $0x0
  8021d8:	53                   	push   %ebx
  8021d9:	51                   	push   %ecx
  8021da:	52                   	push   %edx
  8021db:	50                   	push   %eax
  8021dc:	6a 27                	push   $0x27
  8021de:	e8 7b fb ff ff       	call   801d5e <syscall>
  8021e3:	83 c4 18             	add    $0x18,%esp
}
  8021e6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8021e9:	c9                   	leave  
  8021ea:	c3                   	ret    

008021eb <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8021eb:	55                   	push   %ebp
  8021ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8021ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f4:	6a 00                	push   $0x0
  8021f6:	6a 00                	push   $0x0
  8021f8:	6a 00                	push   $0x0
  8021fa:	52                   	push   %edx
  8021fb:	50                   	push   %eax
  8021fc:	6a 28                	push   $0x28
  8021fe:	e8 5b fb ff ff       	call   801d5e <syscall>
  802203:	83 c4 18             	add    $0x18,%esp
}
  802206:	c9                   	leave  
  802207:	c3                   	ret    

00802208 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802208:	55                   	push   %ebp
  802209:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80220b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80220e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802211:	8b 45 08             	mov    0x8(%ebp),%eax
  802214:	6a 00                	push   $0x0
  802216:	51                   	push   %ecx
  802217:	ff 75 10             	pushl  0x10(%ebp)
  80221a:	52                   	push   %edx
  80221b:	50                   	push   %eax
  80221c:	6a 29                	push   $0x29
  80221e:	e8 3b fb ff ff       	call   801d5e <syscall>
  802223:	83 c4 18             	add    $0x18,%esp
}
  802226:	c9                   	leave  
  802227:	c3                   	ret    

00802228 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802228:	55                   	push   %ebp
  802229:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80222b:	6a 00                	push   $0x0
  80222d:	6a 00                	push   $0x0
  80222f:	ff 75 10             	pushl  0x10(%ebp)
  802232:	ff 75 0c             	pushl  0xc(%ebp)
  802235:	ff 75 08             	pushl  0x8(%ebp)
  802238:	6a 12                	push   $0x12
  80223a:	e8 1f fb ff ff       	call   801d5e <syscall>
  80223f:	83 c4 18             	add    $0x18,%esp
	return ;
  802242:	90                   	nop
}
  802243:	c9                   	leave  
  802244:	c3                   	ret    

00802245 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802245:	55                   	push   %ebp
  802246:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802248:	8b 55 0c             	mov    0xc(%ebp),%edx
  80224b:	8b 45 08             	mov    0x8(%ebp),%eax
  80224e:	6a 00                	push   $0x0
  802250:	6a 00                	push   $0x0
  802252:	6a 00                	push   $0x0
  802254:	52                   	push   %edx
  802255:	50                   	push   %eax
  802256:	6a 2a                	push   $0x2a
  802258:	e8 01 fb ff ff       	call   801d5e <syscall>
  80225d:	83 c4 18             	add    $0x18,%esp
	return;
  802260:	90                   	nop
}
  802261:	c9                   	leave  
  802262:	c3                   	ret    

00802263 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802263:	55                   	push   %ebp
  802264:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802266:	6a 00                	push   $0x0
  802268:	6a 00                	push   $0x0
  80226a:	6a 00                	push   $0x0
  80226c:	6a 00                	push   $0x0
  80226e:	6a 00                	push   $0x0
  802270:	6a 2b                	push   $0x2b
  802272:	e8 e7 fa ff ff       	call   801d5e <syscall>
  802277:	83 c4 18             	add    $0x18,%esp
}
  80227a:	c9                   	leave  
  80227b:	c3                   	ret    

0080227c <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80227c:	55                   	push   %ebp
  80227d:	89 e5                	mov    %esp,%ebp
  80227f:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802282:	83 ec 04             	sub    $0x4,%esp
  802285:	68 a8 3a 80 00       	push   $0x803aa8
  80228a:	68 0a 01 00 00       	push   $0x10a
  80228f:	68 b8 3a 80 00       	push   $0x803ab8
  802294:	e8 7c 0d 00 00       	call   803015 <_panic>

00802299 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802299:	55                   	push   %ebp
  80229a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80229c:	6a 00                	push   $0x0
  80229e:	6a 00                	push   $0x0
  8022a0:	6a 00                	push   $0x0
  8022a2:	ff 75 0c             	pushl  0xc(%ebp)
  8022a5:	ff 75 08             	pushl  0x8(%ebp)
  8022a8:	6a 33                	push   $0x33
  8022aa:	e8 af fa ff ff       	call   801d5e <syscall>
  8022af:	83 c4 18             	add    $0x18,%esp
	return;
  8022b2:	90                   	nop
}
  8022b3:	c9                   	leave  
  8022b4:	c3                   	ret    

008022b5 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022b5:	55                   	push   %ebp
  8022b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022b8:	6a 00                	push   $0x0
  8022ba:	6a 00                	push   $0x0
  8022bc:	6a 00                	push   $0x0
  8022be:	ff 75 0c             	pushl  0xc(%ebp)
  8022c1:	ff 75 08             	pushl  0x8(%ebp)
  8022c4:	6a 34                	push   $0x34
  8022c6:	e8 93 fa ff ff       	call   801d5e <syscall>
  8022cb:	83 c4 18             	add    $0x18,%esp
	return ;
  8022ce:	90                   	nop
}
  8022cf:	c9                   	leave  
  8022d0:	c3                   	ret    

008022d1 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022d1:	55                   	push   %ebp
  8022d2:	89 e5                	mov    %esp,%ebp
  8022d4:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022d7:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022de:	eb 36                	jmp    802316 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022e3:	c1 e0 04             	shl    $0x4,%eax
  8022e6:	05 60 40 80 00       	add    $0x804060,%eax
  8022eb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022f4:	c1 e0 04             	shl    $0x4,%eax
  8022f7:	05 64 40 80 00       	add    $0x804064,%eax
  8022fc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802302:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802305:	c1 e0 04             	shl    $0x4,%eax
  802308:	05 6c 40 80 00       	add    $0x80406c,%eax
  80230d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802313:	ff 45 fc             	incl   -0x4(%ebp)
  802316:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80231a:	7e c4                	jle    8022e0 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80231c:	90                   	nop
  80231d:	c9                   	leave  
  80231e:	c3                   	ret    

0080231f <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80231f:	55                   	push   %ebp
  802320:	89 e5                	mov    %esp,%ebp
  802322:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802325:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80232c:	eb 24                	jmp    802352 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80232e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802331:	c1 e0 04             	shl    $0x4,%eax
  802334:	05 6c 40 80 00       	add    $0x80406c,%eax
  802339:	8b 00                	mov    (%eax),%eax
  80233b:	83 ec 04             	sub    $0x4,%esp
  80233e:	50                   	push   %eax
  80233f:	ff 75 f4             	pushl  -0xc(%ebp)
  802342:	68 c8 3a 80 00       	push   $0x803ac8
  802347:	e8 b4 e2 ff ff       	call   800600 <cprintf>
  80234c:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80234f:	ff 45 f4             	incl   -0xc(%ebp)
  802352:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802356:	7e d6                	jle    80232e <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802358:	90                   	nop
  802359:	c9                   	leave  
  80235a:	c3                   	ret    

0080235b <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80235b:	55                   	push   %ebp
  80235c:	89 e5                	mov    %esp,%ebp
  80235e:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802361:	8b 45 08             	mov    0x8(%ebp),%eax
  802364:	83 e8 0a             	sub    $0xa,%eax
  802367:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80236a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80236d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802370:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802373:	8a 00                	mov    (%eax),%al
  802375:	0f b6 c0             	movzbl %al,%eax
  802378:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  80237b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80237e:	ba 01 00 00 00       	mov    $0x1,%edx
  802383:	88 c1                	mov    %al,%cl
  802385:	d3 e2                	shl    %cl,%edx
  802387:	89 d0                	mov    %edx,%eax

}
  802389:	c9                   	leave  
  80238a:	c3                   	ret    

0080238b <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80238b:	55                   	push   %ebp
  80238c:	89 e5                	mov    %esp,%ebp
  80238e:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802391:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802395:	75 0a                	jne    8023a1 <alloc_block+0x16>
  802397:	b8 00 00 00 00       	mov    $0x0,%eax
  80239c:	e9 9e 04 00 00       	jmp    80283f <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a4:	83 c0 0a             	add    $0xa,%eax
  8023a7:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023aa:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8023b1:	eb 1e                	jmp    8023d1 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8023b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023b6:	ba 01 00 00 00       	mov    $0x1,%edx
  8023bb:	88 c1                	mov    %al,%cl
  8023bd:	d3 e2                	shl    %cl,%edx
  8023bf:	89 d0                	mov    %edx,%eax
  8023c1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023c4:	72 08                	jb     8023ce <alloc_block+0x43>
			level=i;
  8023c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8023cc:	eb 09                	jmp    8023d7 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023ce:	ff 45 f0             	incl   -0x10(%ebp)
  8023d1:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023d5:	7e dc                	jle    8023b3 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8023d7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8023de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023e1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8023e4:	eb 23                	jmp    802409 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8023e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023e9:	c1 e0 04             	shl    $0x4,%eax
  8023ec:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023f1:	8b 00                	mov    (%eax),%eax
  8023f3:	85 c0                	test   %eax,%eax
  8023f5:	74 0f                	je     802406 <alloc_block+0x7b>
			found = 1;
  8023f7:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8023fe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802401:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802404:	eb 09                	jmp    80240f <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802406:	ff 45 e4             	incl   -0x1c(%ebp)
  802409:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80240d:	7e d7                	jle    8023e6 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80240f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802413:	0f 85 4e 03 00 00    	jne    802767 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802419:	e8 57 f2 ff ff       	call   801675 <create_buddy_space>
  80241e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802421:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802425:	75 0a                	jne    802431 <alloc_block+0xa6>
  802427:	b8 00 00 00 00       	mov    $0x0,%eax
  80242c:	e9 0e 04 00 00       	jmp    80283f <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802431:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802434:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802437:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80243a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80243d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802440:	05 00 08 00 00       	add    $0x800,%eax
  802445:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802448:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80244b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80244e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802451:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802455:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802458:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80245b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80245e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802462:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802465:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802468:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  80246c:	75 14                	jne    802482 <alloc_block+0xf7>
  80246e:	83 ec 04             	sub    $0x4,%esp
  802471:	68 d8 3a 80 00       	push   $0x803ad8
  802476:	6a 5a                	push   $0x5a
  802478:	68 fb 3a 80 00       	push   $0x803afb
  80247d:	e8 93 0b 00 00       	call   803015 <_panic>
  802482:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802488:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80248b:	89 50 02             	mov    %edx,0x2(%eax)
  80248e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802491:	8b 40 02             	mov    0x2(%eax),%eax
  802494:	85 c0                	test   %eax,%eax
  802496:	74 0d                	je     8024a5 <alloc_block+0x11a>
  802498:	a1 10 41 80 00       	mov    0x804110,%eax
  80249d:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024a0:	89 50 06             	mov    %edx,0x6(%eax)
  8024a3:	eb 08                	jmp    8024ad <alloc_block+0x122>
  8024a5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024a8:	a3 14 41 80 00       	mov    %eax,0x804114
  8024ad:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024b0:	a3 10 41 80 00       	mov    %eax,0x804110
  8024b5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024b8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024bf:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8024c4:	40                   	inc    %eax
  8024c5:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8024ca:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024ce:	75 14                	jne    8024e4 <alloc_block+0x159>
  8024d0:	83 ec 04             	sub    $0x4,%esp
  8024d3:	68 d8 3a 80 00       	push   $0x803ad8
  8024d8:	6a 5b                	push   $0x5b
  8024da:	68 fb 3a 80 00       	push   $0x803afb
  8024df:	e8 31 0b 00 00       	call   803015 <_panic>
  8024e4:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8024ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024ed:	89 50 02             	mov    %edx,0x2(%eax)
  8024f0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024f3:	8b 40 02             	mov    0x2(%eax),%eax
  8024f6:	85 c0                	test   %eax,%eax
  8024f8:	74 0d                	je     802507 <alloc_block+0x17c>
  8024fa:	a1 10 41 80 00       	mov    0x804110,%eax
  8024ff:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802502:	89 50 06             	mov    %edx,0x6(%eax)
  802505:	eb 08                	jmp    80250f <alloc_block+0x184>
  802507:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80250a:	a3 14 41 80 00       	mov    %eax,0x804114
  80250f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802512:	a3 10 41 80 00       	mov    %eax,0x804110
  802517:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80251a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802521:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802526:	40                   	inc    %eax
  802527:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  80252c:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802533:	e9 2f 02 00 00       	jmp    802767 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802538:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80253b:	c1 e0 04             	shl    $0x4,%eax
  80253e:	05 60 40 80 00       	add    $0x804060,%eax
  802543:	8b 00                	mov    (%eax),%eax
  802545:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802548:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80254c:	75 14                	jne    802562 <alloc_block+0x1d7>
  80254e:	83 ec 04             	sub    $0x4,%esp
  802551:	68 13 3b 80 00       	push   $0x803b13
  802556:	6a 62                	push   $0x62
  802558:	68 fb 3a 80 00       	push   $0x803afb
  80255d:	e8 b3 0a 00 00       	call   803015 <_panic>
  802562:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802565:	8b 40 02             	mov    0x2(%eax),%eax
  802568:	85 c0                	test   %eax,%eax
  80256a:	74 11                	je     80257d <alloc_block+0x1f2>
  80256c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80256f:	8b 40 02             	mov    0x2(%eax),%eax
  802572:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802575:	8b 52 06             	mov    0x6(%edx),%edx
  802578:	89 50 06             	mov    %edx,0x6(%eax)
  80257b:	eb 14                	jmp    802591 <alloc_block+0x206>
  80257d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802580:	8b 40 06             	mov    0x6(%eax),%eax
  802583:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802586:	c1 e2 04             	shl    $0x4,%edx
  802589:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80258f:	89 02                	mov    %eax,(%edx)
  802591:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802594:	8b 40 06             	mov    0x6(%eax),%eax
  802597:	85 c0                	test   %eax,%eax
  802599:	74 11                	je     8025ac <alloc_block+0x221>
  80259b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80259e:	8b 40 06             	mov    0x6(%eax),%eax
  8025a1:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025a4:	8b 52 02             	mov    0x2(%edx),%edx
  8025a7:	89 50 02             	mov    %edx,0x2(%eax)
  8025aa:	eb 14                	jmp    8025c0 <alloc_block+0x235>
  8025ac:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025af:	8b 40 02             	mov    0x2(%eax),%eax
  8025b2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025b5:	c1 e2 04             	shl    $0x4,%edx
  8025b8:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8025be:	89 02                	mov    %eax,(%edx)
  8025c0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025c3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025ca:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025cd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025d4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025d7:	c1 e0 04             	shl    $0x4,%eax
  8025da:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025df:	8b 00                	mov    (%eax),%eax
  8025e1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025e4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025e7:	c1 e0 04             	shl    $0x4,%eax
  8025ea:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025ef:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8025f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f4:	48                   	dec    %eax
  8025f5:	ba 01 00 00 00       	mov    $0x1,%edx
  8025fa:	88 c1                	mov    %al,%cl
  8025fc:	d3 e2                	shl    %cl,%edx
  8025fe:	89 d0                	mov    %edx,%eax
  802600:	89 c2                	mov    %eax,%edx
  802602:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802605:	31 d0                	xor    %edx,%eax
  802607:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80260a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80260d:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802610:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802613:	8d 50 ff             	lea    -0x1(%eax),%edx
  802616:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802619:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80261b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80261e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802622:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802625:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802629:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80262c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80262f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802632:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802634:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802638:	75 14                	jne    80264e <alloc_block+0x2c3>
  80263a:	83 ec 04             	sub    $0x4,%esp
  80263d:	68 d8 3a 80 00       	push   $0x803ad8
  802642:	6a 69                	push   $0x69
  802644:	68 fb 3a 80 00       	push   $0x803afb
  802649:	e8 c7 09 00 00       	call   803015 <_panic>
  80264e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802651:	48                   	dec    %eax
  802652:	c1 e0 04             	shl    $0x4,%eax
  802655:	05 60 40 80 00       	add    $0x804060,%eax
  80265a:	8b 10                	mov    (%eax),%edx
  80265c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80265f:	89 50 02             	mov    %edx,0x2(%eax)
  802662:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802665:	8b 40 02             	mov    0x2(%eax),%eax
  802668:	85 c0                	test   %eax,%eax
  80266a:	74 16                	je     802682 <alloc_block+0x2f7>
  80266c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80266f:	48                   	dec    %eax
  802670:	c1 e0 04             	shl    $0x4,%eax
  802673:	05 60 40 80 00       	add    $0x804060,%eax
  802678:	8b 00                	mov    (%eax),%eax
  80267a:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80267d:	89 50 06             	mov    %edx,0x6(%eax)
  802680:	eb 12                	jmp    802694 <alloc_block+0x309>
  802682:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802685:	48                   	dec    %eax
  802686:	c1 e0 04             	shl    $0x4,%eax
  802689:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80268f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802692:	89 02                	mov    %eax,(%edx)
  802694:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802697:	48                   	dec    %eax
  802698:	c1 e0 04             	shl    $0x4,%eax
  80269b:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8026a1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026a4:	89 02                	mov    %eax,(%edx)
  8026a6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026a9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026b0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026b3:	48                   	dec    %eax
  8026b4:	89 c2                	mov    %eax,%edx
  8026b6:	c1 e2 04             	shl    $0x4,%edx
  8026b9:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8026bf:	8b 12                	mov    (%edx),%edx
  8026c1:	42                   	inc    %edx
  8026c2:	c1 e0 04             	shl    $0x4,%eax
  8026c5:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026ca:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8026cc:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8026d0:	75 14                	jne    8026e6 <alloc_block+0x35b>
  8026d2:	83 ec 04             	sub    $0x4,%esp
  8026d5:	68 d8 3a 80 00       	push   $0x803ad8
  8026da:	6a 6a                	push   $0x6a
  8026dc:	68 fb 3a 80 00       	push   $0x803afb
  8026e1:	e8 2f 09 00 00       	call   803015 <_panic>
  8026e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026e9:	48                   	dec    %eax
  8026ea:	c1 e0 04             	shl    $0x4,%eax
  8026ed:	05 60 40 80 00       	add    $0x804060,%eax
  8026f2:	8b 10                	mov    (%eax),%edx
  8026f4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026f7:	89 50 02             	mov    %edx,0x2(%eax)
  8026fa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026fd:	8b 40 02             	mov    0x2(%eax),%eax
  802700:	85 c0                	test   %eax,%eax
  802702:	74 16                	je     80271a <alloc_block+0x38f>
  802704:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802707:	48                   	dec    %eax
  802708:	c1 e0 04             	shl    $0x4,%eax
  80270b:	05 60 40 80 00       	add    $0x804060,%eax
  802710:	8b 00                	mov    (%eax),%eax
  802712:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802715:	89 50 06             	mov    %edx,0x6(%eax)
  802718:	eb 12                	jmp    80272c <alloc_block+0x3a1>
  80271a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80271d:	48                   	dec    %eax
  80271e:	c1 e0 04             	shl    $0x4,%eax
  802721:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802727:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80272a:	89 02                	mov    %eax,(%edx)
  80272c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80272f:	48                   	dec    %eax
  802730:	c1 e0 04             	shl    $0x4,%eax
  802733:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802739:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80273c:	89 02                	mov    %eax,(%edx)
  80273e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802741:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802748:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80274b:	48                   	dec    %eax
  80274c:	89 c2                	mov    %eax,%edx
  80274e:	c1 e2 04             	shl    $0x4,%edx
  802751:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802757:	8b 12                	mov    (%edx),%edx
  802759:	42                   	inc    %edx
  80275a:	c1 e0 04             	shl    $0x4,%eax
  80275d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802762:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802764:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802767:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80276a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80276d:	0f 87 c5 fd ff ff    	ja     802538 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802773:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802776:	c1 e0 04             	shl    $0x4,%eax
  802779:	05 60 40 80 00       	add    $0x804060,%eax
  80277e:	8b 00                	mov    (%eax),%eax
  802780:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802783:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802787:	75 14                	jne    80279d <alloc_block+0x412>
  802789:	83 ec 04             	sub    $0x4,%esp
  80278c:	68 13 3b 80 00       	push   $0x803b13
  802791:	6a 6e                	push   $0x6e
  802793:	68 fb 3a 80 00       	push   $0x803afb
  802798:	e8 78 08 00 00       	call   803015 <_panic>
  80279d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027a0:	8b 40 02             	mov    0x2(%eax),%eax
  8027a3:	85 c0                	test   %eax,%eax
  8027a5:	74 11                	je     8027b8 <alloc_block+0x42d>
  8027a7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027aa:	8b 40 02             	mov    0x2(%eax),%eax
  8027ad:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027b0:	8b 52 06             	mov    0x6(%edx),%edx
  8027b3:	89 50 06             	mov    %edx,0x6(%eax)
  8027b6:	eb 14                	jmp    8027cc <alloc_block+0x441>
  8027b8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027bb:	8b 40 06             	mov    0x6(%eax),%eax
  8027be:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027c1:	c1 e2 04             	shl    $0x4,%edx
  8027c4:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8027ca:	89 02                	mov    %eax,(%edx)
  8027cc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027cf:	8b 40 06             	mov    0x6(%eax),%eax
  8027d2:	85 c0                	test   %eax,%eax
  8027d4:	74 11                	je     8027e7 <alloc_block+0x45c>
  8027d6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027d9:	8b 40 06             	mov    0x6(%eax),%eax
  8027dc:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027df:	8b 52 02             	mov    0x2(%edx),%edx
  8027e2:	89 50 02             	mov    %edx,0x2(%eax)
  8027e5:	eb 14                	jmp    8027fb <alloc_block+0x470>
  8027e7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027ea:	8b 40 02             	mov    0x2(%eax),%eax
  8027ed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027f0:	c1 e2 04             	shl    $0x4,%edx
  8027f3:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8027f9:	89 02                	mov    %eax,(%edx)
  8027fb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027fe:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802805:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802808:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80280f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802812:	c1 e0 04             	shl    $0x4,%eax
  802815:	05 6c 40 80 00       	add    $0x80406c,%eax
  80281a:	8b 00                	mov    (%eax),%eax
  80281c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80281f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802822:	c1 e0 04             	shl    $0x4,%eax
  802825:	05 6c 40 80 00       	add    $0x80406c,%eax
  80282a:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80282c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80282f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802833:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802836:	83 c0 0a             	add    $0xa,%eax
  802839:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80283c:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80283f:	c9                   	leave  
  802840:	c3                   	ret    

00802841 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802841:	55                   	push   %ebp
  802842:	89 e5                	mov    %esp,%ebp
  802844:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802847:	8b 45 08             	mov    0x8(%ebp),%eax
  80284a:	83 e8 0a             	sub    $0xa,%eax
  80284d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802850:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802853:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802856:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802859:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80285d:	e9 1a 01 00 00       	jmp    80297c <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802862:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802865:	83 c0 0a             	add    $0xa,%eax
  802868:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80286b:	ff 75 ec             	pushl  -0x14(%ebp)
  80286e:	e8 e8 fa ff ff       	call   80235b <get_block_size>
  802873:	83 c4 04             	add    $0x4,%esp
  802876:	33 45 f4             	xor    -0xc(%ebp),%eax
  802879:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80287c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80287f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802882:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802885:	8a 40 01             	mov    0x1(%eax),%al
  802888:	3c 01                	cmp    $0x1,%al
  80288a:	0f 85 f9 00 00 00    	jne    802989 <free_block+0x148>
  802890:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802893:	8a 10                	mov    (%eax),%dl
  802895:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802898:	8a 00                	mov    (%eax),%al
  80289a:	38 c2                	cmp    %al,%dl
  80289c:	0f 85 e7 00 00 00    	jne    802989 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8028a2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028a5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028a8:	73 06                	jae    8028b0 <free_block+0x6f>
  8028aa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8028b0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028b4:	75 17                	jne    8028cd <free_block+0x8c>
  8028b6:	83 ec 04             	sub    $0x4,%esp
  8028b9:	68 13 3b 80 00       	push   $0x803b13
  8028be:	68 83 00 00 00       	push   $0x83
  8028c3:	68 fb 3a 80 00       	push   $0x803afb
  8028c8:	e8 48 07 00 00       	call   803015 <_panic>
  8028cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028d0:	8b 40 02             	mov    0x2(%eax),%eax
  8028d3:	85 c0                	test   %eax,%eax
  8028d5:	74 11                	je     8028e8 <free_block+0xa7>
  8028d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028da:	8b 40 02             	mov    0x2(%eax),%eax
  8028dd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028e0:	8b 52 06             	mov    0x6(%edx),%edx
  8028e3:	89 50 06             	mov    %edx,0x6(%eax)
  8028e6:	eb 19                	jmp    802901 <free_block+0xc0>
  8028e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028eb:	8a 00                	mov    (%eax),%al
  8028ed:	0f b6 d0             	movzbl %al,%edx
  8028f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f3:	8b 40 06             	mov    0x6(%eax),%eax
  8028f6:	c1 e2 04             	shl    $0x4,%edx
  8028f9:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8028ff:	89 02                	mov    %eax,(%edx)
  802901:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802904:	8b 40 06             	mov    0x6(%eax),%eax
  802907:	85 c0                	test   %eax,%eax
  802909:	74 11                	je     80291c <free_block+0xdb>
  80290b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80290e:	8b 40 06             	mov    0x6(%eax),%eax
  802911:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802914:	8b 52 02             	mov    0x2(%edx),%edx
  802917:	89 50 02             	mov    %edx,0x2(%eax)
  80291a:	eb 19                	jmp    802935 <free_block+0xf4>
  80291c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80291f:	8a 00                	mov    (%eax),%al
  802921:	0f b6 d0             	movzbl %al,%edx
  802924:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802927:	8b 40 02             	mov    0x2(%eax),%eax
  80292a:	c1 e2 04             	shl    $0x4,%edx
  80292d:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802933:	89 02                	mov    %eax,(%edx)
  802935:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802938:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80293f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802942:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802949:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294c:	8a 00                	mov    (%eax),%al
  80294e:	0f b6 c0             	movzbl %al,%eax
  802951:	89 c2                	mov    %eax,%edx
  802953:	c1 e2 04             	shl    $0x4,%edx
  802956:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80295c:	8b 12                	mov    (%edx),%edx
  80295e:	4a                   	dec    %edx
  80295f:	c1 e0 04             	shl    $0x4,%eax
  802962:	05 6c 40 80 00       	add    $0x80406c,%eax
  802967:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802969:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80296c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80296f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802972:	8a 00                	mov    (%eax),%al
  802974:	8d 50 01             	lea    0x1(%eax),%edx
  802977:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80297a:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80297c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80297f:	8a 00                	mov    (%eax),%al
  802981:	3c 0b                	cmp    $0xb,%al
  802983:	0f 86 d9 fe ff ff    	jbe    802862 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802989:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80298c:	8a 00                	mov    (%eax),%al
  80298e:	3c 0b                	cmp    $0xb,%al
  802990:	76 1c                	jbe    8029ae <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802992:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802995:	83 c0 0a             	add    $0xa,%eax
  802998:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80299b:	83 ec 0c             	sub    $0xc,%esp
  80299e:	ff 75 e0             	pushl  -0x20(%ebp)
  8029a1:	e8 19 ed ff ff       	call   8016bf <delete_buddy_space>
  8029a6:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8029a9:	e9 af 00 00 00       	jmp    802a5d <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8029ae:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029b2:	75 17                	jne    8029cb <free_block+0x18a>
  8029b4:	83 ec 04             	sub    $0x4,%esp
  8029b7:	68 d8 3a 80 00       	push   $0x803ad8
  8029bc:	68 8d 00 00 00       	push   $0x8d
  8029c1:	68 fb 3a 80 00       	push   $0x803afb
  8029c6:	e8 4a 06 00 00       	call   803015 <_panic>
  8029cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ce:	8a 00                	mov    (%eax),%al
  8029d0:	0f b6 c0             	movzbl %al,%eax
  8029d3:	c1 e0 04             	shl    $0x4,%eax
  8029d6:	05 60 40 80 00       	add    $0x804060,%eax
  8029db:	8b 10                	mov    (%eax),%edx
  8029dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e0:	89 50 02             	mov    %edx,0x2(%eax)
  8029e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e6:	8b 40 02             	mov    0x2(%eax),%eax
  8029e9:	85 c0                	test   %eax,%eax
  8029eb:	74 1a                	je     802a07 <free_block+0x1c6>
  8029ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f0:	8a 00                	mov    (%eax),%al
  8029f2:	0f b6 c0             	movzbl %al,%eax
  8029f5:	c1 e0 04             	shl    $0x4,%eax
  8029f8:	05 60 40 80 00       	add    $0x804060,%eax
  8029fd:	8b 00                	mov    (%eax),%eax
  8029ff:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a02:	89 50 06             	mov    %edx,0x6(%eax)
  802a05:	eb 16                	jmp    802a1d <free_block+0x1dc>
  802a07:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a0a:	8a 00                	mov    (%eax),%al
  802a0c:	0f b6 c0             	movzbl %al,%eax
  802a0f:	c1 e0 04             	shl    $0x4,%eax
  802a12:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a1b:	89 02                	mov    %eax,(%edx)
  802a1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a20:	8a 00                	mov    (%eax),%al
  802a22:	0f b6 c0             	movzbl %al,%eax
  802a25:	c1 e0 04             	shl    $0x4,%eax
  802a28:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a31:	89 02                	mov    %eax,(%edx)
  802a33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a36:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a40:	8a 00                	mov    (%eax),%al
  802a42:	0f b6 c0             	movzbl %al,%eax
  802a45:	89 c2                	mov    %eax,%edx
  802a47:	c1 e2 04             	shl    $0x4,%edx
  802a4a:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a50:	8b 12                	mov    (%edx),%edx
  802a52:	42                   	inc    %edx
  802a53:	c1 e0 04             	shl    $0x4,%eax
  802a56:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a5b:	89 10                	mov    %edx,(%eax)
}
  802a5d:	90                   	nop
  802a5e:	c9                   	leave  
  802a5f:	c3                   	ret    

00802a60 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a60:	55                   	push   %ebp
  802a61:	89 e5                	mov    %esp,%ebp
  802a63:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802a66:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a6a:	75 13                	jne    802a7f <realloc_block+0x1f>
  802a6c:	83 ec 0c             	sub    $0xc,%esp
  802a6f:	ff 75 0c             	pushl  0xc(%ebp)
  802a72:	e8 14 f9 ff ff       	call   80238b <alloc_block>
  802a77:	83 c4 10             	add    $0x10,%esp
  802a7a:	e9 a7 03 00 00       	jmp    802e26 <realloc_block+0x3c6>
	if(newSize==0){
  802a7f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802a83:	75 18                	jne    802a9d <realloc_block+0x3d>
		free_block(va);
  802a85:	83 ec 0c             	sub    $0xc,%esp
  802a88:	ff 75 08             	pushl  0x8(%ebp)
  802a8b:	e8 b1 fd ff ff       	call   802841 <free_block>
  802a90:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802a93:	b8 00 00 00 00       	mov    $0x0,%eax
  802a98:	e9 89 03 00 00       	jmp    802e26 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa0:	83 e8 0a             	sub    $0xa,%eax
  802aa3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802aa6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aa9:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802aac:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aaf:	83 c0 0a             	add    $0xa,%eax
  802ab2:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802ab5:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802abc:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802ac3:	eb 1e                	jmp    802ae3 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802ac5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac8:	ba 01 00 00 00       	mov    $0x1,%edx
  802acd:	88 c1                	mov    %al,%cl
  802acf:	d3 e2                	shl    %cl,%edx
  802ad1:	89 d0                	mov    %edx,%eax
  802ad3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802ad6:	72 08                	jb     802ae0 <realloc_block+0x80>
			needed_level=i;
  802ad8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802adb:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802ade:	eb 09                	jmp    802ae9 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802ae0:	ff 45 f0             	incl   -0x10(%ebp)
  802ae3:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802ae7:	7e dc                	jle    802ac5 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802ae9:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802aed:	75 0a                	jne    802af9 <realloc_block+0x99>
  802aef:	b8 00 00 00 00       	mov    $0x0,%eax
  802af4:	e9 2d 03 00 00       	jmp    802e26 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802af9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802afc:	8a 00                	mov    (%eax),%al
  802afe:	0f b6 c0             	movzbl %al,%eax
  802b01:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b04:	0f 8c 0b 01 00 00    	jl     802c15 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802b0a:	e9 ed 00 00 00       	jmp    802bfc <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802b0f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b12:	8a 00                	mov    (%eax),%al
  802b14:	0f b6 c0             	movzbl %al,%eax
  802b17:	48                   	dec    %eax
  802b18:	ba 01 00 00 00       	mov    $0x1,%edx
  802b1d:	88 c1                	mov    %al,%cl
  802b1f:	d3 e2                	shl    %cl,%edx
  802b21:	89 d0                	mov    %edx,%eax
  802b23:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802b26:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802b29:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b2c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802b2f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b32:	8a 00                	mov    (%eax),%al
  802b34:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b37:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b3a:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802b3c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b3f:	8a 10                	mov    (%eax),%dl
  802b41:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b44:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802b46:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b49:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802b4d:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b51:	75 17                	jne    802b6a <realloc_block+0x10a>
  802b53:	83 ec 04             	sub    $0x4,%esp
  802b56:	68 d8 3a 80 00       	push   $0x803ad8
  802b5b:	68 b4 00 00 00       	push   $0xb4
  802b60:	68 fb 3a 80 00       	push   $0x803afb
  802b65:	e8 ab 04 00 00       	call   803015 <_panic>
  802b6a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b6d:	8a 00                	mov    (%eax),%al
  802b6f:	0f b6 c0             	movzbl %al,%eax
  802b72:	c1 e0 04             	shl    $0x4,%eax
  802b75:	05 60 40 80 00       	add    $0x804060,%eax
  802b7a:	8b 10                	mov    (%eax),%edx
  802b7c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b7f:	89 50 02             	mov    %edx,0x2(%eax)
  802b82:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b85:	8b 40 02             	mov    0x2(%eax),%eax
  802b88:	85 c0                	test   %eax,%eax
  802b8a:	74 1a                	je     802ba6 <realloc_block+0x146>
  802b8c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b8f:	8a 00                	mov    (%eax),%al
  802b91:	0f b6 c0             	movzbl %al,%eax
  802b94:	c1 e0 04             	shl    $0x4,%eax
  802b97:	05 60 40 80 00       	add    $0x804060,%eax
  802b9c:	8b 00                	mov    (%eax),%eax
  802b9e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ba1:	89 50 06             	mov    %edx,0x6(%eax)
  802ba4:	eb 16                	jmp    802bbc <realloc_block+0x15c>
  802ba6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba9:	8a 00                	mov    (%eax),%al
  802bab:	0f b6 c0             	movzbl %al,%eax
  802bae:	c1 e0 04             	shl    $0x4,%eax
  802bb1:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bb7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bba:	89 02                	mov    %eax,(%edx)
  802bbc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bbf:	8a 00                	mov    (%eax),%al
  802bc1:	0f b6 c0             	movzbl %al,%eax
  802bc4:	c1 e0 04             	shl    $0x4,%eax
  802bc7:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bcd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd0:	89 02                	mov    %eax,(%edx)
  802bd2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bdc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bdf:	8a 00                	mov    (%eax),%al
  802be1:	0f b6 c0             	movzbl %al,%eax
  802be4:	89 c2                	mov    %eax,%edx
  802be6:	c1 e2 04             	shl    $0x4,%edx
  802be9:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bef:	8b 12                	mov    (%edx),%edx
  802bf1:	42                   	inc    %edx
  802bf2:	c1 e0 04             	shl    $0x4,%eax
  802bf5:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bfa:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802bfc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bff:	8a 00                	mov    (%eax),%al
  802c01:	0f b6 c0             	movzbl %al,%eax
  802c04:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c07:	0f 8f 02 ff ff ff    	jg     802b0f <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c10:	e9 11 02 00 00       	jmp    802e26 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802c15:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c18:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802c1b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c1e:	8a 00                	mov    (%eax),%al
  802c20:	0f b6 c0             	movzbl %al,%eax
  802c23:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802c26:	eb 42                	jmp    802c6a <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c28:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c2b:	ba 01 00 00 00       	mov    $0x1,%edx
  802c30:	88 c1                	mov    %al,%cl
  802c32:	d3 e2                	shl    %cl,%edx
  802c34:	89 d0                	mov    %edx,%eax
  802c36:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c39:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c3c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c3f:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802c42:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c45:	8a 40 01             	mov    0x1(%eax),%al
  802c48:	3c 01                	cmp    $0x1,%al
  802c4a:	75 26                	jne    802c72 <realloc_block+0x212>
  802c4c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c4f:	8a 00                	mov    (%eax),%al
  802c51:	0f b6 c0             	movzbl %al,%eax
  802c54:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802c57:	75 19                	jne    802c72 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802c59:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c5c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c5f:	73 06                	jae    802c67 <realloc_block+0x207>
  802c61:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c64:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c67:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802c6a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c6d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c70:	7c b6                	jl     802c28 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802c72:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c75:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c78:	0f 85 56 01 00 00    	jne    802dd4 <realloc_block+0x374>
		check_address=address;
  802c7e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c81:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802c84:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c87:	8a 00                	mov    (%eax),%al
  802c89:	0f b6 c0             	movzbl %al,%eax
  802c8c:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802c8f:	e9 e4 00 00 00       	jmp    802d78 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c94:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c97:	ba 01 00 00 00       	mov    $0x1,%edx
  802c9c:	88 c1                	mov    %al,%cl
  802c9e:	d3 e2                	shl    %cl,%edx
  802ca0:	89 d0                	mov    %edx,%eax
  802ca2:	33 45 ec             	xor    -0x14(%ebp),%eax
  802ca5:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802ca8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cab:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802cae:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802cb2:	75 17                	jne    802ccb <realloc_block+0x26b>
  802cb4:	83 ec 04             	sub    $0x4,%esp
  802cb7:	68 13 3b 80 00       	push   $0x803b13
  802cbc:	68 ca 00 00 00       	push   $0xca
  802cc1:	68 fb 3a 80 00       	push   $0x803afb
  802cc6:	e8 4a 03 00 00       	call   803015 <_panic>
  802ccb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cce:	8b 40 02             	mov    0x2(%eax),%eax
  802cd1:	85 c0                	test   %eax,%eax
  802cd3:	74 11                	je     802ce6 <realloc_block+0x286>
  802cd5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cd8:	8b 40 02             	mov    0x2(%eax),%eax
  802cdb:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802cde:	8b 52 06             	mov    0x6(%edx),%edx
  802ce1:	89 50 06             	mov    %edx,0x6(%eax)
  802ce4:	eb 19                	jmp    802cff <realloc_block+0x29f>
  802ce6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ce9:	8a 00                	mov    (%eax),%al
  802ceb:	0f b6 d0             	movzbl %al,%edx
  802cee:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cf1:	8b 40 06             	mov    0x6(%eax),%eax
  802cf4:	c1 e2 04             	shl    $0x4,%edx
  802cf7:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802cfd:	89 02                	mov    %eax,(%edx)
  802cff:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d02:	8b 40 06             	mov    0x6(%eax),%eax
  802d05:	85 c0                	test   %eax,%eax
  802d07:	74 11                	je     802d1a <realloc_block+0x2ba>
  802d09:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d0c:	8b 40 06             	mov    0x6(%eax),%eax
  802d0f:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d12:	8b 52 02             	mov    0x2(%edx),%edx
  802d15:	89 50 02             	mov    %edx,0x2(%eax)
  802d18:	eb 19                	jmp    802d33 <realloc_block+0x2d3>
  802d1a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d1d:	8a 00                	mov    (%eax),%al
  802d1f:	0f b6 d0             	movzbl %al,%edx
  802d22:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d25:	8b 40 02             	mov    0x2(%eax),%eax
  802d28:	c1 e2 04             	shl    $0x4,%edx
  802d2b:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d31:	89 02                	mov    %eax,(%edx)
  802d33:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d36:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d3d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d40:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d47:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d4a:	8a 00                	mov    (%eax),%al
  802d4c:	0f b6 c0             	movzbl %al,%eax
  802d4f:	89 c2                	mov    %eax,%edx
  802d51:	c1 e2 04             	shl    $0x4,%edx
  802d54:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d5a:	8b 12                	mov    (%edx),%edx
  802d5c:	4a                   	dec    %edx
  802d5d:	c1 e0 04             	shl    $0x4,%eax
  802d60:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d65:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802d67:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d6a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d6d:	73 06                	jae    802d75 <realloc_block+0x315>
  802d6f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d72:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d75:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802d78:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d7b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d7e:	0f 8c 10 ff ff ff    	jl     802c94 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802d84:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d87:	83 c0 0a             	add    $0xa,%eax
  802d8a:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802d8d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d90:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802d93:	74 23                	je     802db8 <realloc_block+0x358>
  802d95:	83 ec 0c             	sub    $0xc,%esp
  802d98:	ff 75 08             	pushl  0x8(%ebp)
  802d9b:	e8 bb f5 ff ff       	call   80235b <get_block_size>
  802da0:	83 c4 10             	add    $0x10,%esp
  802da3:	83 e8 0a             	sub    $0xa,%eax
  802da6:	83 ec 04             	sub    $0x4,%esp
  802da9:	50                   	push   %eax
  802daa:	ff 75 08             	pushl  0x8(%ebp)
  802dad:	ff 75 c0             	pushl  -0x40(%ebp)
  802db0:	e8 2d e2 ff ff       	call   800fe2 <memmove>
  802db5:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802db8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dbb:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802dbe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dc1:	88 c2                	mov    %al,%dl
  802dc3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dc6:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802dc8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dcb:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802dcf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dd2:	eb 52                	jmp    802e26 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802dd4:	83 ec 0c             	sub    $0xc,%esp
  802dd7:	ff 75 0c             	pushl  0xc(%ebp)
  802dda:	e8 ac f5 ff ff       	call   80238b <alloc_block>
  802ddf:	83 c4 10             	add    $0x10,%esp
  802de2:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802de5:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802de9:	74 36                	je     802e21 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802deb:	83 ec 0c             	sub    $0xc,%esp
  802dee:	ff 75 08             	pushl  0x8(%ebp)
  802df1:	e8 65 f5 ff ff       	call   80235b <get_block_size>
  802df6:	83 c4 10             	add    $0x10,%esp
  802df9:	83 e8 0a             	sub    $0xa,%eax
  802dfc:	83 ec 04             	sub    $0x4,%esp
  802dff:	50                   	push   %eax
  802e00:	ff 75 08             	pushl  0x8(%ebp)
  802e03:	ff 75 b8             	pushl  -0x48(%ebp)
  802e06:	e8 5f e1 ff ff       	call   800f6a <memcpy>
  802e0b:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802e0e:	83 ec 0c             	sub    $0xc,%esp
  802e11:	ff 75 08             	pushl  0x8(%ebp)
  802e14:	e8 28 fa ff ff       	call   802841 <free_block>
  802e19:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802e1c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802e1f:	eb 05                	jmp    802e26 <realloc_block+0x3c6>
	}
	return NULL;
  802e21:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802e26:	c9                   	leave  
  802e27:	c3                   	ret    

00802e28 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802e28:	55                   	push   %ebp
  802e29:	89 e5                	mov    %esp,%ebp
  802e2b:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802e2e:	83 ec 04             	sub    $0x4,%esp
  802e31:	68 34 3b 80 00       	push   $0x803b34
  802e36:	6a 07                	push   $0x7
  802e38:	68 63 3b 80 00       	push   $0x803b63
  802e3d:	e8 d3 01 00 00       	call   803015 <_panic>

00802e42 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802e42:	55                   	push   %ebp
  802e43:	89 e5                	mov    %esp,%ebp
  802e45:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802e48:	83 ec 04             	sub    $0x4,%esp
  802e4b:	68 74 3b 80 00       	push   $0x803b74
  802e50:	6a 0b                	push   $0xb
  802e52:	68 63 3b 80 00       	push   $0x803b63
  802e57:	e8 b9 01 00 00       	call   803015 <_panic>

00802e5c <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802e5c:	55                   	push   %ebp
  802e5d:	89 e5                	mov    %esp,%ebp
  802e5f:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802e62:	83 ec 04             	sub    $0x4,%esp
  802e65:	68 a0 3b 80 00       	push   $0x803ba0
  802e6a:	6a 10                	push   $0x10
  802e6c:	68 63 3b 80 00       	push   $0x803b63
  802e71:	e8 9f 01 00 00       	call   803015 <_panic>

00802e76 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802e76:	55                   	push   %ebp
  802e77:	89 e5                	mov    %esp,%ebp
  802e79:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802e7c:	83 ec 04             	sub    $0x4,%esp
  802e7f:	68 d0 3b 80 00       	push   $0x803bd0
  802e84:	6a 15                	push   $0x15
  802e86:	68 63 3b 80 00       	push   $0x803b63
  802e8b:	e8 85 01 00 00       	call   803015 <_panic>

00802e90 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802e90:	55                   	push   %ebp
  802e91:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802e93:	8b 45 08             	mov    0x8(%ebp),%eax
  802e96:	8b 40 10             	mov    0x10(%eax),%eax
}
  802e99:	5d                   	pop    %ebp
  802e9a:	c3                   	ret    

00802e9b <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  802e9b:	55                   	push   %ebp
  802e9c:	89 e5                	mov    %esp,%ebp
  802e9e:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802ea1:	8b 55 08             	mov    0x8(%ebp),%edx
  802ea4:	89 d0                	mov    %edx,%eax
  802ea6:	c1 e0 02             	shl    $0x2,%eax
  802ea9:	01 d0                	add    %edx,%eax
  802eab:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802eb2:	01 d0                	add    %edx,%eax
  802eb4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ebb:	01 d0                	add    %edx,%eax
  802ebd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ec4:	01 d0                	add    %edx,%eax
  802ec6:	c1 e0 04             	shl    $0x4,%eax
  802ec9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  802ecc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802ed3:	0f 31                	rdtsc  
  802ed5:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802ed8:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802edb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ede:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802ee1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802ee4:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802ee7:	eb 46                	jmp    802f2f <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802ee9:	0f 31                	rdtsc  
  802eeb:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802eee:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802ef1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ef4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ef7:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802efa:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  802efd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802f00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f03:	29 c2                	sub    %eax,%edx
  802f05:	89 d0                	mov    %edx,%eax
  802f07:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  802f0a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f10:	89 d1                	mov    %edx,%ecx
  802f12:	29 c1                	sub    %eax,%ecx
  802f14:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802f17:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802f1a:	39 c2                	cmp    %eax,%edx
  802f1c:	0f 97 c0             	seta   %al
  802f1f:	0f b6 c0             	movzbl %al,%eax
  802f22:	29 c1                	sub    %eax,%ecx
  802f24:	89 c8                	mov    %ecx,%eax
  802f26:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  802f29:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f2c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802f2f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f32:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802f35:	72 b2                	jb     802ee9 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  802f37:	90                   	nop
  802f38:	c9                   	leave  
  802f39:	c3                   	ret    

00802f3a <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  802f3a:	55                   	push   %ebp
  802f3b:	89 e5                	mov    %esp,%ebp
  802f3d:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  802f40:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  802f47:	eb 03                	jmp    802f4c <busy_wait+0x12>
  802f49:	ff 45 fc             	incl   -0x4(%ebp)
  802f4c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f4f:	3b 45 08             	cmp    0x8(%ebp),%eax
  802f52:	72 f5                	jb     802f49 <busy_wait+0xf>
	return i;
  802f54:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802f57:	c9                   	leave  
  802f58:	c3                   	ret    

00802f59 <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802f59:	55                   	push   %ebp
  802f5a:	89 e5                	mov    %esp,%ebp
  802f5c:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802f5f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802f63:	74 1c                	je     802f81 <init_uspinlock+0x28>
  802f65:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802f69:	74 16                	je     802f81 <init_uspinlock+0x28>
  802f6b:	68 00 3c 80 00       	push   $0x803c00
  802f70:	68 1f 3c 80 00       	push   $0x803c1f
  802f75:	6a 15                	push   $0x15
  802f77:	68 34 3c 80 00       	push   $0x803c34
  802f7c:	e8 94 00 00 00       	call   803015 <_panic>
	strcpy(lk->name, name);
  802f81:	8b 45 08             	mov    0x8(%ebp),%eax
  802f84:	83 c0 04             	add    $0x4,%eax
  802f87:	83 ec 08             	sub    $0x8,%esp
  802f8a:	ff 75 0c             	pushl  0xc(%ebp)
  802f8d:	50                   	push   %eax
  802f8e:	e8 95 dd ff ff       	call   800d28 <strcpy>
  802f93:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802f96:	b8 01 00 00 00       	mov    $0x1,%eax
  802f9b:	2b 45 10             	sub    0x10(%ebp),%eax
  802f9e:	89 c2                	mov    %eax,%edx
  802fa0:	8b 45 08             	mov    0x8(%ebp),%eax
  802fa3:	89 10                	mov    %edx,(%eax)
}
  802fa5:	90                   	nop
  802fa6:	c9                   	leave  
  802fa7:	c3                   	ret    

00802fa8 <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802fa8:	55                   	push   %ebp
  802fa9:	89 e5                	mov    %esp,%ebp
  802fab:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802fae:	90                   	nop
  802faf:	8b 45 08             	mov    0x8(%ebp),%eax
  802fb2:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802fb5:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802fbc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fbf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802fc2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802fc5:	f0 87 02             	lock xchg %eax,(%edx)
  802fc8:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802fcb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fce:	85 c0                	test   %eax,%eax
  802fd0:	75 dd                	jne    802faf <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802fd2:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802fd7:	90                   	nop
  802fd8:	c9                   	leave  
  802fd9:	c3                   	ret    

00802fda <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802fda:	55                   	push   %ebp
  802fdb:	89 e5                	mov    %esp,%ebp
  802fdd:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802fe0:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe3:	8b 00                	mov    (%eax),%eax
  802fe5:	85 c0                	test   %eax,%eax
  802fe7:	75 18                	jne    803001 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802fe9:	8b 45 08             	mov    0x8(%ebp),%eax
  802fec:	83 c0 04             	add    $0x4,%eax
  802fef:	50                   	push   %eax
  802ff0:	68 44 3c 80 00       	push   $0x803c44
  802ff5:	6a 30                	push   $0x30
  802ff7:	68 34 3c 80 00       	push   $0x803c34
  802ffc:	e8 14 00 00 00       	call   803015 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  803001:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  803006:	8b 45 08             	mov    0x8(%ebp),%eax
  803009:	8b 55 08             	mov    0x8(%ebp),%edx
  80300c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  803012:	90                   	nop
  803013:	c9                   	leave  
  803014:	c3                   	ret    

00803015 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  803015:	55                   	push   %ebp
  803016:	89 e5                	mov    %esp,%ebp
  803018:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80301b:	8d 45 10             	lea    0x10(%ebp),%eax
  80301e:	83 c0 04             	add    $0x4,%eax
  803021:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  803024:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  803029:	85 c0                	test   %eax,%eax
  80302b:	74 16                	je     803043 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80302d:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  803032:	83 ec 08             	sub    $0x8,%esp
  803035:	50                   	push   %eax
  803036:	68 64 3c 80 00       	push   $0x803c64
  80303b:	e8 c0 d5 ff ff       	call   800600 <cprintf>
  803040:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  803043:	a1 04 40 80 00       	mov    0x804004,%eax
  803048:	83 ec 0c             	sub    $0xc,%esp
  80304b:	ff 75 0c             	pushl  0xc(%ebp)
  80304e:	ff 75 08             	pushl  0x8(%ebp)
  803051:	50                   	push   %eax
  803052:	68 6c 3c 80 00       	push   $0x803c6c
  803057:	6a 74                	push   $0x74
  803059:	e8 cf d5 ff ff       	call   80062d <cprintf_colored>
  80305e:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  803061:	8b 45 10             	mov    0x10(%ebp),%eax
  803064:	83 ec 08             	sub    $0x8,%esp
  803067:	ff 75 f4             	pushl  -0xc(%ebp)
  80306a:	50                   	push   %eax
  80306b:	e8 21 d5 ff ff       	call   800591 <vcprintf>
  803070:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  803073:	83 ec 08             	sub    $0x8,%esp
  803076:	6a 00                	push   $0x0
  803078:	68 94 3c 80 00       	push   $0x803c94
  80307d:	e8 0f d5 ff ff       	call   800591 <vcprintf>
  803082:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  803085:	e8 88 d4 ff ff       	call   800512 <exit>

	// should not return here
	while (1) ;
  80308a:	eb fe                	jmp    80308a <_panic+0x75>

0080308c <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80308c:	55                   	push   %ebp
  80308d:	89 e5                	mov    %esp,%ebp
  80308f:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  803092:	a1 20 40 80 00       	mov    0x804020,%eax
  803097:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80309d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030a0:	39 c2                	cmp    %eax,%edx
  8030a2:	74 14                	je     8030b8 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8030a4:	83 ec 04             	sub    $0x4,%esp
  8030a7:	68 98 3c 80 00       	push   $0x803c98
  8030ac:	6a 26                	push   $0x26
  8030ae:	68 e4 3c 80 00       	push   $0x803ce4
  8030b3:	e8 5d ff ff ff       	call   803015 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8030b8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8030bf:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8030c6:	e9 c5 00 00 00       	jmp    803190 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8030cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d8:	01 d0                	add    %edx,%eax
  8030da:	8b 00                	mov    (%eax),%eax
  8030dc:	85 c0                	test   %eax,%eax
  8030de:	75 08                	jne    8030e8 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8030e0:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8030e3:	e9 a5 00 00 00       	jmp    80318d <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8030e8:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030ef:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8030f6:	eb 69                	jmp    803161 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8030f8:	a1 20 40 80 00       	mov    0x804020,%eax
  8030fd:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803103:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803106:	89 d0                	mov    %edx,%eax
  803108:	01 c0                	add    %eax,%eax
  80310a:	01 d0                	add    %edx,%eax
  80310c:	c1 e0 03             	shl    $0x3,%eax
  80310f:	01 c8                	add    %ecx,%eax
  803111:	8a 40 04             	mov    0x4(%eax),%al
  803114:	84 c0                	test   %al,%al
  803116:	75 46                	jne    80315e <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803118:	a1 20 40 80 00       	mov    0x804020,%eax
  80311d:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803123:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803126:	89 d0                	mov    %edx,%eax
  803128:	01 c0                	add    %eax,%eax
  80312a:	01 d0                	add    %edx,%eax
  80312c:	c1 e0 03             	shl    $0x3,%eax
  80312f:	01 c8                	add    %ecx,%eax
  803131:	8b 00                	mov    (%eax),%eax
  803133:	89 45 dc             	mov    %eax,-0x24(%ebp)
  803136:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803139:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80313e:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  803140:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803143:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80314a:	8b 45 08             	mov    0x8(%ebp),%eax
  80314d:	01 c8                	add    %ecx,%eax
  80314f:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803151:	39 c2                	cmp    %eax,%edx
  803153:	75 09                	jne    80315e <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  803155:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80315c:	eb 15                	jmp    803173 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80315e:	ff 45 e8             	incl   -0x18(%ebp)
  803161:	a1 20 40 80 00       	mov    0x804020,%eax
  803166:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80316c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80316f:	39 c2                	cmp    %eax,%edx
  803171:	77 85                	ja     8030f8 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803173:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803177:	75 14                	jne    80318d <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  803179:	83 ec 04             	sub    $0x4,%esp
  80317c:	68 f0 3c 80 00       	push   $0x803cf0
  803181:	6a 3a                	push   $0x3a
  803183:	68 e4 3c 80 00       	push   $0x803ce4
  803188:	e8 88 fe ff ff       	call   803015 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80318d:	ff 45 f0             	incl   -0x10(%ebp)
  803190:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803193:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803196:	0f 8c 2f ff ff ff    	jl     8030cb <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80319c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8031a3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8031aa:	eb 26                	jmp    8031d2 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8031ac:	a1 20 40 80 00       	mov    0x804020,%eax
  8031b1:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8031b7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8031ba:	89 d0                	mov    %edx,%eax
  8031bc:	01 c0                	add    %eax,%eax
  8031be:	01 d0                	add    %edx,%eax
  8031c0:	c1 e0 03             	shl    $0x3,%eax
  8031c3:	01 c8                	add    %ecx,%eax
  8031c5:	8a 40 04             	mov    0x4(%eax),%al
  8031c8:	3c 01                	cmp    $0x1,%al
  8031ca:	75 03                	jne    8031cf <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8031cc:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8031cf:	ff 45 e0             	incl   -0x20(%ebp)
  8031d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8031d7:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8031dd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031e0:	39 c2                	cmp    %eax,%edx
  8031e2:	77 c8                	ja     8031ac <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8031e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031e7:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8031ea:	74 14                	je     803200 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8031ec:	83 ec 04             	sub    $0x4,%esp
  8031ef:	68 44 3d 80 00       	push   $0x803d44
  8031f4:	6a 44                	push   $0x44
  8031f6:	68 e4 3c 80 00       	push   $0x803ce4
  8031fb:	e8 15 fe ff ff       	call   803015 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803200:	90                   	nop
  803201:	c9                   	leave  
  803202:	c3                   	ret    
  803203:	90                   	nop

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
