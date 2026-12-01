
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
  800048:	e8 55 1f 00 00       	call   801fa2 <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 00 30 80 00       	push   $0x803000
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 80 1b 00 00       	call   801be0 <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 02 30 80 00       	push   $0x803002
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 6a 1b 00 00       	call   801be0 <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int *finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 0b 30 80 00       	push   $0x80300b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 54 1b 00 00       	call   801be0 <sget>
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
  8000ab:	e8 2b 29 00 00       	call   8029db <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 1b 30 80 00       	push   $0x80301b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 14 29 00 00       	call   8029db <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 24 30 80 00       	push   $0x803024
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 fd 28 00 00       	call   8029db <get_semaphore>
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
  8000f8:	e8 e3 1a 00 00       	call   801be0 <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 24 30 80 00       	push   $0x803024
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 cd 1a 00 00       	call   801be0 <sget>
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
  80014d:	e8 e2 28 00 00       	call   802a34 <env_sleep>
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
  800193:	e8 9c 28 00 00       	call   802a34 <env_sleep>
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
  8001d7:	e8 58 28 00 00       	call   802a34 <env_sleep>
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
  8001ef:	e8 1b 28 00 00       	call   802a0f <signal_semaphore>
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
  800209:	e8 65 29 00 00       	call   802b73 <release_uspinlock>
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
  800221:	e8 e9 27 00 00       	call   802a0f <signal_semaphore>
  800226:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800229:	83 ec 0c             	sub    $0xc,%esp
  80022c:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022f:	e8 c1 27 00 00       	call   8029f5 <wait_semaphore>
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
  80024a:	e8 c0 27 00 00       	call   802a0f <signal_semaphore>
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
  800264:	e8 d8 28 00 00       	call   802b41 <acquire_uspinlock>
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
  80027f:	e8 ef 28 00 00       	call   802b73 <release_uspinlock>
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
  800289:	e8 83 1a 00 00       	call   801d11 <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800291:	8b 00                	mov    (%eax),%eax
  800293:	8d 50 01             	lea    0x1(%eax),%edx
  800296:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800299:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029b:	e8 8b 1a 00 00       	call   801d2b <sys_unlock_cons>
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
  8002af:	e8 d5 1c 00 00       	call   801f89 <sys_getenvindex>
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
  800314:	0f 84 b8 01 00 00    	je     8004d2 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80031a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800320:	bb 74 31 80 00       	mov    $0x803174,%ebx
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
  800358:	e8 2c 1e 00 00       	call   802189 <sys_utilities>
  80035d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800360:	e8 ac 19 00 00       	call   801d11 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800365:	83 ec 0c             	sub    $0xc,%esp
  800368:	68 50 30 80 00       	push   $0x803050
  80036d:	e8 72 02 00 00       	call   8005e4 <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800375:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800378:	85 c0                	test   %eax,%eax
  80037a:	74 58                	je     8003d4 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037c:	e8 26 1e 00 00       	call   8021a7 <sys_get_optimal_num_faults>
  800381:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800384:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80038a:	bb d8 31 80 00       	mov    $0x8031d8,%ebx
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
  8003b7:	e8 cd 1d 00 00       	call   802189 <sys_utilities>
  8003bc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003bf:	83 ec 08             	sub    $0x8,%esp
  8003c2:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c5:	68 78 30 80 00       	push   $0x803078
  8003ca:	e8 15 02 00 00       	call   8005e4 <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
  8003d2:	eb 59                	jmp    80042d <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d4:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d9:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8003df:	a1 20 40 80 00       	mov    0x804020,%eax
  8003e4:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003ea:	83 ec 04             	sub    $0x4,%esp
  8003ed:	52                   	push   %edx
  8003ee:	50                   	push   %eax
  8003ef:	68 9c 30 80 00       	push   $0x80309c
  8003f4:	e8 eb 01 00 00       	call   8005e4 <cprintf>
  8003f9:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fc:	a1 20 40 80 00       	mov    0x804020,%eax
  800401:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800407:	a1 20 40 80 00       	mov    0x804020,%eax
  80040c:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800412:	a1 20 40 80 00       	mov    0x804020,%eax
  800417:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80041d:	51                   	push   %ecx
  80041e:	52                   	push   %edx
  80041f:	50                   	push   %eax
  800420:	68 c4 30 80 00       	push   $0x8030c4
  800425:	e8 ba 01 00 00       	call   8005e4 <cprintf>
  80042a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80042d:	a1 20 40 80 00       	mov    0x804020,%eax
  800432:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800438:	83 ec 08             	sub    $0x8,%esp
  80043b:	50                   	push   %eax
  80043c:	68 1c 31 80 00       	push   $0x80311c
  800441:	e8 9e 01 00 00       	call   8005e4 <cprintf>
  800446:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800449:	83 ec 0c             	sub    $0xc,%esp
  80044c:	68 30 31 80 00       	push   $0x803130
  800451:	e8 8e 01 00 00       	call   8005e4 <cprintf>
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
  80047b:	68 47 31 80 00       	push   $0x803147
  800480:	e8 5f 01 00 00       	call   8005e4 <cprintf>
  800485:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800488:	ff 45 e4             	incl   -0x1c(%ebp)
  80048b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80048f:	7e d1                	jle    800462 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800491:	83 ec 0c             	sub    $0xc,%esp
  800494:	68 56 31 80 00       	push   $0x803156
  800499:	e8 46 01 00 00       	call   8005e4 <cprintf>
  80049e:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8004a1:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a6:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004ac:	83 ec 08             	sub    $0x8,%esp
  8004af:	50                   	push   %eax
  8004b0:	68 5a 31 80 00       	push   $0x80315a
  8004b5:	e8 2a 01 00 00       	call   8005e4 <cprintf>
  8004ba:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004bd:	83 ec 0c             	sub    $0xc,%esp
  8004c0:	68 50 30 80 00       	push   $0x803050
  8004c5:	e8 1a 01 00 00       	call   8005e4 <cprintf>
  8004ca:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004cd:	e8 59 18 00 00       	call   801d2b <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004d2:	e8 1f 00 00 00       	call   8004f6 <exit>
}
  8004d7:	90                   	nop
  8004d8:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004db:	5b                   	pop    %ebx
  8004dc:	5e                   	pop    %esi
  8004dd:	5f                   	pop    %edi
  8004de:	5d                   	pop    %ebp
  8004df:	c3                   	ret    

008004e0 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004e0:	55                   	push   %ebp
  8004e1:	89 e5                	mov    %esp,%ebp
  8004e3:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004e6:	83 ec 0c             	sub    $0xc,%esp
  8004e9:	6a 00                	push   $0x0
  8004eb:	e8 65 1a 00 00       	call   801f55 <sys_destroy_env>
  8004f0:	83 c4 10             	add    $0x10,%esp
}
  8004f3:	90                   	nop
  8004f4:	c9                   	leave  
  8004f5:	c3                   	ret    

008004f6 <exit>:

void
exit(void)
{
  8004f6:	55                   	push   %ebp
  8004f7:	89 e5                	mov    %esp,%ebp
  8004f9:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004fc:	e8 ba 1a 00 00       	call   801fbb <sys_exit_env>
}
  800501:	90                   	nop
  800502:	c9                   	leave  
  800503:	c3                   	ret    

00800504 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800504:	55                   	push   %ebp
  800505:	89 e5                	mov    %esp,%ebp
  800507:	53                   	push   %ebx
  800508:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80050b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80050e:	8b 00                	mov    (%eax),%eax
  800510:	8d 48 01             	lea    0x1(%eax),%ecx
  800513:	8b 55 0c             	mov    0xc(%ebp),%edx
  800516:	89 0a                	mov    %ecx,(%edx)
  800518:	8b 55 08             	mov    0x8(%ebp),%edx
  80051b:	88 d1                	mov    %dl,%cl
  80051d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800520:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800524:	8b 45 0c             	mov    0xc(%ebp),%eax
  800527:	8b 00                	mov    (%eax),%eax
  800529:	3d ff 00 00 00       	cmp    $0xff,%eax
  80052e:	75 30                	jne    800560 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800530:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  800536:	a0 40 40 80 00       	mov    0x804040,%al
  80053b:	0f b6 c0             	movzbl %al,%eax
  80053e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800541:	8b 09                	mov    (%ecx),%ecx
  800543:	89 cb                	mov    %ecx,%ebx
  800545:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800548:	83 c1 08             	add    $0x8,%ecx
  80054b:	52                   	push   %edx
  80054c:	50                   	push   %eax
  80054d:	53                   	push   %ebx
  80054e:	51                   	push   %ecx
  80054f:	e8 79 17 00 00       	call   801ccd <sys_cputs>
  800554:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800557:	8b 45 0c             	mov    0xc(%ebp),%eax
  80055a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800560:	8b 45 0c             	mov    0xc(%ebp),%eax
  800563:	8b 40 04             	mov    0x4(%eax),%eax
  800566:	8d 50 01             	lea    0x1(%eax),%edx
  800569:	8b 45 0c             	mov    0xc(%ebp),%eax
  80056c:	89 50 04             	mov    %edx,0x4(%eax)
}
  80056f:	90                   	nop
  800570:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800573:	c9                   	leave  
  800574:	c3                   	ret    

00800575 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800575:	55                   	push   %ebp
  800576:	89 e5                	mov    %esp,%ebp
  800578:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80057e:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800585:	00 00 00 
	b.cnt = 0;
  800588:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80058f:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800592:	ff 75 0c             	pushl  0xc(%ebp)
  800595:	ff 75 08             	pushl  0x8(%ebp)
  800598:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80059e:	50                   	push   %eax
  80059f:	68 04 05 80 00       	push   $0x800504
  8005a4:	e8 5a 02 00 00       	call   800803 <vprintfmt>
  8005a9:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005ac:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  8005b2:	a0 40 40 80 00       	mov    0x804040,%al
  8005b7:	0f b6 c0             	movzbl %al,%eax
  8005ba:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005c0:	52                   	push   %edx
  8005c1:	50                   	push   %eax
  8005c2:	51                   	push   %ecx
  8005c3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005c9:	83 c0 08             	add    $0x8,%eax
  8005cc:	50                   	push   %eax
  8005cd:	e8 fb 16 00 00       	call   801ccd <sys_cputs>
  8005d2:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005d5:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8005dc:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005e2:	c9                   	leave  
  8005e3:	c3                   	ret    

008005e4 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005e4:	55                   	push   %ebp
  8005e5:	89 e5                	mov    %esp,%ebp
  8005e7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005ea:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8005f1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005f4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fa:	83 ec 08             	sub    $0x8,%esp
  8005fd:	ff 75 f4             	pushl  -0xc(%ebp)
  800600:	50                   	push   %eax
  800601:	e8 6f ff ff ff       	call   800575 <vcprintf>
  800606:	83 c4 10             	add    $0x10,%esp
  800609:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80060c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80060f:	c9                   	leave  
  800610:	c3                   	ret    

00800611 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800611:	55                   	push   %ebp
  800612:	89 e5                	mov    %esp,%ebp
  800614:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800617:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80061e:	8b 45 08             	mov    0x8(%ebp),%eax
  800621:	c1 e0 08             	shl    $0x8,%eax
  800624:	a3 a8 41 a0 00       	mov    %eax,0xa041a8
	va_start(ap, fmt);
  800629:	8d 45 0c             	lea    0xc(%ebp),%eax
  80062c:	83 c0 04             	add    $0x4,%eax
  80062f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800632:	8b 45 0c             	mov    0xc(%ebp),%eax
  800635:	83 ec 08             	sub    $0x8,%esp
  800638:	ff 75 f4             	pushl  -0xc(%ebp)
  80063b:	50                   	push   %eax
  80063c:	e8 34 ff ff ff       	call   800575 <vcprintf>
  800641:	83 c4 10             	add    $0x10,%esp
  800644:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800647:	c7 05 a8 41 a0 00 00 	movl   $0x700,0xa041a8
  80064e:	07 00 00 

	return cnt;
  800651:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800654:	c9                   	leave  
  800655:	c3                   	ret    

00800656 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800656:	55                   	push   %ebp
  800657:	89 e5                	mov    %esp,%ebp
  800659:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80065c:	e8 b0 16 00 00       	call   801d11 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800661:	8d 45 0c             	lea    0xc(%ebp),%eax
  800664:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800667:	8b 45 08             	mov    0x8(%ebp),%eax
  80066a:	83 ec 08             	sub    $0x8,%esp
  80066d:	ff 75 f4             	pushl  -0xc(%ebp)
  800670:	50                   	push   %eax
  800671:	e8 ff fe ff ff       	call   800575 <vcprintf>
  800676:	83 c4 10             	add    $0x10,%esp
  800679:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80067c:	e8 aa 16 00 00       	call   801d2b <sys_unlock_cons>
	return cnt;
  800681:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800684:	c9                   	leave  
  800685:	c3                   	ret    

00800686 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800686:	55                   	push   %ebp
  800687:	89 e5                	mov    %esp,%ebp
  800689:	53                   	push   %ebx
  80068a:	83 ec 14             	sub    $0x14,%esp
  80068d:	8b 45 10             	mov    0x10(%ebp),%eax
  800690:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800693:	8b 45 14             	mov    0x14(%ebp),%eax
  800696:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800699:	8b 45 18             	mov    0x18(%ebp),%eax
  80069c:	ba 00 00 00 00       	mov    $0x0,%edx
  8006a1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006a4:	77 55                	ja     8006fb <printnum+0x75>
  8006a6:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006a9:	72 05                	jb     8006b0 <printnum+0x2a>
  8006ab:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006ae:	77 4b                	ja     8006fb <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006b0:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006b3:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006b6:	8b 45 18             	mov    0x18(%ebp),%eax
  8006b9:	ba 00 00 00 00       	mov    $0x0,%edx
  8006be:	52                   	push   %edx
  8006bf:	50                   	push   %eax
  8006c0:	ff 75 f4             	pushl  -0xc(%ebp)
  8006c3:	ff 75 f0             	pushl  -0x10(%ebp)
  8006c6:	e8 d1 26 00 00       	call   802d9c <__udivdi3>
  8006cb:	83 c4 10             	add    $0x10,%esp
  8006ce:	83 ec 04             	sub    $0x4,%esp
  8006d1:	ff 75 20             	pushl  0x20(%ebp)
  8006d4:	53                   	push   %ebx
  8006d5:	ff 75 18             	pushl  0x18(%ebp)
  8006d8:	52                   	push   %edx
  8006d9:	50                   	push   %eax
  8006da:	ff 75 0c             	pushl  0xc(%ebp)
  8006dd:	ff 75 08             	pushl  0x8(%ebp)
  8006e0:	e8 a1 ff ff ff       	call   800686 <printnum>
  8006e5:	83 c4 20             	add    $0x20,%esp
  8006e8:	eb 1a                	jmp    800704 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8006ea:	83 ec 08             	sub    $0x8,%esp
  8006ed:	ff 75 0c             	pushl  0xc(%ebp)
  8006f0:	ff 75 20             	pushl  0x20(%ebp)
  8006f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f6:	ff d0                	call   *%eax
  8006f8:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8006fb:	ff 4d 1c             	decl   0x1c(%ebp)
  8006fe:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800702:	7f e6                	jg     8006ea <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800704:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800707:	bb 00 00 00 00       	mov    $0x0,%ebx
  80070c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80070f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800712:	53                   	push   %ebx
  800713:	51                   	push   %ecx
  800714:	52                   	push   %edx
  800715:	50                   	push   %eax
  800716:	e8 91 27 00 00       	call   802eac <__umoddi3>
  80071b:	83 c4 10             	add    $0x10,%esp
  80071e:	05 54 34 80 00       	add    $0x803454,%eax
  800723:	8a 00                	mov    (%eax),%al
  800725:	0f be c0             	movsbl %al,%eax
  800728:	83 ec 08             	sub    $0x8,%esp
  80072b:	ff 75 0c             	pushl  0xc(%ebp)
  80072e:	50                   	push   %eax
  80072f:	8b 45 08             	mov    0x8(%ebp),%eax
  800732:	ff d0                	call   *%eax
  800734:	83 c4 10             	add    $0x10,%esp
}
  800737:	90                   	nop
  800738:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80073b:	c9                   	leave  
  80073c:	c3                   	ret    

0080073d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80073d:	55                   	push   %ebp
  80073e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800740:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800744:	7e 1c                	jle    800762 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800746:	8b 45 08             	mov    0x8(%ebp),%eax
  800749:	8b 00                	mov    (%eax),%eax
  80074b:	8d 50 08             	lea    0x8(%eax),%edx
  80074e:	8b 45 08             	mov    0x8(%ebp),%eax
  800751:	89 10                	mov    %edx,(%eax)
  800753:	8b 45 08             	mov    0x8(%ebp),%eax
  800756:	8b 00                	mov    (%eax),%eax
  800758:	83 e8 08             	sub    $0x8,%eax
  80075b:	8b 50 04             	mov    0x4(%eax),%edx
  80075e:	8b 00                	mov    (%eax),%eax
  800760:	eb 40                	jmp    8007a2 <getuint+0x65>
	else if (lflag)
  800762:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800766:	74 1e                	je     800786 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800768:	8b 45 08             	mov    0x8(%ebp),%eax
  80076b:	8b 00                	mov    (%eax),%eax
  80076d:	8d 50 04             	lea    0x4(%eax),%edx
  800770:	8b 45 08             	mov    0x8(%ebp),%eax
  800773:	89 10                	mov    %edx,(%eax)
  800775:	8b 45 08             	mov    0x8(%ebp),%eax
  800778:	8b 00                	mov    (%eax),%eax
  80077a:	83 e8 04             	sub    $0x4,%eax
  80077d:	8b 00                	mov    (%eax),%eax
  80077f:	ba 00 00 00 00       	mov    $0x0,%edx
  800784:	eb 1c                	jmp    8007a2 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800786:	8b 45 08             	mov    0x8(%ebp),%eax
  800789:	8b 00                	mov    (%eax),%eax
  80078b:	8d 50 04             	lea    0x4(%eax),%edx
  80078e:	8b 45 08             	mov    0x8(%ebp),%eax
  800791:	89 10                	mov    %edx,(%eax)
  800793:	8b 45 08             	mov    0x8(%ebp),%eax
  800796:	8b 00                	mov    (%eax),%eax
  800798:	83 e8 04             	sub    $0x4,%eax
  80079b:	8b 00                	mov    (%eax),%eax
  80079d:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007a2:	5d                   	pop    %ebp
  8007a3:	c3                   	ret    

008007a4 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007a4:	55                   	push   %ebp
  8007a5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007a7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007ab:	7e 1c                	jle    8007c9 <getint+0x25>
		return va_arg(*ap, long long);
  8007ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b0:	8b 00                	mov    (%eax),%eax
  8007b2:	8d 50 08             	lea    0x8(%eax),%edx
  8007b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b8:	89 10                	mov    %edx,(%eax)
  8007ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bd:	8b 00                	mov    (%eax),%eax
  8007bf:	83 e8 08             	sub    $0x8,%eax
  8007c2:	8b 50 04             	mov    0x4(%eax),%edx
  8007c5:	8b 00                	mov    (%eax),%eax
  8007c7:	eb 38                	jmp    800801 <getint+0x5d>
	else if (lflag)
  8007c9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007cd:	74 1a                	je     8007e9 <getint+0x45>
		return va_arg(*ap, long);
  8007cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d2:	8b 00                	mov    (%eax),%eax
  8007d4:	8d 50 04             	lea    0x4(%eax),%edx
  8007d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007da:	89 10                	mov    %edx,(%eax)
  8007dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007df:	8b 00                	mov    (%eax),%eax
  8007e1:	83 e8 04             	sub    $0x4,%eax
  8007e4:	8b 00                	mov    (%eax),%eax
  8007e6:	99                   	cltd   
  8007e7:	eb 18                	jmp    800801 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8007e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ec:	8b 00                	mov    (%eax),%eax
  8007ee:	8d 50 04             	lea    0x4(%eax),%edx
  8007f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f4:	89 10                	mov    %edx,(%eax)
  8007f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f9:	8b 00                	mov    (%eax),%eax
  8007fb:	83 e8 04             	sub    $0x4,%eax
  8007fe:	8b 00                	mov    (%eax),%eax
  800800:	99                   	cltd   
}
  800801:	5d                   	pop    %ebp
  800802:	c3                   	ret    

