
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
  800048:	e8 5e 1e 00 00       	call   801eab <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 20 2f 80 00       	push   $0x802f20
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 0c 1b 00 00       	call   801b6c <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 22 2f 80 00       	push   $0x802f22
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 f6 1a 00 00       	call   801b6c <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int *finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 2b 2f 80 00       	push   $0x802f2b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 e0 1a 00 00       	call   801b6c <sget>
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
  8000a2:	68 39 2f 80 00       	push   $0x802f39
  8000a7:	ff 75 ec             	pushl  -0x14(%ebp)
  8000aa:	50                   	push   %eax
  8000ab:	e8 34 28 00 00       	call   8028e4 <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 3b 2f 80 00       	push   $0x802f3b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 1d 28 00 00       	call   8028e4 <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 44 2f 80 00       	push   $0x802f44
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 06 28 00 00       	call   8028e4 <get_semaphore>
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
  8000f0:	68 39 2f 80 00       	push   $0x802f39
  8000f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000f8:	e8 6f 1a 00 00       	call   801b6c <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 44 2f 80 00       	push   $0x802f44
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 59 1a 00 00       	call   801b6c <sget>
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
  80014d:	e8 eb 27 00 00       	call   80293d <env_sleep>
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
  800193:	e8 a5 27 00 00       	call   80293d <env_sleep>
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
  8001d7:	e8 61 27 00 00       	call   80293d <env_sleep>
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
  8001ef:	e8 24 27 00 00       	call   802918 <signal_semaphore>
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
  800209:	e8 6e 28 00 00       	call   802a7c <release_uspinlock>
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
  800221:	e8 f2 26 00 00       	call   802918 <signal_semaphore>
  800226:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800229:	83 ec 0c             	sub    $0xc,%esp
  80022c:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022f:	e8 ca 26 00 00       	call   8028fe <wait_semaphore>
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
  80024a:	e8 c9 26 00 00       	call   802918 <signal_semaphore>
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
  800264:	e8 e1 27 00 00       	call   802a4a <acquire_uspinlock>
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
  80027f:	e8 f8 27 00 00       	call   802a7c <release_uspinlock>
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
  800289:	e8 8c 19 00 00       	call   801c1a <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800291:	8b 00                	mov    (%eax),%eax
  800293:	8d 50 01             	lea    0x1(%eax),%edx
  800296:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800299:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029b:	e8 94 19 00 00       	call   801c34 <sys_unlock_cons>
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
  8002af:	e8 de 1b 00 00       	call   801e92 <sys_getenvindex>
  8002b4:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002b7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002ba:	89 d0                	mov    %edx,%eax
  8002bc:	c1 e0 03             	shl    $0x3,%eax
  8002bf:	01 d0                	add    %edx,%eax
  8002c1:	c1 e0 07             	shl    $0x7,%eax
  8002c4:	29 d0                	sub    %edx,%eax
  8002c6:	c1 e0 02             	shl    $0x2,%eax
  8002c9:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002ce:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002d3:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d8:	8a 40 10             	mov    0x10(%eax),%al
  8002db:	84 c0                	test   %al,%al
  8002dd:	74 0d                	je     8002ec <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002df:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e4:	83 c0 10             	add    $0x10,%eax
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
  800314:	0f 84 b7 01 00 00    	je     8004d1 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80031a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800320:	bb 94 30 80 00       	mov    $0x803094,%ebx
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
  800358:	e8 35 1d 00 00       	call   802092 <sys_utilities>
  80035d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800360:	e8 b5 18 00 00       	call   801c1a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800365:	83 ec 0c             	sub    $0xc,%esp
  800368:	68 70 2f 80 00       	push   $0x802f70
  80036d:	e8 71 02 00 00       	call   8005e3 <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800375:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800378:	85 c0                	test   %eax,%eax
  80037a:	74 58                	je     8003d4 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037c:	e8 2f 1d 00 00       	call   8020b0 <sys_get_optimal_num_faults>
  800381:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800384:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80038a:	bb f8 30 80 00       	mov    $0x8030f8,%ebx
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
  8003b7:	e8 d6 1c 00 00       	call   802092 <sys_utilities>
  8003bc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003bf:	83 ec 08             	sub    $0x8,%esp
  8003c2:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c5:	68 98 2f 80 00       	push   $0x802f98
  8003ca:	e8 14 02 00 00       	call   8005e3 <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
  8003d2:	eb 59                	jmp    80042d <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003d4:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d9:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8003df:	a1 20 40 80 00       	mov    0x804020,%eax
  8003e4:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  8003ea:	83 ec 04             	sub    $0x4,%esp
  8003ed:	52                   	push   %edx
  8003ee:	50                   	push   %eax
  8003ef:	68 bc 2f 80 00       	push   $0x802fbc
  8003f4:	e8 ea 01 00 00       	call   8005e3 <cprintf>
  8003f9:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003fc:	a1 20 40 80 00       	mov    0x804020,%eax
  800401:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800407:	a1 20 40 80 00       	mov    0x804020,%eax
  80040c:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  800412:	a1 20 40 80 00       	mov    0x804020,%eax
  800417:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80041d:	51                   	push   %ecx
  80041e:	52                   	push   %edx
  80041f:	50                   	push   %eax
  800420:	68 e4 2f 80 00       	push   $0x802fe4
  800425:	e8 b9 01 00 00       	call   8005e3 <cprintf>
  80042a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80042d:	a1 20 40 80 00       	mov    0x804020,%eax
  800432:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800438:	83 ec 08             	sub    $0x8,%esp
  80043b:	50                   	push   %eax
  80043c:	68 3c 30 80 00       	push   $0x80303c
  800441:	e8 9d 01 00 00       	call   8005e3 <cprintf>
  800446:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800449:	83 ec 0c             	sub    $0xc,%esp
  80044c:	68 50 30 80 00       	push   $0x803050
  800451:	e8 8d 01 00 00       	call   8005e3 <cprintf>
  800456:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800459:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800460:	eb 28                	jmp    80048a <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800462:	a1 20 40 80 00       	mov    0x804020,%eax
  800467:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80046a:	81 c2 74 04 00 00    	add    $0x474,%edx
  800470:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800473:	83 ec 04             	sub    $0x4,%esp
  800476:	50                   	push   %eax
  800477:	ff 75 e4             	pushl  -0x1c(%ebp)
  80047a:	68 67 30 80 00       	push   $0x803067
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
  80048e:	7e d2                	jle    800462 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800490:	83 ec 0c             	sub    $0xc,%esp
  800493:	68 76 30 80 00       	push   $0x803076
  800498:	e8 46 01 00 00       	call   8005e3 <cprintf>
  80049d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8004a0:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a5:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 7a 30 80 00       	push   $0x80307a
  8004b4:	e8 2a 01 00 00       	call   8005e3 <cprintf>
  8004b9:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004bc:	83 ec 0c             	sub    $0xc,%esp
  8004bf:	68 70 2f 80 00       	push   $0x802f70
  8004c4:	e8 1a 01 00 00       	call   8005e3 <cprintf>
  8004c9:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004cc:	e8 63 17 00 00       	call   801c34 <sys_unlock_cons>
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
  8004ea:	e8 6f 19 00 00       	call   801e5e <sys_destroy_env>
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
  8004fb:	e8 c4 19 00 00       	call   801ec4 <sys_exit_env>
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
  80054e:	e8 83 16 00 00       	call   801bd6 <sys_cputs>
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
  8005cc:	e8 05 16 00 00       	call   801bd6 <sys_cputs>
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
  80065b:	e8 ba 15 00 00       	call   801c1a <sys_lock_cons>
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
  80067b:	e8 b4 15 00 00       	call   801c34 <sys_unlock_cons>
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
  8006c5:	e8 de 25 00 00       	call   802ca8 <__udivdi3>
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
  800715:	e8 9e 26 00 00       	call   802db8 <__umoddi3>
  80071a:	83 c4 10             	add    $0x10,%esp
  80071d:	05 74 33 80 00       	add    $0x803374,%eax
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
  800870:	8b 04 85 98 33 80 00 	mov    0x803398(,%eax,4),%eax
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
  800951:	8b 34 9d e0 31 80 00 	mov    0x8031e0(,%ebx,4),%esi
  800958:	85 f6                	test   %esi,%esi
  80095a:	75 19                	jne    800975 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80095c:	53                   	push   %ebx
  80095d:	68 85 33 80 00       	push   $0x803385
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
  800976:	68 8e 33 80 00       	push   $0x80338e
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
  8009a3:	be 91 33 80 00       	mov    $0x803391,%esi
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
  8014d7:	e8 42 0c 00 00       	call   80211e <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014dc:	e8 ec 0a 00 00       	call   801fcd <sys_get_uheap_strategy>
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
  8016ff:	e8 d4 0a 00 00       	call   8021d8 <alloc_block>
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
  80184a:	e8 b3 08 00 00       	call   802102 <sys_allocate_user_mem>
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
  8018a7:	e8 56 08 00 00       	call   802102 <sys_allocate_user_mem>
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
  80190e:	e8 ef 07 00 00       	call   802102 <sys_allocate_user_mem>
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
  80196d:	e8 1c 0d 00 00       	call   80268e <free_block>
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
  801abb:	e8 26 06 00 00       	call   8020e6 <sys_free_user_mem>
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
  801b38:	83 ec 18             	sub    $0x18,%esp
  801b3b:	8b 45 10             	mov    0x10(%ebp),%eax
  801b3e:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801b41:	e8 82 f9 ff ff       	call   8014c8 <uheap_init>
	if (size == 0) return NULL ;
  801b46:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b4a:	75 07                	jne    801b53 <smalloc+0x1e>
  801b4c:	b8 00 00 00 00       	mov    $0x0,%eax
  801b51:	eb 17                	jmp    801b6a <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801b53:	83 ec 04             	sub    $0x4,%esp
  801b56:	68 08 35 80 00       	push   $0x803508
  801b5b:	68 e4 00 00 00       	push   $0xe4
  801b60:	68 2e 35 80 00       	push   $0x80352e
  801b65:	e8 4d 0f 00 00       	call   802ab7 <_panic>
}
  801b6a:	c9                   	leave  
  801b6b:	c3                   	ret    

00801b6c <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801b6c:	55                   	push   %ebp
  801b6d:	89 e5                	mov    %esp,%ebp
  801b6f:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801b72:	e8 51 f9 ff ff       	call   8014c8 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801b77:	83 ec 04             	sub    $0x4,%esp
  801b7a:	68 3c 35 80 00       	push   $0x80353c
  801b7f:	68 f4 00 00 00       	push   $0xf4
  801b84:	68 2e 35 80 00       	push   $0x80352e
  801b89:	e8 29 0f 00 00       	call   802ab7 <_panic>

00801b8e <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801b8e:	55                   	push   %ebp
  801b8f:	89 e5                	mov    %esp,%ebp
  801b91:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801b94:	83 ec 04             	sub    $0x4,%esp
  801b97:	68 60 35 80 00       	push   $0x803560
  801b9c:	68 03 01 00 00       	push   $0x103
  801ba1:	68 2e 35 80 00       	push   $0x80352e
  801ba6:	e8 0c 0f 00 00       	call   802ab7 <_panic>

00801bab <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801bab:	55                   	push   %ebp
  801bac:	89 e5                	mov    %esp,%ebp
  801bae:	57                   	push   %edi
  801baf:	56                   	push   %esi
  801bb0:	53                   	push   %ebx
  801bb1:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801bb4:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bba:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801bbd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801bc0:	8b 7d 18             	mov    0x18(%ebp),%edi
  801bc3:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801bc6:	cd 30                	int    $0x30
  801bc8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801bcb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801bce:	83 c4 10             	add    $0x10,%esp
  801bd1:	5b                   	pop    %ebx
  801bd2:	5e                   	pop    %esi
  801bd3:	5f                   	pop    %edi
  801bd4:	5d                   	pop    %ebp
  801bd5:	c3                   	ret    

00801bd6 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801bd6:	55                   	push   %ebp
  801bd7:	89 e5                	mov    %esp,%ebp
  801bd9:	83 ec 04             	sub    $0x4,%esp
  801bdc:	8b 45 10             	mov    0x10(%ebp),%eax
  801bdf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801be2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801be5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801be9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bec:	6a 00                	push   $0x0
  801bee:	51                   	push   %ecx
  801bef:	52                   	push   %edx
  801bf0:	ff 75 0c             	pushl  0xc(%ebp)
  801bf3:	50                   	push   %eax
  801bf4:	6a 00                	push   $0x0
  801bf6:	e8 b0 ff ff ff       	call   801bab <syscall>
  801bfb:	83 c4 18             	add    $0x18,%esp
}
  801bfe:	90                   	nop
  801bff:	c9                   	leave  
  801c00:	c3                   	ret    

00801c01 <sys_cgetc>:

int
sys_cgetc(void)
{
  801c01:	55                   	push   %ebp
  801c02:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801c04:	6a 00                	push   $0x0
  801c06:	6a 00                	push   $0x0
  801c08:	6a 00                	push   $0x0
  801c0a:	6a 00                	push   $0x0
  801c0c:	6a 00                	push   $0x0
  801c0e:	6a 02                	push   $0x2
  801c10:	e8 96 ff ff ff       	call   801bab <syscall>
  801c15:	83 c4 18             	add    $0x18,%esp
}
  801c18:	c9                   	leave  
  801c19:	c3                   	ret    

00801c1a <sys_lock_cons>:

void sys_lock_cons(void)
{
  801c1a:	55                   	push   %ebp
  801c1b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801c1d:	6a 00                	push   $0x0
  801c1f:	6a 00                	push   $0x0
  801c21:	6a 00                	push   $0x0
  801c23:	6a 00                	push   $0x0
  801c25:	6a 00                	push   $0x0
  801c27:	6a 03                	push   $0x3
  801c29:	e8 7d ff ff ff       	call   801bab <syscall>
  801c2e:	83 c4 18             	add    $0x18,%esp
}
  801c31:	90                   	nop
  801c32:	c9                   	leave  
  801c33:	c3                   	ret    

00801c34 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801c34:	55                   	push   %ebp
  801c35:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801c37:	6a 00                	push   $0x0
  801c39:	6a 00                	push   $0x0
  801c3b:	6a 00                	push   $0x0
  801c3d:	6a 00                	push   $0x0
  801c3f:	6a 00                	push   $0x0
  801c41:	6a 04                	push   $0x4
  801c43:	e8 63 ff ff ff       	call   801bab <syscall>
  801c48:	83 c4 18             	add    $0x18,%esp
}
  801c4b:	90                   	nop
  801c4c:	c9                   	leave  
  801c4d:	c3                   	ret    

00801c4e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801c4e:	55                   	push   %ebp
  801c4f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801c51:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c54:	8b 45 08             	mov    0x8(%ebp),%eax
  801c57:	6a 00                	push   $0x0
  801c59:	6a 00                	push   $0x0
  801c5b:	6a 00                	push   $0x0
  801c5d:	52                   	push   %edx
  801c5e:	50                   	push   %eax
  801c5f:	6a 08                	push   $0x8
  801c61:	e8 45 ff ff ff       	call   801bab <syscall>
  801c66:	83 c4 18             	add    $0x18,%esp
}
  801c69:	c9                   	leave  
  801c6a:	c3                   	ret    

00801c6b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801c6b:	55                   	push   %ebp
  801c6c:	89 e5                	mov    %esp,%ebp
  801c6e:	56                   	push   %esi
  801c6f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801c70:	8b 75 18             	mov    0x18(%ebp),%esi
  801c73:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c76:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c79:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c7c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c7f:	56                   	push   %esi
  801c80:	53                   	push   %ebx
  801c81:	51                   	push   %ecx
  801c82:	52                   	push   %edx
  801c83:	50                   	push   %eax
  801c84:	6a 09                	push   $0x9
  801c86:	e8 20 ff ff ff       	call   801bab <syscall>
  801c8b:	83 c4 18             	add    $0x18,%esp
}
  801c8e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801c91:	5b                   	pop    %ebx
  801c92:	5e                   	pop    %esi
  801c93:	5d                   	pop    %ebp
  801c94:	c3                   	ret    

00801c95 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801c95:	55                   	push   %ebp
  801c96:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801c98:	6a 00                	push   $0x0
  801c9a:	6a 00                	push   $0x0
  801c9c:	6a 00                	push   $0x0
  801c9e:	6a 00                	push   $0x0
  801ca0:	ff 75 08             	pushl  0x8(%ebp)
  801ca3:	6a 0a                	push   $0xa
  801ca5:	e8 01 ff ff ff       	call   801bab <syscall>
  801caa:	83 c4 18             	add    $0x18,%esp
}
  801cad:	c9                   	leave  
  801cae:	c3                   	ret    

00801caf <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801caf:	55                   	push   %ebp
  801cb0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801cb2:	6a 00                	push   $0x0
  801cb4:	6a 00                	push   $0x0
  801cb6:	6a 00                	push   $0x0
  801cb8:	ff 75 0c             	pushl  0xc(%ebp)
  801cbb:	ff 75 08             	pushl  0x8(%ebp)
  801cbe:	6a 0b                	push   $0xb
  801cc0:	e8 e6 fe ff ff       	call   801bab <syscall>
  801cc5:	83 c4 18             	add    $0x18,%esp
}
  801cc8:	c9                   	leave  
  801cc9:	c3                   	ret    

00801cca <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801cca:	55                   	push   %ebp
  801ccb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801ccd:	6a 00                	push   $0x0
  801ccf:	6a 00                	push   $0x0
  801cd1:	6a 00                	push   $0x0
  801cd3:	6a 00                	push   $0x0
  801cd5:	6a 00                	push   $0x0
  801cd7:	6a 0c                	push   $0xc
  801cd9:	e8 cd fe ff ff       	call   801bab <syscall>
  801cde:	83 c4 18             	add    $0x18,%esp
}
  801ce1:	c9                   	leave  
  801ce2:	c3                   	ret    

00801ce3 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801ce3:	55                   	push   %ebp
  801ce4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ce6:	6a 00                	push   $0x0
  801ce8:	6a 00                	push   $0x0
  801cea:	6a 00                	push   $0x0
  801cec:	6a 00                	push   $0x0
  801cee:	6a 00                	push   $0x0
  801cf0:	6a 0d                	push   $0xd
  801cf2:	e8 b4 fe ff ff       	call   801bab <syscall>
  801cf7:	83 c4 18             	add    $0x18,%esp
}
  801cfa:	c9                   	leave  
  801cfb:	c3                   	ret    

00801cfc <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801cfc:	55                   	push   %ebp
  801cfd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801cff:	6a 00                	push   $0x0
  801d01:	6a 00                	push   $0x0
  801d03:	6a 00                	push   $0x0
  801d05:	6a 00                	push   $0x0
  801d07:	6a 00                	push   $0x0
  801d09:	6a 0e                	push   $0xe
  801d0b:	e8 9b fe ff ff       	call   801bab <syscall>
  801d10:	83 c4 18             	add    $0x18,%esp
}
  801d13:	c9                   	leave  
  801d14:	c3                   	ret    

00801d15 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801d15:	55                   	push   %ebp
  801d16:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801d18:	6a 00                	push   $0x0
  801d1a:	6a 00                	push   $0x0
  801d1c:	6a 00                	push   $0x0
  801d1e:	6a 00                	push   $0x0
  801d20:	6a 00                	push   $0x0
  801d22:	6a 0f                	push   $0xf
  801d24:	e8 82 fe ff ff       	call   801bab <syscall>
  801d29:	83 c4 18             	add    $0x18,%esp
}
  801d2c:	c9                   	leave  
  801d2d:	c3                   	ret    

00801d2e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801d2e:	55                   	push   %ebp
  801d2f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801d31:	6a 00                	push   $0x0
  801d33:	6a 00                	push   $0x0
  801d35:	6a 00                	push   $0x0
  801d37:	6a 00                	push   $0x0
  801d39:	ff 75 08             	pushl  0x8(%ebp)
  801d3c:	6a 10                	push   $0x10
  801d3e:	e8 68 fe ff ff       	call   801bab <syscall>
  801d43:	83 c4 18             	add    $0x18,%esp
}
  801d46:	c9                   	leave  
  801d47:	c3                   	ret    

00801d48 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801d48:	55                   	push   %ebp
  801d49:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801d4b:	6a 00                	push   $0x0
  801d4d:	6a 00                	push   $0x0
  801d4f:	6a 00                	push   $0x0
  801d51:	6a 00                	push   $0x0
  801d53:	6a 00                	push   $0x0
  801d55:	6a 11                	push   $0x11
  801d57:	e8 4f fe ff ff       	call   801bab <syscall>
  801d5c:	83 c4 18             	add    $0x18,%esp
}
  801d5f:	90                   	nop
  801d60:	c9                   	leave  
  801d61:	c3                   	ret    

00801d62 <sys_cputc>:

void
sys_cputc(const char c)
{
  801d62:	55                   	push   %ebp
  801d63:	89 e5                	mov    %esp,%ebp
  801d65:	83 ec 04             	sub    $0x4,%esp
  801d68:	8b 45 08             	mov    0x8(%ebp),%eax
  801d6b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801d6e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801d72:	6a 00                	push   $0x0
  801d74:	6a 00                	push   $0x0
  801d76:	6a 00                	push   $0x0
  801d78:	6a 00                	push   $0x0
  801d7a:	50                   	push   %eax
  801d7b:	6a 01                	push   $0x1
  801d7d:	e8 29 fe ff ff       	call   801bab <syscall>
  801d82:	83 c4 18             	add    $0x18,%esp
}
  801d85:	90                   	nop
  801d86:	c9                   	leave  
  801d87:	c3                   	ret    

00801d88 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801d88:	55                   	push   %ebp
  801d89:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801d8b:	6a 00                	push   $0x0
  801d8d:	6a 00                	push   $0x0
  801d8f:	6a 00                	push   $0x0
  801d91:	6a 00                	push   $0x0
  801d93:	6a 00                	push   $0x0
  801d95:	6a 14                	push   $0x14
  801d97:	e8 0f fe ff ff       	call   801bab <syscall>
  801d9c:	83 c4 18             	add    $0x18,%esp
}
  801d9f:	90                   	nop
  801da0:	c9                   	leave  
  801da1:	c3                   	ret    

00801da2 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801da2:	55                   	push   %ebp
  801da3:	89 e5                	mov    %esp,%ebp
  801da5:	83 ec 04             	sub    $0x4,%esp
  801da8:	8b 45 10             	mov    0x10(%ebp),%eax
  801dab:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801dae:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801db1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801db5:	8b 45 08             	mov    0x8(%ebp),%eax
  801db8:	6a 00                	push   $0x0
  801dba:	51                   	push   %ecx
  801dbb:	52                   	push   %edx
  801dbc:	ff 75 0c             	pushl  0xc(%ebp)
  801dbf:	50                   	push   %eax
  801dc0:	6a 15                	push   $0x15
  801dc2:	e8 e4 fd ff ff       	call   801bab <syscall>
  801dc7:	83 c4 18             	add    $0x18,%esp
}
  801dca:	c9                   	leave  
  801dcb:	c3                   	ret    

00801dcc <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801dcc:	55                   	push   %ebp
  801dcd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801dcf:	8b 55 10             	mov    0x10(%ebp),%edx
  801dd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dd5:	6a 00                	push   $0x0
  801dd7:	6a 00                	push   $0x0
  801dd9:	52                   	push   %edx
  801dda:	50                   	push   %eax
  801ddb:	ff 75 08             	pushl  0x8(%ebp)
  801dde:	6a 16                	push   $0x16
  801de0:	e8 c6 fd ff ff       	call   801bab <syscall>
  801de5:	83 c4 18             	add    $0x18,%esp
}
  801de8:	c9                   	leave  
  801de9:	c3                   	ret    