00800803 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800803:	55                   	push   %ebp
  800804:	89 e5                	mov    %esp,%ebp
  800806:	56                   	push   %esi
  800807:	53                   	push   %ebx
  800808:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80080b:	eb 17                	jmp    800824 <vprintfmt+0x21>
			if (ch == '\0')
  80080d:	85 db                	test   %ebx,%ebx
  80080f:	0f 84 c1 03 00 00    	je     800bd6 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800815:	83 ec 08             	sub    $0x8,%esp
  800818:	ff 75 0c             	pushl  0xc(%ebp)
  80081b:	53                   	push   %ebx
  80081c:	8b 45 08             	mov    0x8(%ebp),%eax
  80081f:	ff d0                	call   *%eax
  800821:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800824:	8b 45 10             	mov    0x10(%ebp),%eax
  800827:	8d 50 01             	lea    0x1(%eax),%edx
  80082a:	89 55 10             	mov    %edx,0x10(%ebp)
  80082d:	8a 00                	mov    (%eax),%al
  80082f:	0f b6 d8             	movzbl %al,%ebx
  800832:	83 fb 25             	cmp    $0x25,%ebx
  800835:	75 d6                	jne    80080d <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800837:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80083b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800842:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800849:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800850:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800857:	8b 45 10             	mov    0x10(%ebp),%eax
  80085a:	8d 50 01             	lea    0x1(%eax),%edx
  80085d:	89 55 10             	mov    %edx,0x10(%ebp)
  800860:	8a 00                	mov    (%eax),%al
  800862:	0f b6 d8             	movzbl %al,%ebx
  800865:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800868:	83 f8 5b             	cmp    $0x5b,%eax
  80086b:	0f 87 3d 03 00 00    	ja     800bae <vprintfmt+0x3ab>
  800871:	8b 04 85 78 34 80 00 	mov    0x803478(,%eax,4),%eax
  800878:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80087a:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80087e:	eb d7                	jmp    800857 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800880:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800884:	eb d1                	jmp    800857 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800886:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80088d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800890:	89 d0                	mov    %edx,%eax
  800892:	c1 e0 02             	shl    $0x2,%eax
  800895:	01 d0                	add    %edx,%eax
  800897:	01 c0                	add    %eax,%eax
  800899:	01 d8                	add    %ebx,%eax
  80089b:	83 e8 30             	sub    $0x30,%eax
  80089e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8008a4:	8a 00                	mov    (%eax),%al
  8008a6:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008a9:	83 fb 2f             	cmp    $0x2f,%ebx
  8008ac:	7e 3e                	jle    8008ec <vprintfmt+0xe9>
  8008ae:	83 fb 39             	cmp    $0x39,%ebx
  8008b1:	7f 39                	jg     8008ec <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008b3:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008b6:	eb d5                	jmp    80088d <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008b8:	8b 45 14             	mov    0x14(%ebp),%eax
  8008bb:	83 c0 04             	add    $0x4,%eax
  8008be:	89 45 14             	mov    %eax,0x14(%ebp)
  8008c1:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c4:	83 e8 04             	sub    $0x4,%eax
  8008c7:	8b 00                	mov    (%eax),%eax
  8008c9:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008cc:	eb 1f                	jmp    8008ed <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008ce:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008d2:	79 83                	jns    800857 <vprintfmt+0x54>
				width = 0;
  8008d4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008db:	e9 77 ff ff ff       	jmp    800857 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008e0:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8008e7:	e9 6b ff ff ff       	jmp    800857 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8008ec:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8008ed:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008f1:	0f 89 60 ff ff ff    	jns    800857 <vprintfmt+0x54>
				width = precision, precision = -1;
  8008f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008fa:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008fd:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800904:	e9 4e ff ff ff       	jmp    800857 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800909:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80090c:	e9 46 ff ff ff       	jmp    800857 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800911:	8b 45 14             	mov    0x14(%ebp),%eax
  800914:	83 c0 04             	add    $0x4,%eax
  800917:	89 45 14             	mov    %eax,0x14(%ebp)
  80091a:	8b 45 14             	mov    0x14(%ebp),%eax
  80091d:	83 e8 04             	sub    $0x4,%eax
  800920:	8b 00                	mov    (%eax),%eax
  800922:	83 ec 08             	sub    $0x8,%esp
  800925:	ff 75 0c             	pushl  0xc(%ebp)
  800928:	50                   	push   %eax
  800929:	8b 45 08             	mov    0x8(%ebp),%eax
  80092c:	ff d0                	call   *%eax
  80092e:	83 c4 10             	add    $0x10,%esp
			break;
  800931:	e9 9b 02 00 00       	jmp    800bd1 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800936:	8b 45 14             	mov    0x14(%ebp),%eax
  800939:	83 c0 04             	add    $0x4,%eax
  80093c:	89 45 14             	mov    %eax,0x14(%ebp)
  80093f:	8b 45 14             	mov    0x14(%ebp),%eax
  800942:	83 e8 04             	sub    $0x4,%eax
  800945:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800947:	85 db                	test   %ebx,%ebx
  800949:	79 02                	jns    80094d <vprintfmt+0x14a>
				err = -err;
  80094b:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80094d:	83 fb 64             	cmp    $0x64,%ebx
  800950:	7f 0b                	jg     80095d <vprintfmt+0x15a>
  800952:	8b 34 9d c0 32 80 00 	mov    0x8032c0(,%ebx,4),%esi
  800959:	85 f6                	test   %esi,%esi
  80095b:	75 19                	jne    800976 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80095d:	53                   	push   %ebx
  80095e:	68 65 34 80 00       	push   $0x803465
  800963:	ff 75 0c             	pushl  0xc(%ebp)
  800966:	ff 75 08             	pushl  0x8(%ebp)
  800969:	e8 70 02 00 00       	call   800bde <printfmt>
  80096e:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800971:	e9 5b 02 00 00       	jmp    800bd1 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800976:	56                   	push   %esi
  800977:	68 6e 34 80 00       	push   $0x80346e
  80097c:	ff 75 0c             	pushl  0xc(%ebp)
  80097f:	ff 75 08             	pushl  0x8(%ebp)
  800982:	e8 57 02 00 00       	call   800bde <printfmt>
  800987:	83 c4 10             	add    $0x10,%esp
			break;
  80098a:	e9 42 02 00 00       	jmp    800bd1 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80098f:	8b 45 14             	mov    0x14(%ebp),%eax
  800992:	83 c0 04             	add    $0x4,%eax
  800995:	89 45 14             	mov    %eax,0x14(%ebp)
  800998:	8b 45 14             	mov    0x14(%ebp),%eax
  80099b:	83 e8 04             	sub    $0x4,%eax
  80099e:	8b 30                	mov    (%eax),%esi
  8009a0:	85 f6                	test   %esi,%esi
  8009a2:	75 05                	jne    8009a9 <vprintfmt+0x1a6>
				p = "(null)";
  8009a4:	be 71 34 80 00       	mov    $0x803471,%esi
			if (width > 0 && padc != '-')
  8009a9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009ad:	7e 6d                	jle    800a1c <vprintfmt+0x219>
  8009af:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009b3:	74 67                	je     800a1c <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009b5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009b8:	83 ec 08             	sub    $0x8,%esp
  8009bb:	50                   	push   %eax
  8009bc:	56                   	push   %esi
  8009bd:	e8 1e 03 00 00       	call   800ce0 <strnlen>
  8009c2:	83 c4 10             	add    $0x10,%esp
  8009c5:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009c8:	eb 16                	jmp    8009e0 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009ca:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009ce:	83 ec 08             	sub    $0x8,%esp
  8009d1:	ff 75 0c             	pushl  0xc(%ebp)
  8009d4:	50                   	push   %eax
  8009d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d8:	ff d0                	call   *%eax
  8009da:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009dd:	ff 4d e4             	decl   -0x1c(%ebp)
  8009e0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009e4:	7f e4                	jg     8009ca <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009e6:	eb 34                	jmp    800a1c <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8009e8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8009ec:	74 1c                	je     800a0a <vprintfmt+0x207>
  8009ee:	83 fb 1f             	cmp    $0x1f,%ebx
  8009f1:	7e 05                	jle    8009f8 <vprintfmt+0x1f5>
  8009f3:	83 fb 7e             	cmp    $0x7e,%ebx
  8009f6:	7e 12                	jle    800a0a <vprintfmt+0x207>
					putch('?', putdat);
  8009f8:	83 ec 08             	sub    $0x8,%esp
  8009fb:	ff 75 0c             	pushl  0xc(%ebp)
  8009fe:	6a 3f                	push   $0x3f
  800a00:	8b 45 08             	mov    0x8(%ebp),%eax
  800a03:	ff d0                	call   *%eax
  800a05:	83 c4 10             	add    $0x10,%esp
  800a08:	eb 0f                	jmp    800a19 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a0a:	83 ec 08             	sub    $0x8,%esp
  800a0d:	ff 75 0c             	pushl  0xc(%ebp)
  800a10:	53                   	push   %ebx
  800a11:	8b 45 08             	mov    0x8(%ebp),%eax
  800a14:	ff d0                	call   *%eax
  800a16:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a19:	ff 4d e4             	decl   -0x1c(%ebp)
  800a1c:	89 f0                	mov    %esi,%eax
  800a1e:	8d 70 01             	lea    0x1(%eax),%esi
  800a21:	8a 00                	mov    (%eax),%al
  800a23:	0f be d8             	movsbl %al,%ebx
  800a26:	85 db                	test   %ebx,%ebx
  800a28:	74 24                	je     800a4e <vprintfmt+0x24b>
  800a2a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a2e:	78 b8                	js     8009e8 <vprintfmt+0x1e5>
  800a30:	ff 4d e0             	decl   -0x20(%ebp)
  800a33:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a37:	79 af                	jns    8009e8 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a39:	eb 13                	jmp    800a4e <vprintfmt+0x24b>
				putch(' ', putdat);
  800a3b:	83 ec 08             	sub    $0x8,%esp
  800a3e:	ff 75 0c             	pushl  0xc(%ebp)
  800a41:	6a 20                	push   $0x20
  800a43:	8b 45 08             	mov    0x8(%ebp),%eax
  800a46:	ff d0                	call   *%eax
  800a48:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a4b:	ff 4d e4             	decl   -0x1c(%ebp)
  800a4e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a52:	7f e7                	jg     800a3b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a54:	e9 78 01 00 00       	jmp    800bd1 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a59:	83 ec 08             	sub    $0x8,%esp
  800a5c:	ff 75 e8             	pushl  -0x18(%ebp)
  800a5f:	8d 45 14             	lea    0x14(%ebp),%eax
  800a62:	50                   	push   %eax
  800a63:	e8 3c fd ff ff       	call   8007a4 <getint>
  800a68:	83 c4 10             	add    $0x10,%esp
  800a6b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a6e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a74:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a77:	85 d2                	test   %edx,%edx
  800a79:	79 23                	jns    800a9e <vprintfmt+0x29b>
				putch('-', putdat);
  800a7b:	83 ec 08             	sub    $0x8,%esp
  800a7e:	ff 75 0c             	pushl  0xc(%ebp)
  800a81:	6a 2d                	push   $0x2d
  800a83:	8b 45 08             	mov    0x8(%ebp),%eax
  800a86:	ff d0                	call   *%eax
  800a88:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a8e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a91:	f7 d8                	neg    %eax
  800a93:	83 d2 00             	adc    $0x0,%edx
  800a96:	f7 da                	neg    %edx
  800a98:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a9b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800a9e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800aa5:	e9 bc 00 00 00       	jmp    800b66 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800aaa:	83 ec 08             	sub    $0x8,%esp
  800aad:	ff 75 e8             	pushl  -0x18(%ebp)
  800ab0:	8d 45 14             	lea    0x14(%ebp),%eax
  800ab3:	50                   	push   %eax
  800ab4:	e8 84 fc ff ff       	call   80073d <getuint>
  800ab9:	83 c4 10             	add    $0x10,%esp
  800abc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800abf:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ac2:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ac9:	e9 98 00 00 00       	jmp    800b66 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ace:	83 ec 08             	sub    $0x8,%esp
  800ad1:	ff 75 0c             	pushl  0xc(%ebp)
  800ad4:	6a 58                	push   $0x58
  800ad6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad9:	ff d0                	call   *%eax
  800adb:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ade:	83 ec 08             	sub    $0x8,%esp
  800ae1:	ff 75 0c             	pushl  0xc(%ebp)
  800ae4:	6a 58                	push   $0x58
  800ae6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae9:	ff d0                	call   *%eax
  800aeb:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800aee:	83 ec 08             	sub    $0x8,%esp
  800af1:	ff 75 0c             	pushl  0xc(%ebp)
  800af4:	6a 58                	push   $0x58
  800af6:	8b 45 08             	mov    0x8(%ebp),%eax
  800af9:	ff d0                	call   *%eax
  800afb:	83 c4 10             	add    $0x10,%esp
			break;
  800afe:	e9 ce 00 00 00       	jmp    800bd1 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b03:	83 ec 08             	sub    $0x8,%esp
  800b06:	ff 75 0c             	pushl  0xc(%ebp)
  800b09:	6a 30                	push   $0x30
  800b0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0e:	ff d0                	call   *%eax
  800b10:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b13:	83 ec 08             	sub    $0x8,%esp
  800b16:	ff 75 0c             	pushl  0xc(%ebp)
  800b19:	6a 78                	push   $0x78
  800b1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1e:	ff d0                	call   *%eax
  800b20:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b23:	8b 45 14             	mov    0x14(%ebp),%eax
  800b26:	83 c0 04             	add    $0x4,%eax
  800b29:	89 45 14             	mov    %eax,0x14(%ebp)
  800b2c:	8b 45 14             	mov    0x14(%ebp),%eax
  800b2f:	83 e8 04             	sub    $0x4,%eax
  800b32:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b34:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b37:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b3e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b45:	eb 1f                	jmp    800b66 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b47:	83 ec 08             	sub    $0x8,%esp
  800b4a:	ff 75 e8             	pushl  -0x18(%ebp)
  800b4d:	8d 45 14             	lea    0x14(%ebp),%eax
  800b50:	50                   	push   %eax
  800b51:	e8 e7 fb ff ff       	call   80073d <getuint>
  800b56:	83 c4 10             	add    $0x10,%esp
  800b59:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b5c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b5f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b66:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b6a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b6d:	83 ec 04             	sub    $0x4,%esp
  800b70:	52                   	push   %edx
  800b71:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b74:	50                   	push   %eax
  800b75:	ff 75 f4             	pushl  -0xc(%ebp)
  800b78:	ff 75 f0             	pushl  -0x10(%ebp)
  800b7b:	ff 75 0c             	pushl  0xc(%ebp)
  800b7e:	ff 75 08             	pushl  0x8(%ebp)
  800b81:	e8 00 fb ff ff       	call   800686 <printnum>
  800b86:	83 c4 20             	add    $0x20,%esp
			break;
  800b89:	eb 46                	jmp    800bd1 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b8b:	83 ec 08             	sub    $0x8,%esp
  800b8e:	ff 75 0c             	pushl  0xc(%ebp)
  800b91:	53                   	push   %ebx
  800b92:	8b 45 08             	mov    0x8(%ebp),%eax
  800b95:	ff d0                	call   *%eax
  800b97:	83 c4 10             	add    $0x10,%esp
			break;
  800b9a:	eb 35                	jmp    800bd1 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800b9c:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800ba3:	eb 2c                	jmp    800bd1 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800ba5:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800bac:	eb 23                	jmp    800bd1 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bae:	83 ec 08             	sub    $0x8,%esp
  800bb1:	ff 75 0c             	pushl  0xc(%ebp)
  800bb4:	6a 25                	push   $0x25
  800bb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb9:	ff d0                	call   *%eax
  800bbb:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bbe:	ff 4d 10             	decl   0x10(%ebp)
  800bc1:	eb 03                	jmp    800bc6 <vprintfmt+0x3c3>
  800bc3:	ff 4d 10             	decl   0x10(%ebp)
  800bc6:	8b 45 10             	mov    0x10(%ebp),%eax
  800bc9:	48                   	dec    %eax
  800bca:	8a 00                	mov    (%eax),%al
  800bcc:	3c 25                	cmp    $0x25,%al
  800bce:	75 f3                	jne    800bc3 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800bd0:	90                   	nop
		}
	}
  800bd1:	e9 35 fc ff ff       	jmp    80080b <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bd6:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bd7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bda:	5b                   	pop    %ebx
  800bdb:	5e                   	pop    %esi
  800bdc:	5d                   	pop    %ebp
  800bdd:	c3                   	ret    

00800bde <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bde:	55                   	push   %ebp
  800bdf:	89 e5                	mov    %esp,%ebp
  800be1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800be4:	8d 45 10             	lea    0x10(%ebp),%eax
  800be7:	83 c0 04             	add    $0x4,%eax
  800bea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800bed:	8b 45 10             	mov    0x10(%ebp),%eax
  800bf0:	ff 75 f4             	pushl  -0xc(%ebp)
  800bf3:	50                   	push   %eax
  800bf4:	ff 75 0c             	pushl  0xc(%ebp)
  800bf7:	ff 75 08             	pushl  0x8(%ebp)
  800bfa:	e8 04 fc ff ff       	call   800803 <vprintfmt>
  800bff:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c02:	90                   	nop
  800c03:	c9                   	leave  
  800c04:	c3                   	ret    

00800c05 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c05:	55                   	push   %ebp
  800c06:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c08:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0b:	8b 40 08             	mov    0x8(%eax),%eax
  800c0e:	8d 50 01             	lea    0x1(%eax),%edx
  800c11:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c14:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1a:	8b 10                	mov    (%eax),%edx
  800c1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1f:	8b 40 04             	mov    0x4(%eax),%eax
  800c22:	39 c2                	cmp    %eax,%edx
  800c24:	73 12                	jae    800c38 <sprintputch+0x33>
		*b->buf++ = ch;
  800c26:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c29:	8b 00                	mov    (%eax),%eax
  800c2b:	8d 48 01             	lea    0x1(%eax),%ecx
  800c2e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c31:	89 0a                	mov    %ecx,(%edx)
  800c33:	8b 55 08             	mov    0x8(%ebp),%edx
  800c36:	88 10                	mov    %dl,(%eax)
}
  800c38:	90                   	nop
  800c39:	5d                   	pop    %ebp
  800c3a:	c3                   	ret    

00800c3b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c3b:	55                   	push   %ebp
  800c3c:	89 e5                	mov    %esp,%ebp
  800c3e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c41:	8b 45 08             	mov    0x8(%ebp),%eax
  800c44:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c47:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c4a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c50:	01 d0                	add    %edx,%eax
  800c52:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c55:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c5c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c60:	74 06                	je     800c68 <vsnprintf+0x2d>
  800c62:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c66:	7f 07                	jg     800c6f <vsnprintf+0x34>
		return -E_INVAL;
  800c68:	b8 03 00 00 00       	mov    $0x3,%eax
  800c6d:	eb 20                	jmp    800c8f <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c6f:	ff 75 14             	pushl  0x14(%ebp)
  800c72:	ff 75 10             	pushl  0x10(%ebp)
  800c75:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c78:	50                   	push   %eax
  800c79:	68 05 0c 80 00       	push   $0x800c05
  800c7e:	e8 80 fb ff ff       	call   800803 <vprintfmt>
  800c83:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c86:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c89:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800c8f:	c9                   	leave  
  800c90:	c3                   	ret    

00800c91 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800c91:	55                   	push   %ebp
  800c92:	89 e5                	mov    %esp,%ebp
  800c94:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800c97:	8d 45 10             	lea    0x10(%ebp),%eax
  800c9a:	83 c0 04             	add    $0x4,%eax
  800c9d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ca0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ca3:	ff 75 f4             	pushl  -0xc(%ebp)
  800ca6:	50                   	push   %eax
  800ca7:	ff 75 0c             	pushl  0xc(%ebp)
  800caa:	ff 75 08             	pushl  0x8(%ebp)
  800cad:	e8 89 ff ff ff       	call   800c3b <vsnprintf>
  800cb2:	83 c4 10             	add    $0x10,%esp
  800cb5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cb8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cbb:	c9                   	leave  
  800cbc:	c3                   	ret    

00800cbd <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cbd:	55                   	push   %ebp
  800cbe:	89 e5                	mov    %esp,%ebp
  800cc0:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cc3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cca:	eb 06                	jmp    800cd2 <strlen+0x15>
		n++;
  800ccc:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ccf:	ff 45 08             	incl   0x8(%ebp)
  800cd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd5:	8a 00                	mov    (%eax),%al
  800cd7:	84 c0                	test   %al,%al
  800cd9:	75 f1                	jne    800ccc <strlen+0xf>
		n++;
	return n;
  800cdb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cde:	c9                   	leave  
  800cdf:	c3                   	ret    