00801dea <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801dea:	55                   	push   %ebp
  801deb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ded:	8b 55 0c             	mov    0xc(%ebp),%edx
  801df0:	8b 45 08             	mov    0x8(%ebp),%eax
  801df3:	6a 00                	push   $0x0
  801df5:	6a 00                	push   $0x0
  801df7:	6a 00                	push   $0x0
  801df9:	52                   	push   %edx
  801dfa:	50                   	push   %eax
  801dfb:	6a 17                	push   $0x17
  801dfd:	e8 a9 fd ff ff       	call   801bab <syscall>
  801e02:	83 c4 18             	add    $0x18,%esp
}
  801e05:	c9                   	leave  
  801e06:	c3                   	ret    

00801e07 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801e07:	55                   	push   %ebp
  801e08:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801e0a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e10:	6a 00                	push   $0x0
  801e12:	6a 00                	push   $0x0
  801e14:	6a 00                	push   $0x0
  801e16:	52                   	push   %edx
  801e17:	50                   	push   %eax
  801e18:	6a 18                	push   $0x18
  801e1a:	e8 8c fd ff ff       	call   801bab <syscall>
  801e1f:	83 c4 18             	add    $0x18,%esp
}
  801e22:	c9                   	leave  
  801e23:	c3                   	ret    

00801e24 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801e24:	55                   	push   %ebp
  801e25:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801e27:	8b 45 08             	mov    0x8(%ebp),%eax
  801e2a:	6a 00                	push   $0x0
  801e2c:	ff 75 14             	pushl  0x14(%ebp)
  801e2f:	ff 75 10             	pushl  0x10(%ebp)
  801e32:	ff 75 0c             	pushl  0xc(%ebp)
  801e35:	50                   	push   %eax
  801e36:	6a 19                	push   $0x19
  801e38:	e8 6e fd ff ff       	call   801bab <syscall>
  801e3d:	83 c4 18             	add    $0x18,%esp
}
  801e40:	c9                   	leave  
  801e41:	c3                   	ret    

00801e42 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801e42:	55                   	push   %ebp
  801e43:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801e45:	8b 45 08             	mov    0x8(%ebp),%eax
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 00                	push   $0x0
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 00                	push   $0x0
  801e50:	50                   	push   %eax
  801e51:	6a 1a                	push   $0x1a
  801e53:	e8 53 fd ff ff       	call   801bab <syscall>
  801e58:	83 c4 18             	add    $0x18,%esp
}
  801e5b:	90                   	nop
  801e5c:	c9                   	leave  
  801e5d:	c3                   	ret    

00801e5e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801e5e:	55                   	push   %ebp
  801e5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801e61:	8b 45 08             	mov    0x8(%ebp),%eax
  801e64:	6a 00                	push   $0x0
  801e66:	6a 00                	push   $0x0
  801e68:	6a 00                	push   $0x0
  801e6a:	6a 00                	push   $0x0
  801e6c:	50                   	push   %eax
  801e6d:	6a 1b                	push   $0x1b
  801e6f:	e8 37 fd ff ff       	call   801bab <syscall>
  801e74:	83 c4 18             	add    $0x18,%esp
}
  801e77:	c9                   	leave  
  801e78:	c3                   	ret    

00801e79 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801e79:	55                   	push   %ebp
  801e7a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801e7c:	6a 00                	push   $0x0
  801e7e:	6a 00                	push   $0x0
  801e80:	6a 00                	push   $0x0
  801e82:	6a 00                	push   $0x0
  801e84:	6a 00                	push   $0x0
  801e86:	6a 05                	push   $0x5
  801e88:	e8 1e fd ff ff       	call   801bab <syscall>
  801e8d:	83 c4 18             	add    $0x18,%esp
}
  801e90:	c9                   	leave  
  801e91:	c3                   	ret    

00801e92 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801e92:	55                   	push   %ebp
  801e93:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801e95:	6a 00                	push   $0x0
  801e97:	6a 00                	push   $0x0
  801e99:	6a 00                	push   $0x0
  801e9b:	6a 00                	push   $0x0
  801e9d:	6a 00                	push   $0x0
  801e9f:	6a 06                	push   $0x6
  801ea1:	e8 05 fd ff ff       	call   801bab <syscall>
  801ea6:	83 c4 18             	add    $0x18,%esp
}
  801ea9:	c9                   	leave  
  801eaa:	c3                   	ret    

00801eab <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801eab:	55                   	push   %ebp
  801eac:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801eae:	6a 00                	push   $0x0
  801eb0:	6a 00                	push   $0x0
  801eb2:	6a 00                	push   $0x0
  801eb4:	6a 00                	push   $0x0
  801eb6:	6a 00                	push   $0x0
  801eb8:	6a 07                	push   $0x7
  801eba:	e8 ec fc ff ff       	call   801bab <syscall>
  801ebf:	83 c4 18             	add    $0x18,%esp
}
  801ec2:	c9                   	leave  
  801ec3:	c3                   	ret    

00801ec4 <sys_exit_env>:


void sys_exit_env(void)
{
  801ec4:	55                   	push   %ebp
  801ec5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801ec7:	6a 00                	push   $0x0
  801ec9:	6a 00                	push   $0x0
  801ecb:	6a 00                	push   $0x0
  801ecd:	6a 00                	push   $0x0
  801ecf:	6a 00                	push   $0x0
  801ed1:	6a 1c                	push   $0x1c
  801ed3:	e8 d3 fc ff ff       	call   801bab <syscall>
  801ed8:	83 c4 18             	add    $0x18,%esp
}
  801edb:	90                   	nop
  801edc:	c9                   	leave  
  801edd:	c3                   	ret    

00801ede <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801ede:	55                   	push   %ebp
  801edf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801ee1:	6a 00                	push   $0x0
  801ee3:	6a 00                	push   $0x0
  801ee5:	ff 75 10             	pushl  0x10(%ebp)
  801ee8:	ff 75 0c             	pushl  0xc(%ebp)
  801eeb:	ff 75 08             	pushl  0x8(%ebp)
  801eee:	6a 13                	push   $0x13
  801ef0:	e8 b6 fc ff ff       	call   801bab <syscall>
  801ef5:	83 c4 18             	add    $0x18,%esp
	return ;
  801ef8:	90                   	nop
}
  801ef9:	c9                   	leave  
  801efa:	c3                   	ret    

00801efb <sys_rcr2>:
uint32 sys_rcr2()
{
  801efb:	55                   	push   %ebp
  801efc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801efe:	6a 00                	push   $0x0
  801f00:	6a 00                	push   $0x0
  801f02:	6a 00                	push   $0x0
  801f04:	6a 00                	push   $0x0
  801f06:	6a 00                	push   $0x0
  801f08:	6a 1e                	push   $0x1e
  801f0a:	e8 9c fc ff ff       	call   801bab <syscall>
  801f0f:	83 c4 18             	add    $0x18,%esp
}
  801f12:	c9                   	leave  
  801f13:	c3                   	ret    

00801f14 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801f14:	55                   	push   %ebp
  801f15:	89 e5                	mov    %esp,%ebp
  801f17:	83 ec 04             	sub    $0x4,%esp
  801f1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801f20:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801f24:	6a 00                	push   $0x0
  801f26:	6a 00                	push   $0x0
  801f28:	6a 00                	push   $0x0
  801f2a:	6a 00                	push   $0x0
  801f2c:	50                   	push   %eax
  801f2d:	6a 1f                	push   $0x1f
  801f2f:	e8 77 fc ff ff       	call   801bab <syscall>
  801f34:	83 c4 18             	add    $0x18,%esp
	return ;
  801f37:	90                   	nop
}
  801f38:	c9                   	leave  
  801f39:	c3                   	ret    

00801f3a <rsttst>:
void rsttst()
{
  801f3a:	55                   	push   %ebp
  801f3b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 00                	push   $0x0
  801f41:	6a 00                	push   $0x0
  801f43:	6a 00                	push   $0x0
  801f45:	6a 00                	push   $0x0
  801f47:	6a 21                	push   $0x21
  801f49:	e8 5d fc ff ff       	call   801bab <syscall>
  801f4e:	83 c4 18             	add    $0x18,%esp
	return ;
  801f51:	90                   	nop
}
  801f52:	c9                   	leave  
  801f53:	c3                   	ret    

00801f54 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801f54:	55                   	push   %ebp
  801f55:	89 e5                	mov    %esp,%ebp
  801f57:	83 ec 04             	sub    $0x4,%esp
  801f5a:	8b 45 14             	mov    0x14(%ebp),%eax
  801f5d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801f60:	8b 55 18             	mov    0x18(%ebp),%edx
  801f63:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f67:	52                   	push   %edx
  801f68:	50                   	push   %eax
  801f69:	ff 75 10             	pushl  0x10(%ebp)
  801f6c:	ff 75 0c             	pushl  0xc(%ebp)
  801f6f:	ff 75 08             	pushl  0x8(%ebp)
  801f72:	6a 20                	push   $0x20
  801f74:	e8 32 fc ff ff       	call   801bab <syscall>
  801f79:	83 c4 18             	add    $0x18,%esp
	return ;
  801f7c:	90                   	nop
}
  801f7d:	c9                   	leave  
  801f7e:	c3                   	ret    

00801f7f <chktst>:
void chktst(uint32 n)
{
  801f7f:	55                   	push   %ebp
  801f80:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801f82:	6a 00                	push   $0x0
  801f84:	6a 00                	push   $0x0
  801f86:	6a 00                	push   $0x0
  801f88:	6a 00                	push   $0x0
  801f8a:	ff 75 08             	pushl  0x8(%ebp)
  801f8d:	6a 22                	push   $0x22
  801f8f:	e8 17 fc ff ff       	call   801bab <syscall>
  801f94:	83 c4 18             	add    $0x18,%esp
	return ;
  801f97:	90                   	nop
}
  801f98:	c9                   	leave  
  801f99:	c3                   	ret    

00801f9a <inctst>:

void inctst()
{
  801f9a:	55                   	push   %ebp
  801f9b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801f9d:	6a 00                	push   $0x0
  801f9f:	6a 00                	push   $0x0
  801fa1:	6a 00                	push   $0x0
  801fa3:	6a 00                	push   $0x0
  801fa5:	6a 00                	push   $0x0
  801fa7:	6a 23                	push   $0x23
  801fa9:	e8 fd fb ff ff       	call   801bab <syscall>
  801fae:	83 c4 18             	add    $0x18,%esp
	return ;
  801fb1:	90                   	nop
}
  801fb2:	c9                   	leave  
  801fb3:	c3                   	ret    

00801fb4 <gettst>:
uint32 gettst()
{
  801fb4:	55                   	push   %ebp
  801fb5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801fb7:	6a 00                	push   $0x0
  801fb9:	6a 00                	push   $0x0
  801fbb:	6a 00                	push   $0x0
  801fbd:	6a 00                	push   $0x0
  801fbf:	6a 00                	push   $0x0
  801fc1:	6a 24                	push   $0x24
  801fc3:	e8 e3 fb ff ff       	call   801bab <syscall>
  801fc8:	83 c4 18             	add    $0x18,%esp
}
  801fcb:	c9                   	leave  
  801fcc:	c3                   	ret    

00801fcd <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801fcd:	55                   	push   %ebp
  801fce:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801fd0:	6a 00                	push   $0x0
  801fd2:	6a 00                	push   $0x0
  801fd4:	6a 00                	push   $0x0
  801fd6:	6a 00                	push   $0x0
  801fd8:	6a 00                	push   $0x0
  801fda:	6a 25                	push   $0x25
  801fdc:	e8 ca fb ff ff       	call   801bab <syscall>
  801fe1:	83 c4 18             	add    $0x18,%esp
  801fe4:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  801fe9:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  801fee:	c9                   	leave  
  801fef:	c3                   	ret    