00800ce0 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ce0:	55                   	push   %ebp
  800ce1:	89 e5                	mov    %esp,%ebp
  800ce3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ce6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ced:	eb 09                	jmp    800cf8 <strnlen+0x18>
		n++;
  800cef:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800cf2:	ff 45 08             	incl   0x8(%ebp)
  800cf5:	ff 4d 0c             	decl   0xc(%ebp)
  800cf8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cfc:	74 09                	je     800d07 <strnlen+0x27>
  800cfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800d01:	8a 00                	mov    (%eax),%al
  800d03:	84 c0                	test   %al,%al
  800d05:	75 e8                	jne    800cef <strnlen+0xf>
		n++;
	return n;
  800d07:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d0a:	c9                   	leave  
  800d0b:	c3                   	ret    

00800d0c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d0c:	55                   	push   %ebp
  800d0d:	89 e5                	mov    %esp,%ebp
  800d0f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d12:	8b 45 08             	mov    0x8(%ebp),%eax
  800d15:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d18:	90                   	nop
  800d19:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1c:	8d 50 01             	lea    0x1(%eax),%edx
  800d1f:	89 55 08             	mov    %edx,0x8(%ebp)
  800d22:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d25:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d28:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d2b:	8a 12                	mov    (%edx),%dl
  800d2d:	88 10                	mov    %dl,(%eax)
  800d2f:	8a 00                	mov    (%eax),%al
  800d31:	84 c0                	test   %al,%al
  800d33:	75 e4                	jne    800d19 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d35:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d38:	c9                   	leave  
  800d39:	c3                   	ret    

00800d3a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d3a:	55                   	push   %ebp
  800d3b:	89 e5                	mov    %esp,%ebp
  800d3d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d40:	8b 45 08             	mov    0x8(%ebp),%eax
  800d43:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d46:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d4d:	eb 1f                	jmp    800d6e <strncpy+0x34>
		*dst++ = *src;
  800d4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d52:	8d 50 01             	lea    0x1(%eax),%edx
  800d55:	89 55 08             	mov    %edx,0x8(%ebp)
  800d58:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d5b:	8a 12                	mov    (%edx),%dl
  800d5d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d62:	8a 00                	mov    (%eax),%al
  800d64:	84 c0                	test   %al,%al
  800d66:	74 03                	je     800d6b <strncpy+0x31>
			src++;
  800d68:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d6b:	ff 45 fc             	incl   -0x4(%ebp)
  800d6e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d71:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d74:	72 d9                	jb     800d4f <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d76:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d79:	c9                   	leave  
  800d7a:	c3                   	ret    

00800d7b <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d7b:	55                   	push   %ebp
  800d7c:	89 e5                	mov    %esp,%ebp
  800d7e:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d81:	8b 45 08             	mov    0x8(%ebp),%eax
  800d84:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d87:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d8b:	74 30                	je     800dbd <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d8d:	eb 16                	jmp    800da5 <strlcpy+0x2a>
			*dst++ = *src++;
  800d8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d92:	8d 50 01             	lea    0x1(%eax),%edx
  800d95:	89 55 08             	mov    %edx,0x8(%ebp)
  800d98:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d9b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d9e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800da1:	8a 12                	mov    (%edx),%dl
  800da3:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800da5:	ff 4d 10             	decl   0x10(%ebp)
  800da8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dac:	74 09                	je     800db7 <strlcpy+0x3c>
  800dae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db1:	8a 00                	mov    (%eax),%al
  800db3:	84 c0                	test   %al,%al
  800db5:	75 d8                	jne    800d8f <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800db7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dba:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dbd:	8b 55 08             	mov    0x8(%ebp),%edx
  800dc0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dc3:	29 c2                	sub    %eax,%edx
  800dc5:	89 d0                	mov    %edx,%eax
}
  800dc7:	c9                   	leave  
  800dc8:	c3                   	ret    

00800dc9 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800dc9:	55                   	push   %ebp
  800dca:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800dcc:	eb 06                	jmp    800dd4 <strcmp+0xb>
		p++, q++;
  800dce:	ff 45 08             	incl   0x8(%ebp)
  800dd1:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800dd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd7:	8a 00                	mov    (%eax),%al
  800dd9:	84 c0                	test   %al,%al
  800ddb:	74 0e                	je     800deb <strcmp+0x22>
  800ddd:	8b 45 08             	mov    0x8(%ebp),%eax
  800de0:	8a 10                	mov    (%eax),%dl
  800de2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de5:	8a 00                	mov    (%eax),%al
  800de7:	38 c2                	cmp    %al,%dl
  800de9:	74 e3                	je     800dce <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800deb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dee:	8a 00                	mov    (%eax),%al
  800df0:	0f b6 d0             	movzbl %al,%edx
  800df3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df6:	8a 00                	mov    (%eax),%al
  800df8:	0f b6 c0             	movzbl %al,%eax
  800dfb:	29 c2                	sub    %eax,%edx
  800dfd:	89 d0                	mov    %edx,%eax
}
  800dff:	5d                   	pop    %ebp
  800e00:	c3                   	ret    

00800e01 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e01:	55                   	push   %ebp
  800e02:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e04:	eb 09                	jmp    800e0f <strncmp+0xe>
		n--, p++, q++;
  800e06:	ff 4d 10             	decl   0x10(%ebp)
  800e09:	ff 45 08             	incl   0x8(%ebp)
  800e0c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e0f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e13:	74 17                	je     800e2c <strncmp+0x2b>
  800e15:	8b 45 08             	mov    0x8(%ebp),%eax
  800e18:	8a 00                	mov    (%eax),%al
  800e1a:	84 c0                	test   %al,%al
  800e1c:	74 0e                	je     800e2c <strncmp+0x2b>
  800e1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e21:	8a 10                	mov    (%eax),%dl
  800e23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e26:	8a 00                	mov    (%eax),%al
  800e28:	38 c2                	cmp    %al,%dl
  800e2a:	74 da                	je     800e06 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e2c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e30:	75 07                	jne    800e39 <strncmp+0x38>
		return 0;
  800e32:	b8 00 00 00 00       	mov    $0x0,%eax
  800e37:	eb 14                	jmp    800e4d <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e39:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3c:	8a 00                	mov    (%eax),%al
  800e3e:	0f b6 d0             	movzbl %al,%edx
  800e41:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e44:	8a 00                	mov    (%eax),%al
  800e46:	0f b6 c0             	movzbl %al,%eax
  800e49:	29 c2                	sub    %eax,%edx
  800e4b:	89 d0                	mov    %edx,%eax
}
  800e4d:	5d                   	pop    %ebp
  800e4e:	c3                   	ret    

00800e4f <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e4f:	55                   	push   %ebp
  800e50:	89 e5                	mov    %esp,%ebp
  800e52:	83 ec 04             	sub    $0x4,%esp
  800e55:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e58:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e5b:	eb 12                	jmp    800e6f <strchr+0x20>
		if (*s == c)
  800e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e60:	8a 00                	mov    (%eax),%al
  800e62:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e65:	75 05                	jne    800e6c <strchr+0x1d>
			return (char *) s;
  800e67:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6a:	eb 11                	jmp    800e7d <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e6c:	ff 45 08             	incl   0x8(%ebp)
  800e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e72:	8a 00                	mov    (%eax),%al
  800e74:	84 c0                	test   %al,%al
  800e76:	75 e5                	jne    800e5d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e78:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e7d:	c9                   	leave  
  800e7e:	c3                   	ret    

00800e7f <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e7f:	55                   	push   %ebp
  800e80:	89 e5                	mov    %esp,%ebp
  800e82:	83 ec 04             	sub    $0x4,%esp
  800e85:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e88:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e8b:	eb 0d                	jmp    800e9a <strfind+0x1b>
		if (*s == c)
  800e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e90:	8a 00                	mov    (%eax),%al
  800e92:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e95:	74 0e                	je     800ea5 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800e97:	ff 45 08             	incl   0x8(%ebp)
  800e9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9d:	8a 00                	mov    (%eax),%al
  800e9f:	84 c0                	test   %al,%al
  800ea1:	75 ea                	jne    800e8d <strfind+0xe>
  800ea3:	eb 01                	jmp    800ea6 <strfind+0x27>
		if (*s == c)
			break;
  800ea5:	90                   	nop
	return (char *) s;
  800ea6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ea9:	c9                   	leave  
  800eaa:	c3                   	ret    

00800eab <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800eab:	55                   	push   %ebp
  800eac:	89 e5                	mov    %esp,%ebp
  800eae:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800eb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800eb7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ebb:	76 63                	jbe    800f20 <memset+0x75>
		uint64 data_block = c;
  800ebd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec0:	99                   	cltd   
  800ec1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ec4:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ec7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800eca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ecd:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ed1:	c1 e0 08             	shl    $0x8,%eax
  800ed4:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ed7:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800eda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800edd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ee0:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800ee4:	c1 e0 10             	shl    $0x10,%eax
  800ee7:	09 45 f0             	or     %eax,-0x10(%ebp)
  800eea:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800eed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ef0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ef3:	89 c2                	mov    %eax,%edx
  800ef5:	b8 00 00 00 00       	mov    $0x0,%eax
  800efa:	09 45 f0             	or     %eax,-0x10(%ebp)
  800efd:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f00:	eb 18                	jmp    800f1a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f02:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f05:	8d 41 08             	lea    0x8(%ecx),%eax
  800f08:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f0e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f11:	89 01                	mov    %eax,(%ecx)
  800f13:	89 51 04             	mov    %edx,0x4(%ecx)
  800f16:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f1a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f1e:	77 e2                	ja     800f02 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f20:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f24:	74 23                	je     800f49 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f26:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f29:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f2c:	eb 0e                	jmp    800f3c <memset+0x91>
			*p8++ = (uint8)c;
  800f2e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f31:	8d 50 01             	lea    0x1(%eax),%edx
  800f34:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f37:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f3a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f3c:	8b 45 10             	mov    0x10(%ebp),%eax
  800f3f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f42:	89 55 10             	mov    %edx,0x10(%ebp)
  800f45:	85 c0                	test   %eax,%eax
  800f47:	75 e5                	jne    800f2e <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f49:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f4c:	c9                   	leave  
  800f4d:	c3                   	ret    