00801ff0 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801ff0:	55                   	push   %ebp
  801ff1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801ff3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff6:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801ffb:	6a 00                	push   $0x0
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 00                	push   $0x0
  802001:	6a 00                	push   $0x0
  802003:	ff 75 08             	pushl  0x8(%ebp)
  802006:	6a 26                	push   $0x26
  802008:	e8 9e fb ff ff       	call   801bab <syscall>
  80200d:	83 c4 18             	add    $0x18,%esp
	return ;
  802010:	90                   	nop
}
  802011:	c9                   	leave  
  802012:	c3                   	ret    

00802013 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802013:	55                   	push   %ebp
  802014:	89 e5                	mov    %esp,%ebp
  802016:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802017:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80201a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80201d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802020:	8b 45 08             	mov    0x8(%ebp),%eax
  802023:	6a 00                	push   $0x0
  802025:	53                   	push   %ebx
  802026:	51                   	push   %ecx
  802027:	52                   	push   %edx
  802028:	50                   	push   %eax
  802029:	6a 27                	push   $0x27
  80202b:	e8 7b fb ff ff       	call   801bab <syscall>
  802030:	83 c4 18             	add    $0x18,%esp
}
  802033:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802036:	c9                   	leave  
  802037:	c3                   	ret    

00802038 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802038:	55                   	push   %ebp
  802039:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80203b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80203e:	8b 45 08             	mov    0x8(%ebp),%eax
  802041:	6a 00                	push   $0x0
  802043:	6a 00                	push   $0x0
  802045:	6a 00                	push   $0x0
  802047:	52                   	push   %edx
  802048:	50                   	push   %eax
  802049:	6a 28                	push   $0x28
  80204b:	e8 5b fb ff ff       	call   801bab <syscall>
  802050:	83 c4 18             	add    $0x18,%esp
}
  802053:	c9                   	leave  
  802054:	c3                   	ret    

00802055 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802055:	55                   	push   %ebp
  802056:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802058:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80205b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80205e:	8b 45 08             	mov    0x8(%ebp),%eax
  802061:	6a 00                	push   $0x0
  802063:	51                   	push   %ecx
  802064:	ff 75 10             	pushl  0x10(%ebp)
  802067:	52                   	push   %edx
  802068:	50                   	push   %eax
  802069:	6a 29                	push   $0x29
  80206b:	e8 3b fb ff ff       	call   801bab <syscall>
  802070:	83 c4 18             	add    $0x18,%esp
}
  802073:	c9                   	leave  
  802074:	c3                   	ret    

00802075 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802075:	55                   	push   %ebp
  802076:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802078:	6a 00                	push   $0x0
  80207a:	6a 00                	push   $0x0
  80207c:	ff 75 10             	pushl  0x10(%ebp)
  80207f:	ff 75 0c             	pushl  0xc(%ebp)
  802082:	ff 75 08             	pushl  0x8(%ebp)
  802085:	6a 12                	push   $0x12
  802087:	e8 1f fb ff ff       	call   801bab <syscall>
  80208c:	83 c4 18             	add    $0x18,%esp
	return ;
  80208f:	90                   	nop
}
  802090:	c9                   	leave  
  802091:	c3                   	ret    

00802092 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802092:	55                   	push   %ebp
  802093:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802095:	8b 55 0c             	mov    0xc(%ebp),%edx
  802098:	8b 45 08             	mov    0x8(%ebp),%eax
  80209b:	6a 00                	push   $0x0
  80209d:	6a 00                	push   $0x0
  80209f:	6a 00                	push   $0x0
  8020a1:	52                   	push   %edx
  8020a2:	50                   	push   %eax
  8020a3:	6a 2a                	push   $0x2a
  8020a5:	e8 01 fb ff ff       	call   801bab <syscall>
  8020aa:	83 c4 18             	add    $0x18,%esp
	return;
  8020ad:	90                   	nop
}
  8020ae:	c9                   	leave  
  8020af:	c3                   	ret    

008020b0 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8020b0:	55                   	push   %ebp
  8020b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 00                	push   $0x0
  8020b9:	6a 00                	push   $0x0
  8020bb:	6a 00                	push   $0x0
  8020bd:	6a 2b                	push   $0x2b
  8020bf:	e8 e7 fa ff ff       	call   801bab <syscall>
  8020c4:	83 c4 18             	add    $0x18,%esp
}
  8020c7:	c9                   	leave  
  8020c8:	c3                   	ret    

008020c9 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8020c9:	55                   	push   %ebp
  8020ca:	89 e5                	mov    %esp,%ebp
  8020cc:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8020cf:	83 ec 04             	sub    $0x4,%esp
  8020d2:	68 84 35 80 00       	push   $0x803584
  8020d7:	68 0a 01 00 00       	push   $0x10a
  8020dc:	68 94 35 80 00       	push   $0x803594
  8020e1:	e8 d1 09 00 00       	call   802ab7 <_panic>

008020e6 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8020e6:	55                   	push   %ebp
  8020e7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8020e9:	6a 00                	push   $0x0
  8020eb:	6a 00                	push   $0x0
  8020ed:	6a 00                	push   $0x0
  8020ef:	ff 75 0c             	pushl  0xc(%ebp)
  8020f2:	ff 75 08             	pushl  0x8(%ebp)
  8020f5:	6a 33                	push   $0x33
  8020f7:	e8 af fa ff ff       	call   801bab <syscall>
  8020fc:	83 c4 18             	add    $0x18,%esp
	return;
  8020ff:	90                   	nop
}
  802100:	c9                   	leave  
  802101:	c3                   	ret    

00802102 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802102:	55                   	push   %ebp
  802103:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802105:	6a 00                	push   $0x0
  802107:	6a 00                	push   $0x0
  802109:	6a 00                	push   $0x0
  80210b:	ff 75 0c             	pushl  0xc(%ebp)
  80210e:	ff 75 08             	pushl  0x8(%ebp)
  802111:	6a 34                	push   $0x34
  802113:	e8 93 fa ff ff       	call   801bab <syscall>
  802118:	83 c4 18             	add    $0x18,%esp
	return ;
  80211b:	90                   	nop
}
  80211c:	c9                   	leave  
  80211d:	c3                   	ret    

0080211e <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80211e:	55                   	push   %ebp
  80211f:	89 e5                	mov    %esp,%ebp
  802121:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802124:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80212b:	eb 36                	jmp    802163 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80212d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802130:	c1 e0 04             	shl    $0x4,%eax
  802133:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802138:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80213e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802141:	c1 e0 04             	shl    $0x4,%eax
  802144:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802149:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80214f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802152:	c1 e0 04             	shl    $0x4,%eax
  802155:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80215a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802160:	ff 45 fc             	incl   -0x4(%ebp)
  802163:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802167:	7e c4                	jle    80212d <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802169:	90                   	nop
  80216a:	c9                   	leave  
  80216b:	c3                   	ret    

0080216c <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80216c:	55                   	push   %ebp
  80216d:	89 e5                	mov    %esp,%ebp
  80216f:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802172:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802179:	eb 24                	jmp    80219f <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80217b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80217e:	c1 e0 04             	shl    $0x4,%eax
  802181:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802186:	8b 00                	mov    (%eax),%eax
  802188:	83 ec 04             	sub    $0x4,%esp
  80218b:	50                   	push   %eax
  80218c:	ff 75 f4             	pushl  -0xc(%ebp)
  80218f:	68 a4 35 80 00       	push   $0x8035a4
  802194:	e8 4a e4 ff ff       	call   8005e3 <cprintf>
  802199:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80219c:	ff 45 f4             	incl   -0xc(%ebp)
  80219f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8021a3:	7e d6                	jle    80217b <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8021a5:	90                   	nop
  8021a6:	c9                   	leave  
  8021a7:	c3                   	ret    

008021a8 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8021a8:	55                   	push   %ebp
  8021a9:	89 e5                	mov    %esp,%ebp
  8021ab:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8021ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8021b1:	83 e8 0a             	sub    $0xa,%eax
  8021b4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8021b7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8021ba:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8021bd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8021c0:	8a 00                	mov    (%eax),%al
  8021c2:	0f b6 c0             	movzbl %al,%eax
  8021c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8021c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021cb:	ba 01 00 00 00       	mov    $0x1,%edx
  8021d0:	88 c1                	mov    %al,%cl
  8021d2:	d3 e2                	shl    %cl,%edx
  8021d4:	89 d0                	mov    %edx,%eax

}
  8021d6:	c9                   	leave  
  8021d7:	c3                   	ret    