00800f4e <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f4e:	55                   	push   %ebp
  800f4f:	89 e5                	mov    %esp,%ebp
  800f51:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f57:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f60:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f64:	76 24                	jbe    800f8a <memcpy+0x3c>
		while(n >= 8){
  800f66:	eb 1c                	jmp    800f84 <memcpy+0x36>
			*d64 = *s64;
  800f68:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f6b:	8b 50 04             	mov    0x4(%eax),%edx
  800f6e:	8b 00                	mov    (%eax),%eax
  800f70:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f73:	89 01                	mov    %eax,(%ecx)
  800f75:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f78:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f7c:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f80:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f84:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f88:	77 de                	ja     800f68 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f8a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f8e:	74 31                	je     800fc1 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800f90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f93:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800f96:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f99:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800f9c:	eb 16                	jmp    800fb4 <memcpy+0x66>
			*d8++ = *s8++;
  800f9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa1:	8d 50 01             	lea    0x1(%eax),%edx
  800fa4:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fa7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800faa:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fad:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fb0:	8a 12                	mov    (%edx),%dl
  800fb2:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fb4:	8b 45 10             	mov    0x10(%ebp),%eax
  800fb7:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fba:	89 55 10             	mov    %edx,0x10(%ebp)
  800fbd:	85 c0                	test   %eax,%eax
  800fbf:	75 dd                	jne    800f9e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fc1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fc4:	c9                   	leave  
  800fc5:	c3                   	ret    

00800fc6 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fc6:	55                   	push   %ebp
  800fc7:	89 e5                	mov    %esp,%ebp
  800fc9:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fcc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fcf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800fd8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fdb:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fde:	73 50                	jae    801030 <memmove+0x6a>
  800fe0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800fe3:	8b 45 10             	mov    0x10(%ebp),%eax
  800fe6:	01 d0                	add    %edx,%eax
  800fe8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800feb:	76 43                	jbe    801030 <memmove+0x6a>
		s += n;
  800fed:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff0:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800ff3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff6:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ff9:	eb 10                	jmp    80100b <memmove+0x45>
			*--d = *--s;
  800ffb:	ff 4d f8             	decl   -0x8(%ebp)
  800ffe:	ff 4d fc             	decl   -0x4(%ebp)
  801001:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801004:	8a 10                	mov    (%eax),%dl
  801006:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801009:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80100b:	8b 45 10             	mov    0x10(%ebp),%eax
  80100e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801011:	89 55 10             	mov    %edx,0x10(%ebp)
  801014:	85 c0                	test   %eax,%eax
  801016:	75 e3                	jne    800ffb <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801018:	eb 23                	jmp    80103d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80101a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101d:	8d 50 01             	lea    0x1(%eax),%edx
  801020:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801023:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801026:	8d 4a 01             	lea    0x1(%edx),%ecx
  801029:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80102c:	8a 12                	mov    (%edx),%dl
  80102e:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801030:	8b 45 10             	mov    0x10(%ebp),%eax
  801033:	8d 50 ff             	lea    -0x1(%eax),%edx
  801036:	89 55 10             	mov    %edx,0x10(%ebp)
  801039:	85 c0                	test   %eax,%eax
  80103b:	75 dd                	jne    80101a <memmove+0x54>
			*d++ = *s++;

	return dst;
  80103d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801040:	c9                   	leave  
  801041:	c3                   	ret    

00801042 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801042:	55                   	push   %ebp
  801043:	89 e5                	mov    %esp,%ebp
  801045:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801048:	8b 45 08             	mov    0x8(%ebp),%eax
  80104b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80104e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801051:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801054:	eb 2a                	jmp    801080 <memcmp+0x3e>
		if (*s1 != *s2)
  801056:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801059:	8a 10                	mov    (%eax),%dl
  80105b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105e:	8a 00                	mov    (%eax),%al
  801060:	38 c2                	cmp    %al,%dl
  801062:	74 16                	je     80107a <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801064:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801067:	8a 00                	mov    (%eax),%al
  801069:	0f b6 d0             	movzbl %al,%edx
  80106c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80106f:	8a 00                	mov    (%eax),%al
  801071:	0f b6 c0             	movzbl %al,%eax
  801074:	29 c2                	sub    %eax,%edx
  801076:	89 d0                	mov    %edx,%eax
  801078:	eb 18                	jmp    801092 <memcmp+0x50>
		s1++, s2++;
  80107a:	ff 45 fc             	incl   -0x4(%ebp)
  80107d:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801080:	8b 45 10             	mov    0x10(%ebp),%eax
  801083:	8d 50 ff             	lea    -0x1(%eax),%edx
  801086:	89 55 10             	mov    %edx,0x10(%ebp)
  801089:	85 c0                	test   %eax,%eax
  80108b:	75 c9                	jne    801056 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80108d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801092:	c9                   	leave  
  801093:	c3                   	ret    

00801094 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801094:	55                   	push   %ebp
  801095:	89 e5                	mov    %esp,%ebp
  801097:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80109a:	8b 55 08             	mov    0x8(%ebp),%edx
  80109d:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a0:	01 d0                	add    %edx,%eax
  8010a2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010a5:	eb 15                	jmp    8010bc <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010aa:	8a 00                	mov    (%eax),%al
  8010ac:	0f b6 d0             	movzbl %al,%edx
  8010af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b2:	0f b6 c0             	movzbl %al,%eax
  8010b5:	39 c2                	cmp    %eax,%edx
  8010b7:	74 0d                	je     8010c6 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010b9:	ff 45 08             	incl   0x8(%ebp)
  8010bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bf:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010c2:	72 e3                	jb     8010a7 <memfind+0x13>
  8010c4:	eb 01                	jmp    8010c7 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010c6:	90                   	nop
	return (void *) s;
  8010c7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010ca:	c9                   	leave  
  8010cb:	c3                   	ret    

008010cc <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010cc:	55                   	push   %ebp
  8010cd:	89 e5                	mov    %esp,%ebp
  8010cf:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010d2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010d9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010e0:	eb 03                	jmp    8010e5 <strtol+0x19>
		s++;
  8010e2:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e8:	8a 00                	mov    (%eax),%al
  8010ea:	3c 20                	cmp    $0x20,%al
  8010ec:	74 f4                	je     8010e2 <strtol+0x16>
  8010ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f1:	8a 00                	mov    (%eax),%al
  8010f3:	3c 09                	cmp    $0x9,%al
  8010f5:	74 eb                	je     8010e2 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8010f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fa:	8a 00                	mov    (%eax),%al
  8010fc:	3c 2b                	cmp    $0x2b,%al
  8010fe:	75 05                	jne    801105 <strtol+0x39>
		s++;
  801100:	ff 45 08             	incl   0x8(%ebp)
  801103:	eb 13                	jmp    801118 <strtol+0x4c>
	else if (*s == '-')
  801105:	8b 45 08             	mov    0x8(%ebp),%eax
  801108:	8a 00                	mov    (%eax),%al
  80110a:	3c 2d                	cmp    $0x2d,%al
  80110c:	75 0a                	jne    801118 <strtol+0x4c>
		s++, neg = 1;
  80110e:	ff 45 08             	incl   0x8(%ebp)
  801111:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801118:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80111c:	74 06                	je     801124 <strtol+0x58>
  80111e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801122:	75 20                	jne    801144 <strtol+0x78>
  801124:	8b 45 08             	mov    0x8(%ebp),%eax
  801127:	8a 00                	mov    (%eax),%al
  801129:	3c 30                	cmp    $0x30,%al
  80112b:	75 17                	jne    801144 <strtol+0x78>
  80112d:	8b 45 08             	mov    0x8(%ebp),%eax
  801130:	40                   	inc    %eax
  801131:	8a 00                	mov    (%eax),%al
  801133:	3c 78                	cmp    $0x78,%al
  801135:	75 0d                	jne    801144 <strtol+0x78>
		s += 2, base = 16;
  801137:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80113b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801142:	eb 28                	jmp    80116c <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801144:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801148:	75 15                	jne    80115f <strtol+0x93>
  80114a:	8b 45 08             	mov    0x8(%ebp),%eax
  80114d:	8a 00                	mov    (%eax),%al
  80114f:	3c 30                	cmp    $0x30,%al
  801151:	75 0c                	jne    80115f <strtol+0x93>
		s++, base = 8;
  801153:	ff 45 08             	incl   0x8(%ebp)
  801156:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80115d:	eb 0d                	jmp    80116c <strtol+0xa0>
	else if (base == 0)
  80115f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801163:	75 07                	jne    80116c <strtol+0xa0>
		base = 10;
  801165:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80116c:	8b 45 08             	mov    0x8(%ebp),%eax
  80116f:	8a 00                	mov    (%eax),%al
  801171:	3c 2f                	cmp    $0x2f,%al
  801173:	7e 19                	jle    80118e <strtol+0xc2>
  801175:	8b 45 08             	mov    0x8(%ebp),%eax
  801178:	8a 00                	mov    (%eax),%al
  80117a:	3c 39                	cmp    $0x39,%al
  80117c:	7f 10                	jg     80118e <strtol+0xc2>
			dig = *s - '0';
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
  801181:	8a 00                	mov    (%eax),%al
  801183:	0f be c0             	movsbl %al,%eax
  801186:	83 e8 30             	sub    $0x30,%eax
  801189:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80118c:	eb 42                	jmp    8011d0 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80118e:	8b 45 08             	mov    0x8(%ebp),%eax
  801191:	8a 00                	mov    (%eax),%al
  801193:	3c 60                	cmp    $0x60,%al
  801195:	7e 19                	jle    8011b0 <strtol+0xe4>
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	8a 00                	mov    (%eax),%al
  80119c:	3c 7a                	cmp    $0x7a,%al
  80119e:	7f 10                	jg     8011b0 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a3:	8a 00                	mov    (%eax),%al
  8011a5:	0f be c0             	movsbl %al,%eax
  8011a8:	83 e8 57             	sub    $0x57,%eax
  8011ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011ae:	eb 20                	jmp    8011d0 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b3:	8a 00                	mov    (%eax),%al
  8011b5:	3c 40                	cmp    $0x40,%al
  8011b7:	7e 39                	jle    8011f2 <strtol+0x126>
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	8a 00                	mov    (%eax),%al
  8011be:	3c 5a                	cmp    $0x5a,%al
  8011c0:	7f 30                	jg     8011f2 <strtol+0x126>
			dig = *s - 'A' + 10;
  8011c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c5:	8a 00                	mov    (%eax),%al
  8011c7:	0f be c0             	movsbl %al,%eax
  8011ca:	83 e8 37             	sub    $0x37,%eax
  8011cd:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011d3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011d6:	7d 19                	jge    8011f1 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011d8:	ff 45 08             	incl   0x8(%ebp)
  8011db:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011de:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011e2:	89 c2                	mov    %eax,%edx
  8011e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011e7:	01 d0                	add    %edx,%eax
  8011e9:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8011ec:	e9 7b ff ff ff       	jmp    80116c <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8011f1:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8011f2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011f6:	74 08                	je     801200 <strtol+0x134>
		*endptr = (char *) s;
  8011f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011fb:	8b 55 08             	mov    0x8(%ebp),%edx
  8011fe:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801200:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801204:	74 07                	je     80120d <strtol+0x141>
  801206:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801209:	f7 d8                	neg    %eax
  80120b:	eb 03                	jmp    801210 <strtol+0x144>
  80120d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801210:	c9                   	leave  
  801211:	c3                   	ret    

00801212 <ltostr>:

void
ltostr(long value, char *str)
{
  801212:	55                   	push   %ebp
  801213:	89 e5                	mov    %esp,%ebp
  801215:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801218:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80121f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801226:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80122a:	79 13                	jns    80123f <ltostr+0x2d>
	{
		neg = 1;
  80122c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801233:	8b 45 0c             	mov    0xc(%ebp),%eax
  801236:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801239:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80123c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80123f:	8b 45 08             	mov    0x8(%ebp),%eax
  801242:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801247:	99                   	cltd   
  801248:	f7 f9                	idiv   %ecx
  80124a:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80124d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801250:	8d 50 01             	lea    0x1(%eax),%edx
  801253:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801256:	89 c2                	mov    %eax,%edx
  801258:	8b 45 0c             	mov    0xc(%ebp),%eax
  80125b:	01 d0                	add    %edx,%eax
  80125d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801260:	83 c2 30             	add    $0x30,%edx
  801263:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801265:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801268:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80126d:	f7 e9                	imul   %ecx
  80126f:	c1 fa 02             	sar    $0x2,%edx
  801272:	89 c8                	mov    %ecx,%eax
  801274:	c1 f8 1f             	sar    $0x1f,%eax
  801277:	29 c2                	sub    %eax,%edx
  801279:	89 d0                	mov    %edx,%eax
  80127b:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80127e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801282:	75 bb                	jne    80123f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801284:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80128b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80128e:	48                   	dec    %eax
  80128f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801292:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801296:	74 3d                	je     8012d5 <ltostr+0xc3>
		start = 1 ;
  801298:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80129f:	eb 34                	jmp    8012d5 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012a1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a7:	01 d0                	add    %edx,%eax
  8012a9:	8a 00                	mov    (%eax),%al
  8012ab:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012ae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b4:	01 c2                	add    %eax,%edx
  8012b6:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bc:	01 c8                	add    %ecx,%eax
  8012be:	8a 00                	mov    (%eax),%al
  8012c0:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012c2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c8:	01 c2                	add    %eax,%edx
  8012ca:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012cd:	88 02                	mov    %al,(%edx)
		start++ ;
  8012cf:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012d2:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012d8:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012db:	7c c4                	jl     8012a1 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012dd:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e3:	01 d0                	add    %edx,%eax
  8012e5:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8012e8:	90                   	nop
  8012e9:	c9                   	leave  
  8012ea:	c3                   	ret    

008012eb <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8012eb:	55                   	push   %ebp
  8012ec:	89 e5                	mov    %esp,%ebp
  8012ee:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8012f1:	ff 75 08             	pushl  0x8(%ebp)
  8012f4:	e8 c4 f9 ff ff       	call   800cbd <strlen>
  8012f9:	83 c4 04             	add    $0x4,%esp
  8012fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8012ff:	ff 75 0c             	pushl  0xc(%ebp)
  801302:	e8 b6 f9 ff ff       	call   800cbd <strlen>
  801307:	83 c4 04             	add    $0x4,%esp
  80130a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80130d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801314:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80131b:	eb 17                	jmp    801334 <strcconcat+0x49>
		final[s] = str1[s] ;
  80131d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801320:	8b 45 10             	mov    0x10(%ebp),%eax
  801323:	01 c2                	add    %eax,%edx
  801325:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801328:	8b 45 08             	mov    0x8(%ebp),%eax
  80132b:	01 c8                	add    %ecx,%eax
  80132d:	8a 00                	mov    (%eax),%al
  80132f:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801331:	ff 45 fc             	incl   -0x4(%ebp)
  801334:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801337:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80133a:	7c e1                	jl     80131d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80133c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801343:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80134a:	eb 1f                	jmp    80136b <strcconcat+0x80>
		final[s++] = str2[i] ;
  80134c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80134f:	8d 50 01             	lea    0x1(%eax),%edx
  801352:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801355:	89 c2                	mov    %eax,%edx
  801357:	8b 45 10             	mov    0x10(%ebp),%eax
  80135a:	01 c2                	add    %eax,%edx
  80135c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80135f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801362:	01 c8                	add    %ecx,%eax
  801364:	8a 00                	mov    (%eax),%al
  801366:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801368:	ff 45 f8             	incl   -0x8(%ebp)
  80136b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80136e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801371:	7c d9                	jl     80134c <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801373:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801376:	8b 45 10             	mov    0x10(%ebp),%eax
  801379:	01 d0                	add    %edx,%eax
  80137b:	c6 00 00             	movb   $0x0,(%eax)
}
  80137e:	90                   	nop
  80137f:	c9                   	leave  
  801380:	c3                   	ret    

00801381 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801381:	55                   	push   %ebp
  801382:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801384:	8b 45 14             	mov    0x14(%ebp),%eax
  801387:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80138d:	8b 45 14             	mov    0x14(%ebp),%eax
  801390:	8b 00                	mov    (%eax),%eax
  801392:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801399:	8b 45 10             	mov    0x10(%ebp),%eax
  80139c:	01 d0                	add    %edx,%eax
  80139e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013a4:	eb 0c                	jmp    8013b2 <strsplit+0x31>
			*string++ = 0;
  8013a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a9:	8d 50 01             	lea    0x1(%eax),%edx
  8013ac:	89 55 08             	mov    %edx,0x8(%ebp)
  8013af:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b5:	8a 00                	mov    (%eax),%al
  8013b7:	84 c0                	test   %al,%al
  8013b9:	74 18                	je     8013d3 <strsplit+0x52>
  8013bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013be:	8a 00                	mov    (%eax),%al
  8013c0:	0f be c0             	movsbl %al,%eax
  8013c3:	50                   	push   %eax
  8013c4:	ff 75 0c             	pushl  0xc(%ebp)
  8013c7:	e8 83 fa ff ff       	call   800e4f <strchr>
  8013cc:	83 c4 08             	add    $0x8,%esp
  8013cf:	85 c0                	test   %eax,%eax
  8013d1:	75 d3                	jne    8013a6 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d6:	8a 00                	mov    (%eax),%al
  8013d8:	84 c0                	test   %al,%al
  8013da:	74 5a                	je     801436 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8013df:	8b 00                	mov    (%eax),%eax
  8013e1:	83 f8 0f             	cmp    $0xf,%eax
  8013e4:	75 07                	jne    8013ed <strsplit+0x6c>
		{
			return 0;
  8013e6:	b8 00 00 00 00       	mov    $0x0,%eax
  8013eb:	eb 66                	jmp    801453 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8013ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f0:	8b 00                	mov    (%eax),%eax
  8013f2:	8d 48 01             	lea    0x1(%eax),%ecx
  8013f5:	8b 55 14             	mov    0x14(%ebp),%edx
  8013f8:	89 0a                	mov    %ecx,(%edx)
  8013fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801401:	8b 45 10             	mov    0x10(%ebp),%eax
  801404:	01 c2                	add    %eax,%edx
  801406:	8b 45 08             	mov    0x8(%ebp),%eax
  801409:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80140b:	eb 03                	jmp    801410 <strsplit+0x8f>
			string++;
  80140d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801410:	8b 45 08             	mov    0x8(%ebp),%eax
  801413:	8a 00                	mov    (%eax),%al
  801415:	84 c0                	test   %al,%al
  801417:	74 8b                	je     8013a4 <strsplit+0x23>
  801419:	8b 45 08             	mov    0x8(%ebp),%eax
  80141c:	8a 00                	mov    (%eax),%al
  80141e:	0f be c0             	movsbl %al,%eax
  801421:	50                   	push   %eax
  801422:	ff 75 0c             	pushl  0xc(%ebp)
  801425:	e8 25 fa ff ff       	call   800e4f <strchr>
  80142a:	83 c4 08             	add    $0x8,%esp
  80142d:	85 c0                	test   %eax,%eax
  80142f:	74 dc                	je     80140d <strsplit+0x8c>
			string++;
	}
  801431:	e9 6e ff ff ff       	jmp    8013a4 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801436:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801437:	8b 45 14             	mov    0x14(%ebp),%eax
  80143a:	8b 00                	mov    (%eax),%eax
  80143c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801443:	8b 45 10             	mov    0x10(%ebp),%eax
  801446:	01 d0                	add    %edx,%eax
  801448:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80144e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801453:	c9                   	leave  
  801454:	c3                   	ret    

00801455 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801455:	55                   	push   %ebp
  801456:	89 e5                	mov    %esp,%ebp
  801458:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80145b:	8b 45 08             	mov    0x8(%ebp),%eax
  80145e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801461:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801468:	eb 4a                	jmp    8014b4 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80146a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80146d:	8b 45 08             	mov    0x8(%ebp),%eax
  801470:	01 c2                	add    %eax,%edx
  801472:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801475:	8b 45 0c             	mov    0xc(%ebp),%eax
  801478:	01 c8                	add    %ecx,%eax
  80147a:	8a 00                	mov    (%eax),%al
  80147c:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80147e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801481:	8b 45 0c             	mov    0xc(%ebp),%eax
  801484:	01 d0                	add    %edx,%eax
  801486:	8a 00                	mov    (%eax),%al
  801488:	3c 40                	cmp    $0x40,%al
  80148a:	7e 25                	jle    8014b1 <str2lower+0x5c>
  80148c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80148f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801492:	01 d0                	add    %edx,%eax
  801494:	8a 00                	mov    (%eax),%al
  801496:	3c 5a                	cmp    $0x5a,%al
  801498:	7f 17                	jg     8014b1 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80149a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80149d:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a0:	01 d0                	add    %edx,%eax
  8014a2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014a5:	8b 55 08             	mov    0x8(%ebp),%edx
  8014a8:	01 ca                	add    %ecx,%edx
  8014aa:	8a 12                	mov    (%edx),%dl
  8014ac:	83 c2 20             	add    $0x20,%edx
  8014af:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014b1:	ff 45 fc             	incl   -0x4(%ebp)
  8014b4:	ff 75 0c             	pushl  0xc(%ebp)
  8014b7:	e8 01 f8 ff ff       	call   800cbd <strlen>
  8014bc:	83 c4 04             	add    $0x4,%esp
  8014bf:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014c2:	7f a6                	jg     80146a <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014c4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014c7:	c9                   	leave  
  8014c8:	c3                   	ret    

008014c9 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8014c9:	55                   	push   %ebp
  8014ca:	89 e5                	mov    %esp,%ebp
  8014cc:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8014cf:	a1 10 40 80 00       	mov    0x804010,%eax
  8014d4:	85 c0                	test   %eax,%eax
  8014d6:	74 2d                	je     801505 <uheap_init+0x3c>
	{
		buddy_init();
  8014d8:	e8 38 0d 00 00       	call   802215 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014dd:	e8 e2 0b 00 00       	call   8020c4 <sys_get_uheap_strategy>
  8014e2:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  8014e7:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  8014ee:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8014f1:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  8014f8:	00 00 80 
		__firstTimeFlag = 0;
  8014fb:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801502:	00 00 00 
	}
}
  801505:	90                   	nop
  801506:	c9                   	leave  
  801507:	c3                   	ret    

00801508 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801508:	55                   	push   %ebp
  801509:	89 e5                	mov    %esp,%ebp
  80150b:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  80150e:	8b 45 08             	mov    0x8(%ebp),%eax
  801511:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801514:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801517:	05 00 00 00 80       	add    $0x80000000,%eax
  80151c:	c1 e8 0c             	shr    $0xc,%eax
  80151f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801522:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801525:	c9                   	leave  
  801526:	c3                   	ret    

00801527 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801527:	55                   	push   %ebp
  801528:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  80152a:	8b 45 08             	mov    0x8(%ebp),%eax
  80152d:	05 00 00 08 00       	add    $0x80000,%eax
  801532:	c1 e0 0c             	shl    $0xc,%eax
}
  801535:	5d                   	pop    %ebp
  801536:	c3                   	ret    

00801537 <uremgap>:

void uremgap(uint32 curgap)
{
  801537:	55                   	push   %ebp
  801538:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  80153a:	8b 45 08             	mov    0x8(%ebp),%eax
  80153d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801544:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801549:	74 1d                	je     801568 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  80154b:	8b 45 08             	mov    0x8(%ebp),%eax
  80154e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801555:	8b 55 08             	mov    0x8(%ebp),%edx
  801558:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  80155f:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801566:	eb 0f                	jmp    801577 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801568:	8b 45 08             	mov    0x8(%ebp),%eax
  80156b:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801572:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801577:	8b 45 08             	mov    0x8(%ebp),%eax
  80157a:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801581:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801586:	74 1d                	je     8015a5 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801588:	8b 45 08             	mov    0x8(%ebp),%eax
  80158b:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801592:	8b 55 08             	mov    0x8(%ebp),%edx
  801595:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  80159c:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  8015a3:	eb 0f                	jmp    8015b4 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8015a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a8:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8015af:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8015b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b7:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  8015be:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8015c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c5:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  8015cc:	00 00 00 a0 
}
  8015d0:	90                   	nop
  8015d1:	5d                   	pop    %ebp
  8015d2:	c3                   	ret    

008015d3 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8015d3:	55                   	push   %ebp
  8015d4:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8015d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d9:	8b 55 08             	mov    0x8(%ebp),%edx
  8015dc:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  8015e3:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8015ea:	75 1a                	jne    801606 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8015ec:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8015f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f5:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  8015fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ff:	a3 08 40 80 00       	mov    %eax,0x804008
  801604:	eb 21                	jmp    801627 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801606:	8b 45 08             	mov    0x8(%ebp),%eax
  801609:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801610:	8b 45 0c             	mov    0xc(%ebp),%eax
  801613:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  80161a:	8b 45 08             	mov    0x8(%ebp),%eax
  80161d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801620:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801627:	8b 45 0c             	mov    0xc(%ebp),%eax
  80162a:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801631:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801636:	74 16                	je     80164e <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801638:	8b 45 0c             	mov    0xc(%ebp),%eax
  80163b:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801642:	8b 55 0c             	mov    0xc(%ebp),%edx
  801645:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  80164c:	eb 08                	jmp    801656 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  80164e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801651:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801656:	90                   	nop
  801657:	5d                   	pop    %ebp
  801658:	c3                   	ret    

00801659 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801659:	55                   	push   %ebp
  80165a:	89 e5                	mov    %esp,%ebp
  80165c:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80165f:	83 ec 0c             	sub    $0xc,%esp
  801662:	68 00 10 00 00       	push   $0x1000
  801667:	e8 6a 00 00 00       	call   8016d6 <malloc>
  80166c:	83 c4 10             	add    $0x10,%esp
  80166f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801672:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801676:	75 07                	jne    80167f <create_buddy_space+0x26>
  801678:	b8 00 00 00 00       	mov    $0x0,%eax
  80167d:	eb 22                	jmp    8016a1 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80167f:	83 ec 0c             	sub    $0xc,%esp
  801682:	ff 75 f4             	pushl  -0xc(%ebp)
  801685:	e8 7e fe ff ff       	call   801508 <ugetindex>
  80168a:	83 c4 10             	add    $0x10,%esp
  80168d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801690:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801693:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  80169a:	01 00 00 00 
	return va;
  80169e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8016a1:	c9                   	leave  
  8016a2:	c3                   	ret    

008016a3 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8016a3:	55                   	push   %ebp
  8016a4:	89 e5                	mov    %esp,%ebp
  8016a6:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8016a9:	ff 75 08             	pushl  0x8(%ebp)
  8016ac:	e8 57 fe ff ff       	call   801508 <ugetindex>
  8016b1:	83 c4 04             	add    $0x4,%esp
  8016b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8016b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016ba:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  8016c1:	00 00 00 00 
	free(va);
  8016c5:	83 ec 0c             	sub    $0xc,%esp
  8016c8:	ff 75 08             	pushl  0x8(%ebp)
  8016cb:	e8 4c 02 00 00       	call   80191c <free>
  8016d0:	83 c4 10             	add    $0x10,%esp
}
  8016d3:	90                   	nop
  8016d4:	c9                   	leave  
  8016d5:	c3                   	ret    

008016d6 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8016d6:	55                   	push   %ebp
  8016d7:	89 e5                	mov    %esp,%ebp
  8016d9:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8016dc:	e8 e8 fd ff ff       	call   8014c9 <uheap_init>
	if (size == 0) return NULL ;
  8016e1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8016e5:	75 0a                	jne    8016f1 <malloc+0x1b>
  8016e7:	b8 00 00 00 00       	mov    $0x0,%eax
  8016ec:	e9 29 02 00 00       	jmp    80191a <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8016f1:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8016f8:	77 13                	ja     80170d <malloc+0x37>
  8016fa:	83 ec 0c             	sub    $0xc,%esp
  8016fd:	ff 75 08             	pushl  0x8(%ebp)
  801700:	e8 ca 0b 00 00       	call   8022cf <alloc_block>
  801705:	83 c4 10             	add    $0x10,%esp
  801708:	e9 0d 02 00 00       	jmp    80191a <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80170d:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801714:	76 0a                	jbe    801720 <malloc+0x4a>
  801716:	b8 00 00 00 00       	mov    $0x0,%eax
  80171b:	e9 fa 01 00 00       	jmp    80191a <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801720:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801727:	8b 55 08             	mov    0x8(%ebp),%edx
  80172a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80172d:	01 d0                	add    %edx,%eax
  80172f:	48                   	dec    %eax
  801730:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801733:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801736:	ba 00 00 00 00       	mov    $0x0,%edx
  80173b:	f7 75 ec             	divl   -0x14(%ebp)
  80173e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801741:	29 d0                	sub    %edx,%eax
  801743:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801746:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80174d:	a1 08 40 80 00       	mov    0x804008,%eax
  801752:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801755:	eb 4b                	jmp    8017a2 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801757:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80175a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801761:	3b 45 08             	cmp    0x8(%ebp),%eax
  801764:	75 08                	jne    80176e <malloc+0x98>
			mx = cur;
  801766:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801769:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80176c:	eb 3d                	jmp    8017ab <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80176e:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801775:	74 18                	je     80178f <malloc+0xb9>
  801777:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80177a:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801781:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801784:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80178b:	39 c2                	cmp    %eax,%edx
  80178d:	73 06                	jae    801795 <malloc+0xbf>
  80178f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801792:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801795:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801798:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80179f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017a2:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8017a9:	75 ac                	jne    801757 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8017ab:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8017b2:	0f 84 a3 00 00 00    	je     80185b <malloc+0x185>
  8017b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017bb:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8017c2:	3b 45 08             	cmp    0x8(%ebp),%eax
  8017c5:	0f 86 90 00 00 00    	jbe    80185b <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8017cb:	83 ec 0c             	sub    $0xc,%esp
  8017ce:	ff 75 f0             	pushl  -0x10(%ebp)
  8017d1:	e8 51 fd ff ff       	call   801527 <ugetaddr>
  8017d6:	83 c4 10             	add    $0x10,%esp
  8017d9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8017dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017df:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8017e6:	2b 45 08             	sub    0x8(%ebp),%eax
  8017e9:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8017ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ef:	c1 e8 0c             	shr    $0xc,%eax
  8017f2:	89 c2                	mov    %eax,%edx
  8017f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017f7:	01 d0                	add    %edx,%eax
  8017f9:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8017fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017ff:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801806:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801809:	83 ec 0c             	sub    $0xc,%esp
  80180c:	ff 75 f0             	pushl  -0x10(%ebp)
  80180f:	e8 23 fd ff ff       	call   801537 <uremgap>
  801814:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801817:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80181a:	8b 55 08             	mov    0x8(%ebp),%edx
  80181d:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801824:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801827:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80182a:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801831:	83 ec 08             	sub    $0x8,%esp
  801834:	ff 75 dc             	pushl  -0x24(%ebp)
  801837:	ff 75 d8             	pushl  -0x28(%ebp)
  80183a:	e8 94 fd ff ff       	call   8015d3 <uaddgap>
  80183f:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801842:	83 ec 08             	sub    $0x8,%esp
  801845:	ff 75 08             	pushl  0x8(%ebp)
  801848:	ff 75 e4             	pushl  -0x1c(%ebp)
  80184b:	e8 a9 09 00 00       	call   8021f9 <sys_allocate_user_mem>
  801850:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801853:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801856:	e9 bf 00 00 00       	jmp    80191a <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80185b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801862:	74 51                	je     8018b5 <malloc+0x1df>
  801864:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801867:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80186e:	3b 45 08             	cmp    0x8(%ebp),%eax
  801871:	75 42                	jne    8018b5 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801873:	83 ec 0c             	sub    $0xc,%esp
  801876:	ff 75 f0             	pushl  -0x10(%ebp)
  801879:	e8 a9 fc ff ff       	call   801527 <ugetaddr>
  80187e:	83 c4 10             	add    $0x10,%esp
  801881:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801884:	83 ec 0c             	sub    $0xc,%esp
  801887:	ff 75 f0             	pushl  -0x10(%ebp)
  80188a:	e8 a8 fc ff ff       	call   801537 <uremgap>
  80188f:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801892:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801895:	8b 55 08             	mov    0x8(%ebp),%edx
  801898:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80189f:	83 ec 08             	sub    $0x8,%esp
  8018a2:	ff 75 08             	pushl  0x8(%ebp)
  8018a5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018a8:	e8 4c 09 00 00       	call   8021f9 <sys_allocate_user_mem>
  8018ad:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8018b0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8018b3:	eb 65                	jmp    80191a <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8018b5:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8018ba:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8018bf:	29 c2                	sub    %eax,%edx
  8018c1:	89 d0                	mov    %edx,%eax
  8018c3:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018c6:	73 07                	jae    8018cf <malloc+0x1f9>
  8018c8:	b8 00 00 00 00       	mov    $0x0,%eax
  8018cd:	eb 4b                	jmp    80191a <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8018cf:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8018d4:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8018d7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8018da:	83 ec 0c             	sub    $0xc,%esp
  8018dd:	50                   	push   %eax
  8018de:	e8 25 fc ff ff       	call   801508 <ugetindex>
  8018e3:	83 c4 10             	add    $0x10,%esp
  8018e6:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8018e9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018ec:	8b 55 08             	mov    0x8(%ebp),%edx
  8018ef:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  8018f6:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  8018fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ff:	01 d0                	add    %edx,%eax
  801901:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801906:	83 ec 08             	sub    $0x8,%esp
  801909:	ff 75 08             	pushl  0x8(%ebp)
  80190c:	ff 75 d0             	pushl  -0x30(%ebp)
  80190f:	e8 e5 08 00 00       	call   8021f9 <sys_allocate_user_mem>
  801914:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801917:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80191a:	c9                   	leave  
  80191b:	c3                   	ret    