008021d8 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8021d8:	55                   	push   %ebp
  8021d9:	89 e5                	mov    %esp,%ebp
  8021db:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8021de:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8021e2:	75 0a                	jne    8021ee <alloc_block+0x16>
  8021e4:	b8 00 00 00 00       	mov    $0x0,%eax
  8021e9:	e9 9e 04 00 00       	jmp    80268c <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8021ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f1:	83 c0 0a             	add    $0xa,%eax
  8021f4:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8021f7:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8021fe:	eb 1e                	jmp    80221e <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802200:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802203:	ba 01 00 00 00       	mov    $0x1,%edx
  802208:	88 c1                	mov    %al,%cl
  80220a:	d3 e2                	shl    %cl,%edx
  80220c:	89 d0                	mov    %edx,%eax
  80220e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802211:	72 08                	jb     80221b <alloc_block+0x43>
			level=i;
  802213:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802216:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802219:	eb 09                	jmp    802224 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80221b:	ff 45 f0             	incl   -0x10(%ebp)
  80221e:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802222:	7e dc                	jle    802200 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802224:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80222b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80222e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802231:	eb 23                	jmp    802256 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802233:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802236:	c1 e0 04             	shl    $0x4,%eax
  802239:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80223e:	8b 00                	mov    (%eax),%eax
  802240:	85 c0                	test   %eax,%eax
  802242:	74 0f                	je     802253 <alloc_block+0x7b>
			found = 1;
  802244:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80224b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80224e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802251:	eb 09                	jmp    80225c <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802253:	ff 45 e4             	incl   -0x1c(%ebp)
  802256:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80225a:	7e d7                	jle    802233 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80225c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802260:	0f 85 4e 03 00 00    	jne    8025b4 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802266:	e8 ed f3 ff ff       	call   801658 <create_buddy_space>
  80226b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80226e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802272:	75 0a                	jne    80227e <alloc_block+0xa6>
  802274:	b8 00 00 00 00       	mov    $0x0,%eax
  802279:	e9 0e 04 00 00       	jmp    80268c <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80227e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802281:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802284:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802287:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80228a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80228d:	05 00 08 00 00       	add    $0x800,%eax
  802292:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802295:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802298:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80229b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80229e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8022a2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022a5:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8022a8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022ab:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8022af:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022b2:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8022b5:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8022b9:	75 14                	jne    8022cf <alloc_block+0xf7>
  8022bb:	83 ec 04             	sub    $0x4,%esp
  8022be:	68 b4 35 80 00       	push   $0x8035b4
  8022c3:	6a 5a                	push   $0x5a
  8022c5:	68 d7 35 80 00       	push   $0x8035d7
  8022ca:	e8 e8 07 00 00       	call   802ab7 <_panic>
  8022cf:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8022d5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022d8:	89 50 02             	mov    %edx,0x2(%eax)
  8022db:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022de:	8b 40 02             	mov    0x2(%eax),%eax
  8022e1:	85 c0                	test   %eax,%eax
  8022e3:	74 0d                	je     8022f2 <alloc_block+0x11a>
  8022e5:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8022ea:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8022ed:	89 50 06             	mov    %edx,0x6(%eax)
  8022f0:	eb 08                	jmp    8022fa <alloc_block+0x122>
  8022f2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022f5:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8022fa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022fd:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802302:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802305:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80230c:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802311:	40                   	inc    %eax
  802312:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802317:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80231b:	75 14                	jne    802331 <alloc_block+0x159>
  80231d:	83 ec 04             	sub    $0x4,%esp
  802320:	68 b4 35 80 00       	push   $0x8035b4
  802325:	6a 5b                	push   $0x5b
  802327:	68 d7 35 80 00       	push   $0x8035d7
  80232c:	e8 86 07 00 00       	call   802ab7 <_panic>
  802331:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802337:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80233a:	89 50 02             	mov    %edx,0x2(%eax)
  80233d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802340:	8b 40 02             	mov    0x2(%eax),%eax
  802343:	85 c0                	test   %eax,%eax
  802345:	74 0d                	je     802354 <alloc_block+0x17c>
  802347:	a1 90 41 a0 00       	mov    0xa04190,%eax
  80234c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80234f:	89 50 06             	mov    %edx,0x6(%eax)
  802352:	eb 08                	jmp    80235c <alloc_block+0x184>
  802354:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802357:	a3 94 41 a0 00       	mov    %eax,0xa04194
  80235c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80235f:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802364:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802367:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80236e:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802373:	40                   	inc    %eax
  802374:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802379:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802380:	e9 2f 02 00 00       	jmp    8025b4 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802385:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802388:	c1 e0 04             	shl    $0x4,%eax
  80238b:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802390:	8b 00                	mov    (%eax),%eax
  802392:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802395:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802399:	75 14                	jne    8023af <alloc_block+0x1d7>
  80239b:	83 ec 04             	sub    $0x4,%esp
  80239e:	68 ef 35 80 00       	push   $0x8035ef
  8023a3:	6a 62                	push   $0x62
  8023a5:	68 d7 35 80 00       	push   $0x8035d7
  8023aa:	e8 08 07 00 00       	call   802ab7 <_panic>
  8023af:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023b2:	8b 40 02             	mov    0x2(%eax),%eax
  8023b5:	85 c0                	test   %eax,%eax
  8023b7:	74 11                	je     8023ca <alloc_block+0x1f2>
  8023b9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023bc:	8b 40 02             	mov    0x2(%eax),%eax
  8023bf:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8023c2:	8b 52 06             	mov    0x6(%edx),%edx
  8023c5:	89 50 06             	mov    %edx,0x6(%eax)
  8023c8:	eb 14                	jmp    8023de <alloc_block+0x206>
  8023ca:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023cd:	8b 40 06             	mov    0x6(%eax),%eax
  8023d0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8023d3:	c1 e2 04             	shl    $0x4,%edx
  8023d6:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8023dc:	89 02                	mov    %eax,(%edx)
  8023de:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023e1:	8b 40 06             	mov    0x6(%eax),%eax
  8023e4:	85 c0                	test   %eax,%eax
  8023e6:	74 11                	je     8023f9 <alloc_block+0x221>
  8023e8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023eb:	8b 40 06             	mov    0x6(%eax),%eax
  8023ee:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8023f1:	8b 52 02             	mov    0x2(%edx),%edx
  8023f4:	89 50 02             	mov    %edx,0x2(%eax)
  8023f7:	eb 14                	jmp    80240d <alloc_block+0x235>
  8023f9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8023fc:	8b 40 02             	mov    0x2(%eax),%eax
  8023ff:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802402:	c1 e2 04             	shl    $0x4,%edx
  802405:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  80240b:	89 02                	mov    %eax,(%edx)
  80240d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802410:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802417:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80241a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802421:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802424:	c1 e0 04             	shl    $0x4,%eax
  802427:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80242c:	8b 00                	mov    (%eax),%eax
  80242e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802431:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802434:	c1 e0 04             	shl    $0x4,%eax
  802437:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80243c:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80243e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802441:	48                   	dec    %eax
  802442:	ba 01 00 00 00       	mov    $0x1,%edx
  802447:	88 c1                	mov    %al,%cl
  802449:	d3 e2                	shl    %cl,%edx
  80244b:	89 d0                	mov    %edx,%eax
  80244d:	89 c2                	mov    %eax,%edx
  80244f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802452:	31 d0                	xor    %edx,%eax
  802454:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802457:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80245a:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80245d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802460:	8d 50 ff             	lea    -0x1(%eax),%edx
  802463:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802466:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802468:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80246b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80246f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802472:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802476:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802479:	8d 50 ff             	lea    -0x1(%eax),%edx
  80247c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80247f:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802481:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802485:	75 14                	jne    80249b <alloc_block+0x2c3>
  802487:	83 ec 04             	sub    $0x4,%esp
  80248a:	68 b4 35 80 00       	push   $0x8035b4
  80248f:	6a 69                	push   $0x69
  802491:	68 d7 35 80 00       	push   $0x8035d7
  802496:	e8 1c 06 00 00       	call   802ab7 <_panic>
  80249b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80249e:	48                   	dec    %eax
  80249f:	c1 e0 04             	shl    $0x4,%eax
  8024a2:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8024a7:	8b 10                	mov    (%eax),%edx
  8024a9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024ac:	89 50 02             	mov    %edx,0x2(%eax)
  8024af:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024b2:	8b 40 02             	mov    0x2(%eax),%eax
  8024b5:	85 c0                	test   %eax,%eax
  8024b7:	74 16                	je     8024cf <alloc_block+0x2f7>
  8024b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024bc:	48                   	dec    %eax
  8024bd:	c1 e0 04             	shl    $0x4,%eax
  8024c0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8024c5:	8b 00                	mov    (%eax),%eax
  8024c7:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8024ca:	89 50 06             	mov    %edx,0x6(%eax)
  8024cd:	eb 12                	jmp    8024e1 <alloc_block+0x309>
  8024cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024d2:	48                   	dec    %eax
  8024d3:	c1 e0 04             	shl    $0x4,%eax
  8024d6:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8024dc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024df:	89 02                	mov    %eax,(%edx)
  8024e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024e4:	48                   	dec    %eax
  8024e5:	c1 e0 04             	shl    $0x4,%eax
  8024e8:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8024ee:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024f1:	89 02                	mov    %eax,(%edx)
  8024f3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8024f6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802500:	48                   	dec    %eax
  802501:	89 c2                	mov    %eax,%edx
  802503:	c1 e2 04             	shl    $0x4,%edx
  802506:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80250c:	8b 12                	mov    (%edx),%edx
  80250e:	42                   	inc    %edx
  80250f:	c1 e0 04             	shl    $0x4,%eax
  802512:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802517:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802519:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80251d:	75 14                	jne    802533 <alloc_block+0x35b>
  80251f:	83 ec 04             	sub    $0x4,%esp
  802522:	68 b4 35 80 00       	push   $0x8035b4
  802527:	6a 6a                	push   $0x6a
  802529:	68 d7 35 80 00       	push   $0x8035d7
  80252e:	e8 84 05 00 00       	call   802ab7 <_panic>
  802533:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802536:	48                   	dec    %eax
  802537:	c1 e0 04             	shl    $0x4,%eax
  80253a:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80253f:	8b 10                	mov    (%eax),%edx
  802541:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802544:	89 50 02             	mov    %edx,0x2(%eax)
  802547:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80254a:	8b 40 02             	mov    0x2(%eax),%eax
  80254d:	85 c0                	test   %eax,%eax
  80254f:	74 16                	je     802567 <alloc_block+0x38f>
  802551:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802554:	48                   	dec    %eax
  802555:	c1 e0 04             	shl    $0x4,%eax
  802558:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80255d:	8b 00                	mov    (%eax),%eax
  80255f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802562:	89 50 06             	mov    %edx,0x6(%eax)
  802565:	eb 12                	jmp    802579 <alloc_block+0x3a1>
  802567:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80256a:	48                   	dec    %eax
  80256b:	c1 e0 04             	shl    $0x4,%eax
  80256e:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802574:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802577:	89 02                	mov    %eax,(%edx)
  802579:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80257c:	48                   	dec    %eax
  80257d:	c1 e0 04             	shl    $0x4,%eax
  802580:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802586:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802589:	89 02                	mov    %eax,(%edx)
  80258b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80258e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802595:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802598:	48                   	dec    %eax
  802599:	89 c2                	mov    %eax,%edx
  80259b:	c1 e2 04             	shl    $0x4,%edx
  80259e:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8025a4:	8b 12                	mov    (%edx),%edx
  8025a6:	42                   	inc    %edx
  8025a7:	c1 e0 04             	shl    $0x4,%eax
  8025aa:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8025af:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8025b1:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8025b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8025ba:	0f 87 c5 fd ff ff    	ja     802385 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8025c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8025c3:	c1 e0 04             	shl    $0x4,%eax
  8025c6:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8025cb:	8b 00                	mov    (%eax),%eax
  8025cd:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8025d0:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8025d4:	75 14                	jne    8025ea <alloc_block+0x412>
  8025d6:	83 ec 04             	sub    $0x4,%esp
  8025d9:	68 ef 35 80 00       	push   $0x8035ef
  8025de:	6a 6e                	push   $0x6e
  8025e0:	68 d7 35 80 00       	push   $0x8035d7
  8025e5:	e8 cd 04 00 00       	call   802ab7 <_panic>
  8025ea:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025ed:	8b 40 02             	mov    0x2(%eax),%eax
  8025f0:	85 c0                	test   %eax,%eax
  8025f2:	74 11                	je     802605 <alloc_block+0x42d>
  8025f4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8025f7:	8b 40 02             	mov    0x2(%eax),%eax
  8025fa:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8025fd:	8b 52 06             	mov    0x6(%edx),%edx
  802600:	89 50 06             	mov    %edx,0x6(%eax)
  802603:	eb 14                	jmp    802619 <alloc_block+0x441>
  802605:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802608:	8b 40 06             	mov    0x6(%eax),%eax
  80260b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80260e:	c1 e2 04             	shl    $0x4,%edx
  802611:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802617:	89 02                	mov    %eax,(%edx)
  802619:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80261c:	8b 40 06             	mov    0x6(%eax),%eax
  80261f:	85 c0                	test   %eax,%eax
  802621:	74 11                	je     802634 <alloc_block+0x45c>
  802623:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802626:	8b 40 06             	mov    0x6(%eax),%eax
  802629:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80262c:	8b 52 02             	mov    0x2(%edx),%edx
  80262f:	89 50 02             	mov    %edx,0x2(%eax)
  802632:	eb 14                	jmp    802648 <alloc_block+0x470>
  802634:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802637:	8b 40 02             	mov    0x2(%eax),%eax
  80263a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80263d:	c1 e2 04             	shl    $0x4,%edx
  802640:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802646:	89 02                	mov    %eax,(%edx)
  802648:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80264b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802652:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802655:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80265c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80265f:	c1 e0 04             	shl    $0x4,%eax
  802662:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802667:	8b 00                	mov    (%eax),%eax
  802669:	8d 50 ff             	lea    -0x1(%eax),%edx
  80266c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80266f:	c1 e0 04             	shl    $0x4,%eax
  802672:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802677:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802679:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80267c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802680:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802683:	83 c0 0a             	add    $0xa,%eax
  802686:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802689:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80268c:	c9                   	leave  
  80268d:	c3                   	ret    