0080191c <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80191c:	55                   	push   %ebp
  80191d:	89 e5                	mov    %esp,%ebp
  80191f:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801922:	8b 45 08             	mov    0x8(%ebp),%eax
  801925:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801928:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80192b:	85 c0                	test   %eax,%eax
  80192d:	0f 89 fd 01 00 00    	jns    801b30 <free+0x214>
  801933:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801938:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80193b:	0f 83 ef 01 00 00    	jae    801b30 <free+0x214>
  801941:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801945:	0f 84 e5 01 00 00    	je     801b30 <free+0x214>
	uint32 index = ugetindex((void*)va);
  80194b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80194e:	50                   	push   %eax
  80194f:	e8 b4 fb ff ff       	call   801508 <ugetindex>
  801954:	83 c4 04             	add    $0x4,%esp
  801957:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80195a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80195d:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801964:	85 c0                	test   %eax,%eax
  801966:	74 13                	je     80197b <free+0x5f>
		free_block(virtual_address);
  801968:	83 ec 0c             	sub    $0xc,%esp
  80196b:	ff 75 08             	pushl  0x8(%ebp)
  80196e:	e8 12 0e 00 00       	call   802785 <free_block>
  801973:	83 c4 10             	add    $0x10,%esp
		return;
  801976:	e9 b9 01 00 00       	jmp    801b34 <free+0x218>
	}
	uint32 size = usz[index];
  80197b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80197e:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801985:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801988:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80198b:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80198e:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801995:	a1 08 40 80 00       	mov    0x804008,%eax
  80199a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80199d:	eb 1b                	jmp    8019ba <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80199f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8019a5:	73 1e                	jae    8019c5 <free+0xa9>
  8019a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8019ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019b0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8019b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019ba:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8019c1:	75 dc                	jne    80199f <free+0x83>
  8019c3:	eb 01                	jmp    8019c6 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8019c5:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8019c6:	83 ec 08             	sub    $0x8,%esp
  8019c9:	ff 75 e0             	pushl  -0x20(%ebp)
  8019cc:	ff 75 f0             	pushl  -0x10(%ebp)
  8019cf:	e8 ff fb ff ff       	call   8015d3 <uaddgap>
  8019d4:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8019d7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019da:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8019e1:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8019e4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019e7:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8019ee:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8019f1:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8019f8:	74 55                	je     801a4f <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8019fa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019fd:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a04:	c1 e8 0c             	shr    $0xc,%eax
  801a07:	89 c2                	mov    %eax,%edx
  801a09:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a0c:	01 d0                	add    %edx,%eax
  801a0e:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a11:	75 3c                	jne    801a4f <free+0x133>
			usz[cur] += usz[nxt];
  801a13:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a16:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801a1d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a20:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a27:	01 c2                	add    %eax,%edx
  801a29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a2c:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801a33:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a36:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801a3d:	00 00 00 00 
			uremgap(nxt);
  801a41:	83 ec 0c             	sub    $0xc,%esp
  801a44:	ff 75 dc             	pushl  -0x24(%ebp)
  801a47:	e8 eb fa ff ff       	call   801537 <uremgap>
  801a4c:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801a4f:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801a56:	74 5b                	je     801ab3 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801a58:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a5b:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a62:	c1 e8 0c             	shr    $0xc,%eax
  801a65:	89 c2                	mov    %eax,%edx
  801a67:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a6a:	01 d0                	add    %edx,%eax
  801a6c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a6f:	75 42                	jne    801ab3 <free+0x197>
			usz[prv] += usz[cur];
  801a71:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a74:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801a7b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a7e:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a85:	01 c2                	add    %eax,%edx
  801a87:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a8a:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801a91:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a94:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801a9b:	00 00 00 00 
			uremgap(cur);
  801a9f:	83 ec 0c             	sub    $0xc,%esp
  801aa2:	ff 75 e0             	pushl  -0x20(%ebp)
  801aa5:	e8 8d fa ff ff       	call   801537 <uremgap>
  801aaa:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801aad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ab0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801ab3:	83 ec 08             	sub    $0x8,%esp
  801ab6:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ab9:	ff 75 ec             	pushl  -0x14(%ebp)
  801abc:	e8 1c 07 00 00       	call   8021dd <sys_free_user_mem>
  801ac1:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801ac4:	eb 5c                	jmp    801b22 <free+0x206>
		uint32 tmp = ULastGap;
  801ac6:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801acb:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801ace:	83 ec 0c             	sub    $0xc,%esp
  801ad1:	ff 75 d4             	pushl  -0x2c(%ebp)
  801ad4:	e8 4e fa ff ff       	call   801527 <ugetaddr>
  801ad9:	83 c4 10             	add    $0x10,%esp
  801adc:	89 c2                	mov    %eax,%edx
  801ade:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ae1:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ae8:	01 c2                	add    %eax,%edx
  801aea:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801aef:	39 c2                	cmp    %eax,%edx
  801af1:	75 40                	jne    801b33 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801af3:	83 ec 0c             	sub    $0xc,%esp
  801af6:	ff 75 d4             	pushl  -0x2c(%ebp)
  801af9:	e8 29 fa ff ff       	call   801527 <ugetaddr>
  801afe:	83 c4 10             	add    $0x10,%esp
  801b01:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801b06:	83 ec 0c             	sub    $0xc,%esp
  801b09:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b0c:	e8 26 fa ff ff       	call   801537 <uremgap>
  801b11:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801b14:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b17:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b1e:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801b22:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b27:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b2c:	75 98                	jne    801ac6 <free+0x1aa>
  801b2e:	eb 04                	jmp    801b34 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801b30:	90                   	nop
  801b31:	eb 01                	jmp    801b34 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801b33:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801b34:	c9                   	leave  
  801b35:	c3                   	ret    

00801b36 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801b36:	55                   	push   %ebp
  801b37:	89 e5                	mov    %esp,%ebp
  801b39:	83 ec 38             	sub    $0x38,%esp
  801b3c:	8b 45 10             	mov    0x10(%ebp),%eax
  801b3f:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801b42:	e8 82 f9 ff ff       	call   8014c9 <uheap_init>
	if (size == 0) return NULL ;
  801b47:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b4b:	75 0a                	jne    801b57 <smalloc+0x21>
  801b4d:	b8 00 00 00 00       	mov    $0x0,%eax
  801b52:	e9 87 00 00 00       	jmp    801bde <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801b57:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801b5e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b64:	01 d0                	add    %edx,%eax
  801b66:	48                   	dec    %eax
  801b67:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801b6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b6d:	ba 00 00 00 00       	mov    $0x0,%edx
  801b72:	f7 75 f4             	divl   -0xc(%ebp)
  801b75:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b78:	29 d0                	sub    %edx,%eax
  801b7a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801b7d:	83 ec 0c             	sub    $0xc,%esp
  801b80:	ff 75 ec             	pushl  -0x14(%ebp)
  801b83:	e8 4e fb ff ff       	call   8016d6 <malloc>
  801b88:	83 c4 10             	add    $0x10,%esp
  801b8b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801b8e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801b92:	75 07                	jne    801b9b <smalloc+0x65>
  801b94:	b8 00 00 00 00       	mov    $0x0,%eax
  801b99:	eb 43                	jmp    801bde <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801b9b:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801b9f:	ff 75 e8             	pushl  -0x18(%ebp)
  801ba2:	50                   	push   %eax
  801ba3:	ff 75 0c             	pushl  0xc(%ebp)
  801ba6:	ff 75 08             	pushl  0x8(%ebp)
  801ba9:	e8 eb 02 00 00       	call   801e99 <sys_create_shared_object>
  801bae:	83 c4 10             	add    $0x10,%esp
  801bb1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801bb4:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801bb8:	74 0c                	je     801bc6 <smalloc+0x90>
  801bba:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801bbe:	74 06                	je     801bc6 <smalloc+0x90>
  801bc0:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801bc4:	75 15                	jne    801bdb <smalloc+0xa5>
		free(va);
  801bc6:	83 ec 0c             	sub    $0xc,%esp
  801bc9:	ff 75 e8             	pushl  -0x18(%ebp)
  801bcc:	e8 4b fd ff ff       	call   80191c <free>
  801bd1:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801bd4:	b8 00 00 00 00       	mov    $0x0,%eax
  801bd9:	eb 03                	jmp    801bde <smalloc+0xa8>
	}
	return va;
  801bdb:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801bde:	c9                   	leave  
  801bdf:	c3                   	ret    

00801be0 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801be0:	55                   	push   %ebp
  801be1:	89 e5                	mov    %esp,%ebp
  801be3:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801be6:	e8 de f8 ff ff       	call   8014c9 <uheap_init>
	//==============================================================
	int size = 0;
  801beb:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801bf2:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf5:	83 ec 04             	sub    $0x4,%esp
  801bf8:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801bfb:	52                   	push   %edx
  801bfc:	ff 75 0c             	pushl  0xc(%ebp)
  801bff:	50                   	push   %eax
  801c00:	e8 be 02 00 00       	call   801ec3 <sys_get_share_info>
  801c05:	83 c4 10             	add    $0x10,%esp
  801c08:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801c0b:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801c0f:	75 07                	jne    801c18 <sget+0x38>
  801c11:	b8 00 00 00 00       	mov    $0x0,%eax
  801c16:	eb 6b                	jmp    801c83 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801c18:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801c1f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c22:	89 c2                	mov    %eax,%edx
  801c24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c27:	01 d0                	add    %edx,%eax
  801c29:	48                   	dec    %eax
  801c2a:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801c2d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c30:	ba 00 00 00 00       	mov    $0x0,%edx
  801c35:	f7 75 f0             	divl   -0x10(%ebp)
  801c38:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c3b:	29 d0                	sub    %edx,%eax
  801c3d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801c40:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c43:	83 ec 0c             	sub    $0xc,%esp
  801c46:	50                   	push   %eax
  801c47:	e8 8a fa ff ff       	call   8016d6 <malloc>
  801c4c:	83 c4 10             	add    $0x10,%esp
  801c4f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c52:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c56:	75 07                	jne    801c5f <sget+0x7f>
  801c58:	b8 00 00 00 00       	mov    $0x0,%eax
  801c5d:	eb 24                	jmp    801c83 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801c5f:	83 ec 08             	sub    $0x8,%esp
  801c62:	ff 75 e8             	pushl  -0x18(%ebp)
  801c65:	ff 75 f4             	pushl  -0xc(%ebp)
  801c68:	e8 74 02 00 00       	call   801ee1 <sys_get_shared_object>
  801c6d:	83 c4 10             	add    $0x10,%esp
  801c70:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801c73:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801c77:	75 05                	jne    801c7e <sget+0x9e>
  801c79:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c7c:	eb 05                	jmp    801c83 <sget+0xa3>
	else return NULL;
  801c7e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801c83:	c9                   	leave  
  801c84:	c3                   	ret    

00801c85 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801c85:	55                   	push   %ebp
  801c86:	89 e5                	mov    %esp,%ebp
  801c88:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801c8b:	83 ec 04             	sub    $0x4,%esp
  801c8e:	68 e8 35 80 00       	push   $0x8035e8
  801c93:	68 0b 01 00 00       	push   $0x10b
  801c98:	68 0c 36 80 00       	push   $0x80360c
  801c9d:	e8 0c 0f 00 00       	call   802bae <_panic>

00801ca2 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801ca2:	55                   	push   %ebp
  801ca3:	89 e5                	mov    %esp,%ebp
  801ca5:	57                   	push   %edi
  801ca6:	56                   	push   %esi
  801ca7:	53                   	push   %ebx
  801ca8:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801cab:	8b 45 08             	mov    0x8(%ebp),%eax
  801cae:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cb1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801cb4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801cb7:	8b 7d 18             	mov    0x18(%ebp),%edi
  801cba:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801cbd:	cd 30                	int    $0x30
  801cbf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801cc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801cc5:	83 c4 10             	add    $0x10,%esp
  801cc8:	5b                   	pop    %ebx
  801cc9:	5e                   	pop    %esi
  801cca:	5f                   	pop    %edi
  801ccb:	5d                   	pop    %ebp
  801ccc:	c3                   	ret    

00801ccd <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801ccd:	55                   	push   %ebp
  801cce:	89 e5                	mov    %esp,%ebp
  801cd0:	83 ec 04             	sub    $0x4,%esp
  801cd3:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801cd9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801cdc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce3:	6a 00                	push   $0x0
  801ce5:	51                   	push   %ecx
  801ce6:	52                   	push   %edx
  801ce7:	ff 75 0c             	pushl  0xc(%ebp)
  801cea:	50                   	push   %eax
  801ceb:	6a 00                	push   $0x0
  801ced:	e8 b0 ff ff ff       	call   801ca2 <syscall>
  801cf2:	83 c4 18             	add    $0x18,%esp
}
  801cf5:	90                   	nop
  801cf6:	c9                   	leave  
  801cf7:	c3                   	ret    

00801cf8 <sys_cgetc>:

int
sys_cgetc(void)
{
  801cf8:	55                   	push   %ebp
  801cf9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801cfb:	6a 00                	push   $0x0
  801cfd:	6a 00                	push   $0x0
  801cff:	6a 00                	push   $0x0
  801d01:	6a 00                	push   $0x0
  801d03:	6a 00                	push   $0x0
  801d05:	6a 02                	push   $0x2
  801d07:	e8 96 ff ff ff       	call   801ca2 <syscall>
  801d0c:	83 c4 18             	add    $0x18,%esp
}
  801d0f:	c9                   	leave  
  801d10:	c3                   	ret    

00801d11 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801d11:	55                   	push   %ebp
  801d12:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801d14:	6a 00                	push   $0x0
  801d16:	6a 00                	push   $0x0
  801d18:	6a 00                	push   $0x0
  801d1a:	6a 00                	push   $0x0
  801d1c:	6a 00                	push   $0x0
  801d1e:	6a 03                	push   $0x3
  801d20:	e8 7d ff ff ff       	call   801ca2 <syscall>
  801d25:	83 c4 18             	add    $0x18,%esp
}
  801d28:	90                   	nop
  801d29:	c9                   	leave  
  801d2a:	c3                   	ret    

00801d2b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801d2b:	55                   	push   %ebp
  801d2c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801d2e:	6a 00                	push   $0x0
  801d30:	6a 00                	push   $0x0
  801d32:	6a 00                	push   $0x0
  801d34:	6a 00                	push   $0x0
  801d36:	6a 00                	push   $0x0
  801d38:	6a 04                	push   $0x4
  801d3a:	e8 63 ff ff ff       	call   801ca2 <syscall>
  801d3f:	83 c4 18             	add    $0x18,%esp
}
  801d42:	90                   	nop
  801d43:	c9                   	leave  
  801d44:	c3                   	ret    

00801d45 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d45:	55                   	push   %ebp
  801d46:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d48:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4e:	6a 00                	push   $0x0
  801d50:	6a 00                	push   $0x0
  801d52:	6a 00                	push   $0x0
  801d54:	52                   	push   %edx
  801d55:	50                   	push   %eax
  801d56:	6a 08                	push   $0x8
  801d58:	e8 45 ff ff ff       	call   801ca2 <syscall>
  801d5d:	83 c4 18             	add    $0x18,%esp
}
  801d60:	c9                   	leave  
  801d61:	c3                   	ret    

00801d62 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d62:	55                   	push   %ebp
  801d63:	89 e5                	mov    %esp,%ebp
  801d65:	56                   	push   %esi
  801d66:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801d67:	8b 75 18             	mov    0x18(%ebp),%esi
  801d6a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d6d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d70:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d73:	8b 45 08             	mov    0x8(%ebp),%eax
  801d76:	56                   	push   %esi
  801d77:	53                   	push   %ebx
  801d78:	51                   	push   %ecx
  801d79:	52                   	push   %edx
  801d7a:	50                   	push   %eax
  801d7b:	6a 09                	push   $0x9
  801d7d:	e8 20 ff ff ff       	call   801ca2 <syscall>
  801d82:	83 c4 18             	add    $0x18,%esp
}
  801d85:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d88:	5b                   	pop    %ebx
  801d89:	5e                   	pop    %esi
  801d8a:	5d                   	pop    %ebp
  801d8b:	c3                   	ret    

00801d8c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801d8c:	55                   	push   %ebp
  801d8d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801d8f:	6a 00                	push   $0x0
  801d91:	6a 00                	push   $0x0
  801d93:	6a 00                	push   $0x0
  801d95:	6a 00                	push   $0x0
  801d97:	ff 75 08             	pushl  0x8(%ebp)
  801d9a:	6a 0a                	push   $0xa
  801d9c:	e8 01 ff ff ff       	call   801ca2 <syscall>
  801da1:	83 c4 18             	add    $0x18,%esp
}
  801da4:	c9                   	leave  
  801da5:	c3                   	ret    

00801da6 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801da6:	55                   	push   %ebp
  801da7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801da9:	6a 00                	push   $0x0
  801dab:	6a 00                	push   $0x0
  801dad:	6a 00                	push   $0x0
  801daf:	ff 75 0c             	pushl  0xc(%ebp)
  801db2:	ff 75 08             	pushl  0x8(%ebp)
  801db5:	6a 0b                	push   $0xb
  801db7:	e8 e6 fe ff ff       	call   801ca2 <syscall>
  801dbc:	83 c4 18             	add    $0x18,%esp
}
  801dbf:	c9                   	leave  
  801dc0:	c3                   	ret    

00801dc1 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801dc1:	55                   	push   %ebp
  801dc2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801dc4:	6a 00                	push   $0x0
  801dc6:	6a 00                	push   $0x0
  801dc8:	6a 00                	push   $0x0
  801dca:	6a 00                	push   $0x0
  801dcc:	6a 00                	push   $0x0
  801dce:	6a 0c                	push   $0xc
  801dd0:	e8 cd fe ff ff       	call   801ca2 <syscall>
  801dd5:	83 c4 18             	add    $0x18,%esp
}
  801dd8:	c9                   	leave  
  801dd9:	c3                   	ret    