0080268e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80268e:	55                   	push   %ebp
  80268f:	89 e5                	mov    %esp,%ebp
  802691:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802694:	8b 45 08             	mov    0x8(%ebp),%eax
  802697:	83 e8 0a             	sub    $0xa,%eax
  80269a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80269d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8026a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026a6:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8026aa:	e9 1a 01 00 00       	jmp    8027c9 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8026af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026b2:	83 c0 0a             	add    $0xa,%eax
  8026b5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8026b8:	ff 75 ec             	pushl  -0x14(%ebp)
  8026bb:	e8 e8 fa ff ff       	call   8021a8 <get_block_size>
  8026c0:	83 c4 04             	add    $0x4,%esp
  8026c3:	33 45 f4             	xor    -0xc(%ebp),%eax
  8026c6:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8026c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026cc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8026cf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026d2:	8a 40 01             	mov    0x1(%eax),%al
  8026d5:	3c 01                	cmp    $0x1,%al
  8026d7:	0f 85 f9 00 00 00    	jne    8027d6 <free_block+0x148>
  8026dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8026e0:	8a 10                	mov    (%eax),%dl
  8026e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026e5:	8a 00                	mov    (%eax),%al
  8026e7:	38 c2                	cmp    %al,%dl
  8026e9:	0f 85 e7 00 00 00    	jne    8027d6 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8026ef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026f2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8026f5:	73 06                	jae    8026fd <free_block+0x6f>
  8026f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026fa:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8026fd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802701:	75 17                	jne    80271a <free_block+0x8c>
  802703:	83 ec 04             	sub    $0x4,%esp
  802706:	68 ef 35 80 00       	push   $0x8035ef
  80270b:	68 83 00 00 00       	push   $0x83
  802710:	68 d7 35 80 00       	push   $0x8035d7
  802715:	e8 9d 03 00 00       	call   802ab7 <_panic>
  80271a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80271d:	8b 40 02             	mov    0x2(%eax),%eax
  802720:	85 c0                	test   %eax,%eax
  802722:	74 11                	je     802735 <free_block+0xa7>
  802724:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802727:	8b 40 02             	mov    0x2(%eax),%eax
  80272a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80272d:	8b 52 06             	mov    0x6(%edx),%edx
  802730:	89 50 06             	mov    %edx,0x6(%eax)
  802733:	eb 19                	jmp    80274e <free_block+0xc0>
  802735:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802738:	8a 00                	mov    (%eax),%al
  80273a:	0f b6 d0             	movzbl %al,%edx
  80273d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802740:	8b 40 06             	mov    0x6(%eax),%eax
  802743:	c1 e2 04             	shl    $0x4,%edx
  802746:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  80274c:	89 02                	mov    %eax,(%edx)
  80274e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802751:	8b 40 06             	mov    0x6(%eax),%eax
  802754:	85 c0                	test   %eax,%eax
  802756:	74 11                	je     802769 <free_block+0xdb>
  802758:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80275b:	8b 40 06             	mov    0x6(%eax),%eax
  80275e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802761:	8b 52 02             	mov    0x2(%edx),%edx
  802764:	89 50 02             	mov    %edx,0x2(%eax)
  802767:	eb 19                	jmp    802782 <free_block+0xf4>
  802769:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80276c:	8a 00                	mov    (%eax),%al
  80276e:	0f b6 d0             	movzbl %al,%edx
  802771:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802774:	8b 40 02             	mov    0x2(%eax),%eax
  802777:	c1 e2 04             	shl    $0x4,%edx
  80277a:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802780:	89 02                	mov    %eax,(%edx)
  802782:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802785:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80278c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80278f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802796:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802799:	8a 00                	mov    (%eax),%al
  80279b:	0f b6 c0             	movzbl %al,%eax
  80279e:	89 c2                	mov    %eax,%edx
  8027a0:	c1 e2 04             	shl    $0x4,%edx
  8027a3:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8027a9:	8b 12                	mov    (%edx),%edx
  8027ab:	4a                   	dec    %edx
  8027ac:	c1 e0 04             	shl    $0x4,%eax
  8027af:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8027b4:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8027b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027b9:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8027bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027bf:	8a 00                	mov    (%eax),%al
  8027c1:	8d 50 01             	lea    0x1(%eax),%edx
  8027c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027c7:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8027c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027cc:	8a 00                	mov    (%eax),%al
  8027ce:	3c 0b                	cmp    $0xb,%al
  8027d0:	0f 86 d9 fe ff ff    	jbe    8026af <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8027d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027d9:	8a 00                	mov    (%eax),%al
  8027db:	3c 0b                	cmp    $0xb,%al
  8027dd:	76 1c                	jbe    8027fb <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8027df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027e2:	83 c0 0a             	add    $0xa,%eax
  8027e5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8027e8:	83 ec 0c             	sub    $0xc,%esp
  8027eb:	ff 75 e0             	pushl  -0x20(%ebp)
  8027ee:	e8 af ee ff ff       	call   8016a2 <delete_buddy_space>
  8027f3:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8027f6:	e9 af 00 00 00       	jmp    8028aa <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8027fb:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8027ff:	75 17                	jne    802818 <free_block+0x18a>
  802801:	83 ec 04             	sub    $0x4,%esp
  802804:	68 b4 35 80 00       	push   $0x8035b4
  802809:	68 8d 00 00 00       	push   $0x8d
  80280e:	68 d7 35 80 00       	push   $0x8035d7
  802813:	e8 9f 02 00 00       	call   802ab7 <_panic>
  802818:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80281b:	8a 00                	mov    (%eax),%al
  80281d:	0f b6 c0             	movzbl %al,%eax
  802820:	c1 e0 04             	shl    $0x4,%eax
  802823:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802828:	8b 10                	mov    (%eax),%edx
  80282a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80282d:	89 50 02             	mov    %edx,0x2(%eax)
  802830:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802833:	8b 40 02             	mov    0x2(%eax),%eax
  802836:	85 c0                	test   %eax,%eax
  802838:	74 1a                	je     802854 <free_block+0x1c6>
  80283a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80283d:	8a 00                	mov    (%eax),%al
  80283f:	0f b6 c0             	movzbl %al,%eax
  802842:	c1 e0 04             	shl    $0x4,%eax
  802845:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80284a:	8b 00                	mov    (%eax),%eax
  80284c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80284f:	89 50 06             	mov    %edx,0x6(%eax)
  802852:	eb 16                	jmp    80286a <free_block+0x1dc>
  802854:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802857:	8a 00                	mov    (%eax),%al
  802859:	0f b6 c0             	movzbl %al,%eax
  80285c:	c1 e0 04             	shl    $0x4,%eax
  80285f:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802865:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802868:	89 02                	mov    %eax,(%edx)
  80286a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80286d:	8a 00                	mov    (%eax),%al
  80286f:	0f b6 c0             	movzbl %al,%eax
  802872:	c1 e0 04             	shl    $0x4,%eax
  802875:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  80287b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80287e:	89 02                	mov    %eax,(%edx)
  802880:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802883:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80288a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80288d:	8a 00                	mov    (%eax),%al
  80288f:	0f b6 c0             	movzbl %al,%eax
  802892:	89 c2                	mov    %eax,%edx
  802894:	c1 e2 04             	shl    $0x4,%edx
  802897:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80289d:	8b 12                	mov    (%edx),%edx
  80289f:	42                   	inc    %edx
  8028a0:	c1 e0 04             	shl    $0x4,%eax
  8028a3:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028a8:	89 10                	mov    %edx,(%eax)
}
  8028aa:	90                   	nop
  8028ab:	c9                   	leave  
  8028ac:	c3                   	ret    

008028ad <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8028ad:	55                   	push   %ebp
  8028ae:	89 e5                	mov    %esp,%ebp
  8028b0:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8028b3:	83 ec 04             	sub    $0x4,%esp
  8028b6:	68 10 36 80 00       	push   $0x803610
  8028bb:	68 9c 00 00 00       	push   $0x9c
  8028c0:	68 d7 35 80 00       	push   $0x8035d7
  8028c5:	e8 ed 01 00 00       	call   802ab7 <_panic>

008028ca <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  8028ca:	55                   	push   %ebp
  8028cb:	89 e5                	mov    %esp,%ebp
  8028cd:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  8028d0:	83 ec 04             	sub    $0x4,%esp
  8028d3:	68 34 36 80 00       	push   $0x803634
  8028d8:	6a 07                	push   $0x7
  8028da:	68 63 36 80 00       	push   $0x803663
  8028df:	e8 d3 01 00 00       	call   802ab7 <_panic>

008028e4 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  8028e4:	55                   	push   %ebp
  8028e5:	89 e5                	mov    %esp,%ebp
  8028e7:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  8028ea:	83 ec 04             	sub    $0x4,%esp
  8028ed:	68 74 36 80 00       	push   $0x803674
  8028f2:	6a 0b                	push   $0xb
  8028f4:	68 63 36 80 00       	push   $0x803663
  8028f9:	e8 b9 01 00 00       	call   802ab7 <_panic>

008028fe <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  8028fe:	55                   	push   %ebp
  8028ff:	89 e5                	mov    %esp,%ebp
  802901:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802904:	83 ec 04             	sub    $0x4,%esp
  802907:	68 a0 36 80 00       	push   $0x8036a0
  80290c:	6a 10                	push   $0x10
  80290e:	68 63 36 80 00       	push   $0x803663
  802913:	e8 9f 01 00 00       	call   802ab7 <_panic>

00802918 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802918:	55                   	push   %ebp
  802919:	89 e5                	mov    %esp,%ebp
  80291b:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  80291e:	83 ec 04             	sub    $0x4,%esp
  802921:	68 d0 36 80 00       	push   $0x8036d0
  802926:	6a 15                	push   $0x15
  802928:	68 63 36 80 00       	push   $0x803663
  80292d:	e8 85 01 00 00       	call   802ab7 <_panic>

00802932 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802932:	55                   	push   %ebp
  802933:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802935:	8b 45 08             	mov    0x8(%ebp),%eax
  802938:	8b 40 10             	mov    0x10(%eax),%eax
}
  80293b:	5d                   	pop    %ebp
  80293c:	c3                   	ret    

0080293d <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  80293d:	55                   	push   %ebp
  80293e:	89 e5                	mov    %esp,%ebp
  802940:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802943:	8b 55 08             	mov    0x8(%ebp),%edx
  802946:	89 d0                	mov    %edx,%eax
  802948:	c1 e0 02             	shl    $0x2,%eax
  80294b:	01 d0                	add    %edx,%eax
  80294d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802954:	01 d0                	add    %edx,%eax
  802956:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80295d:	01 d0                	add    %edx,%eax
  80295f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802966:	01 d0                	add    %edx,%eax
  802968:	c1 e0 04             	shl    $0x4,%eax
  80296b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  80296e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802975:	0f 31                	rdtsc  
  802977:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80297a:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  80297d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802980:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802983:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802986:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802989:	eb 46                	jmp    8029d1 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80298b:	0f 31                	rdtsc  
  80298d:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802990:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802993:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802996:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802999:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80299c:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  80299f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8029a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a5:	29 c2                	sub    %eax,%edx
  8029a7:	89 d0                	mov    %edx,%eax
  8029a9:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  8029ac:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b2:	89 d1                	mov    %edx,%ecx
  8029b4:	29 c1                	sub    %eax,%ecx
  8029b6:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8029b9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8029bc:	39 c2                	cmp    %eax,%edx
  8029be:	0f 97 c0             	seta   %al
  8029c1:	0f b6 c0             	movzbl %al,%eax
  8029c4:	29 c1                	sub    %eax,%ecx
  8029c6:	89 c8                	mov    %ecx,%eax
  8029c8:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  8029cb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8029ce:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  8029d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029d4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8029d7:	72 b2                	jb     80298b <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  8029d9:	90                   	nop
  8029da:	c9                   	leave  
  8029db:	c3                   	ret    

008029dc <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  8029dc:	55                   	push   %ebp
  8029dd:	89 e5                	mov    %esp,%ebp
  8029df:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  8029e2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  8029e9:	eb 03                	jmp    8029ee <busy_wait+0x12>
  8029eb:	ff 45 fc             	incl   -0x4(%ebp)
  8029ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029f1:	3b 45 08             	cmp    0x8(%ebp),%eax
  8029f4:	72 f5                	jb     8029eb <busy_wait+0xf>
	return i;
  8029f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029f9:	c9                   	leave  
  8029fa:	c3                   	ret    

008029fb <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  8029fb:	55                   	push   %ebp
  8029fc:	89 e5                	mov    %esp,%ebp
  8029fe:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802a01:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a05:	74 1c                	je     802a23 <init_uspinlock+0x28>
  802a07:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802a0b:	74 16                	je     802a23 <init_uspinlock+0x28>
  802a0d:	68 00 37 80 00       	push   $0x803700
  802a12:	68 1f 37 80 00       	push   $0x80371f
  802a17:	6a 15                	push   $0x15
  802a19:	68 34 37 80 00       	push   $0x803734
  802a1e:	e8 94 00 00 00       	call   802ab7 <_panic>
	strcpy(lk->name, name);
  802a23:	8b 45 08             	mov    0x8(%ebp),%eax
  802a26:	83 c0 04             	add    $0x4,%eax
  802a29:	83 ec 08             	sub    $0x8,%esp
  802a2c:	ff 75 0c             	pushl  0xc(%ebp)
  802a2f:	50                   	push   %eax
  802a30:	e8 d6 e2 ff ff       	call   800d0b <strcpy>
  802a35:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802a38:	b8 01 00 00 00       	mov    $0x1,%eax
  802a3d:	2b 45 10             	sub    0x10(%ebp),%eax
  802a40:	89 c2                	mov    %eax,%edx
  802a42:	8b 45 08             	mov    0x8(%ebp),%eax
  802a45:	89 10                	mov    %edx,(%eax)
}
  802a47:	90                   	nop
  802a48:	c9                   	leave  
  802a49:	c3                   	ret    

00802a4a <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802a4a:	55                   	push   %ebp
  802a4b:	89 e5                	mov    %esp,%ebp
  802a4d:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802a50:	90                   	nop
  802a51:	8b 45 08             	mov    0x8(%ebp),%eax
  802a54:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802a57:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802a5e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802a61:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a64:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802a67:	f0 87 02             	lock xchg %eax,(%edx)
  802a6a:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802a6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a70:	85 c0                	test   %eax,%eax
  802a72:	75 dd                	jne    802a51 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802a74:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802a79:	90                   	nop
  802a7a:	c9                   	leave  
  802a7b:	c3                   	ret    

00802a7c <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802a7c:	55                   	push   %ebp
  802a7d:	89 e5                	mov    %esp,%ebp
  802a7f:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802a82:	8b 45 08             	mov    0x8(%ebp),%eax
  802a85:	8b 00                	mov    (%eax),%eax
  802a87:	85 c0                	test   %eax,%eax
  802a89:	75 18                	jne    802aa3 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802a8b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a8e:	83 c0 04             	add    $0x4,%eax
  802a91:	50                   	push   %eax
  802a92:	68 44 37 80 00       	push   $0x803744
  802a97:	6a 30                	push   $0x30
  802a99:	68 34 37 80 00       	push   $0x803734
  802a9e:	e8 14 00 00 00       	call   802ab7 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802aa3:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  802aab:	8b 55 08             	mov    0x8(%ebp),%edx
  802aae:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802ab4:	90                   	nop
  802ab5:	c9                   	leave  
  802ab6:	c3                   	ret    

00802ab7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802ab7:	55                   	push   %ebp
  802ab8:	89 e5                	mov    %esp,%ebp
  802aba:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802abd:	8d 45 10             	lea    0x10(%ebp),%eax
  802ac0:	83 c0 04             	add    $0x4,%eax
  802ac3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802ac6:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802acb:	85 c0                	test   %eax,%eax
  802acd:	74 16                	je     802ae5 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802acf:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802ad4:	83 ec 08             	sub    $0x8,%esp
  802ad7:	50                   	push   %eax
  802ad8:	68 64 37 80 00       	push   $0x803764
  802add:	e8 01 db ff ff       	call   8005e3 <cprintf>
  802ae2:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802ae5:	a1 04 40 80 00       	mov    0x804004,%eax
  802aea:	83 ec 0c             	sub    $0xc,%esp
  802aed:	ff 75 0c             	pushl  0xc(%ebp)
  802af0:	ff 75 08             	pushl  0x8(%ebp)
  802af3:	50                   	push   %eax
  802af4:	68 6c 37 80 00       	push   $0x80376c
  802af9:	6a 74                	push   $0x74
  802afb:	e8 10 db ff ff       	call   800610 <cprintf_colored>
  802b00:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802b03:	8b 45 10             	mov    0x10(%ebp),%eax
  802b06:	83 ec 08             	sub    $0x8,%esp
  802b09:	ff 75 f4             	pushl  -0xc(%ebp)
  802b0c:	50                   	push   %eax
  802b0d:	e8 62 da ff ff       	call   800574 <vcprintf>
  802b12:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802b15:	83 ec 08             	sub    $0x8,%esp
  802b18:	6a 00                	push   $0x0
  802b1a:	68 94 37 80 00       	push   $0x803794
  802b1f:	e8 50 da ff ff       	call   800574 <vcprintf>
  802b24:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802b27:	e8 c9 d9 ff ff       	call   8004f5 <exit>

	// should not return here
	while (1) ;
  802b2c:	eb fe                	jmp    802b2c <_panic+0x75>

00802b2e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802b2e:	55                   	push   %ebp
  802b2f:	89 e5                	mov    %esp,%ebp
  802b31:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802b34:	a1 20 40 80 00       	mov    0x804020,%eax
  802b39:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802b3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b42:	39 c2                	cmp    %eax,%edx
  802b44:	74 14                	je     802b5a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802b46:	83 ec 04             	sub    $0x4,%esp
  802b49:	68 98 37 80 00       	push   $0x803798
  802b4e:	6a 26                	push   $0x26
  802b50:	68 e4 37 80 00       	push   $0x8037e4
  802b55:	e8 5d ff ff ff       	call   802ab7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802b5a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802b61:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802b68:	e9 c5 00 00 00       	jmp    802c32 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802b6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b70:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b77:	8b 45 08             	mov    0x8(%ebp),%eax
  802b7a:	01 d0                	add    %edx,%eax
  802b7c:	8b 00                	mov    (%eax),%eax
  802b7e:	85 c0                	test   %eax,%eax
  802b80:	75 08                	jne    802b8a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802b82:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802b85:	e9 a5 00 00 00       	jmp    802c2f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802b8a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802b91:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802b98:	eb 69                	jmp    802c03 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802b9a:	a1 20 40 80 00       	mov    0x804020,%eax
  802b9f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802ba5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802ba8:	89 d0                	mov    %edx,%eax
  802baa:	01 c0                	add    %eax,%eax
  802bac:	01 d0                	add    %edx,%eax
  802bae:	c1 e0 03             	shl    $0x3,%eax
  802bb1:	01 c8                	add    %ecx,%eax
  802bb3:	8a 40 04             	mov    0x4(%eax),%al
  802bb6:	84 c0                	test   %al,%al
  802bb8:	75 46                	jne    802c00 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802bba:	a1 20 40 80 00       	mov    0x804020,%eax
  802bbf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802bc5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802bc8:	89 d0                	mov    %edx,%eax
  802bca:	01 c0                	add    %eax,%eax
  802bcc:	01 d0                	add    %edx,%eax
  802bce:	c1 e0 03             	shl    $0x3,%eax
  802bd1:	01 c8                	add    %ecx,%eax
  802bd3:	8b 00                	mov    (%eax),%eax
  802bd5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802bd8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802bdb:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802be0:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802be2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802be5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802bec:	8b 45 08             	mov    0x8(%ebp),%eax
  802bef:	01 c8                	add    %ecx,%eax
  802bf1:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802bf3:	39 c2                	cmp    %eax,%edx
  802bf5:	75 09                	jne    802c00 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802bf7:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802bfe:	eb 15                	jmp    802c15 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c00:	ff 45 e8             	incl   -0x18(%ebp)
  802c03:	a1 20 40 80 00       	mov    0x804020,%eax
  802c08:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802c0e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c11:	39 c2                	cmp    %eax,%edx
  802c13:	77 85                	ja     802b9a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802c15:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802c19:	75 14                	jne    802c2f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802c1b:	83 ec 04             	sub    $0x4,%esp
  802c1e:	68 f0 37 80 00       	push   $0x8037f0
  802c23:	6a 3a                	push   $0x3a
  802c25:	68 e4 37 80 00       	push   $0x8037e4
  802c2a:	e8 88 fe ff ff       	call   802ab7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802c2f:	ff 45 f0             	incl   -0x10(%ebp)
  802c32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c35:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802c38:	0f 8c 2f ff ff ff    	jl     802b6d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802c3e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c45:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802c4c:	eb 26                	jmp    802c74 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802c4e:	a1 20 40 80 00       	mov    0x804020,%eax
  802c53:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802c59:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802c5c:	89 d0                	mov    %edx,%eax
  802c5e:	01 c0                	add    %eax,%eax
  802c60:	01 d0                	add    %edx,%eax
  802c62:	c1 e0 03             	shl    $0x3,%eax
  802c65:	01 c8                	add    %ecx,%eax
  802c67:	8a 40 04             	mov    0x4(%eax),%al
  802c6a:	3c 01                	cmp    $0x1,%al
  802c6c:	75 03                	jne    802c71 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802c6e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c71:	ff 45 e0             	incl   -0x20(%ebp)
  802c74:	a1 20 40 80 00       	mov    0x804020,%eax
  802c79:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802c7f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c82:	39 c2                	cmp    %eax,%edx
  802c84:	77 c8                	ja     802c4e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802c86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c89:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802c8c:	74 14                	je     802ca2 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802c8e:	83 ec 04             	sub    $0x4,%esp
  802c91:	68 44 38 80 00       	push   $0x803844
  802c96:	6a 44                	push   $0x44
  802c98:	68 e4 37 80 00       	push   $0x8037e4
  802c9d:	e8 15 fe ff ff       	call   802ab7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802ca2:	90                   	nop
  802ca3:	c9                   	leave  
  802ca4:	c3                   	ret    
  802ca5:	66 90                	xchg   %ax,%ax
  802ca7:	90                   	nop