00801dda <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801dda:	55                   	push   %ebp
  801ddb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ddd:	6a 00                	push   $0x0
  801ddf:	6a 00                	push   $0x0
  801de1:	6a 00                	push   $0x0
  801de3:	6a 00                	push   $0x0
  801de5:	6a 00                	push   $0x0
  801de7:	6a 0d                	push   $0xd
  801de9:	e8 b4 fe ff ff       	call   801ca2 <syscall>
  801dee:	83 c4 18             	add    $0x18,%esp
}
  801df1:	c9                   	leave  
  801df2:	c3                   	ret    

00801df3 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801df3:	55                   	push   %ebp
  801df4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801df6:	6a 00                	push   $0x0
  801df8:	6a 00                	push   $0x0
  801dfa:	6a 00                	push   $0x0
  801dfc:	6a 00                	push   $0x0
  801dfe:	6a 00                	push   $0x0
  801e00:	6a 0e                	push   $0xe
  801e02:	e8 9b fe ff ff       	call   801ca2 <syscall>
  801e07:	83 c4 18             	add    $0x18,%esp
}
  801e0a:	c9                   	leave  
  801e0b:	c3                   	ret    

00801e0c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801e0c:	55                   	push   %ebp
  801e0d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801e0f:	6a 00                	push   $0x0
  801e11:	6a 00                	push   $0x0
  801e13:	6a 00                	push   $0x0
  801e15:	6a 00                	push   $0x0
  801e17:	6a 00                	push   $0x0
  801e19:	6a 0f                	push   $0xf
  801e1b:	e8 82 fe ff ff       	call   801ca2 <syscall>
  801e20:	83 c4 18             	add    $0x18,%esp
}
  801e23:	c9                   	leave  
  801e24:	c3                   	ret    

00801e25 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801e25:	55                   	push   %ebp
  801e26:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801e28:	6a 00                	push   $0x0
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	6a 00                	push   $0x0
  801e30:	ff 75 08             	pushl  0x8(%ebp)
  801e33:	6a 10                	push   $0x10
  801e35:	e8 68 fe ff ff       	call   801ca2 <syscall>
  801e3a:	83 c4 18             	add    $0x18,%esp
}
  801e3d:	c9                   	leave  
  801e3e:	c3                   	ret    

00801e3f <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e3f:	55                   	push   %ebp
  801e40:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e42:	6a 00                	push   $0x0
  801e44:	6a 00                	push   $0x0
  801e46:	6a 00                	push   $0x0
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 00                	push   $0x0
  801e4c:	6a 11                	push   $0x11
  801e4e:	e8 4f fe ff ff       	call   801ca2 <syscall>
  801e53:	83 c4 18             	add    $0x18,%esp
}
  801e56:	90                   	nop
  801e57:	c9                   	leave  
  801e58:	c3                   	ret    

00801e59 <sys_cputc>:

void
sys_cputc(const char c)
{
  801e59:	55                   	push   %ebp
  801e5a:	89 e5                	mov    %esp,%ebp
  801e5c:	83 ec 04             	sub    $0x4,%esp
  801e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e62:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801e65:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e69:	6a 00                	push   $0x0
  801e6b:	6a 00                	push   $0x0
  801e6d:	6a 00                	push   $0x0
  801e6f:	6a 00                	push   $0x0
  801e71:	50                   	push   %eax
  801e72:	6a 01                	push   $0x1
  801e74:	e8 29 fe ff ff       	call   801ca2 <syscall>
  801e79:	83 c4 18             	add    $0x18,%esp
}
  801e7c:	90                   	nop
  801e7d:	c9                   	leave  
  801e7e:	c3                   	ret    

00801e7f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801e7f:	55                   	push   %ebp
  801e80:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801e82:	6a 00                	push   $0x0
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	6a 00                	push   $0x0
  801e8c:	6a 14                	push   $0x14
  801e8e:	e8 0f fe ff ff       	call   801ca2 <syscall>
  801e93:	83 c4 18             	add    $0x18,%esp
}
  801e96:	90                   	nop
  801e97:	c9                   	leave  
  801e98:	c3                   	ret    

00801e99 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801e99:	55                   	push   %ebp
  801e9a:	89 e5                	mov    %esp,%ebp
  801e9c:	83 ec 04             	sub    $0x4,%esp
  801e9f:	8b 45 10             	mov    0x10(%ebp),%eax
  801ea2:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801ea5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ea8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801eac:	8b 45 08             	mov    0x8(%ebp),%eax
  801eaf:	6a 00                	push   $0x0
  801eb1:	51                   	push   %ecx
  801eb2:	52                   	push   %edx
  801eb3:	ff 75 0c             	pushl  0xc(%ebp)
  801eb6:	50                   	push   %eax
  801eb7:	6a 15                	push   $0x15
  801eb9:	e8 e4 fd ff ff       	call   801ca2 <syscall>
  801ebe:	83 c4 18             	add    $0x18,%esp
}
  801ec1:	c9                   	leave  
  801ec2:	c3                   	ret    

00801ec3 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801ec3:	55                   	push   %ebp
  801ec4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801ec6:	8b 55 10             	mov    0x10(%ebp),%edx
  801ec9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ecc:	6a 00                	push   $0x0
  801ece:	6a 00                	push   $0x0
  801ed0:	52                   	push   %edx
  801ed1:	50                   	push   %eax
  801ed2:	ff 75 08             	pushl  0x8(%ebp)
  801ed5:	6a 16                	push   $0x16
  801ed7:	e8 c6 fd ff ff       	call   801ca2 <syscall>
  801edc:	83 c4 18             	add    $0x18,%esp
}
  801edf:	c9                   	leave  
  801ee0:	c3                   	ret    

00801ee1 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801ee1:	55                   	push   %ebp
  801ee2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ee4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  801eea:	6a 00                	push   $0x0
  801eec:	6a 00                	push   $0x0
  801eee:	6a 00                	push   $0x0
  801ef0:	52                   	push   %edx
  801ef1:	50                   	push   %eax
  801ef2:	6a 17                	push   $0x17
  801ef4:	e8 a9 fd ff ff       	call   801ca2 <syscall>
  801ef9:	83 c4 18             	add    $0x18,%esp
}
  801efc:	c9                   	leave  
  801efd:	c3                   	ret    

00801efe <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801efe:	55                   	push   %ebp
  801eff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f01:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f04:	8b 45 08             	mov    0x8(%ebp),%eax
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	6a 00                	push   $0x0
  801f0d:	52                   	push   %edx
  801f0e:	50                   	push   %eax
  801f0f:	6a 18                	push   $0x18
  801f11:	e8 8c fd ff ff       	call   801ca2 <syscall>
  801f16:	83 c4 18             	add    $0x18,%esp
}
  801f19:	c9                   	leave  
  801f1a:	c3                   	ret    

00801f1b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f1b:	55                   	push   %ebp
  801f1c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f21:	6a 00                	push   $0x0
  801f23:	ff 75 14             	pushl  0x14(%ebp)
  801f26:	ff 75 10             	pushl  0x10(%ebp)
  801f29:	ff 75 0c             	pushl  0xc(%ebp)
  801f2c:	50                   	push   %eax
  801f2d:	6a 19                	push   $0x19
  801f2f:	e8 6e fd ff ff       	call   801ca2 <syscall>
  801f34:	83 c4 18             	add    $0x18,%esp
}
  801f37:	c9                   	leave  
  801f38:	c3                   	ret    

00801f39 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f39:	55                   	push   %ebp
  801f3a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3f:	6a 00                	push   $0x0
  801f41:	6a 00                	push   $0x0
  801f43:	6a 00                	push   $0x0
  801f45:	6a 00                	push   $0x0
  801f47:	50                   	push   %eax
  801f48:	6a 1a                	push   $0x1a
  801f4a:	e8 53 fd ff ff       	call   801ca2 <syscall>
  801f4f:	83 c4 18             	add    $0x18,%esp
}
  801f52:	90                   	nop
  801f53:	c9                   	leave  
  801f54:	c3                   	ret    

00801f55 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f55:	55                   	push   %ebp
  801f56:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f58:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 00                	push   $0x0
  801f63:	50                   	push   %eax
  801f64:	6a 1b                	push   $0x1b
  801f66:	e8 37 fd ff ff       	call   801ca2 <syscall>
  801f6b:	83 c4 18             	add    $0x18,%esp
}
  801f6e:	c9                   	leave  
  801f6f:	c3                   	ret    

00801f70 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801f70:	55                   	push   %ebp
  801f71:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801f73:	6a 00                	push   $0x0
  801f75:	6a 00                	push   $0x0
  801f77:	6a 00                	push   $0x0
  801f79:	6a 00                	push   $0x0
  801f7b:	6a 00                	push   $0x0
  801f7d:	6a 05                	push   $0x5
  801f7f:	e8 1e fd ff ff       	call   801ca2 <syscall>
  801f84:	83 c4 18             	add    $0x18,%esp
}
  801f87:	c9                   	leave  
  801f88:	c3                   	ret    

00801f89 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801f89:	55                   	push   %ebp
  801f8a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801f8c:	6a 00                	push   $0x0
  801f8e:	6a 00                	push   $0x0
  801f90:	6a 00                	push   $0x0
  801f92:	6a 00                	push   $0x0
  801f94:	6a 00                	push   $0x0
  801f96:	6a 06                	push   $0x6
  801f98:	e8 05 fd ff ff       	call   801ca2 <syscall>
  801f9d:	83 c4 18             	add    $0x18,%esp
}
  801fa0:	c9                   	leave  
  801fa1:	c3                   	ret    

00801fa2 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801fa2:	55                   	push   %ebp
  801fa3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801fa5:	6a 00                	push   $0x0
  801fa7:	6a 00                	push   $0x0
  801fa9:	6a 00                	push   $0x0
  801fab:	6a 00                	push   $0x0
  801fad:	6a 00                	push   $0x0
  801faf:	6a 07                	push   $0x7
  801fb1:	e8 ec fc ff ff       	call   801ca2 <syscall>
  801fb6:	83 c4 18             	add    $0x18,%esp
}
  801fb9:	c9                   	leave  
  801fba:	c3                   	ret    

00801fbb <sys_exit_env>:


void sys_exit_env(void)
{
  801fbb:	55                   	push   %ebp
  801fbc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801fbe:	6a 00                	push   $0x0
  801fc0:	6a 00                	push   $0x0
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 00                	push   $0x0
  801fc6:	6a 00                	push   $0x0
  801fc8:	6a 1c                	push   $0x1c
  801fca:	e8 d3 fc ff ff       	call   801ca2 <syscall>
  801fcf:	83 c4 18             	add    $0x18,%esp
}
  801fd2:	90                   	nop
  801fd3:	c9                   	leave  
  801fd4:	c3                   	ret    

00801fd5 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801fd5:	55                   	push   %ebp
  801fd6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801fd8:	6a 00                	push   $0x0
  801fda:	6a 00                	push   $0x0
  801fdc:	ff 75 10             	pushl  0x10(%ebp)
  801fdf:	ff 75 0c             	pushl  0xc(%ebp)
  801fe2:	ff 75 08             	pushl  0x8(%ebp)
  801fe5:	6a 13                	push   $0x13
  801fe7:	e8 b6 fc ff ff       	call   801ca2 <syscall>
  801fec:	83 c4 18             	add    $0x18,%esp
	return ;
  801fef:	90                   	nop
}
  801ff0:	c9                   	leave  
  801ff1:	c3                   	ret    

00801ff2 <sys_rcr2>:
uint32 sys_rcr2()
{
  801ff2:	55                   	push   %ebp
  801ff3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801ff5:	6a 00                	push   $0x0
  801ff7:	6a 00                	push   $0x0
  801ff9:	6a 00                	push   $0x0
  801ffb:	6a 00                	push   $0x0
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 1e                	push   $0x1e
  802001:	e8 9c fc ff ff       	call   801ca2 <syscall>
  802006:	83 c4 18             	add    $0x18,%esp
}
  802009:	c9                   	leave  
  80200a:	c3                   	ret    

0080200b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80200b:	55                   	push   %ebp
  80200c:	89 e5                	mov    %esp,%ebp
  80200e:	83 ec 04             	sub    $0x4,%esp
  802011:	8b 45 08             	mov    0x8(%ebp),%eax
  802014:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802017:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80201b:	6a 00                	push   $0x0
  80201d:	6a 00                	push   $0x0
  80201f:	6a 00                	push   $0x0
  802021:	6a 00                	push   $0x0
  802023:	50                   	push   %eax
  802024:	6a 1f                	push   $0x1f
  802026:	e8 77 fc ff ff       	call   801ca2 <syscall>
  80202b:	83 c4 18             	add    $0x18,%esp
	return ;
  80202e:	90                   	nop
}
  80202f:	c9                   	leave  
  802030:	c3                   	ret    

00802031 <rsttst>:
void rsttst()
{
  802031:	55                   	push   %ebp
  802032:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802034:	6a 00                	push   $0x0
  802036:	6a 00                	push   $0x0
  802038:	6a 00                	push   $0x0
  80203a:	6a 00                	push   $0x0
  80203c:	6a 00                	push   $0x0
  80203e:	6a 21                	push   $0x21
  802040:	e8 5d fc ff ff       	call   801ca2 <syscall>
  802045:	83 c4 18             	add    $0x18,%esp
	return ;
  802048:	90                   	nop
}
  802049:	c9                   	leave  
  80204a:	c3                   	ret    

0080204b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80204b:	55                   	push   %ebp
  80204c:	89 e5                	mov    %esp,%ebp
  80204e:	83 ec 04             	sub    $0x4,%esp
  802051:	8b 45 14             	mov    0x14(%ebp),%eax
  802054:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802057:	8b 55 18             	mov    0x18(%ebp),%edx
  80205a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80205e:	52                   	push   %edx
  80205f:	50                   	push   %eax
  802060:	ff 75 10             	pushl  0x10(%ebp)
  802063:	ff 75 0c             	pushl  0xc(%ebp)
  802066:	ff 75 08             	pushl  0x8(%ebp)
  802069:	6a 20                	push   $0x20
  80206b:	e8 32 fc ff ff       	call   801ca2 <syscall>
  802070:	83 c4 18             	add    $0x18,%esp
	return ;
  802073:	90                   	nop
}
  802074:	c9                   	leave  
  802075:	c3                   	ret    

00802076 <chktst>:
void chktst(uint32 n)
{
  802076:	55                   	push   %ebp
  802077:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	6a 00                	push   $0x0
  80207f:	6a 00                	push   $0x0
  802081:	ff 75 08             	pushl  0x8(%ebp)
  802084:	6a 22                	push   $0x22
  802086:	e8 17 fc ff ff       	call   801ca2 <syscall>
  80208b:	83 c4 18             	add    $0x18,%esp
	return ;
  80208e:	90                   	nop
}
  80208f:	c9                   	leave  
  802090:	c3                   	ret    

00802091 <inctst>:

void inctst()
{
  802091:	55                   	push   %ebp
  802092:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802094:	6a 00                	push   $0x0
  802096:	6a 00                	push   $0x0
  802098:	6a 00                	push   $0x0
  80209a:	6a 00                	push   $0x0
  80209c:	6a 00                	push   $0x0
  80209e:	6a 23                	push   $0x23
  8020a0:	e8 fd fb ff ff       	call   801ca2 <syscall>
  8020a5:	83 c4 18             	add    $0x18,%esp
	return ;
  8020a8:	90                   	nop
}
  8020a9:	c9                   	leave  
  8020aa:	c3                   	ret    

008020ab <gettst>:
uint32 gettst()
{
  8020ab:	55                   	push   %ebp
  8020ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8020ae:	6a 00                	push   $0x0
  8020b0:	6a 00                	push   $0x0
  8020b2:	6a 00                	push   $0x0
  8020b4:	6a 00                	push   $0x0
  8020b6:	6a 00                	push   $0x0
  8020b8:	6a 24                	push   $0x24
  8020ba:	e8 e3 fb ff ff       	call   801ca2 <syscall>
  8020bf:	83 c4 18             	add    $0x18,%esp
}
  8020c2:	c9                   	leave  
  8020c3:	c3                   	ret    

008020c4 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8020c4:	55                   	push   %ebp
  8020c5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8020c7:	6a 00                	push   $0x0
  8020c9:	6a 00                	push   $0x0
  8020cb:	6a 00                	push   $0x0
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 00                	push   $0x0
  8020d1:	6a 25                	push   $0x25
  8020d3:	e8 ca fb ff ff       	call   801ca2 <syscall>
  8020d8:	83 c4 18             	add    $0x18,%esp
  8020db:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  8020e0:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  8020e5:	c9                   	leave  
  8020e6:	c3                   	ret    

008020e7 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8020e7:	55                   	push   %ebp
  8020e8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8020ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ed:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 00                	push   $0x0
  8020f6:	6a 00                	push   $0x0
  8020f8:	6a 00                	push   $0x0
  8020fa:	ff 75 08             	pushl  0x8(%ebp)
  8020fd:	6a 26                	push   $0x26
  8020ff:	e8 9e fb ff ff       	call   801ca2 <syscall>
  802104:	83 c4 18             	add    $0x18,%esp
	return ;
  802107:	90                   	nop
}
  802108:	c9                   	leave  
  802109:	c3                   	ret    

0080210a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80210a:	55                   	push   %ebp
  80210b:	89 e5                	mov    %esp,%ebp
  80210d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80210e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802111:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802114:	8b 55 0c             	mov    0xc(%ebp),%edx
  802117:	8b 45 08             	mov    0x8(%ebp),%eax
  80211a:	6a 00                	push   $0x0
  80211c:	53                   	push   %ebx
  80211d:	51                   	push   %ecx
  80211e:	52                   	push   %edx
  80211f:	50                   	push   %eax
  802120:	6a 27                	push   $0x27
  802122:	e8 7b fb ff ff       	call   801ca2 <syscall>
  802127:	83 c4 18             	add    $0x18,%esp
}
  80212a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80212d:	c9                   	leave  
  80212e:	c3                   	ret    

0080212f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80212f:	55                   	push   %ebp
  802130:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802132:	8b 55 0c             	mov    0xc(%ebp),%edx
  802135:	8b 45 08             	mov    0x8(%ebp),%eax
  802138:	6a 00                	push   $0x0
  80213a:	6a 00                	push   $0x0
  80213c:	6a 00                	push   $0x0
  80213e:	52                   	push   %edx
  80213f:	50                   	push   %eax
  802140:	6a 28                	push   $0x28
  802142:	e8 5b fb ff ff       	call   801ca2 <syscall>
  802147:	83 c4 18             	add    $0x18,%esp
}
  80214a:	c9                   	leave  
  80214b:	c3                   	ret    

0080214c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80214c:	55                   	push   %ebp
  80214d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80214f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802152:	8b 55 0c             	mov    0xc(%ebp),%edx
  802155:	8b 45 08             	mov    0x8(%ebp),%eax
  802158:	6a 00                	push   $0x0
  80215a:	51                   	push   %ecx
  80215b:	ff 75 10             	pushl  0x10(%ebp)
  80215e:	52                   	push   %edx
  80215f:	50                   	push   %eax
  802160:	6a 29                	push   $0x29
  802162:	e8 3b fb ff ff       	call   801ca2 <syscall>
  802167:	83 c4 18             	add    $0x18,%esp
}
  80216a:	c9                   	leave  
  80216b:	c3                   	ret    

0080216c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80216c:	55                   	push   %ebp
  80216d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80216f:	6a 00                	push   $0x0
  802171:	6a 00                	push   $0x0
  802173:	ff 75 10             	pushl  0x10(%ebp)
  802176:	ff 75 0c             	pushl  0xc(%ebp)
  802179:	ff 75 08             	pushl  0x8(%ebp)
  80217c:	6a 12                	push   $0x12
  80217e:	e8 1f fb ff ff       	call   801ca2 <syscall>
  802183:	83 c4 18             	add    $0x18,%esp
	return ;
  802186:	90                   	nop
}
  802187:	c9                   	leave  
  802188:	c3                   	ret    

00802189 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802189:	55                   	push   %ebp
  80218a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80218c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80218f:	8b 45 08             	mov    0x8(%ebp),%eax
  802192:	6a 00                	push   $0x0
  802194:	6a 00                	push   $0x0
  802196:	6a 00                	push   $0x0
  802198:	52                   	push   %edx
  802199:	50                   	push   %eax
  80219a:	6a 2a                	push   $0x2a
  80219c:	e8 01 fb ff ff       	call   801ca2 <syscall>
  8021a1:	83 c4 18             	add    $0x18,%esp
	return;
  8021a4:	90                   	nop
}
  8021a5:	c9                   	leave  
  8021a6:	c3                   	ret    

008021a7 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8021a7:	55                   	push   %ebp
  8021a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8021aa:	6a 00                	push   $0x0
  8021ac:	6a 00                	push   $0x0
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 00                	push   $0x0
  8021b2:	6a 00                	push   $0x0
  8021b4:	6a 2b                	push   $0x2b
  8021b6:	e8 e7 fa ff ff       	call   801ca2 <syscall>
  8021bb:	83 c4 18             	add    $0x18,%esp
}
  8021be:	c9                   	leave  
  8021bf:	c3                   	ret    

008021c0 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8021c0:	55                   	push   %ebp
  8021c1:	89 e5                	mov    %esp,%ebp
  8021c3:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8021c6:	83 ec 04             	sub    $0x4,%esp
  8021c9:	68 18 36 80 00       	push   $0x803618
  8021ce:	68 0a 01 00 00       	push   $0x10a
  8021d3:	68 28 36 80 00       	push   $0x803628
  8021d8:	e8 d1 09 00 00       	call   802bae <_panic>

008021dd <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8021dd:	55                   	push   %ebp
  8021de:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8021e0:	6a 00                	push   $0x0
  8021e2:	6a 00                	push   $0x0
  8021e4:	6a 00                	push   $0x0
  8021e6:	ff 75 0c             	pushl  0xc(%ebp)
  8021e9:	ff 75 08             	pushl  0x8(%ebp)
  8021ec:	6a 33                	push   $0x33
  8021ee:	e8 af fa ff ff       	call   801ca2 <syscall>
  8021f3:	83 c4 18             	add    $0x18,%esp
	return;
  8021f6:	90                   	nop
}
  8021f7:	c9                   	leave  
  8021f8:	c3                   	ret    

008021f9 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8021f9:	55                   	push   %ebp
  8021fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8021fc:	6a 00                	push   $0x0
  8021fe:	6a 00                	push   $0x0
  802200:	6a 00                	push   $0x0
  802202:	ff 75 0c             	pushl  0xc(%ebp)
  802205:	ff 75 08             	pushl  0x8(%ebp)
  802208:	6a 34                	push   $0x34
  80220a:	e8 93 fa ff ff       	call   801ca2 <syscall>
  80220f:	83 c4 18             	add    $0x18,%esp
	return ;
  802212:	90                   	nop
}
  802213:	c9                   	leave  
  802214:	c3                   	ret    

00802215 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802215:	55                   	push   %ebp
  802216:	89 e5                	mov    %esp,%ebp
  802218:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80221b:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802222:	eb 36                	jmp    80225a <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802224:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802227:	c1 e0 04             	shl    $0x4,%eax
  80222a:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80222f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802235:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802238:	c1 e0 04             	shl    $0x4,%eax
  80223b:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802240:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802246:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802249:	c1 e0 04             	shl    $0x4,%eax
  80224c:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802251:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802257:	ff 45 fc             	incl   -0x4(%ebp)
  80225a:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80225e:	7e c4                	jle    802224 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802260:	90                   	nop
  802261:	c9                   	leave  
  802262:	c3                   	ret    

00802263 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802263:	55                   	push   %ebp
  802264:	89 e5                	mov    %esp,%ebp
  802266:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802269:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802270:	eb 24                	jmp    802296 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802272:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802275:	c1 e0 04             	shl    $0x4,%eax
  802278:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80227d:	8b 00                	mov    (%eax),%eax
  80227f:	83 ec 04             	sub    $0x4,%esp
  802282:	50                   	push   %eax
  802283:	ff 75 f4             	pushl  -0xc(%ebp)
  802286:	68 38 36 80 00       	push   $0x803638
  80228b:	e8 54 e3 ff ff       	call   8005e4 <cprintf>
  802290:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802293:	ff 45 f4             	incl   -0xc(%ebp)
  802296:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80229a:	7e d6                	jle    802272 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80229c:	90                   	nop
  80229d:	c9                   	leave  
  80229e:	c3                   	ret    

0080229f <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80229f:	55                   	push   %ebp
  8022a0:	89 e5                	mov    %esp,%ebp
  8022a2:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8022a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a8:	83 e8 0a             	sub    $0xa,%eax
  8022ab:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8022ae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022b1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8022b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8022b7:	8a 00                	mov    (%eax),%al
  8022b9:	0f b6 c0             	movzbl %al,%eax
  8022bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8022bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c2:	ba 01 00 00 00       	mov    $0x1,%edx
  8022c7:	88 c1                	mov    %al,%cl
  8022c9:	d3 e2                	shl    %cl,%edx
  8022cb:	89 d0                	mov    %edx,%eax

}
  8022cd:	c9                   	leave  
  8022ce:	c3                   	ret    

008022cf <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8022cf:	55                   	push   %ebp
  8022d0:	89 e5                	mov    %esp,%ebp
  8022d2:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8022d5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022d9:	75 0a                	jne    8022e5 <alloc_block+0x16>
  8022db:	b8 00 00 00 00       	mov    $0x0,%eax
  8022e0:	e9 9e 04 00 00       	jmp    802783 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8022e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e8:	83 c0 0a             	add    $0xa,%eax
  8022eb:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8022ee:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8022f5:	eb 1e                	jmp    802315 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8022f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022fa:	ba 01 00 00 00       	mov    $0x1,%edx
  8022ff:	88 c1                	mov    %al,%cl
  802301:	d3 e2                	shl    %cl,%edx
  802303:	89 d0                	mov    %edx,%eax
  802305:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802308:	72 08                	jb     802312 <alloc_block+0x43>
			level=i;
  80230a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80230d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802310:	eb 09                	jmp    80231b <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802312:	ff 45 f0             	incl   -0x10(%ebp)
  802315:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802319:	7e dc                	jle    8022f7 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80231b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802322:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802325:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802328:	eb 23                	jmp    80234d <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80232a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80232d:	c1 e0 04             	shl    $0x4,%eax
  802330:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802335:	8b 00                	mov    (%eax),%eax
  802337:	85 c0                	test   %eax,%eax
  802339:	74 0f                	je     80234a <alloc_block+0x7b>
			found = 1;
  80233b:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802342:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802345:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802348:	eb 09                	jmp    802353 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80234a:	ff 45 e4             	incl   -0x1c(%ebp)
  80234d:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802351:	7e d7                	jle    80232a <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802353:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802357:	0f 85 4e 03 00 00    	jne    8026ab <alloc_block+0x3dc>

		void *address = create_buddy_space();
  80235d:	e8 f7 f2 ff ff       	call   801659 <create_buddy_space>
  802362:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802365:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802369:	75 0a                	jne    802375 <alloc_block+0xa6>
  80236b:	b8 00 00 00 00       	mov    $0x0,%eax
  802370:	e9 0e 04 00 00       	jmp    802783 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802375:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802378:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80237b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80237e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802381:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802384:	05 00 08 00 00       	add    $0x800,%eax
  802389:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80238c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80238f:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802392:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802395:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802399:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80239c:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80239f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023a2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8023a6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023a9:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8023ac:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8023b0:	75 14                	jne    8023c6 <alloc_block+0xf7>
  8023b2:	83 ec 04             	sub    $0x4,%esp
  8023b5:	68 48 36 80 00       	push   $0x803648
  8023ba:	6a 5a                	push   $0x5a
  8023bc:	68 6b 36 80 00       	push   $0x80366b
  8023c1:	e8 e8 07 00 00       	call   802bae <_panic>
  8023c6:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8023cc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023cf:	89 50 02             	mov    %edx,0x2(%eax)
  8023d2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023d5:	8b 40 02             	mov    0x2(%eax),%eax
  8023d8:	85 c0                	test   %eax,%eax
  8023da:	74 0d                	je     8023e9 <alloc_block+0x11a>
  8023dc:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8023e1:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8023e4:	89 50 06             	mov    %edx,0x6(%eax)
  8023e7:	eb 08                	jmp    8023f1 <alloc_block+0x122>
  8023e9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023ec:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8023f1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023f4:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8023f9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023fc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802403:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802408:	40                   	inc    %eax
  802409:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80240e:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802412:	75 14                	jne    802428 <alloc_block+0x159>
  802414:	83 ec 04             	sub    $0x4,%esp
  802417:	68 48 36 80 00       	push   $0x803648
  80241c:	6a 5b                	push   $0x5b
  80241e:	68 6b 36 80 00       	push   $0x80366b
  802423:	e8 86 07 00 00       	call   802bae <_panic>
  802428:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  80242e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802431:	89 50 02             	mov    %edx,0x2(%eax)
  802434:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802437:	8b 40 02             	mov    0x2(%eax),%eax
  80243a:	85 c0                	test   %eax,%eax
  80243c:	74 0d                	je     80244b <alloc_block+0x17c>
  80243e:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802443:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802446:	89 50 06             	mov    %edx,0x6(%eax)
  802449:	eb 08                	jmp    802453 <alloc_block+0x184>
  80244b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80244e:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802453:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802456:	a3 90 41 a0 00       	mov    %eax,0xa04190
  80245b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80245e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802465:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  80246a:	40                   	inc    %eax
  80246b:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802470:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802477:	e9 2f 02 00 00       	jmp    8026ab <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80247c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80247f:	c1 e0 04             	shl    $0x4,%eax
  802482:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802487:	8b 00                	mov    (%eax),%eax
  802489:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80248c:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802490:	75 14                	jne    8024a6 <alloc_block+0x1d7>
  802492:	83 ec 04             	sub    $0x4,%esp
  802495:	68 83 36 80 00       	push   $0x803683
  80249a:	6a 62                	push   $0x62
  80249c:	68 6b 36 80 00       	push   $0x80366b
  8024a1:	e8 08 07 00 00       	call   802bae <_panic>
  8024a6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024a9:	8b 40 02             	mov    0x2(%eax),%eax
  8024ac:	85 c0                	test   %eax,%eax
  8024ae:	74 11                	je     8024c1 <alloc_block+0x1f2>
  8024b0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024b3:	8b 40 02             	mov    0x2(%eax),%eax
  8024b6:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8024b9:	8b 52 06             	mov    0x6(%edx),%edx
  8024bc:	89 50 06             	mov    %edx,0x6(%eax)
  8024bf:	eb 14                	jmp    8024d5 <alloc_block+0x206>
  8024c1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024c4:	8b 40 06             	mov    0x6(%eax),%eax
  8024c7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8024ca:	c1 e2 04             	shl    $0x4,%edx
  8024cd:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8024d3:	89 02                	mov    %eax,(%edx)
  8024d5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024d8:	8b 40 06             	mov    0x6(%eax),%eax
  8024db:	85 c0                	test   %eax,%eax
  8024dd:	74 11                	je     8024f0 <alloc_block+0x221>
  8024df:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024e2:	8b 40 06             	mov    0x6(%eax),%eax
  8024e5:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8024e8:	8b 52 02             	mov    0x2(%edx),%edx
  8024eb:	89 50 02             	mov    %edx,0x2(%eax)
  8024ee:	eb 14                	jmp    802504 <alloc_block+0x235>
  8024f0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024f3:	8b 40 02             	mov    0x2(%eax),%eax
  8024f6:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8024f9:	c1 e2 04             	shl    $0x4,%edx
  8024fc:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802502:	89 02                	mov    %eax,(%edx)
  802504:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802507:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80250e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802511:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802518:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80251b:	c1 e0 04             	shl    $0x4,%eax
  80251e:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802523:	8b 00                	mov    (%eax),%eax
  802525:	8d 50 ff             	lea    -0x1(%eax),%edx
  802528:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80252b:	c1 e0 04             	shl    $0x4,%eax
  80252e:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802533:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802535:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802538:	48                   	dec    %eax
  802539:	ba 01 00 00 00       	mov    $0x1,%edx
  80253e:	88 c1                	mov    %al,%cl
  802540:	d3 e2                	shl    %cl,%edx
  802542:	89 d0                	mov    %edx,%eax
  802544:	89 c2                	mov    %eax,%edx
  802546:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802549:	31 d0                	xor    %edx,%eax
  80254b:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80254e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802551:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802554:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802557:	8d 50 ff             	lea    -0x1(%eax),%edx
  80255a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80255d:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80255f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802562:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802566:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802569:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  80256d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802570:	8d 50 ff             	lea    -0x1(%eax),%edx
  802573:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802576:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802578:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80257c:	75 14                	jne    802592 <alloc_block+0x2c3>
  80257e:	83 ec 04             	sub    $0x4,%esp
  802581:	68 48 36 80 00       	push   $0x803648
  802586:	6a 69                	push   $0x69
  802588:	68 6b 36 80 00       	push   $0x80366b
  80258d:	e8 1c 06 00 00       	call   802bae <_panic>
  802592:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802595:	48                   	dec    %eax
  802596:	c1 e0 04             	shl    $0x4,%eax
  802599:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80259e:	8b 10                	mov    (%eax),%edx
  8025a0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025a3:	89 50 02             	mov    %edx,0x2(%eax)
  8025a6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025a9:	8b 40 02             	mov    0x2(%eax),%eax
  8025ac:	85 c0                	test   %eax,%eax
  8025ae:	74 16                	je     8025c6 <alloc_block+0x2f7>
  8025b0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b3:	48                   	dec    %eax
  8025b4:	c1 e0 04             	shl    $0x4,%eax
  8025b7:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8025bc:	8b 00                	mov    (%eax),%eax
  8025be:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8025c1:	89 50 06             	mov    %edx,0x6(%eax)
  8025c4:	eb 12                	jmp    8025d8 <alloc_block+0x309>
  8025c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c9:	48                   	dec    %eax
  8025ca:	c1 e0 04             	shl    $0x4,%eax
  8025cd:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8025d3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025d6:	89 02                	mov    %eax,(%edx)
  8025d8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025db:	48                   	dec    %eax
  8025dc:	c1 e0 04             	shl    $0x4,%eax
  8025df:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8025e5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025e8:	89 02                	mov    %eax,(%edx)
  8025ea:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025ed:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f7:	48                   	dec    %eax
  8025f8:	89 c2                	mov    %eax,%edx
  8025fa:	c1 e2 04             	shl    $0x4,%edx
  8025fd:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802603:	8b 12                	mov    (%edx),%edx
  802605:	42                   	inc    %edx
  802606:	c1 e0 04             	shl    $0x4,%eax
  802609:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80260e:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802610:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802614:	75 14                	jne    80262a <alloc_block+0x35b>
  802616:	83 ec 04             	sub    $0x4,%esp
  802619:	68 48 36 80 00       	push   $0x803648
  80261e:	6a 6a                	push   $0x6a
  802620:	68 6b 36 80 00       	push   $0x80366b
  802625:	e8 84 05 00 00       	call   802bae <_panic>
  80262a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80262d:	48                   	dec    %eax
  80262e:	c1 e0 04             	shl    $0x4,%eax
  802631:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802636:	8b 10                	mov    (%eax),%edx
  802638:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80263b:	89 50 02             	mov    %edx,0x2(%eax)
  80263e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802641:	8b 40 02             	mov    0x2(%eax),%eax
  802644:	85 c0                	test   %eax,%eax
  802646:	74 16                	je     80265e <alloc_block+0x38f>
  802648:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80264b:	48                   	dec    %eax
  80264c:	c1 e0 04             	shl    $0x4,%eax
  80264f:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802654:	8b 00                	mov    (%eax),%eax
  802656:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802659:	89 50 06             	mov    %edx,0x6(%eax)
  80265c:	eb 12                	jmp    802670 <alloc_block+0x3a1>
  80265e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802661:	48                   	dec    %eax
  802662:	c1 e0 04             	shl    $0x4,%eax
  802665:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  80266b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80266e:	89 02                	mov    %eax,(%edx)
  802670:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802673:	48                   	dec    %eax
  802674:	c1 e0 04             	shl    $0x4,%eax
  802677:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  80267d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802680:	89 02                	mov    %eax,(%edx)
  802682:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802685:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80268c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268f:	48                   	dec    %eax
  802690:	89 c2                	mov    %eax,%edx
  802692:	c1 e2 04             	shl    $0x4,%edx
  802695:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80269b:	8b 12                	mov    (%edx),%edx
  80269d:	42                   	inc    %edx
  80269e:	c1 e0 04             	shl    $0x4,%eax
  8026a1:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8026a6:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8026a8:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8026ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ae:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8026b1:	0f 87 c5 fd ff ff    	ja     80247c <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8026b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026ba:	c1 e0 04             	shl    $0x4,%eax
  8026bd:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8026c2:	8b 00                	mov    (%eax),%eax
  8026c4:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8026c7:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8026cb:	75 14                	jne    8026e1 <alloc_block+0x412>
  8026cd:	83 ec 04             	sub    $0x4,%esp
  8026d0:	68 83 36 80 00       	push   $0x803683
  8026d5:	6a 6e                	push   $0x6e
  8026d7:	68 6b 36 80 00       	push   $0x80366b
  8026dc:	e8 cd 04 00 00       	call   802bae <_panic>
  8026e1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026e4:	8b 40 02             	mov    0x2(%eax),%eax
  8026e7:	85 c0                	test   %eax,%eax
  8026e9:	74 11                	je     8026fc <alloc_block+0x42d>
  8026eb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026ee:	8b 40 02             	mov    0x2(%eax),%eax
  8026f1:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8026f4:	8b 52 06             	mov    0x6(%edx),%edx
  8026f7:	89 50 06             	mov    %edx,0x6(%eax)
  8026fa:	eb 14                	jmp    802710 <alloc_block+0x441>
  8026fc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026ff:	8b 40 06             	mov    0x6(%eax),%eax
  802702:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802705:	c1 e2 04             	shl    $0x4,%edx
  802708:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  80270e:	89 02                	mov    %eax,(%edx)
  802710:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802713:	8b 40 06             	mov    0x6(%eax),%eax
  802716:	85 c0                	test   %eax,%eax
  802718:	74 11                	je     80272b <alloc_block+0x45c>
  80271a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80271d:	8b 40 06             	mov    0x6(%eax),%eax
  802720:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802723:	8b 52 02             	mov    0x2(%edx),%edx
  802726:	89 50 02             	mov    %edx,0x2(%eax)
  802729:	eb 14                	jmp    80273f <alloc_block+0x470>
  80272b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80272e:	8b 40 02             	mov    0x2(%eax),%eax
  802731:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802734:	c1 e2 04             	shl    $0x4,%edx
  802737:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  80273d:	89 02                	mov    %eax,(%edx)
  80273f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802742:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802749:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80274c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802753:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802756:	c1 e0 04             	shl    $0x4,%eax
  802759:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80275e:	8b 00                	mov    (%eax),%eax
  802760:	8d 50 ff             	lea    -0x1(%eax),%edx
  802763:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802766:	c1 e0 04             	shl    $0x4,%eax
  802769:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80276e:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802770:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802773:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802777:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80277a:	83 c0 0a             	add    $0xa,%eax
  80277d:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802780:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802783:	c9                   	leave  
  802784:	c3                   	ret    