00802ca8 <__udivdi3>:
  802ca8:	55                   	push   %ebp
  802ca9:	57                   	push   %edi
  802caa:	56                   	push   %esi
  802cab:	53                   	push   %ebx
  802cac:	83 ec 1c             	sub    $0x1c,%esp
  802caf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802cb3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802cb7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802cbb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802cbf:	89 ca                	mov    %ecx,%edx
  802cc1:	89 f8                	mov    %edi,%eax
  802cc3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802cc7:	85 f6                	test   %esi,%esi
  802cc9:	75 2d                	jne    802cf8 <__udivdi3+0x50>
  802ccb:	39 cf                	cmp    %ecx,%edi
  802ccd:	77 65                	ja     802d34 <__udivdi3+0x8c>
  802ccf:	89 fd                	mov    %edi,%ebp
  802cd1:	85 ff                	test   %edi,%edi
  802cd3:	75 0b                	jne    802ce0 <__udivdi3+0x38>
  802cd5:	b8 01 00 00 00       	mov    $0x1,%eax
  802cda:	31 d2                	xor    %edx,%edx
  802cdc:	f7 f7                	div    %edi
  802cde:	89 c5                	mov    %eax,%ebp
  802ce0:	31 d2                	xor    %edx,%edx
  802ce2:	89 c8                	mov    %ecx,%eax
  802ce4:	f7 f5                	div    %ebp
  802ce6:	89 c1                	mov    %eax,%ecx
  802ce8:	89 d8                	mov    %ebx,%eax
  802cea:	f7 f5                	div    %ebp
  802cec:	89 cf                	mov    %ecx,%edi
  802cee:	89 fa                	mov    %edi,%edx
  802cf0:	83 c4 1c             	add    $0x1c,%esp
  802cf3:	5b                   	pop    %ebx
  802cf4:	5e                   	pop    %esi
  802cf5:	5f                   	pop    %edi
  802cf6:	5d                   	pop    %ebp
  802cf7:	c3                   	ret    
  802cf8:	39 ce                	cmp    %ecx,%esi
  802cfa:	77 28                	ja     802d24 <__udivdi3+0x7c>
  802cfc:	0f bd fe             	bsr    %esi,%edi
  802cff:	83 f7 1f             	xor    $0x1f,%edi
  802d02:	75 40                	jne    802d44 <__udivdi3+0x9c>
  802d04:	39 ce                	cmp    %ecx,%esi
  802d06:	72 0a                	jb     802d12 <__udivdi3+0x6a>
  802d08:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802d0c:	0f 87 9e 00 00 00    	ja     802db0 <__udivdi3+0x108>
  802d12:	b8 01 00 00 00       	mov    $0x1,%eax
  802d17:	89 fa                	mov    %edi,%edx
  802d19:	83 c4 1c             	add    $0x1c,%esp
  802d1c:	5b                   	pop    %ebx
  802d1d:	5e                   	pop    %esi
  802d1e:	5f                   	pop    %edi
  802d1f:	5d                   	pop    %ebp
  802d20:	c3                   	ret    
  802d21:	8d 76 00             	lea    0x0(%esi),%esi
  802d24:	31 ff                	xor    %edi,%edi
  802d26:	31 c0                	xor    %eax,%eax
  802d28:	89 fa                	mov    %edi,%edx
  802d2a:	83 c4 1c             	add    $0x1c,%esp
  802d2d:	5b                   	pop    %ebx
  802d2e:	5e                   	pop    %esi
  802d2f:	5f                   	pop    %edi
  802d30:	5d                   	pop    %ebp
  802d31:	c3                   	ret    
  802d32:	66 90                	xchg   %ax,%ax
  802d34:	89 d8                	mov    %ebx,%eax
  802d36:	f7 f7                	div    %edi
  802d38:	31 ff                	xor    %edi,%edi
  802d3a:	89 fa                	mov    %edi,%edx
  802d3c:	83 c4 1c             	add    $0x1c,%esp
  802d3f:	5b                   	pop    %ebx
  802d40:	5e                   	pop    %esi
  802d41:	5f                   	pop    %edi
  802d42:	5d                   	pop    %ebp
  802d43:	c3                   	ret    
  802d44:	bd 20 00 00 00       	mov    $0x20,%ebp
  802d49:	89 eb                	mov    %ebp,%ebx
  802d4b:	29 fb                	sub    %edi,%ebx
  802d4d:	89 f9                	mov    %edi,%ecx
  802d4f:	d3 e6                	shl    %cl,%esi
  802d51:	89 c5                	mov    %eax,%ebp
  802d53:	88 d9                	mov    %bl,%cl
  802d55:	d3 ed                	shr    %cl,%ebp
  802d57:	89 e9                	mov    %ebp,%ecx
  802d59:	09 f1                	or     %esi,%ecx
  802d5b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802d5f:	89 f9                	mov    %edi,%ecx
  802d61:	d3 e0                	shl    %cl,%eax
  802d63:	89 c5                	mov    %eax,%ebp
  802d65:	89 d6                	mov    %edx,%esi
  802d67:	88 d9                	mov    %bl,%cl
  802d69:	d3 ee                	shr    %cl,%esi
  802d6b:	89 f9                	mov    %edi,%ecx
  802d6d:	d3 e2                	shl    %cl,%edx
  802d6f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802d73:	88 d9                	mov    %bl,%cl
  802d75:	d3 e8                	shr    %cl,%eax
  802d77:	09 c2                	or     %eax,%edx
  802d79:	89 d0                	mov    %edx,%eax
  802d7b:	89 f2                	mov    %esi,%edx
  802d7d:	f7 74 24 0c          	divl   0xc(%esp)
  802d81:	89 d6                	mov    %edx,%esi
  802d83:	89 c3                	mov    %eax,%ebx
  802d85:	f7 e5                	mul    %ebp
  802d87:	39 d6                	cmp    %edx,%esi
  802d89:	72 19                	jb     802da4 <__udivdi3+0xfc>
  802d8b:	74 0b                	je     802d98 <__udivdi3+0xf0>
  802d8d:	89 d8                	mov    %ebx,%eax
  802d8f:	31 ff                	xor    %edi,%edi
  802d91:	e9 58 ff ff ff       	jmp    802cee <__udivdi3+0x46>
  802d96:	66 90                	xchg   %ax,%ax
  802d98:	8b 54 24 08          	mov    0x8(%esp),%edx
  802d9c:	89 f9                	mov    %edi,%ecx
  802d9e:	d3 e2                	shl    %cl,%edx
  802da0:	39 c2                	cmp    %eax,%edx
  802da2:	73 e9                	jae    802d8d <__udivdi3+0xe5>
  802da4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802da7:	31 ff                	xor    %edi,%edi
  802da9:	e9 40 ff ff ff       	jmp    802cee <__udivdi3+0x46>
  802dae:	66 90                	xchg   %ax,%ax
  802db0:	31 c0                	xor    %eax,%eax
  802db2:	e9 37 ff ff ff       	jmp    802cee <__udivdi3+0x46>
  802db7:	90                   	nop

00802db8 <__umoddi3>:
  802db8:	55                   	push   %ebp
  802db9:	57                   	push   %edi
  802dba:	56                   	push   %esi
  802dbb:	53                   	push   %ebx
  802dbc:	83 ec 1c             	sub    $0x1c,%esp
  802dbf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802dc3:	8b 74 24 34          	mov    0x34(%esp),%esi
  802dc7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802dcb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802dcf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802dd3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802dd7:	89 f3                	mov    %esi,%ebx
  802dd9:	89 fa                	mov    %edi,%edx
  802ddb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802ddf:	89 34 24             	mov    %esi,(%esp)
  802de2:	85 c0                	test   %eax,%eax
  802de4:	75 1a                	jne    802e00 <__umoddi3+0x48>
  802de6:	39 f7                	cmp    %esi,%edi
  802de8:	0f 86 a2 00 00 00    	jbe    802e90 <__umoddi3+0xd8>
  802dee:	89 c8                	mov    %ecx,%eax
  802df0:	89 f2                	mov    %esi,%edx
  802df2:	f7 f7                	div    %edi
  802df4:	89 d0                	mov    %edx,%eax
  802df6:	31 d2                	xor    %edx,%edx
  802df8:	83 c4 1c             	add    $0x1c,%esp
  802dfb:	5b                   	pop    %ebx
  802dfc:	5e                   	pop    %esi
  802dfd:	5f                   	pop    %edi
  802dfe:	5d                   	pop    %ebp
  802dff:	c3                   	ret    
  802e00:	39 f0                	cmp    %esi,%eax
  802e02:	0f 87 ac 00 00 00    	ja     802eb4 <__umoddi3+0xfc>
  802e08:	0f bd e8             	bsr    %eax,%ebp
  802e0b:	83 f5 1f             	xor    $0x1f,%ebp
  802e0e:	0f 84 ac 00 00 00    	je     802ec0 <__umoddi3+0x108>
  802e14:	bf 20 00 00 00       	mov    $0x20,%edi
  802e19:	29 ef                	sub    %ebp,%edi
  802e1b:	89 fe                	mov    %edi,%esi
  802e1d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802e21:	89 e9                	mov    %ebp,%ecx
  802e23:	d3 e0                	shl    %cl,%eax
  802e25:	89 d7                	mov    %edx,%edi
  802e27:	89 f1                	mov    %esi,%ecx
  802e29:	d3 ef                	shr    %cl,%edi
  802e2b:	09 c7                	or     %eax,%edi
  802e2d:	89 e9                	mov    %ebp,%ecx
  802e2f:	d3 e2                	shl    %cl,%edx
  802e31:	89 14 24             	mov    %edx,(%esp)
  802e34:	89 d8                	mov    %ebx,%eax
  802e36:	d3 e0                	shl    %cl,%eax
  802e38:	89 c2                	mov    %eax,%edx
  802e3a:	8b 44 24 08          	mov    0x8(%esp),%eax
  802e3e:	d3 e0                	shl    %cl,%eax
  802e40:	89 44 24 04          	mov    %eax,0x4(%esp)
  802e44:	8b 44 24 08          	mov    0x8(%esp),%eax
  802e48:	89 f1                	mov    %esi,%ecx
  802e4a:	d3 e8                	shr    %cl,%eax
  802e4c:	09 d0                	or     %edx,%eax
  802e4e:	d3 eb                	shr    %cl,%ebx
  802e50:	89 da                	mov    %ebx,%edx
  802e52:	f7 f7                	div    %edi
  802e54:	89 d3                	mov    %edx,%ebx
  802e56:	f7 24 24             	mull   (%esp)
  802e59:	89 c6                	mov    %eax,%esi
  802e5b:	89 d1                	mov    %edx,%ecx
  802e5d:	39 d3                	cmp    %edx,%ebx
  802e5f:	0f 82 87 00 00 00    	jb     802eec <__umoddi3+0x134>
  802e65:	0f 84 91 00 00 00    	je     802efc <__umoddi3+0x144>
  802e6b:	8b 54 24 04          	mov    0x4(%esp),%edx
  802e6f:	29 f2                	sub    %esi,%edx
  802e71:	19 cb                	sbb    %ecx,%ebx
  802e73:	89 d8                	mov    %ebx,%eax
  802e75:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802e79:	d3 e0                	shl    %cl,%eax
  802e7b:	89 e9                	mov    %ebp,%ecx
  802e7d:	d3 ea                	shr    %cl,%edx
  802e7f:	09 d0                	or     %edx,%eax
  802e81:	89 e9                	mov    %ebp,%ecx
  802e83:	d3 eb                	shr    %cl,%ebx
  802e85:	89 da                	mov    %ebx,%edx
  802e87:	83 c4 1c             	add    $0x1c,%esp
  802e8a:	5b                   	pop    %ebx
  802e8b:	5e                   	pop    %esi
  802e8c:	5f                   	pop    %edi
  802e8d:	5d                   	pop    %ebp
  802e8e:	c3                   	ret    
  802e8f:	90                   	nop
  802e90:	89 fd                	mov    %edi,%ebp
  802e92:	85 ff                	test   %edi,%edi
  802e94:	75 0b                	jne    802ea1 <__umoddi3+0xe9>
  802e96:	b8 01 00 00 00       	mov    $0x1,%eax
  802e9b:	31 d2                	xor    %edx,%edx
  802e9d:	f7 f7                	div    %edi
  802e9f:	89 c5                	mov    %eax,%ebp
  802ea1:	89 f0                	mov    %esi,%eax
  802ea3:	31 d2                	xor    %edx,%edx
  802ea5:	f7 f5                	div    %ebp
  802ea7:	89 c8                	mov    %ecx,%eax
  802ea9:	f7 f5                	div    %ebp
  802eab:	89 d0                	mov    %edx,%eax
  802ead:	e9 44 ff ff ff       	jmp    802df6 <__umoddi3+0x3e>
  802eb2:	66 90                	xchg   %ax,%ax
  802eb4:	89 c8                	mov    %ecx,%eax
  802eb6:	89 f2                	mov    %esi,%edx
  802eb8:	83 c4 1c             	add    $0x1c,%esp
  802ebb:	5b                   	pop    %ebx
  802ebc:	5e                   	pop    %esi
  802ebd:	5f                   	pop    %edi
  802ebe:	5d                   	pop    %ebp
  802ebf:	c3                   	ret    
  802ec0:	3b 04 24             	cmp    (%esp),%eax
  802ec3:	72 06                	jb     802ecb <__umoddi3+0x113>
  802ec5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802ec9:	77 0f                	ja     802eda <__umoddi3+0x122>
  802ecb:	89 f2                	mov    %esi,%edx
  802ecd:	29 f9                	sub    %edi,%ecx
  802ecf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802ed3:	89 14 24             	mov    %edx,(%esp)
  802ed6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802eda:	8b 44 24 04          	mov    0x4(%esp),%eax
  802ede:	8b 14 24             	mov    (%esp),%edx
  802ee1:	83 c4 1c             	add    $0x1c,%esp
  802ee4:	5b                   	pop    %ebx
  802ee5:	5e                   	pop    %esi
  802ee6:	5f                   	pop    %edi
  802ee7:	5d                   	pop    %ebp
  802ee8:	c3                   	ret    
  802ee9:	8d 76 00             	lea    0x0(%esi),%esi
  802eec:	2b 04 24             	sub    (%esp),%eax
  802eef:	19 fa                	sbb    %edi,%edx
  802ef1:	89 d1                	mov    %edx,%ecx
  802ef3:	89 c6                	mov    %eax,%esi
  802ef5:	e9 71 ff ff ff       	jmp    802e6b <__umoddi3+0xb3>
  802efa:	66 90                	xchg   %ax,%ax
  802efc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802f00:	72 ea                	jb     802eec <__umoddi3+0x134>
  802f02:	89 d9                	mov    %ebx,%ecx
  802f04:	e9 62 ff ff ff       	jmp    802e6b <__umoddi3+0xb3>