00802785 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802785:	55                   	push   %ebp
  802786:	89 e5                	mov    %esp,%ebp
  802788:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80278b:	8b 45 08             	mov    0x8(%ebp),%eax
  80278e:	83 e8 0a             	sub    $0xa,%eax
  802791:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802794:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802797:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80279a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80279d:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8027a1:	e9 1a 01 00 00       	jmp    8028c0 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8027a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a9:	83 c0 0a             	add    $0xa,%eax
  8027ac:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8027af:	ff 75 ec             	pushl  -0x14(%ebp)
  8027b2:	e8 e8 fa ff ff       	call   80229f <get_block_size>
  8027b7:	83 c4 04             	add    $0x4,%esp
  8027ba:	33 45 f4             	xor    -0xc(%ebp),%eax
  8027bd:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8027c0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027c3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8027c6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027c9:	8a 40 01             	mov    0x1(%eax),%al
  8027cc:	3c 01                	cmp    $0x1,%al
  8027ce:	0f 85 f9 00 00 00    	jne    8028cd <free_block+0x148>
  8027d4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027d7:	8a 10                	mov    (%eax),%dl
  8027d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027dc:	8a 00                	mov    (%eax),%al
  8027de:	38 c2                	cmp    %al,%dl
  8027e0:	0f 85 e7 00 00 00    	jne    8028cd <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8027e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027e9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027ec:	73 06                	jae    8027f4 <free_block+0x6f>
  8027ee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8027f4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8027f8:	75 17                	jne    802811 <free_block+0x8c>
  8027fa:	83 ec 04             	sub    $0x4,%esp
  8027fd:	68 83 36 80 00       	push   $0x803683
  802802:	68 83 00 00 00       	push   $0x83
  802807:	68 6b 36 80 00       	push   $0x80366b
  80280c:	e8 9d 03 00 00       	call   802bae <_panic>
  802811:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802814:	8b 40 02             	mov    0x2(%eax),%eax
  802817:	85 c0                	test   %eax,%eax
  802819:	74 11                	je     80282c <free_block+0xa7>
  80281b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80281e:	8b 40 02             	mov    0x2(%eax),%eax
  802821:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802824:	8b 52 06             	mov    0x6(%edx),%edx
  802827:	89 50 06             	mov    %edx,0x6(%eax)
  80282a:	eb 19                	jmp    802845 <free_block+0xc0>
  80282c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80282f:	8a 00                	mov    (%eax),%al
  802831:	0f b6 d0             	movzbl %al,%edx
  802834:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802837:	8b 40 06             	mov    0x6(%eax),%eax
  80283a:	c1 e2 04             	shl    $0x4,%edx
  80283d:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802843:	89 02                	mov    %eax,(%edx)
  802845:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802848:	8b 40 06             	mov    0x6(%eax),%eax
  80284b:	85 c0                	test   %eax,%eax
  80284d:	74 11                	je     802860 <free_block+0xdb>
  80284f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802852:	8b 40 06             	mov    0x6(%eax),%eax
  802855:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802858:	8b 52 02             	mov    0x2(%edx),%edx
  80285b:	89 50 02             	mov    %edx,0x2(%eax)
  80285e:	eb 19                	jmp    802879 <free_block+0xf4>
  802860:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802863:	8a 00                	mov    (%eax),%al
  802865:	0f b6 d0             	movzbl %al,%edx
  802868:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80286b:	8b 40 02             	mov    0x2(%eax),%eax
  80286e:	c1 e2 04             	shl    $0x4,%edx
  802871:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802877:	89 02                	mov    %eax,(%edx)
  802879:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80287c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802883:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802886:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80288d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802890:	8a 00                	mov    (%eax),%al
  802892:	0f b6 c0             	movzbl %al,%eax
  802895:	89 c2                	mov    %eax,%edx
  802897:	c1 e2 04             	shl    $0x4,%edx
  80289a:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8028a0:	8b 12                	mov    (%edx),%edx
  8028a2:	4a                   	dec    %edx
  8028a3:	c1 e0 04             	shl    $0x4,%eax
  8028a6:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028ab:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8028ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8028b3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028b6:	8a 00                	mov    (%eax),%al
  8028b8:	8d 50 01             	lea    0x1(%eax),%edx
  8028bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028be:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8028c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c3:	8a 00                	mov    (%eax),%al
  8028c5:	3c 0b                	cmp    $0xb,%al
  8028c7:	0f 86 d9 fe ff ff    	jbe    8027a6 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8028cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d0:	8a 00                	mov    (%eax),%al
  8028d2:	3c 0b                	cmp    $0xb,%al
  8028d4:	76 1c                	jbe    8028f2 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028d9:	83 c0 0a             	add    $0xa,%eax
  8028dc:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8028df:	83 ec 0c             	sub    $0xc,%esp
  8028e2:	ff 75 e0             	pushl  -0x20(%ebp)
  8028e5:	e8 b9 ed ff ff       	call   8016a3 <delete_buddy_space>
  8028ea:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8028ed:	e9 af 00 00 00       	jmp    8029a1 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8028f2:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8028f6:	75 17                	jne    80290f <free_block+0x18a>
  8028f8:	83 ec 04             	sub    $0x4,%esp
  8028fb:	68 48 36 80 00       	push   $0x803648
  802900:	68 8d 00 00 00       	push   $0x8d
  802905:	68 6b 36 80 00       	push   $0x80366b
  80290a:	e8 9f 02 00 00       	call   802bae <_panic>
  80290f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802912:	8a 00                	mov    (%eax),%al
  802914:	0f b6 c0             	movzbl %al,%eax
  802917:	c1 e0 04             	shl    $0x4,%eax
  80291a:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80291f:	8b 10                	mov    (%eax),%edx
  802921:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802924:	89 50 02             	mov    %edx,0x2(%eax)
  802927:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80292a:	8b 40 02             	mov    0x2(%eax),%eax
  80292d:	85 c0                	test   %eax,%eax
  80292f:	74 1a                	je     80294b <free_block+0x1c6>
  802931:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802934:	8a 00                	mov    (%eax),%al
  802936:	0f b6 c0             	movzbl %al,%eax
  802939:	c1 e0 04             	shl    $0x4,%eax
  80293c:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802941:	8b 00                	mov    (%eax),%eax
  802943:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802946:	89 50 06             	mov    %edx,0x6(%eax)
  802949:	eb 16                	jmp    802961 <free_block+0x1dc>
  80294b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80294e:	8a 00                	mov    (%eax),%al
  802950:	0f b6 c0             	movzbl %al,%eax
  802953:	c1 e0 04             	shl    $0x4,%eax
  802956:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  80295c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80295f:	89 02                	mov    %eax,(%edx)
  802961:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802964:	8a 00                	mov    (%eax),%al
  802966:	0f b6 c0             	movzbl %al,%eax
  802969:	c1 e0 04             	shl    $0x4,%eax
  80296c:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802972:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802975:	89 02                	mov    %eax,(%edx)
  802977:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80297a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802981:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802984:	8a 00                	mov    (%eax),%al
  802986:	0f b6 c0             	movzbl %al,%eax
  802989:	89 c2                	mov    %eax,%edx
  80298b:	c1 e2 04             	shl    $0x4,%edx
  80298e:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802994:	8b 12                	mov    (%edx),%edx
  802996:	42                   	inc    %edx
  802997:	c1 e0 04             	shl    $0x4,%eax
  80299a:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80299f:	89 10                	mov    %edx,(%eax)
}
  8029a1:	90                   	nop
  8029a2:	c9                   	leave  
  8029a3:	c3                   	ret    

008029a4 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8029a4:	55                   	push   %ebp
  8029a5:	89 e5                	mov    %esp,%ebp
  8029a7:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8029aa:	83 ec 04             	sub    $0x4,%esp
  8029ad:	68 a4 36 80 00       	push   $0x8036a4
  8029b2:	68 9c 00 00 00       	push   $0x9c
  8029b7:	68 6b 36 80 00       	push   $0x80366b
  8029bc:	e8 ed 01 00 00       	call   802bae <_panic>

008029c1 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  8029c1:	55                   	push   %ebp
  8029c2:	89 e5                	mov    %esp,%ebp
  8029c4:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  8029c7:	83 ec 04             	sub    $0x4,%esp
  8029ca:	68 c8 36 80 00       	push   $0x8036c8
  8029cf:	6a 07                	push   $0x7
  8029d1:	68 f7 36 80 00       	push   $0x8036f7
  8029d6:	e8 d3 01 00 00       	call   802bae <_panic>

008029db <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  8029db:	55                   	push   %ebp
  8029dc:	89 e5                	mov    %esp,%ebp
  8029de:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  8029e1:	83 ec 04             	sub    $0x4,%esp
  8029e4:	68 08 37 80 00       	push   $0x803708
  8029e9:	6a 0b                	push   $0xb
  8029eb:	68 f7 36 80 00       	push   $0x8036f7
  8029f0:	e8 b9 01 00 00       	call   802bae <_panic>

008029f5 <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  8029f5:	55                   	push   %ebp
  8029f6:	89 e5                	mov    %esp,%ebp
  8029f8:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  8029fb:	83 ec 04             	sub    $0x4,%esp
  8029fe:	68 34 37 80 00       	push   $0x803734
  802a03:	6a 10                	push   $0x10
  802a05:	68 f7 36 80 00       	push   $0x8036f7
  802a0a:	e8 9f 01 00 00       	call   802bae <_panic>

00802a0f <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802a0f:	55                   	push   %ebp
  802a10:	89 e5                	mov    %esp,%ebp
  802a12:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802a15:	83 ec 04             	sub    $0x4,%esp
  802a18:	68 64 37 80 00       	push   $0x803764
  802a1d:	6a 15                	push   $0x15
  802a1f:	68 f7 36 80 00       	push   $0x8036f7
  802a24:	e8 85 01 00 00       	call   802bae <_panic>

00802a29 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802a29:	55                   	push   %ebp
  802a2a:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2f:	8b 40 10             	mov    0x10(%eax),%eax
}
  802a32:	5d                   	pop    %ebp
  802a33:	c3                   	ret    

00802a34 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  802a34:	55                   	push   %ebp
  802a35:	89 e5                	mov    %esp,%ebp
  802a37:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802a3a:	8b 55 08             	mov    0x8(%ebp),%edx
  802a3d:	89 d0                	mov    %edx,%eax
  802a3f:	c1 e0 02             	shl    $0x2,%eax
  802a42:	01 d0                	add    %edx,%eax
  802a44:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802a4b:	01 d0                	add    %edx,%eax
  802a4d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802a54:	01 d0                	add    %edx,%eax
  802a56:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802a5d:	01 d0                	add    %edx,%eax
  802a5f:	c1 e0 04             	shl    $0x4,%eax
  802a62:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  802a65:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802a6c:	0f 31                	rdtsc  
  802a6e:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802a71:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802a74:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a77:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a7a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a7d:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802a80:	eb 46                	jmp    802ac8 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802a82:	0f 31                	rdtsc  
  802a84:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802a87:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802a8a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a8d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802a90:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802a93:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  802a96:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802a99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a9c:	29 c2                	sub    %eax,%edx
  802a9e:	89 d0                	mov    %edx,%eax
  802aa0:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  802aa3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802aa6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aa9:	89 d1                	mov    %edx,%ecx
  802aab:	29 c1                	sub    %eax,%ecx
  802aad:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802ab0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ab3:	39 c2                	cmp    %eax,%edx
  802ab5:	0f 97 c0             	seta   %al
  802ab8:	0f b6 c0             	movzbl %al,%eax
  802abb:	29 c1                	sub    %eax,%ecx
  802abd:	89 c8                	mov    %ecx,%eax
  802abf:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  802ac2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ac5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802ac8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802acb:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802ace:	72 b2                	jb     802a82 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  802ad0:	90                   	nop
  802ad1:	c9                   	leave  
  802ad2:	c3                   	ret    

00802ad3 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  802ad3:	55                   	push   %ebp
  802ad4:	89 e5                	mov    %esp,%ebp
  802ad6:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  802ad9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  802ae0:	eb 03                	jmp    802ae5 <busy_wait+0x12>
  802ae2:	ff 45 fc             	incl   -0x4(%ebp)
  802ae5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ae8:	3b 45 08             	cmp    0x8(%ebp),%eax
  802aeb:	72 f5                	jb     802ae2 <busy_wait+0xf>
	return i;
  802aed:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802af0:	c9                   	leave  
  802af1:	c3                   	ret    

00802af2 <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802af2:	55                   	push   %ebp
  802af3:	89 e5                	mov    %esp,%ebp
  802af5:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802af8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802afc:	74 1c                	je     802b1a <init_uspinlock+0x28>
  802afe:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802b02:	74 16                	je     802b1a <init_uspinlock+0x28>
  802b04:	68 94 37 80 00       	push   $0x803794
  802b09:	68 b3 37 80 00       	push   $0x8037b3
  802b0e:	6a 15                	push   $0x15
  802b10:	68 c8 37 80 00       	push   $0x8037c8
  802b15:	e8 94 00 00 00       	call   802bae <_panic>
	strcpy(lk->name, name);
  802b1a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1d:	83 c0 04             	add    $0x4,%eax
  802b20:	83 ec 08             	sub    $0x8,%esp
  802b23:	ff 75 0c             	pushl  0xc(%ebp)
  802b26:	50                   	push   %eax
  802b27:	e8 e0 e1 ff ff       	call   800d0c <strcpy>
  802b2c:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802b2f:	b8 01 00 00 00       	mov    $0x1,%eax
  802b34:	2b 45 10             	sub    0x10(%ebp),%eax
  802b37:	89 c2                	mov    %eax,%edx
  802b39:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3c:	89 10                	mov    %edx,(%eax)
}
  802b3e:	90                   	nop
  802b3f:	c9                   	leave  
  802b40:	c3                   	ret    

00802b41 <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802b41:	55                   	push   %ebp
  802b42:	89 e5                	mov    %esp,%ebp
  802b44:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802b47:	90                   	nop
  802b48:	8b 45 08             	mov    0x8(%ebp),%eax
  802b4b:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802b4e:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802b55:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b58:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b5b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802b5e:	f0 87 02             	lock xchg %eax,(%edx)
  802b61:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802b64:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b67:	85 c0                	test   %eax,%eax
  802b69:	75 dd                	jne    802b48 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802b6b:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802b70:	90                   	nop
  802b71:	c9                   	leave  
  802b72:	c3                   	ret    

00802b73 <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802b73:	55                   	push   %ebp
  802b74:	89 e5                	mov    %esp,%ebp
  802b76:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802b79:	8b 45 08             	mov    0x8(%ebp),%eax
  802b7c:	8b 00                	mov    (%eax),%eax
  802b7e:	85 c0                	test   %eax,%eax
  802b80:	75 18                	jne    802b9a <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802b82:	8b 45 08             	mov    0x8(%ebp),%eax
  802b85:	83 c0 04             	add    $0x4,%eax
  802b88:	50                   	push   %eax
  802b89:	68 d8 37 80 00       	push   $0x8037d8
  802b8e:	6a 30                	push   $0x30
  802b90:	68 c8 37 80 00       	push   $0x8037c8
  802b95:	e8 14 00 00 00       	call   802bae <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802b9a:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802b9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba2:	8b 55 08             	mov    0x8(%ebp),%edx
  802ba5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802bab:	90                   	nop
  802bac:	c9                   	leave  
  802bad:	c3                   	ret    

00802bae <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802bae:	55                   	push   %ebp
  802baf:	89 e5                	mov    %esp,%ebp
  802bb1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802bb4:	8d 45 10             	lea    0x10(%ebp),%eax
  802bb7:	83 c0 04             	add    $0x4,%eax
  802bba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802bbd:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802bc2:	85 c0                	test   %eax,%eax
  802bc4:	74 16                	je     802bdc <_panic+0x2e>
		cprintf("%s: ", argv0);
  802bc6:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802bcb:	83 ec 08             	sub    $0x8,%esp
  802bce:	50                   	push   %eax
  802bcf:	68 f8 37 80 00       	push   $0x8037f8
  802bd4:	e8 0b da ff ff       	call   8005e4 <cprintf>
  802bd9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802bdc:	a1 04 40 80 00       	mov    0x804004,%eax
  802be1:	83 ec 0c             	sub    $0xc,%esp
  802be4:	ff 75 0c             	pushl  0xc(%ebp)
  802be7:	ff 75 08             	pushl  0x8(%ebp)
  802bea:	50                   	push   %eax
  802beb:	68 00 38 80 00       	push   $0x803800
  802bf0:	6a 74                	push   $0x74
  802bf2:	e8 1a da ff ff       	call   800611 <cprintf_colored>
  802bf7:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802bfa:	8b 45 10             	mov    0x10(%ebp),%eax
  802bfd:	83 ec 08             	sub    $0x8,%esp
  802c00:	ff 75 f4             	pushl  -0xc(%ebp)
  802c03:	50                   	push   %eax
  802c04:	e8 6c d9 ff ff       	call   800575 <vcprintf>
  802c09:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802c0c:	83 ec 08             	sub    $0x8,%esp
  802c0f:	6a 00                	push   $0x0
  802c11:	68 28 38 80 00       	push   $0x803828
  802c16:	e8 5a d9 ff ff       	call   800575 <vcprintf>
  802c1b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802c1e:	e8 d3 d8 ff ff       	call   8004f6 <exit>

	// should not return here
	while (1) ;
  802c23:	eb fe                	jmp    802c23 <_panic+0x75>

00802c25 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802c25:	55                   	push   %ebp
  802c26:	89 e5                	mov    %esp,%ebp
  802c28:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802c2b:	a1 20 40 80 00       	mov    0x804020,%eax
  802c30:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802c36:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c39:	39 c2                	cmp    %eax,%edx
  802c3b:	74 14                	je     802c51 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802c3d:	83 ec 04             	sub    $0x4,%esp
  802c40:	68 2c 38 80 00       	push   $0x80382c
  802c45:	6a 26                	push   $0x26
  802c47:	68 78 38 80 00       	push   $0x803878
  802c4c:	e8 5d ff ff ff       	call   802bae <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802c51:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802c58:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802c5f:	e9 c5 00 00 00       	jmp    802d29 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802c64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c67:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c6e:	8b 45 08             	mov    0x8(%ebp),%eax
  802c71:	01 d0                	add    %edx,%eax
  802c73:	8b 00                	mov    (%eax),%eax
  802c75:	85 c0                	test   %eax,%eax
  802c77:	75 08                	jne    802c81 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802c79:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802c7c:	e9 a5 00 00 00       	jmp    802d26 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802c81:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c88:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802c8f:	eb 69                	jmp    802cfa <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802c91:	a1 20 40 80 00       	mov    0x804020,%eax
  802c96:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802c9c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802c9f:	89 d0                	mov    %edx,%eax
  802ca1:	01 c0                	add    %eax,%eax
  802ca3:	01 d0                	add    %edx,%eax
  802ca5:	c1 e0 03             	shl    $0x3,%eax
  802ca8:	01 c8                	add    %ecx,%eax
  802caa:	8a 40 04             	mov    0x4(%eax),%al
  802cad:	84 c0                	test   %al,%al
  802caf:	75 46                	jne    802cf7 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802cb1:	a1 20 40 80 00       	mov    0x804020,%eax
  802cb6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802cbc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802cbf:	89 d0                	mov    %edx,%eax
  802cc1:	01 c0                	add    %eax,%eax
  802cc3:	01 d0                	add    %edx,%eax
  802cc5:	c1 e0 03             	shl    $0x3,%eax
  802cc8:	01 c8                	add    %ecx,%eax
  802cca:	8b 00                	mov    (%eax),%eax
  802ccc:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802ccf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cd2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802cd7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802cd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cdc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802ce3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce6:	01 c8                	add    %ecx,%eax
  802ce8:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802cea:	39 c2                	cmp    %eax,%edx
  802cec:	75 09                	jne    802cf7 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802cee:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802cf5:	eb 15                	jmp    802d0c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802cf7:	ff 45 e8             	incl   -0x18(%ebp)
  802cfa:	a1 20 40 80 00       	mov    0x804020,%eax
  802cff:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802d05:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d08:	39 c2                	cmp    %eax,%edx
  802d0a:	77 85                	ja     802c91 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802d0c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802d10:	75 14                	jne    802d26 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802d12:	83 ec 04             	sub    $0x4,%esp
  802d15:	68 84 38 80 00       	push   $0x803884
  802d1a:	6a 3a                	push   $0x3a
  802d1c:	68 78 38 80 00       	push   $0x803878
  802d21:	e8 88 fe ff ff       	call   802bae <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802d26:	ff 45 f0             	incl   -0x10(%ebp)
  802d29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d2c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802d2f:	0f 8c 2f ff ff ff    	jl     802c64 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802d35:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802d3c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802d43:	eb 26                	jmp    802d6b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802d45:	a1 20 40 80 00       	mov    0x804020,%eax
  802d4a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802d50:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802d53:	89 d0                	mov    %edx,%eax
  802d55:	01 c0                	add    %eax,%eax
  802d57:	01 d0                	add    %edx,%eax
  802d59:	c1 e0 03             	shl    $0x3,%eax
  802d5c:	01 c8                	add    %ecx,%eax
  802d5e:	8a 40 04             	mov    0x4(%eax),%al
  802d61:	3c 01                	cmp    $0x1,%al
  802d63:	75 03                	jne    802d68 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802d65:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802d68:	ff 45 e0             	incl   -0x20(%ebp)
  802d6b:	a1 20 40 80 00       	mov    0x804020,%eax
  802d70:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802d76:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d79:	39 c2                	cmp    %eax,%edx
  802d7b:	77 c8                	ja     802d45 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802d7d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d80:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802d83:	74 14                	je     802d99 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802d85:	83 ec 04             	sub    $0x4,%esp
  802d88:	68 d8 38 80 00       	push   $0x8038d8
  802d8d:	6a 44                	push   $0x44
  802d8f:	68 78 38 80 00       	push   $0x803878
  802d94:	e8 15 fe ff ff       	call   802bae <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802d99:	90                   	nop
  802d9a:	c9                   	leave  
  802d9b:	c3                   	ret    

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
