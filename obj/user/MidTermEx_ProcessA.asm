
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
  800048:	e8 71 1f 00 00       	call   801fbe <sys_getparentenvid>
  80004d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int delay;

	/*[1] GET SHARED VARIABLE, SEMAPHORE SEL, check-finishing counter*/
	int *X = sget(parentenvID, "X") ;
  800050:	83 ec 08             	sub    $0x8,%esp
  800053:	68 80 33 80 00       	push   $0x803380
  800058:	ff 75 ec             	pushl  -0x14(%ebp)
  80005b:	e8 9c 1b 00 00       	call   801bfc <sget>
  800060:	83 c4 10             	add    $0x10,%esp
  800063:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int *protType = sget(parentenvID, "protType") ;
  800066:	83 ec 08             	sub    $0x8,%esp
  800069:	68 82 33 80 00       	push   $0x803382
  80006e:	ff 75 ec             	pushl  -0x14(%ebp)
  800071:	e8 86 1b 00 00       	call   801bfc <sget>
  800076:	83 c4 10             	add    $0x10,%esp
  800079:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	int *finishedCount = sget(parentenvID, "finishedCount") ;
  80007c:	83 ec 08             	sub    $0x8,%esp
  80007f:	68 8b 33 80 00       	push   $0x80338b
  800084:	ff 75 ec             	pushl  -0x14(%ebp)
  800087:	e8 70 1b 00 00       	call   801bfc <sget>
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
  8000ab:	e8 a4 2c 00 00       	call   802d54 <get_semaphore>
  8000b0:	83 c4 0c             	add    $0xc,%esp
		finished = get_semaphore(parentenvID, "finished");
  8000b3:	8d 45 b8             	lea    -0x48(%ebp),%eax
  8000b6:	83 ec 04             	sub    $0x4,%esp
  8000b9:	68 9b 33 80 00       	push   $0x80339b
  8000be:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c1:	50                   	push   %eax
  8000c2:	e8 8d 2c 00 00       	call   802d54 <get_semaphore>
  8000c7:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = get_semaphore(parentenvID, "finishedCountMutex");
  8000ca:	8d 45 b4             	lea    -0x4c(%ebp),%eax
  8000cd:	83 ec 04             	sub    $0x4,%esp
  8000d0:	68 a4 33 80 00       	push   $0x8033a4
  8000d5:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d8:	50                   	push   %eax
  8000d9:	e8 76 2c 00 00       	call   802d54 <get_semaphore>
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
  8000f8:	e8 ff 1a 00 00       	call   801bfc <sget>
  8000fd:	83 c4 10             	add    $0x10,%esp
  800100:	89 45 f4             	mov    %eax,-0xc(%ebp)
		sfinishedCountMutex = sget(parentenvID, "finishedCountMutex");
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	68 a4 33 80 00       	push   $0x8033a4
  80010b:	ff 75 ec             	pushl  -0x14(%ebp)
  80010e:	e8 e9 1a 00 00       	call   801bfc <sget>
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
  80014d:	e8 5b 2c 00 00       	call   802dad <env_sleep>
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
  800193:	e8 15 2c 00 00       	call   802dad <env_sleep>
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
  8001d7:	e8 d1 2b 00 00       	call   802dad <env_sleep>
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
  8001ef:	e8 94 2b 00 00       	call   802d88 <signal_semaphore>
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
  800209:	e8 de 2c 00 00       	call   802eec <release_uspinlock>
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
  800221:	e8 62 2b 00 00       	call   802d88 <signal_semaphore>
  800226:	83 c4 10             	add    $0x10,%esp

		wait_semaphore(finishedCountMutex);
  800229:	83 ec 0c             	sub    $0xc,%esp
  80022c:	ff 75 b4             	pushl  -0x4c(%ebp)
  80022f:	e8 3a 2b 00 00       	call   802d6e <wait_semaphore>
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
  80024a:	e8 39 2b 00 00       	call   802d88 <signal_semaphore>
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
  800264:	e8 51 2c 00 00       	call   802eba <acquire_uspinlock>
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
  80027f:	e8 68 2c 00 00       	call   802eec <release_uspinlock>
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
  800289:	e8 9f 1a 00 00       	call   801d2d <sys_lock_cons>
		{
			(*finishedCount)++ ;
  80028e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800291:	8b 00                	mov    (%eax),%eax
  800293:	8d 50 01             	lea    0x1(%eax),%edx
  800296:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800299:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  80029b:	e8 a7 1a 00 00       	call   801d47 <sys_unlock_cons>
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
  8002af:	e8 f1 1c 00 00       	call   801fa5 <sys_getenvindex>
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
  800320:	bb 33 35 80 00       	mov    $0x803533,%ebx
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
  800358:	e8 48 1e 00 00       	call   8021a5 <sys_utilities>
  80035d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800360:	e8 c8 19 00 00       	call   801d2d <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800365:	83 ec 0c             	sub    $0xc,%esp
  800368:	68 d0 33 80 00       	push   $0x8033d0
  80036d:	e8 8e 02 00 00       	call   800600 <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800375:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800378:	85 c0                	test   %eax,%eax
  80037a:	74 58                	je     8003d4 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80037c:	e8 42 1e 00 00       	call   8021c3 <sys_get_optimal_num_faults>
  800381:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800384:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80038a:	bb 97 35 80 00       	mov    $0x803597,%ebx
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
  8003b7:	e8 e9 1d 00 00       	call   8021a5 <sys_utilities>
  8003bc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003bf:	83 ec 08             	sub    $0x8,%esp
  8003c2:	ff 75 dc             	pushl  -0x24(%ebp)
  8003c5:	68 f8 33 80 00       	push   $0x8033f8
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
  8003ef:	68 1c 34 80 00       	push   $0x80341c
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
  800420:	68 48 34 80 00       	push   $0x803448
  800425:	e8 d6 01 00 00       	call   800600 <cprintf>
  80042a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80042d:	a1 20 40 80 00       	mov    0x804020,%eax
  800432:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800438:	83 ec 08             	sub    $0x8,%esp
  80043b:	50                   	push   %eax
  80043c:	68 a5 34 80 00       	push   $0x8034a5
  800441:	e8 ba 01 00 00       	call   800600 <cprintf>
  800446:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800449:	83 ec 0c             	sub    $0xc,%esp
  80044c:	68 be 34 80 00       	push   $0x8034be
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
  80047b:	68 da 34 80 00       	push   $0x8034da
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
  800494:	68 e9 34 80 00       	push   $0x8034e9
  800499:	e8 62 01 00 00       	call   800600 <cprintf>
  80049e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004a1:	a1 20 40 80 00       	mov    0x804020,%eax
  8004a6:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004ac:	83 ec 08             	sub    $0x8,%esp
  8004af:	50                   	push   %eax
  8004b0:	68 f0 34 80 00       	push   $0x8034f0
  8004b5:	e8 46 01 00 00       	call   800600 <cprintf>
  8004ba:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004bd:	a1 20 40 80 00       	mov    0x804020,%eax
  8004c2:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8004c8:	83 ec 08             	sub    $0x8,%esp
  8004cb:	50                   	push   %eax
  8004cc:	68 10 35 80 00       	push   $0x803510
  8004d1:	e8 2a 01 00 00       	call   800600 <cprintf>
  8004d6:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d9:	83 ec 0c             	sub    $0xc,%esp
  8004dc:	68 d0 33 80 00       	push   $0x8033d0
  8004e1:	e8 1a 01 00 00       	call   800600 <cprintf>
  8004e6:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e9:	e8 59 18 00 00       	call   801d47 <sys_unlock_cons>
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
  800507:	e8 65 1a 00 00       	call   801f71 <sys_destroy_env>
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
  800518:	e8 ba 1a 00 00       	call   801fd7 <sys_exit_env>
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
  80056b:	e8 79 17 00 00       	call   801ce9 <sys_cputs>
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
  8005e9:	e8 fb 16 00 00       	call   801ce9 <sys_cputs>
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
  800678:	e8 b0 16 00 00       	call   801d2d <sys_lock_cons>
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
  800698:	e8 aa 16 00 00       	call   801d47 <sys_unlock_cons>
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
  8006e2:	e8 31 2a 00 00       	call   803118 <__udivdi3>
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
  800732:	e8 f1 2a 00 00       	call   803228 <__umoddi3>
  800737:	83 c4 10             	add    $0x10,%esp
  80073a:	05 14 38 80 00       	add    $0x803814,%eax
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
  80088d:	8b 04 85 38 38 80 00 	mov    0x803838(,%eax,4),%eax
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
  80096e:	8b 34 9d 80 36 80 00 	mov    0x803680(,%ebx,4),%esi
  800975:	85 f6                	test   %esi,%esi
  800977:	75 19                	jne    800992 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800979:	53                   	push   %ebx
  80097a:	68 25 38 80 00       	push   $0x803825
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
  800993:	68 2e 38 80 00       	push   $0x80382e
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
  8009c0:	be 31 38 80 00       	mov    $0x803831,%esi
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
  8014f4:	e8 38 0d 00 00       	call   802231 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8014f9:	e8 e2 0b 00 00       	call   8020e0 <sys_get_uheap_strategy>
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
  801559:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801560:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801565:	74 1d                	je     801584 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801567:	8b 45 08             	mov    0x8(%ebp),%eax
  80156a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801571:	8b 55 08             	mov    0x8(%ebp),%edx
  801574:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  80157b:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801582:	eb 0f                	jmp    801593 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801584:	8b 45 08             	mov    0x8(%ebp),%eax
  801587:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80158e:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801593:	8b 45 08             	mov    0x8(%ebp),%eax
  801596:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80159d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8015a2:	74 1d                	je     8015c1 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  8015a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a7:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8015ae:	8b 55 08             	mov    0x8(%ebp),%edx
  8015b1:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  8015b8:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  8015bf:	eb 0f                	jmp    8015d0 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8015c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c4:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8015cb:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8015d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d3:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  8015da:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8015de:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e1:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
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
  8015f8:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  8015ff:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801606:	75 1a                	jne    801622 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801608:	8b 15 08 40 80 00    	mov    0x804008,%edx
  80160e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801611:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  801618:	8b 45 0c             	mov    0xc(%ebp),%eax
  80161b:	a3 08 40 80 00       	mov    %eax,0x804008
  801620:	eb 21                	jmp    801643 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801622:	8b 45 08             	mov    0x8(%ebp),%eax
  801625:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  80162c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80162f:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  801636:	8b 45 08             	mov    0x8(%ebp),%eax
  801639:	8b 55 0c             	mov    0xc(%ebp),%edx
  80163c:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801643:	8b 45 0c             	mov    0xc(%ebp),%eax
  801646:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80164d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801652:	74 16                	je     80166a <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801654:	8b 45 0c             	mov    0xc(%ebp),%eax
  801657:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80165e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801661:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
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
  8016af:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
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
  8016d6:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  8016dd:	00 00 00 00 
	free(va);
  8016e1:	83 ec 0c             	sub    $0xc,%esp
  8016e4:	ff 75 08             	pushl  0x8(%ebp)
  8016e7:	e8 4c 02 00 00       	call   801938 <free>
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
  801708:	e9 29 02 00 00       	jmp    801936 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80170d:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801714:	77 13                	ja     801729 <malloc+0x37>
  801716:	83 ec 0c             	sub    $0xc,%esp
  801719:	ff 75 08             	pushl  0x8(%ebp)
  80171c:	e8 ca 0b 00 00       	call   8022eb <alloc_block>
  801721:	83 c4 10             	add    $0x10,%esp
  801724:	e9 0d 02 00 00       	jmp    801936 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801729:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801730:	76 0a                	jbe    80173c <malloc+0x4a>
  801732:	b8 00 00 00 00       	mov    $0x0,%eax
  801737:	e9 fa 01 00 00       	jmp    801936 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  80173c:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801743:	8b 55 08             	mov    0x8(%ebp),%edx
  801746:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801749:	01 d0                	add    %edx,%eax
  80174b:	48                   	dec    %eax
  80174c:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80174f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801752:	ba 00 00 00 00       	mov    $0x0,%edx
  801757:	f7 75 ec             	divl   -0x14(%ebp)
  80175a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80175d:	29 d0                	sub    %edx,%eax
  80175f:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801762:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801769:	a1 08 40 80 00       	mov    0x804008,%eax
  80176e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801771:	eb 4b                	jmp    8017be <malloc+0xcc>
	{
		if(usz[cur] == size){
  801773:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801776:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80177d:	3b 45 08             	cmp    0x8(%ebp),%eax
  801780:	75 08                	jne    80178a <malloc+0x98>
			mx = cur;
  801782:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801785:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801788:	eb 3d                	jmp    8017c7 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80178a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801791:	74 18                	je     8017ab <malloc+0xb9>
  801793:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801796:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  80179d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017a0:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017a7:	39 c2                	cmp    %eax,%edx
  8017a9:	73 06                	jae    8017b1 <malloc+0xbf>
  8017ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8017b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017b4:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8017bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017be:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8017c5:	75 ac                	jne    801773 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8017c7:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8017ce:	0f 84 a3 00 00 00    	je     801877 <malloc+0x185>
  8017d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017d7:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8017de:	3b 45 08             	cmp    0x8(%ebp),%eax
  8017e1:	0f 86 90 00 00 00    	jbe    801877 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8017e7:	83 ec 0c             	sub    $0xc,%esp
  8017ea:	ff 75 f0             	pushl  -0x10(%ebp)
  8017ed:	e8 51 fd ff ff       	call   801543 <ugetaddr>
  8017f2:	83 c4 10             	add    $0x10,%esp
  8017f5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8017f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017fb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801802:	2b 45 08             	sub    0x8(%ebp),%eax
  801805:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801808:	8b 45 08             	mov    0x8(%ebp),%eax
  80180b:	c1 e8 0c             	shr    $0xc,%eax
  80180e:	89 c2                	mov    %eax,%edx
  801810:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801813:	01 d0                	add    %edx,%eax
  801815:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801818:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80181b:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801822:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801825:	83 ec 0c             	sub    $0xc,%esp
  801828:	ff 75 f0             	pushl  -0x10(%ebp)
  80182b:	e8 23 fd ff ff       	call   801553 <uremgap>
  801830:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801833:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801836:	8b 55 08             	mov    0x8(%ebp),%edx
  801839:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  801840:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801843:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801846:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  80184d:	83 ec 08             	sub    $0x8,%esp
  801850:	ff 75 dc             	pushl  -0x24(%ebp)
  801853:	ff 75 d8             	pushl  -0x28(%ebp)
  801856:	e8 94 fd ff ff       	call   8015ef <uaddgap>
  80185b:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80185e:	83 ec 08             	sub    $0x8,%esp
  801861:	ff 75 08             	pushl  0x8(%ebp)
  801864:	ff 75 e4             	pushl  -0x1c(%ebp)
  801867:	e8 a9 09 00 00       	call   802215 <sys_allocate_user_mem>
  80186c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80186f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801872:	e9 bf 00 00 00       	jmp    801936 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801877:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80187e:	74 51                	je     8018d1 <malloc+0x1df>
  801880:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801883:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80188a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80188d:	75 42                	jne    8018d1 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80188f:	83 ec 0c             	sub    $0xc,%esp
  801892:	ff 75 f0             	pushl  -0x10(%ebp)
  801895:	e8 a9 fc ff ff       	call   801543 <ugetaddr>
  80189a:	83 c4 10             	add    $0x10,%esp
  80189d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8018a0:	83 ec 0c             	sub    $0xc,%esp
  8018a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8018a6:	e8 a8 fc ff ff       	call   801553 <uremgap>
  8018ab:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b1:	8b 55 08             	mov    0x8(%ebp),%edx
  8018b4:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8018bb:	83 ec 08             	sub    $0x8,%esp
  8018be:	ff 75 08             	pushl  0x8(%ebp)
  8018c1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018c4:	e8 4c 09 00 00       	call   802215 <sys_allocate_user_mem>
  8018c9:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8018cc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8018cf:	eb 65                	jmp    801936 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8018d1:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8018d6:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8018db:	29 c2                	sub    %eax,%edx
  8018dd:	89 d0                	mov    %edx,%eax
  8018df:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018e2:	73 07                	jae    8018eb <malloc+0x1f9>
  8018e4:	b8 00 00 00 00       	mov    $0x0,%eax
  8018e9:	eb 4b                	jmp    801936 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8018eb:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8018f0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8018f3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8018f6:	83 ec 0c             	sub    $0xc,%esp
  8018f9:	50                   	push   %eax
  8018fa:	e8 25 fc ff ff       	call   801524 <ugetindex>
  8018ff:	83 c4 10             	add    $0x10,%esp
  801902:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801905:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801908:	8b 55 08             	mov    0x8(%ebp),%edx
  80190b:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801912:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801918:	8b 45 08             	mov    0x8(%ebp),%eax
  80191b:	01 d0                	add    %edx,%eax
  80191d:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801922:	83 ec 08             	sub    $0x8,%esp
  801925:	ff 75 08             	pushl  0x8(%ebp)
  801928:	ff 75 d0             	pushl  -0x30(%ebp)
  80192b:	e8 e5 08 00 00       	call   802215 <sys_allocate_user_mem>
  801930:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801933:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801936:	c9                   	leave  
  801937:	c3                   	ret    

00801938 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801938:	55                   	push   %ebp
  801939:	89 e5                	mov    %esp,%ebp
  80193b:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80193e:	8b 45 08             	mov    0x8(%ebp),%eax
  801941:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801944:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801947:	85 c0                	test   %eax,%eax
  801949:	0f 89 fd 01 00 00    	jns    801b4c <free+0x214>
  80194f:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801954:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801957:	0f 83 ef 01 00 00    	jae    801b4c <free+0x214>
  80195d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801961:	0f 84 e5 01 00 00    	je     801b4c <free+0x214>
	uint32 index = ugetindex((void*)va);
  801967:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80196a:	50                   	push   %eax
  80196b:	e8 b4 fb ff ff       	call   801524 <ugetindex>
  801970:	83 c4 04             	add    $0x4,%esp
  801973:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801976:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801979:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801980:	85 c0                	test   %eax,%eax
  801982:	74 13                	je     801997 <free+0x5f>
		free_block(virtual_address);
  801984:	83 ec 0c             	sub    $0xc,%esp
  801987:	ff 75 08             	pushl  0x8(%ebp)
  80198a:	e8 12 0e 00 00       	call   8027a1 <free_block>
  80198f:	83 c4 10             	add    $0x10,%esp
		return;
  801992:	e9 b9 01 00 00       	jmp    801b50 <free+0x218>
	}
	uint32 size = usz[index];
  801997:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80199a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019a1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8019a4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019a7:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8019aa:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8019b1:	a1 08 40 80 00       	mov    0x804008,%eax
  8019b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019b9:	eb 1b                	jmp    8019d6 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8019bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019be:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8019c1:	73 1e                	jae    8019e1 <free+0xa9>
  8019c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019c6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8019c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019cc:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8019d3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019d6:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8019dd:	75 dc                	jne    8019bb <free+0x83>
  8019df:	eb 01                	jmp    8019e2 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8019e1:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8019e2:	83 ec 08             	sub    $0x8,%esp
  8019e5:	ff 75 e0             	pushl  -0x20(%ebp)
  8019e8:	ff 75 f0             	pushl  -0x10(%ebp)
  8019eb:	e8 ff fb ff ff       	call   8015ef <uaddgap>
  8019f0:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8019f3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019f6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8019fd:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801a00:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a03:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801a0a:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801a0d:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801a14:	74 55                	je     801a6b <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801a16:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a19:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a20:	c1 e8 0c             	shr    $0xc,%eax
  801a23:	89 c2                	mov    %eax,%edx
  801a25:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a28:	01 d0                	add    %edx,%eax
  801a2a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a2d:	75 3c                	jne    801a6b <free+0x133>
			usz[cur] += usz[nxt];
  801a2f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a32:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801a39:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a3c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a43:	01 c2                	add    %eax,%edx
  801a45:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a48:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801a4f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a52:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801a59:	00 00 00 00 
			uremgap(nxt);
  801a5d:	83 ec 0c             	sub    $0xc,%esp
  801a60:	ff 75 dc             	pushl  -0x24(%ebp)
  801a63:	e8 eb fa ff ff       	call   801553 <uremgap>
  801a68:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801a6b:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801a72:	74 5b                	je     801acf <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801a74:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a77:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a7e:	c1 e8 0c             	shr    $0xc,%eax
  801a81:	89 c2                	mov    %eax,%edx
  801a83:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a86:	01 d0                	add    %edx,%eax
  801a88:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a8b:	75 42                	jne    801acf <free+0x197>
			usz[prv] += usz[cur];
  801a8d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a90:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801a97:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a9a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801aa1:	01 c2                	add    %eax,%edx
  801aa3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801aa6:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801aad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ab0:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801ab7:	00 00 00 00 
			uremgap(cur);
  801abb:	83 ec 0c             	sub    $0xc,%esp
  801abe:	ff 75 e0             	pushl  -0x20(%ebp)
  801ac1:	e8 8d fa ff ff       	call   801553 <uremgap>
  801ac6:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801ac9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801acc:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801acf:	83 ec 08             	sub    $0x8,%esp
  801ad2:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ad5:	ff 75 ec             	pushl  -0x14(%ebp)
  801ad8:	e8 1c 07 00 00       	call   8021f9 <sys_free_user_mem>
  801add:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801ae0:	eb 5c                	jmp    801b3e <free+0x206>
		uint32 tmp = ULastGap;
  801ae2:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801ae7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801aea:	83 ec 0c             	sub    $0xc,%esp
  801aed:	ff 75 d4             	pushl  -0x2c(%ebp)
  801af0:	e8 4e fa ff ff       	call   801543 <ugetaddr>
  801af5:	83 c4 10             	add    $0x10,%esp
  801af8:	89 c2                	mov    %eax,%edx
  801afa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801afd:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b04:	01 c2                	add    %eax,%edx
  801b06:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801b0b:	39 c2                	cmp    %eax,%edx
  801b0d:	75 40                	jne    801b4f <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801b0f:	83 ec 0c             	sub    $0xc,%esp
  801b12:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b15:	e8 29 fa ff ff       	call   801543 <ugetaddr>
  801b1a:	83 c4 10             	add    $0x10,%esp
  801b1d:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801b22:	83 ec 0c             	sub    $0xc,%esp
  801b25:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b28:	e8 26 fa ff ff       	call   801553 <uremgap>
  801b2d:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801b30:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b33:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b3a:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801b3e:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b43:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b48:	75 98                	jne    801ae2 <free+0x1aa>
  801b4a:	eb 04                	jmp    801b50 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801b4c:	90                   	nop
  801b4d:	eb 01                	jmp    801b50 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801b4f:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801b50:	c9                   	leave  
  801b51:	c3                   	ret    

00801b52 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801b52:	55                   	push   %ebp
  801b53:	89 e5                	mov    %esp,%ebp
  801b55:	83 ec 38             	sub    $0x38,%esp
  801b58:	8b 45 10             	mov    0x10(%ebp),%eax
  801b5b:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801b5e:	e8 82 f9 ff ff       	call   8014e5 <uheap_init>
	if (size == 0) return NULL ;
  801b63:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b67:	75 0a                	jne    801b73 <smalloc+0x21>
  801b69:	b8 00 00 00 00       	mov    $0x0,%eax
  801b6e:	e9 87 00 00 00       	jmp    801bfa <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801b73:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801b7a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b7d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b80:	01 d0                	add    %edx,%eax
  801b82:	48                   	dec    %eax
  801b83:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801b86:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b89:	ba 00 00 00 00       	mov    $0x0,%edx
  801b8e:	f7 75 f4             	divl   -0xc(%ebp)
  801b91:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b94:	29 d0                	sub    %edx,%eax
  801b96:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801b99:	83 ec 0c             	sub    $0xc,%esp
  801b9c:	ff 75 ec             	pushl  -0x14(%ebp)
  801b9f:	e8 4e fb ff ff       	call   8016f2 <malloc>
  801ba4:	83 c4 10             	add    $0x10,%esp
  801ba7:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801baa:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801bae:	75 07                	jne    801bb7 <smalloc+0x65>
  801bb0:	b8 00 00 00 00       	mov    $0x0,%eax
  801bb5:	eb 43                	jmp    801bfa <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801bb7:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801bbb:	ff 75 e8             	pushl  -0x18(%ebp)
  801bbe:	50                   	push   %eax
  801bbf:	ff 75 0c             	pushl  0xc(%ebp)
  801bc2:	ff 75 08             	pushl  0x8(%ebp)
  801bc5:	e8 eb 02 00 00       	call   801eb5 <sys_create_shared_object>
  801bca:	83 c4 10             	add    $0x10,%esp
  801bcd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801bd0:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801bd4:	74 0c                	je     801be2 <smalloc+0x90>
  801bd6:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801bda:	74 06                	je     801be2 <smalloc+0x90>
  801bdc:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801be0:	75 15                	jne    801bf7 <smalloc+0xa5>
		free(va);
  801be2:	83 ec 0c             	sub    $0xc,%esp
  801be5:	ff 75 e8             	pushl  -0x18(%ebp)
  801be8:	e8 4b fd ff ff       	call   801938 <free>
  801bed:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801bf0:	b8 00 00 00 00       	mov    $0x0,%eax
  801bf5:	eb 03                	jmp    801bfa <smalloc+0xa8>
	}
	return va;
  801bf7:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801bfa:	c9                   	leave  
  801bfb:	c3                   	ret    

00801bfc <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801bfc:	55                   	push   %ebp
  801bfd:	89 e5                	mov    %esp,%ebp
  801bff:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c02:	e8 de f8 ff ff       	call   8014e5 <uheap_init>
	//==============================================================
	int size = 0;
  801c07:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801c0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c11:	83 ec 04             	sub    $0x4,%esp
  801c14:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801c17:	52                   	push   %edx
  801c18:	ff 75 0c             	pushl  0xc(%ebp)
  801c1b:	50                   	push   %eax
  801c1c:	e8 be 02 00 00       	call   801edf <sys_get_share_info>
  801c21:	83 c4 10             	add    $0x10,%esp
  801c24:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801c27:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801c2b:	75 07                	jne    801c34 <sget+0x38>
  801c2d:	b8 00 00 00 00       	mov    $0x0,%eax
  801c32:	eb 6b                	jmp    801c9f <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801c34:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801c3b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c3e:	89 c2                	mov    %eax,%edx
  801c40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c43:	01 d0                	add    %edx,%eax
  801c45:	48                   	dec    %eax
  801c46:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801c49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c4c:	ba 00 00 00 00       	mov    $0x0,%edx
  801c51:	f7 75 f0             	divl   -0x10(%ebp)
  801c54:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c57:	29 d0                	sub    %edx,%eax
  801c59:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801c5c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c5f:	83 ec 0c             	sub    $0xc,%esp
  801c62:	50                   	push   %eax
  801c63:	e8 8a fa ff ff       	call   8016f2 <malloc>
  801c68:	83 c4 10             	add    $0x10,%esp
  801c6b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c6e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c72:	75 07                	jne    801c7b <sget+0x7f>
  801c74:	b8 00 00 00 00       	mov    $0x0,%eax
  801c79:	eb 24                	jmp    801c9f <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801c7b:	83 ec 08             	sub    $0x8,%esp
  801c7e:	ff 75 e8             	pushl  -0x18(%ebp)
  801c81:	ff 75 f4             	pushl  -0xc(%ebp)
  801c84:	e8 74 02 00 00       	call   801efd <sys_get_shared_object>
  801c89:	83 c4 10             	add    $0x10,%esp
  801c8c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801c8f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801c93:	75 05                	jne    801c9a <sget+0x9e>
  801c95:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c98:	eb 05                	jmp    801c9f <sget+0xa3>
	else return NULL;
  801c9a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801c9f:	c9                   	leave  
  801ca0:	c3                   	ret    

00801ca1 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801ca1:	55                   	push   %ebp
  801ca2:	89 e5                	mov    %esp,%ebp
  801ca4:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801ca7:	83 ec 04             	sub    $0x4,%esp
  801caa:	68 a8 39 80 00       	push   $0x8039a8
  801caf:	68 0f 01 00 00       	push   $0x10f
  801cb4:	68 cc 39 80 00       	push   $0x8039cc
  801cb9:	e8 69 12 00 00       	call   802f27 <_panic>

00801cbe <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801cbe:	55                   	push   %ebp
  801cbf:	89 e5                	mov    %esp,%ebp
  801cc1:	57                   	push   %edi
  801cc2:	56                   	push   %esi
  801cc3:	53                   	push   %ebx
  801cc4:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801cc7:	8b 45 08             	mov    0x8(%ebp),%eax
  801cca:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ccd:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801cd0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801cd3:	8b 7d 18             	mov    0x18(%ebp),%edi
  801cd6:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801cd9:	cd 30                	int    $0x30
  801cdb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801cde:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ce1:	83 c4 10             	add    $0x10,%esp
  801ce4:	5b                   	pop    %ebx
  801ce5:	5e                   	pop    %esi
  801ce6:	5f                   	pop    %edi
  801ce7:	5d                   	pop    %ebp
  801ce8:	c3                   	ret    

00801ce9 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801ce9:	55                   	push   %ebp
  801cea:	89 e5                	mov    %esp,%ebp
  801cec:	83 ec 04             	sub    $0x4,%esp
  801cef:	8b 45 10             	mov    0x10(%ebp),%eax
  801cf2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801cf5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801cf8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801cfc:	8b 45 08             	mov    0x8(%ebp),%eax
  801cff:	6a 00                	push   $0x0
  801d01:	51                   	push   %ecx
  801d02:	52                   	push   %edx
  801d03:	ff 75 0c             	pushl  0xc(%ebp)
  801d06:	50                   	push   %eax
  801d07:	6a 00                	push   $0x0
  801d09:	e8 b0 ff ff ff       	call   801cbe <syscall>
  801d0e:	83 c4 18             	add    $0x18,%esp
}
  801d11:	90                   	nop
  801d12:	c9                   	leave  
  801d13:	c3                   	ret    

00801d14 <sys_cgetc>:

int
sys_cgetc(void)
{
  801d14:	55                   	push   %ebp
  801d15:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801d17:	6a 00                	push   $0x0
  801d19:	6a 00                	push   $0x0
  801d1b:	6a 00                	push   $0x0
  801d1d:	6a 00                	push   $0x0
  801d1f:	6a 00                	push   $0x0
  801d21:	6a 02                	push   $0x2
  801d23:	e8 96 ff ff ff       	call   801cbe <syscall>
  801d28:	83 c4 18             	add    $0x18,%esp
}
  801d2b:	c9                   	leave  
  801d2c:	c3                   	ret    

00801d2d <sys_lock_cons>:

void sys_lock_cons(void)
{
  801d2d:	55                   	push   %ebp
  801d2e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801d30:	6a 00                	push   $0x0
  801d32:	6a 00                	push   $0x0
  801d34:	6a 00                	push   $0x0
  801d36:	6a 00                	push   $0x0
  801d38:	6a 00                	push   $0x0
  801d3a:	6a 03                	push   $0x3
  801d3c:	e8 7d ff ff ff       	call   801cbe <syscall>
  801d41:	83 c4 18             	add    $0x18,%esp
}
  801d44:	90                   	nop
  801d45:	c9                   	leave  
  801d46:	c3                   	ret    

00801d47 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801d47:	55                   	push   %ebp
  801d48:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801d4a:	6a 00                	push   $0x0
  801d4c:	6a 00                	push   $0x0
  801d4e:	6a 00                	push   $0x0
  801d50:	6a 00                	push   $0x0
  801d52:	6a 00                	push   $0x0
  801d54:	6a 04                	push   $0x4
  801d56:	e8 63 ff ff ff       	call   801cbe <syscall>
  801d5b:	83 c4 18             	add    $0x18,%esp
}
  801d5e:	90                   	nop
  801d5f:	c9                   	leave  
  801d60:	c3                   	ret    

00801d61 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d61:	55                   	push   %ebp
  801d62:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d64:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d67:	8b 45 08             	mov    0x8(%ebp),%eax
  801d6a:	6a 00                	push   $0x0
  801d6c:	6a 00                	push   $0x0
  801d6e:	6a 00                	push   $0x0
  801d70:	52                   	push   %edx
  801d71:	50                   	push   %eax
  801d72:	6a 08                	push   $0x8
  801d74:	e8 45 ff ff ff       	call   801cbe <syscall>
  801d79:	83 c4 18             	add    $0x18,%esp
}
  801d7c:	c9                   	leave  
  801d7d:	c3                   	ret    

00801d7e <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d7e:	55                   	push   %ebp
  801d7f:	89 e5                	mov    %esp,%ebp
  801d81:	56                   	push   %esi
  801d82:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801d83:	8b 75 18             	mov    0x18(%ebp),%esi
  801d86:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d89:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d8c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801d92:	56                   	push   %esi
  801d93:	53                   	push   %ebx
  801d94:	51                   	push   %ecx
  801d95:	52                   	push   %edx
  801d96:	50                   	push   %eax
  801d97:	6a 09                	push   $0x9
  801d99:	e8 20 ff ff ff       	call   801cbe <syscall>
  801d9e:	83 c4 18             	add    $0x18,%esp
}
  801da1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801da4:	5b                   	pop    %ebx
  801da5:	5e                   	pop    %esi
  801da6:	5d                   	pop    %ebp
  801da7:	c3                   	ret    

00801da8 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801da8:	55                   	push   %ebp
  801da9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801dab:	6a 00                	push   $0x0
  801dad:	6a 00                	push   $0x0
  801daf:	6a 00                	push   $0x0
  801db1:	6a 00                	push   $0x0
  801db3:	ff 75 08             	pushl  0x8(%ebp)
  801db6:	6a 0a                	push   $0xa
  801db8:	e8 01 ff ff ff       	call   801cbe <syscall>
  801dbd:	83 c4 18             	add    $0x18,%esp
}
  801dc0:	c9                   	leave  
  801dc1:	c3                   	ret    

00801dc2 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801dc2:	55                   	push   %ebp
  801dc3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801dc5:	6a 00                	push   $0x0
  801dc7:	6a 00                	push   $0x0
  801dc9:	6a 00                	push   $0x0
  801dcb:	ff 75 0c             	pushl  0xc(%ebp)
  801dce:	ff 75 08             	pushl  0x8(%ebp)
  801dd1:	6a 0b                	push   $0xb
  801dd3:	e8 e6 fe ff ff       	call   801cbe <syscall>
  801dd8:	83 c4 18             	add    $0x18,%esp
}
  801ddb:	c9                   	leave  
  801ddc:	c3                   	ret    

00801ddd <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801ddd:	55                   	push   %ebp
  801dde:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801de0:	6a 00                	push   $0x0
  801de2:	6a 00                	push   $0x0
  801de4:	6a 00                	push   $0x0
  801de6:	6a 00                	push   $0x0
  801de8:	6a 00                	push   $0x0
  801dea:	6a 0c                	push   $0xc
  801dec:	e8 cd fe ff ff       	call   801cbe <syscall>
  801df1:	83 c4 18             	add    $0x18,%esp
}
  801df4:	c9                   	leave  
  801df5:	c3                   	ret    

00801df6 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801df6:	55                   	push   %ebp
  801df7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801df9:	6a 00                	push   $0x0
  801dfb:	6a 00                	push   $0x0
  801dfd:	6a 00                	push   $0x0
  801dff:	6a 00                	push   $0x0
  801e01:	6a 00                	push   $0x0
  801e03:	6a 0d                	push   $0xd
  801e05:	e8 b4 fe ff ff       	call   801cbe <syscall>
  801e0a:	83 c4 18             	add    $0x18,%esp
}
  801e0d:	c9                   	leave  
  801e0e:	c3                   	ret    

00801e0f <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801e0f:	55                   	push   %ebp
  801e10:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801e12:	6a 00                	push   $0x0
  801e14:	6a 00                	push   $0x0
  801e16:	6a 00                	push   $0x0
  801e18:	6a 00                	push   $0x0
  801e1a:	6a 00                	push   $0x0
  801e1c:	6a 0e                	push   $0xe
  801e1e:	e8 9b fe ff ff       	call   801cbe <syscall>
  801e23:	83 c4 18             	add    $0x18,%esp
}
  801e26:	c9                   	leave  
  801e27:	c3                   	ret    

00801e28 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801e28:	55                   	push   %ebp
  801e29:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801e2b:	6a 00                	push   $0x0
  801e2d:	6a 00                	push   $0x0
  801e2f:	6a 00                	push   $0x0
  801e31:	6a 00                	push   $0x0
  801e33:	6a 00                	push   $0x0
  801e35:	6a 0f                	push   $0xf
  801e37:	e8 82 fe ff ff       	call   801cbe <syscall>
  801e3c:	83 c4 18             	add    $0x18,%esp
}
  801e3f:	c9                   	leave  
  801e40:	c3                   	ret    

00801e41 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801e41:	55                   	push   %ebp
  801e42:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801e44:	6a 00                	push   $0x0
  801e46:	6a 00                	push   $0x0
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 00                	push   $0x0
  801e4c:	ff 75 08             	pushl  0x8(%ebp)
  801e4f:	6a 10                	push   $0x10
  801e51:	e8 68 fe ff ff       	call   801cbe <syscall>
  801e56:	83 c4 18             	add    $0x18,%esp
}
  801e59:	c9                   	leave  
  801e5a:	c3                   	ret    

00801e5b <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e5b:	55                   	push   %ebp
  801e5c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e5e:	6a 00                	push   $0x0
  801e60:	6a 00                	push   $0x0
  801e62:	6a 00                	push   $0x0
  801e64:	6a 00                	push   $0x0
  801e66:	6a 00                	push   $0x0
  801e68:	6a 11                	push   $0x11
  801e6a:	e8 4f fe ff ff       	call   801cbe <syscall>
  801e6f:	83 c4 18             	add    $0x18,%esp
}
  801e72:	90                   	nop
  801e73:	c9                   	leave  
  801e74:	c3                   	ret    

00801e75 <sys_cputc>:

void
sys_cputc(const char c)
{
  801e75:	55                   	push   %ebp
  801e76:	89 e5                	mov    %esp,%ebp
  801e78:	83 ec 04             	sub    $0x4,%esp
  801e7b:	8b 45 08             	mov    0x8(%ebp),%eax
  801e7e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801e81:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e85:	6a 00                	push   $0x0
  801e87:	6a 00                	push   $0x0
  801e89:	6a 00                	push   $0x0
  801e8b:	6a 00                	push   $0x0
  801e8d:	50                   	push   %eax
  801e8e:	6a 01                	push   $0x1
  801e90:	e8 29 fe ff ff       	call   801cbe <syscall>
  801e95:	83 c4 18             	add    $0x18,%esp
}
  801e98:	90                   	nop
  801e99:	c9                   	leave  
  801e9a:	c3                   	ret    

00801e9b <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801e9b:	55                   	push   %ebp
  801e9c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801e9e:	6a 00                	push   $0x0
  801ea0:	6a 00                	push   $0x0
  801ea2:	6a 00                	push   $0x0
  801ea4:	6a 00                	push   $0x0
  801ea6:	6a 00                	push   $0x0
  801ea8:	6a 14                	push   $0x14
  801eaa:	e8 0f fe ff ff       	call   801cbe <syscall>
  801eaf:	83 c4 18             	add    $0x18,%esp
}
  801eb2:	90                   	nop
  801eb3:	c9                   	leave  
  801eb4:	c3                   	ret    

00801eb5 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801eb5:	55                   	push   %ebp
  801eb6:	89 e5                	mov    %esp,%ebp
  801eb8:	83 ec 04             	sub    $0x4,%esp
  801ebb:	8b 45 10             	mov    0x10(%ebp),%eax
  801ebe:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801ec1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ec4:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801ec8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ecb:	6a 00                	push   $0x0
  801ecd:	51                   	push   %ecx
  801ece:	52                   	push   %edx
  801ecf:	ff 75 0c             	pushl  0xc(%ebp)
  801ed2:	50                   	push   %eax
  801ed3:	6a 15                	push   $0x15
  801ed5:	e8 e4 fd ff ff       	call   801cbe <syscall>
  801eda:	83 c4 18             	add    $0x18,%esp
}
  801edd:	c9                   	leave  
  801ede:	c3                   	ret    

00801edf <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801edf:	55                   	push   %ebp
  801ee0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801ee2:	8b 55 10             	mov    0x10(%ebp),%edx
  801ee5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ee8:	6a 00                	push   $0x0
  801eea:	6a 00                	push   $0x0
  801eec:	52                   	push   %edx
  801eed:	50                   	push   %eax
  801eee:	ff 75 08             	pushl  0x8(%ebp)
  801ef1:	6a 16                	push   $0x16
  801ef3:	e8 c6 fd ff ff       	call   801cbe <syscall>
  801ef8:	83 c4 18             	add    $0x18,%esp
}
  801efb:	c9                   	leave  
  801efc:	c3                   	ret    

00801efd <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801efd:	55                   	push   %ebp
  801efe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f00:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f03:	8b 45 08             	mov    0x8(%ebp),%eax
  801f06:	6a 00                	push   $0x0
  801f08:	6a 00                	push   $0x0
  801f0a:	6a 00                	push   $0x0
  801f0c:	52                   	push   %edx
  801f0d:	50                   	push   %eax
  801f0e:	6a 17                	push   $0x17
  801f10:	e8 a9 fd ff ff       	call   801cbe <syscall>
  801f15:	83 c4 18             	add    $0x18,%esp
}
  801f18:	c9                   	leave  
  801f19:	c3                   	ret    

00801f1a <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801f1a:	55                   	push   %ebp
  801f1b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f1d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f20:	8b 45 08             	mov    0x8(%ebp),%eax
  801f23:	6a 00                	push   $0x0
  801f25:	6a 00                	push   $0x0
  801f27:	6a 00                	push   $0x0
  801f29:	52                   	push   %edx
  801f2a:	50                   	push   %eax
  801f2b:	6a 18                	push   $0x18
  801f2d:	e8 8c fd ff ff       	call   801cbe <syscall>
  801f32:	83 c4 18             	add    $0x18,%esp
}
  801f35:	c9                   	leave  
  801f36:	c3                   	ret    

00801f37 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f37:	55                   	push   %ebp
  801f38:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3d:	6a 00                	push   $0x0
  801f3f:	ff 75 14             	pushl  0x14(%ebp)
  801f42:	ff 75 10             	pushl  0x10(%ebp)
  801f45:	ff 75 0c             	pushl  0xc(%ebp)
  801f48:	50                   	push   %eax
  801f49:	6a 19                	push   $0x19
  801f4b:	e8 6e fd ff ff       	call   801cbe <syscall>
  801f50:	83 c4 18             	add    $0x18,%esp
}
  801f53:	c9                   	leave  
  801f54:	c3                   	ret    

00801f55 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f55:	55                   	push   %ebp
  801f56:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f58:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 00                	push   $0x0
  801f63:	50                   	push   %eax
  801f64:	6a 1a                	push   $0x1a
  801f66:	e8 53 fd ff ff       	call   801cbe <syscall>
  801f6b:	83 c4 18             	add    $0x18,%esp
}
  801f6e:	90                   	nop
  801f6f:	c9                   	leave  
  801f70:	c3                   	ret    

00801f71 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f71:	55                   	push   %ebp
  801f72:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f74:	8b 45 08             	mov    0x8(%ebp),%eax
  801f77:	6a 00                	push   $0x0
  801f79:	6a 00                	push   $0x0
  801f7b:	6a 00                	push   $0x0
  801f7d:	6a 00                	push   $0x0
  801f7f:	50                   	push   %eax
  801f80:	6a 1b                	push   $0x1b
  801f82:	e8 37 fd ff ff       	call   801cbe <syscall>
  801f87:	83 c4 18             	add    $0x18,%esp
}
  801f8a:	c9                   	leave  
  801f8b:	c3                   	ret    

00801f8c <sys_getenvid>:

int32 sys_getenvid(void)
{
  801f8c:	55                   	push   %ebp
  801f8d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801f8f:	6a 00                	push   $0x0
  801f91:	6a 00                	push   $0x0
  801f93:	6a 00                	push   $0x0
  801f95:	6a 00                	push   $0x0
  801f97:	6a 00                	push   $0x0
  801f99:	6a 05                	push   $0x5
  801f9b:	e8 1e fd ff ff       	call   801cbe <syscall>
  801fa0:	83 c4 18             	add    $0x18,%esp
}
  801fa3:	c9                   	leave  
  801fa4:	c3                   	ret    

00801fa5 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801fa5:	55                   	push   %ebp
  801fa6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801fa8:	6a 00                	push   $0x0
  801faa:	6a 00                	push   $0x0
  801fac:	6a 00                	push   $0x0
  801fae:	6a 00                	push   $0x0
  801fb0:	6a 00                	push   $0x0
  801fb2:	6a 06                	push   $0x6
  801fb4:	e8 05 fd ff ff       	call   801cbe <syscall>
  801fb9:	83 c4 18             	add    $0x18,%esp
}
  801fbc:	c9                   	leave  
  801fbd:	c3                   	ret    

00801fbe <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801fbe:	55                   	push   %ebp
  801fbf:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801fc1:	6a 00                	push   $0x0
  801fc3:	6a 00                	push   $0x0
  801fc5:	6a 00                	push   $0x0
  801fc7:	6a 00                	push   $0x0
  801fc9:	6a 00                	push   $0x0
  801fcb:	6a 07                	push   $0x7
  801fcd:	e8 ec fc ff ff       	call   801cbe <syscall>
  801fd2:	83 c4 18             	add    $0x18,%esp
}
  801fd5:	c9                   	leave  
  801fd6:	c3                   	ret    

00801fd7 <sys_exit_env>:


void sys_exit_env(void)
{
  801fd7:	55                   	push   %ebp
  801fd8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801fda:	6a 00                	push   $0x0
  801fdc:	6a 00                	push   $0x0
  801fde:	6a 00                	push   $0x0
  801fe0:	6a 00                	push   $0x0
  801fe2:	6a 00                	push   $0x0
  801fe4:	6a 1c                	push   $0x1c
  801fe6:	e8 d3 fc ff ff       	call   801cbe <syscall>
  801feb:	83 c4 18             	add    $0x18,%esp
}
  801fee:	90                   	nop
  801fef:	c9                   	leave  
  801ff0:	c3                   	ret    

00801ff1 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801ff1:	55                   	push   %ebp
  801ff2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801ff4:	6a 00                	push   $0x0
  801ff6:	6a 00                	push   $0x0
  801ff8:	ff 75 10             	pushl  0x10(%ebp)
  801ffb:	ff 75 0c             	pushl  0xc(%ebp)
  801ffe:	ff 75 08             	pushl  0x8(%ebp)
  802001:	6a 13                	push   $0x13
  802003:	e8 b6 fc ff ff       	call   801cbe <syscall>
  802008:	83 c4 18             	add    $0x18,%esp
	return ;
  80200b:	90                   	nop
}
  80200c:	c9                   	leave  
  80200d:	c3                   	ret    

0080200e <sys_rcr2>:
uint32 sys_rcr2()
{
  80200e:	55                   	push   %ebp
  80200f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802011:	6a 00                	push   $0x0
  802013:	6a 00                	push   $0x0
  802015:	6a 00                	push   $0x0
  802017:	6a 00                	push   $0x0
  802019:	6a 00                	push   $0x0
  80201b:	6a 1e                	push   $0x1e
  80201d:	e8 9c fc ff ff       	call   801cbe <syscall>
  802022:	83 c4 18             	add    $0x18,%esp
}
  802025:	c9                   	leave  
  802026:	c3                   	ret    

00802027 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802027:	55                   	push   %ebp
  802028:	89 e5                	mov    %esp,%ebp
  80202a:	83 ec 04             	sub    $0x4,%esp
  80202d:	8b 45 08             	mov    0x8(%ebp),%eax
  802030:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802033:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802037:	6a 00                	push   $0x0
  802039:	6a 00                	push   $0x0
  80203b:	6a 00                	push   $0x0
  80203d:	6a 00                	push   $0x0
  80203f:	50                   	push   %eax
  802040:	6a 1f                	push   $0x1f
  802042:	e8 77 fc ff ff       	call   801cbe <syscall>
  802047:	83 c4 18             	add    $0x18,%esp
	return ;
  80204a:	90                   	nop
}
  80204b:	c9                   	leave  
  80204c:	c3                   	ret    

0080204d <rsttst>:
void rsttst()
{
  80204d:	55                   	push   %ebp
  80204e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802050:	6a 00                	push   $0x0
  802052:	6a 00                	push   $0x0
  802054:	6a 00                	push   $0x0
  802056:	6a 00                	push   $0x0
  802058:	6a 00                	push   $0x0
  80205a:	6a 21                	push   $0x21
  80205c:	e8 5d fc ff ff       	call   801cbe <syscall>
  802061:	83 c4 18             	add    $0x18,%esp
	return ;
  802064:	90                   	nop
}
  802065:	c9                   	leave  
  802066:	c3                   	ret    

00802067 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802067:	55                   	push   %ebp
  802068:	89 e5                	mov    %esp,%ebp
  80206a:	83 ec 04             	sub    $0x4,%esp
  80206d:	8b 45 14             	mov    0x14(%ebp),%eax
  802070:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802073:	8b 55 18             	mov    0x18(%ebp),%edx
  802076:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80207a:	52                   	push   %edx
  80207b:	50                   	push   %eax
  80207c:	ff 75 10             	pushl  0x10(%ebp)
  80207f:	ff 75 0c             	pushl  0xc(%ebp)
  802082:	ff 75 08             	pushl  0x8(%ebp)
  802085:	6a 20                	push   $0x20
  802087:	e8 32 fc ff ff       	call   801cbe <syscall>
  80208c:	83 c4 18             	add    $0x18,%esp
	return ;
  80208f:	90                   	nop
}
  802090:	c9                   	leave  
  802091:	c3                   	ret    

00802092 <chktst>:
void chktst(uint32 n)
{
  802092:	55                   	push   %ebp
  802093:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802095:	6a 00                	push   $0x0
  802097:	6a 00                	push   $0x0
  802099:	6a 00                	push   $0x0
  80209b:	6a 00                	push   $0x0
  80209d:	ff 75 08             	pushl  0x8(%ebp)
  8020a0:	6a 22                	push   $0x22
  8020a2:	e8 17 fc ff ff       	call   801cbe <syscall>
  8020a7:	83 c4 18             	add    $0x18,%esp
	return ;
  8020aa:	90                   	nop
}
  8020ab:	c9                   	leave  
  8020ac:	c3                   	ret    

008020ad <inctst>:

void inctst()
{
  8020ad:	55                   	push   %ebp
  8020ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8020b0:	6a 00                	push   $0x0
  8020b2:	6a 00                	push   $0x0
  8020b4:	6a 00                	push   $0x0
  8020b6:	6a 00                	push   $0x0
  8020b8:	6a 00                	push   $0x0
  8020ba:	6a 23                	push   $0x23
  8020bc:	e8 fd fb ff ff       	call   801cbe <syscall>
  8020c1:	83 c4 18             	add    $0x18,%esp
	return ;
  8020c4:	90                   	nop
}
  8020c5:	c9                   	leave  
  8020c6:	c3                   	ret    

008020c7 <gettst>:
uint32 gettst()
{
  8020c7:	55                   	push   %ebp
  8020c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8020ca:	6a 00                	push   $0x0
  8020cc:	6a 00                	push   $0x0
  8020ce:	6a 00                	push   $0x0
  8020d0:	6a 00                	push   $0x0
  8020d2:	6a 00                	push   $0x0
  8020d4:	6a 24                	push   $0x24
  8020d6:	e8 e3 fb ff ff       	call   801cbe <syscall>
  8020db:	83 c4 18             	add    $0x18,%esp
}
  8020de:	c9                   	leave  
  8020df:	c3                   	ret    

008020e0 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8020e0:	55                   	push   %ebp
  8020e1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8020e3:	6a 00                	push   $0x0
  8020e5:	6a 00                	push   $0x0
  8020e7:	6a 00                	push   $0x0
  8020e9:	6a 00                	push   $0x0
  8020eb:	6a 00                	push   $0x0
  8020ed:	6a 25                	push   $0x25
  8020ef:	e8 ca fb ff ff       	call   801cbe <syscall>
  8020f4:	83 c4 18             	add    $0x18,%esp
  8020f7:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8020fc:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802101:	c9                   	leave  
  802102:	c3                   	ret    

00802103 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802103:	55                   	push   %ebp
  802104:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802106:	8b 45 08             	mov    0x8(%ebp),%eax
  802109:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80210e:	6a 00                	push   $0x0
  802110:	6a 00                	push   $0x0
  802112:	6a 00                	push   $0x0
  802114:	6a 00                	push   $0x0
  802116:	ff 75 08             	pushl  0x8(%ebp)
  802119:	6a 26                	push   $0x26
  80211b:	e8 9e fb ff ff       	call   801cbe <syscall>
  802120:	83 c4 18             	add    $0x18,%esp
	return ;
  802123:	90                   	nop
}
  802124:	c9                   	leave  
  802125:	c3                   	ret    

00802126 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802126:	55                   	push   %ebp
  802127:	89 e5                	mov    %esp,%ebp
  802129:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80212a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80212d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802130:	8b 55 0c             	mov    0xc(%ebp),%edx
  802133:	8b 45 08             	mov    0x8(%ebp),%eax
  802136:	6a 00                	push   $0x0
  802138:	53                   	push   %ebx
  802139:	51                   	push   %ecx
  80213a:	52                   	push   %edx
  80213b:	50                   	push   %eax
  80213c:	6a 27                	push   $0x27
  80213e:	e8 7b fb ff ff       	call   801cbe <syscall>
  802143:	83 c4 18             	add    $0x18,%esp
}
  802146:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802149:	c9                   	leave  
  80214a:	c3                   	ret    

0080214b <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80214b:	55                   	push   %ebp
  80214c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80214e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802151:	8b 45 08             	mov    0x8(%ebp),%eax
  802154:	6a 00                	push   $0x0
  802156:	6a 00                	push   $0x0
  802158:	6a 00                	push   $0x0
  80215a:	52                   	push   %edx
  80215b:	50                   	push   %eax
  80215c:	6a 28                	push   $0x28
  80215e:	e8 5b fb ff ff       	call   801cbe <syscall>
  802163:	83 c4 18             	add    $0x18,%esp
}
  802166:	c9                   	leave  
  802167:	c3                   	ret    

00802168 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802168:	55                   	push   %ebp
  802169:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80216b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80216e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802171:	8b 45 08             	mov    0x8(%ebp),%eax
  802174:	6a 00                	push   $0x0
  802176:	51                   	push   %ecx
  802177:	ff 75 10             	pushl  0x10(%ebp)
  80217a:	52                   	push   %edx
  80217b:	50                   	push   %eax
  80217c:	6a 29                	push   $0x29
  80217e:	e8 3b fb ff ff       	call   801cbe <syscall>
  802183:	83 c4 18             	add    $0x18,%esp
}
  802186:	c9                   	leave  
  802187:	c3                   	ret    

00802188 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802188:	55                   	push   %ebp
  802189:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80218b:	6a 00                	push   $0x0
  80218d:	6a 00                	push   $0x0
  80218f:	ff 75 10             	pushl  0x10(%ebp)
  802192:	ff 75 0c             	pushl  0xc(%ebp)
  802195:	ff 75 08             	pushl  0x8(%ebp)
  802198:	6a 12                	push   $0x12
  80219a:	e8 1f fb ff ff       	call   801cbe <syscall>
  80219f:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a2:	90                   	nop
}
  8021a3:	c9                   	leave  
  8021a4:	c3                   	ret    

008021a5 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8021a5:	55                   	push   %ebp
  8021a6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8021a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 00                	push   $0x0
  8021b2:	6a 00                	push   $0x0
  8021b4:	52                   	push   %edx
  8021b5:	50                   	push   %eax
  8021b6:	6a 2a                	push   $0x2a
  8021b8:	e8 01 fb ff ff       	call   801cbe <syscall>
  8021bd:	83 c4 18             	add    $0x18,%esp
	return;
  8021c0:	90                   	nop
}
  8021c1:	c9                   	leave  
  8021c2:	c3                   	ret    

008021c3 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8021c3:	55                   	push   %ebp
  8021c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8021c6:	6a 00                	push   $0x0
  8021c8:	6a 00                	push   $0x0
  8021ca:	6a 00                	push   $0x0
  8021cc:	6a 00                	push   $0x0
  8021ce:	6a 00                	push   $0x0
  8021d0:	6a 2b                	push   $0x2b
  8021d2:	e8 e7 fa ff ff       	call   801cbe <syscall>
  8021d7:	83 c4 18             	add    $0x18,%esp
}
  8021da:	c9                   	leave  
  8021db:	c3                   	ret    

008021dc <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8021dc:	55                   	push   %ebp
  8021dd:	89 e5                	mov    %esp,%ebp
  8021df:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8021e2:	83 ec 04             	sub    $0x4,%esp
  8021e5:	68 d8 39 80 00       	push   $0x8039d8
  8021ea:	68 0a 01 00 00       	push   $0x10a
  8021ef:	68 e8 39 80 00       	push   $0x8039e8
  8021f4:	e8 2e 0d 00 00       	call   802f27 <_panic>

008021f9 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8021f9:	55                   	push   %ebp
  8021fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8021fc:	6a 00                	push   $0x0
  8021fe:	6a 00                	push   $0x0
  802200:	6a 00                	push   $0x0
  802202:	ff 75 0c             	pushl  0xc(%ebp)
  802205:	ff 75 08             	pushl  0x8(%ebp)
  802208:	6a 33                	push   $0x33
  80220a:	e8 af fa ff ff       	call   801cbe <syscall>
  80220f:	83 c4 18             	add    $0x18,%esp
	return;
  802212:	90                   	nop
}
  802213:	c9                   	leave  
  802214:	c3                   	ret    

00802215 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802215:	55                   	push   %ebp
  802216:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802218:	6a 00                	push   $0x0
  80221a:	6a 00                	push   $0x0
  80221c:	6a 00                	push   $0x0
  80221e:	ff 75 0c             	pushl  0xc(%ebp)
  802221:	ff 75 08             	pushl  0x8(%ebp)
  802224:	6a 34                	push   $0x34
  802226:	e8 93 fa ff ff       	call   801cbe <syscall>
  80222b:	83 c4 18             	add    $0x18,%esp
	return ;
  80222e:	90                   	nop
}
  80222f:	c9                   	leave  
  802230:	c3                   	ret    

00802231 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802231:	55                   	push   %ebp
  802232:	89 e5                	mov    %esp,%ebp
  802234:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802237:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80223e:	eb 36                	jmp    802276 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802240:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802243:	c1 e0 04             	shl    $0x4,%eax
  802246:	05 60 40 80 00       	add    $0x804060,%eax
  80224b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802251:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802254:	c1 e0 04             	shl    $0x4,%eax
  802257:	05 64 40 80 00       	add    $0x804064,%eax
  80225c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802262:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802265:	c1 e0 04             	shl    $0x4,%eax
  802268:	05 6c 40 80 00       	add    $0x80406c,%eax
  80226d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802273:	ff 45 fc             	incl   -0x4(%ebp)
  802276:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80227a:	7e c4                	jle    802240 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80227c:	90                   	nop
  80227d:	c9                   	leave  
  80227e:	c3                   	ret    

0080227f <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80227f:	55                   	push   %ebp
  802280:	89 e5                	mov    %esp,%ebp
  802282:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802285:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80228c:	eb 24                	jmp    8022b2 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80228e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802291:	c1 e0 04             	shl    $0x4,%eax
  802294:	05 6c 40 80 00       	add    $0x80406c,%eax
  802299:	8b 00                	mov    (%eax),%eax
  80229b:	83 ec 04             	sub    $0x4,%esp
  80229e:	50                   	push   %eax
  80229f:	ff 75 f4             	pushl  -0xc(%ebp)
  8022a2:	68 f8 39 80 00       	push   $0x8039f8
  8022a7:	e8 54 e3 ff ff       	call   800600 <cprintf>
  8022ac:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8022af:	ff 45 f4             	incl   -0xc(%ebp)
  8022b2:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8022b6:	7e d6                	jle    80228e <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8022b8:	90                   	nop
  8022b9:	c9                   	leave  
  8022ba:	c3                   	ret    

008022bb <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8022bb:	55                   	push   %ebp
  8022bc:	89 e5                	mov    %esp,%ebp
  8022be:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8022c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c4:	83 e8 0a             	sub    $0xa,%eax
  8022c7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8022ca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022cd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8022d0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8022d3:	8a 00                	mov    (%eax),%al
  8022d5:	0f b6 c0             	movzbl %al,%eax
  8022d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8022db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022de:	ba 01 00 00 00       	mov    $0x1,%edx
  8022e3:	88 c1                	mov    %al,%cl
  8022e5:	d3 e2                	shl    %cl,%edx
  8022e7:	89 d0                	mov    %edx,%eax

}
  8022e9:	c9                   	leave  
  8022ea:	c3                   	ret    

008022eb <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8022eb:	55                   	push   %ebp
  8022ec:	89 e5                	mov    %esp,%ebp
  8022ee:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8022f1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022f5:	75 0a                	jne    802301 <alloc_block+0x16>
  8022f7:	b8 00 00 00 00       	mov    $0x0,%eax
  8022fc:	e9 9e 04 00 00       	jmp    80279f <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802301:	8b 45 08             	mov    0x8(%ebp),%eax
  802304:	83 c0 0a             	add    $0xa,%eax
  802307:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80230a:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802311:	eb 1e                	jmp    802331 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802313:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802316:	ba 01 00 00 00       	mov    $0x1,%edx
  80231b:	88 c1                	mov    %al,%cl
  80231d:	d3 e2                	shl    %cl,%edx
  80231f:	89 d0                	mov    %edx,%eax
  802321:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802324:	72 08                	jb     80232e <alloc_block+0x43>
			level=i;
  802326:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802329:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80232c:	eb 09                	jmp    802337 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80232e:	ff 45 f0             	incl   -0x10(%ebp)
  802331:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802335:	7e dc                	jle    802313 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802337:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80233e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802341:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802344:	eb 23                	jmp    802369 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802346:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802349:	c1 e0 04             	shl    $0x4,%eax
  80234c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802351:	8b 00                	mov    (%eax),%eax
  802353:	85 c0                	test   %eax,%eax
  802355:	74 0f                	je     802366 <alloc_block+0x7b>
			found = 1;
  802357:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80235e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802361:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802364:	eb 09                	jmp    80236f <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802366:	ff 45 e4             	incl   -0x1c(%ebp)
  802369:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80236d:	7e d7                	jle    802346 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80236f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802373:	0f 85 4e 03 00 00    	jne    8026c7 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802379:	e8 f7 f2 ff ff       	call   801675 <create_buddy_space>
  80237e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802381:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802385:	75 0a                	jne    802391 <alloc_block+0xa6>
  802387:	b8 00 00 00 00       	mov    $0x0,%eax
  80238c:	e9 0e 04 00 00       	jmp    80279f <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802391:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802394:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802397:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80239a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80239d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023a0:	05 00 08 00 00       	add    $0x800,%eax
  8023a5:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8023a8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8023ab:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8023ae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023b1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8023b5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8023b8:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8023bb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023be:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8023c2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023c5:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8023c8:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8023cc:	75 14                	jne    8023e2 <alloc_block+0xf7>
  8023ce:	83 ec 04             	sub    $0x4,%esp
  8023d1:	68 08 3a 80 00       	push   $0x803a08
  8023d6:	6a 5a                	push   $0x5a
  8023d8:	68 2b 3a 80 00       	push   $0x803a2b
  8023dd:	e8 45 0b 00 00       	call   802f27 <_panic>
  8023e2:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8023e8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023eb:	89 50 02             	mov    %edx,0x2(%eax)
  8023ee:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023f1:	8b 40 02             	mov    0x2(%eax),%eax
  8023f4:	85 c0                	test   %eax,%eax
  8023f6:	74 0d                	je     802405 <alloc_block+0x11a>
  8023f8:	a1 10 41 80 00       	mov    0x804110,%eax
  8023fd:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802400:	89 50 06             	mov    %edx,0x6(%eax)
  802403:	eb 08                	jmp    80240d <alloc_block+0x122>
  802405:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802408:	a3 14 41 80 00       	mov    %eax,0x804114
  80240d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802410:	a3 10 41 80 00       	mov    %eax,0x804110
  802415:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802418:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80241f:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802424:	40                   	inc    %eax
  802425:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80242a:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80242e:	75 14                	jne    802444 <alloc_block+0x159>
  802430:	83 ec 04             	sub    $0x4,%esp
  802433:	68 08 3a 80 00       	push   $0x803a08
  802438:	6a 5b                	push   $0x5b
  80243a:	68 2b 3a 80 00       	push   $0x803a2b
  80243f:	e8 e3 0a 00 00       	call   802f27 <_panic>
  802444:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80244a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80244d:	89 50 02             	mov    %edx,0x2(%eax)
  802450:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802453:	8b 40 02             	mov    0x2(%eax),%eax
  802456:	85 c0                	test   %eax,%eax
  802458:	74 0d                	je     802467 <alloc_block+0x17c>
  80245a:	a1 10 41 80 00       	mov    0x804110,%eax
  80245f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802462:	89 50 06             	mov    %edx,0x6(%eax)
  802465:	eb 08                	jmp    80246f <alloc_block+0x184>
  802467:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80246a:	a3 14 41 80 00       	mov    %eax,0x804114
  80246f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802472:	a3 10 41 80 00       	mov    %eax,0x804110
  802477:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80247a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802481:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802486:	40                   	inc    %eax
  802487:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  80248c:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802493:	e9 2f 02 00 00       	jmp    8026c7 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802498:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80249b:	c1 e0 04             	shl    $0x4,%eax
  80249e:	05 60 40 80 00       	add    $0x804060,%eax
  8024a3:	8b 00                	mov    (%eax),%eax
  8024a5:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8024a8:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8024ac:	75 14                	jne    8024c2 <alloc_block+0x1d7>
  8024ae:	83 ec 04             	sub    $0x4,%esp
  8024b1:	68 43 3a 80 00       	push   $0x803a43
  8024b6:	6a 62                	push   $0x62
  8024b8:	68 2b 3a 80 00       	push   $0x803a2b
  8024bd:	e8 65 0a 00 00       	call   802f27 <_panic>
  8024c2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024c5:	8b 40 02             	mov    0x2(%eax),%eax
  8024c8:	85 c0                	test   %eax,%eax
  8024ca:	74 11                	je     8024dd <alloc_block+0x1f2>
  8024cc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024cf:	8b 40 02             	mov    0x2(%eax),%eax
  8024d2:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8024d5:	8b 52 06             	mov    0x6(%edx),%edx
  8024d8:	89 50 06             	mov    %edx,0x6(%eax)
  8024db:	eb 14                	jmp    8024f1 <alloc_block+0x206>
  8024dd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024e0:	8b 40 06             	mov    0x6(%eax),%eax
  8024e3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8024e6:	c1 e2 04             	shl    $0x4,%edx
  8024e9:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8024ef:	89 02                	mov    %eax,(%edx)
  8024f1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024f4:	8b 40 06             	mov    0x6(%eax),%eax
  8024f7:	85 c0                	test   %eax,%eax
  8024f9:	74 11                	je     80250c <alloc_block+0x221>
  8024fb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024fe:	8b 40 06             	mov    0x6(%eax),%eax
  802501:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802504:	8b 52 02             	mov    0x2(%edx),%edx
  802507:	89 50 02             	mov    %edx,0x2(%eax)
  80250a:	eb 14                	jmp    802520 <alloc_block+0x235>
  80250c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80250f:	8b 40 02             	mov    0x2(%eax),%eax
  802512:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802515:	c1 e2 04             	shl    $0x4,%edx
  802518:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80251e:	89 02                	mov    %eax,(%edx)
  802520:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802523:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80252a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80252d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802534:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802537:	c1 e0 04             	shl    $0x4,%eax
  80253a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80253f:	8b 00                	mov    (%eax),%eax
  802541:	8d 50 ff             	lea    -0x1(%eax),%edx
  802544:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802547:	c1 e0 04             	shl    $0x4,%eax
  80254a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80254f:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802551:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802554:	48                   	dec    %eax
  802555:	ba 01 00 00 00       	mov    $0x1,%edx
  80255a:	88 c1                	mov    %al,%cl
  80255c:	d3 e2                	shl    %cl,%edx
  80255e:	89 d0                	mov    %edx,%eax
  802560:	89 c2                	mov    %eax,%edx
  802562:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802565:	31 d0                	xor    %edx,%eax
  802567:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80256a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80256d:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802570:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802573:	8d 50 ff             	lea    -0x1(%eax),%edx
  802576:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802579:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80257b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80257e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802582:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802585:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802589:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80258c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80258f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802592:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802594:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802598:	75 14                	jne    8025ae <alloc_block+0x2c3>
  80259a:	83 ec 04             	sub    $0x4,%esp
  80259d:	68 08 3a 80 00       	push   $0x803a08
  8025a2:	6a 69                	push   $0x69
  8025a4:	68 2b 3a 80 00       	push   $0x803a2b
  8025a9:	e8 79 09 00 00       	call   802f27 <_panic>
  8025ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b1:	48                   	dec    %eax
  8025b2:	c1 e0 04             	shl    $0x4,%eax
  8025b5:	05 60 40 80 00       	add    $0x804060,%eax
  8025ba:	8b 10                	mov    (%eax),%edx
  8025bc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025bf:	89 50 02             	mov    %edx,0x2(%eax)
  8025c2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025c5:	8b 40 02             	mov    0x2(%eax),%eax
  8025c8:	85 c0                	test   %eax,%eax
  8025ca:	74 16                	je     8025e2 <alloc_block+0x2f7>
  8025cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025cf:	48                   	dec    %eax
  8025d0:	c1 e0 04             	shl    $0x4,%eax
  8025d3:	05 60 40 80 00       	add    $0x804060,%eax
  8025d8:	8b 00                	mov    (%eax),%eax
  8025da:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8025dd:	89 50 06             	mov    %edx,0x6(%eax)
  8025e0:	eb 12                	jmp    8025f4 <alloc_block+0x309>
  8025e2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025e5:	48                   	dec    %eax
  8025e6:	c1 e0 04             	shl    $0x4,%eax
  8025e9:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8025ef:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025f2:	89 02                	mov    %eax,(%edx)
  8025f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f7:	48                   	dec    %eax
  8025f8:	c1 e0 04             	shl    $0x4,%eax
  8025fb:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802601:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802604:	89 02                	mov    %eax,(%edx)
  802606:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802609:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802610:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802613:	48                   	dec    %eax
  802614:	89 c2                	mov    %eax,%edx
  802616:	c1 e2 04             	shl    $0x4,%edx
  802619:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80261f:	8b 12                	mov    (%edx),%edx
  802621:	42                   	inc    %edx
  802622:	c1 e0 04             	shl    $0x4,%eax
  802625:	05 6c 40 80 00       	add    $0x80406c,%eax
  80262a:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  80262c:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802630:	75 14                	jne    802646 <alloc_block+0x35b>
  802632:	83 ec 04             	sub    $0x4,%esp
  802635:	68 08 3a 80 00       	push   $0x803a08
  80263a:	6a 6a                	push   $0x6a
  80263c:	68 2b 3a 80 00       	push   $0x803a2b
  802641:	e8 e1 08 00 00       	call   802f27 <_panic>
  802646:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802649:	48                   	dec    %eax
  80264a:	c1 e0 04             	shl    $0x4,%eax
  80264d:	05 60 40 80 00       	add    $0x804060,%eax
  802652:	8b 10                	mov    (%eax),%edx
  802654:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802657:	89 50 02             	mov    %edx,0x2(%eax)
  80265a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80265d:	8b 40 02             	mov    0x2(%eax),%eax
  802660:	85 c0                	test   %eax,%eax
  802662:	74 16                	je     80267a <alloc_block+0x38f>
  802664:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802667:	48                   	dec    %eax
  802668:	c1 e0 04             	shl    $0x4,%eax
  80266b:	05 60 40 80 00       	add    $0x804060,%eax
  802670:	8b 00                	mov    (%eax),%eax
  802672:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802675:	89 50 06             	mov    %edx,0x6(%eax)
  802678:	eb 12                	jmp    80268c <alloc_block+0x3a1>
  80267a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80267d:	48                   	dec    %eax
  80267e:	c1 e0 04             	shl    $0x4,%eax
  802681:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802687:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80268a:	89 02                	mov    %eax,(%edx)
  80268c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268f:	48                   	dec    %eax
  802690:	c1 e0 04             	shl    $0x4,%eax
  802693:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802699:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80269c:	89 02                	mov    %eax,(%edx)
  80269e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026a1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ab:	48                   	dec    %eax
  8026ac:	89 c2                	mov    %eax,%edx
  8026ae:	c1 e2 04             	shl    $0x4,%edx
  8026b1:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8026b7:	8b 12                	mov    (%edx),%edx
  8026b9:	42                   	inc    %edx
  8026ba:	c1 e0 04             	shl    $0x4,%eax
  8026bd:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026c2:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8026c4:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8026c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ca:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8026cd:	0f 87 c5 fd ff ff    	ja     802498 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8026d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026d6:	c1 e0 04             	shl    $0x4,%eax
  8026d9:	05 60 40 80 00       	add    $0x804060,%eax
  8026de:	8b 00                	mov    (%eax),%eax
  8026e0:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8026e3:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8026e7:	75 14                	jne    8026fd <alloc_block+0x412>
  8026e9:	83 ec 04             	sub    $0x4,%esp
  8026ec:	68 43 3a 80 00       	push   $0x803a43
  8026f1:	6a 6e                	push   $0x6e
  8026f3:	68 2b 3a 80 00       	push   $0x803a2b
  8026f8:	e8 2a 08 00 00       	call   802f27 <_panic>
  8026fd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802700:	8b 40 02             	mov    0x2(%eax),%eax
  802703:	85 c0                	test   %eax,%eax
  802705:	74 11                	je     802718 <alloc_block+0x42d>
  802707:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80270a:	8b 40 02             	mov    0x2(%eax),%eax
  80270d:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802710:	8b 52 06             	mov    0x6(%edx),%edx
  802713:	89 50 06             	mov    %edx,0x6(%eax)
  802716:	eb 14                	jmp    80272c <alloc_block+0x441>
  802718:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80271b:	8b 40 06             	mov    0x6(%eax),%eax
  80271e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802721:	c1 e2 04             	shl    $0x4,%edx
  802724:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80272a:	89 02                	mov    %eax,(%edx)
  80272c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80272f:	8b 40 06             	mov    0x6(%eax),%eax
  802732:	85 c0                	test   %eax,%eax
  802734:	74 11                	je     802747 <alloc_block+0x45c>
  802736:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802739:	8b 40 06             	mov    0x6(%eax),%eax
  80273c:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80273f:	8b 52 02             	mov    0x2(%edx),%edx
  802742:	89 50 02             	mov    %edx,0x2(%eax)
  802745:	eb 14                	jmp    80275b <alloc_block+0x470>
  802747:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80274a:	8b 40 02             	mov    0x2(%eax),%eax
  80274d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802750:	c1 e2 04             	shl    $0x4,%edx
  802753:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802759:	89 02                	mov    %eax,(%edx)
  80275b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80275e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802765:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802768:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80276f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802772:	c1 e0 04             	shl    $0x4,%eax
  802775:	05 6c 40 80 00       	add    $0x80406c,%eax
  80277a:	8b 00                	mov    (%eax),%eax
  80277c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80277f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802782:	c1 e0 04             	shl    $0x4,%eax
  802785:	05 6c 40 80 00       	add    $0x80406c,%eax
  80278a:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80278c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80278f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802793:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802796:	83 c0 0a             	add    $0xa,%eax
  802799:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80279c:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80279f:	c9                   	leave  
  8027a0:	c3                   	ret    

008027a1 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8027a1:	55                   	push   %ebp
  8027a2:	89 e5                	mov    %esp,%ebp
  8027a4:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8027a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027aa:	83 e8 0a             	sub    $0xa,%eax
  8027ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8027b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8027b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027b9:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8027bd:	e9 1a 01 00 00       	jmp    8028dc <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8027c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027c5:	83 c0 0a             	add    $0xa,%eax
  8027c8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8027cb:	ff 75 ec             	pushl  -0x14(%ebp)
  8027ce:	e8 e8 fa ff ff       	call   8022bb <get_block_size>
  8027d3:	83 c4 04             	add    $0x4,%esp
  8027d6:	33 45 f4             	xor    -0xc(%ebp),%eax
  8027d9:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8027dc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027df:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8027e2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027e5:	8a 40 01             	mov    0x1(%eax),%al
  8027e8:	3c 01                	cmp    $0x1,%al
  8027ea:	0f 85 f9 00 00 00    	jne    8028e9 <free_block+0x148>
  8027f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027f3:	8a 10                	mov    (%eax),%dl
  8027f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027f8:	8a 00                	mov    (%eax),%al
  8027fa:	38 c2                	cmp    %al,%dl
  8027fc:	0f 85 e7 00 00 00    	jne    8028e9 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802802:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802805:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802808:	73 06                	jae    802810 <free_block+0x6f>
  80280a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80280d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802810:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802814:	75 17                	jne    80282d <free_block+0x8c>
  802816:	83 ec 04             	sub    $0x4,%esp
  802819:	68 43 3a 80 00       	push   $0x803a43
  80281e:	68 83 00 00 00       	push   $0x83
  802823:	68 2b 3a 80 00       	push   $0x803a2b
  802828:	e8 fa 06 00 00       	call   802f27 <_panic>
  80282d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802830:	8b 40 02             	mov    0x2(%eax),%eax
  802833:	85 c0                	test   %eax,%eax
  802835:	74 11                	je     802848 <free_block+0xa7>
  802837:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80283a:	8b 40 02             	mov    0x2(%eax),%eax
  80283d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802840:	8b 52 06             	mov    0x6(%edx),%edx
  802843:	89 50 06             	mov    %edx,0x6(%eax)
  802846:	eb 19                	jmp    802861 <free_block+0xc0>
  802848:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80284b:	8a 00                	mov    (%eax),%al
  80284d:	0f b6 d0             	movzbl %al,%edx
  802850:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802853:	8b 40 06             	mov    0x6(%eax),%eax
  802856:	c1 e2 04             	shl    $0x4,%edx
  802859:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80285f:	89 02                	mov    %eax,(%edx)
  802861:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802864:	8b 40 06             	mov    0x6(%eax),%eax
  802867:	85 c0                	test   %eax,%eax
  802869:	74 11                	je     80287c <free_block+0xdb>
  80286b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80286e:	8b 40 06             	mov    0x6(%eax),%eax
  802871:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802874:	8b 52 02             	mov    0x2(%edx),%edx
  802877:	89 50 02             	mov    %edx,0x2(%eax)
  80287a:	eb 19                	jmp    802895 <free_block+0xf4>
  80287c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80287f:	8a 00                	mov    (%eax),%al
  802881:	0f b6 d0             	movzbl %al,%edx
  802884:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802887:	8b 40 02             	mov    0x2(%eax),%eax
  80288a:	c1 e2 04             	shl    $0x4,%edx
  80288d:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802893:	89 02                	mov    %eax,(%edx)
  802895:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802898:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80289f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028a2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028a9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ac:	8a 00                	mov    (%eax),%al
  8028ae:	0f b6 c0             	movzbl %al,%eax
  8028b1:	89 c2                	mov    %eax,%edx
  8028b3:	c1 e2 04             	shl    $0x4,%edx
  8028b6:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8028bc:	8b 12                	mov    (%edx),%edx
  8028be:	4a                   	dec    %edx
  8028bf:	c1 e0 04             	shl    $0x4,%eax
  8028c2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028c7:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8028c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8028cf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028d2:	8a 00                	mov    (%eax),%al
  8028d4:	8d 50 01             	lea    0x1(%eax),%edx
  8028d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028da:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8028dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028df:	8a 00                	mov    (%eax),%al
  8028e1:	3c 0b                	cmp    $0xb,%al
  8028e3:	0f 86 d9 fe ff ff    	jbe    8027c2 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8028e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028ec:	8a 00                	mov    (%eax),%al
  8028ee:	3c 0b                	cmp    $0xb,%al
  8028f0:	76 1c                	jbe    80290e <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028f2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028f5:	83 c0 0a             	add    $0xa,%eax
  8028f8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8028fb:	83 ec 0c             	sub    $0xc,%esp
  8028fe:	ff 75 e0             	pushl  -0x20(%ebp)
  802901:	e8 b9 ed ff ff       	call   8016bf <delete_buddy_space>
  802906:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802909:	e9 af 00 00 00       	jmp    8029bd <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80290e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802912:	75 17                	jne    80292b <free_block+0x18a>
  802914:	83 ec 04             	sub    $0x4,%esp
  802917:	68 08 3a 80 00       	push   $0x803a08
  80291c:	68 8d 00 00 00       	push   $0x8d
  802921:	68 2b 3a 80 00       	push   $0x803a2b
  802926:	e8 fc 05 00 00       	call   802f27 <_panic>
  80292b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80292e:	8a 00                	mov    (%eax),%al
  802930:	0f b6 c0             	movzbl %al,%eax
  802933:	c1 e0 04             	shl    $0x4,%eax
  802936:	05 60 40 80 00       	add    $0x804060,%eax
  80293b:	8b 10                	mov    (%eax),%edx
  80293d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802940:	89 50 02             	mov    %edx,0x2(%eax)
  802943:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802946:	8b 40 02             	mov    0x2(%eax),%eax
  802949:	85 c0                	test   %eax,%eax
  80294b:	74 1a                	je     802967 <free_block+0x1c6>
  80294d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802950:	8a 00                	mov    (%eax),%al
  802952:	0f b6 c0             	movzbl %al,%eax
  802955:	c1 e0 04             	shl    $0x4,%eax
  802958:	05 60 40 80 00       	add    $0x804060,%eax
  80295d:	8b 00                	mov    (%eax),%eax
  80295f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802962:	89 50 06             	mov    %edx,0x6(%eax)
  802965:	eb 16                	jmp    80297d <free_block+0x1dc>
  802967:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80296a:	8a 00                	mov    (%eax),%al
  80296c:	0f b6 c0             	movzbl %al,%eax
  80296f:	c1 e0 04             	shl    $0x4,%eax
  802972:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802978:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80297b:	89 02                	mov    %eax,(%edx)
  80297d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802980:	8a 00                	mov    (%eax),%al
  802982:	0f b6 c0             	movzbl %al,%eax
  802985:	c1 e0 04             	shl    $0x4,%eax
  802988:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80298e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802991:	89 02                	mov    %eax,(%edx)
  802993:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802996:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80299d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a0:	8a 00                	mov    (%eax),%al
  8029a2:	0f b6 c0             	movzbl %al,%eax
  8029a5:	89 c2                	mov    %eax,%edx
  8029a7:	c1 e2 04             	shl    $0x4,%edx
  8029aa:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8029b0:	8b 12                	mov    (%edx),%edx
  8029b2:	42                   	inc    %edx
  8029b3:	c1 e0 04             	shl    $0x4,%eax
  8029b6:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029bb:	89 10                	mov    %edx,(%eax)
}
  8029bd:	90                   	nop
  8029be:	c9                   	leave  
  8029bf:	c3                   	ret    

008029c0 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8029c0:	55                   	push   %ebp
  8029c1:	89 e5                	mov    %esp,%ebp
  8029c3:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  8029c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c9:	83 e8 0a             	sub    $0xa,%eax
  8029cc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  8029cf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029d2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8029d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029d8:	83 c0 0a             	add    $0xa,%eax
  8029db:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8029de:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8029e5:	eb 1e                	jmp    802a05 <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  8029e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ea:	ba 01 00 00 00       	mov    $0x1,%edx
  8029ef:	88 c1                	mov    %al,%cl
  8029f1:	d3 e2                	shl    %cl,%edx
  8029f3:	89 d0                	mov    %edx,%eax
  8029f5:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8029f8:	72 08                	jb     802a02 <realloc_block+0x42>
			needed_level=i;
  8029fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a00:	eb 09                	jmp    802a0b <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802a02:	ff 45 f0             	incl   -0x10(%ebp)
  802a05:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a09:	7e dc                	jle    8029e7 <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  802a0b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a0e:	8a 00                	mov    (%eax),%al
  802a10:	0f b6 c0             	movzbl %al,%eax
  802a13:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802a16:	0f 8c 0b 01 00 00    	jl     802b27 <realloc_block+0x167>
		while(cur->level>needed_level){
  802a1c:	e9 ed 00 00 00       	jmp    802b0e <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  802a21:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a24:	8a 00                	mov    (%eax),%al
  802a26:	0f b6 c0             	movzbl %al,%eax
  802a29:	48                   	dec    %eax
  802a2a:	ba 01 00 00 00       	mov    $0x1,%edx
  802a2f:	88 c1                	mov    %al,%cl
  802a31:	d3 e2                	shl    %cl,%edx
  802a33:	89 d0                	mov    %edx,%eax
  802a35:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802a38:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802a3b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a3e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802a41:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a44:	8a 00                	mov    (%eax),%al
  802a46:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a49:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a4c:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802a4e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a51:	8a 10                	mov    (%eax),%dl
  802a53:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a56:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802a58:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a5b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802a5f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802a63:	75 17                	jne    802a7c <realloc_block+0xbc>
  802a65:	83 ec 04             	sub    $0x4,%esp
  802a68:	68 08 3a 80 00       	push   $0x803a08
  802a6d:	68 ae 00 00 00       	push   $0xae
  802a72:	68 2b 3a 80 00       	push   $0x803a2b
  802a77:	e8 ab 04 00 00       	call   802f27 <_panic>
  802a7c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a7f:	8a 00                	mov    (%eax),%al
  802a81:	0f b6 c0             	movzbl %al,%eax
  802a84:	c1 e0 04             	shl    $0x4,%eax
  802a87:	05 60 40 80 00       	add    $0x804060,%eax
  802a8c:	8b 10                	mov    (%eax),%edx
  802a8e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a91:	89 50 02             	mov    %edx,0x2(%eax)
  802a94:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a97:	8b 40 02             	mov    0x2(%eax),%eax
  802a9a:	85 c0                	test   %eax,%eax
  802a9c:	74 1a                	je     802ab8 <realloc_block+0xf8>
  802a9e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802aa1:	8a 00                	mov    (%eax),%al
  802aa3:	0f b6 c0             	movzbl %al,%eax
  802aa6:	c1 e0 04             	shl    $0x4,%eax
  802aa9:	05 60 40 80 00       	add    $0x804060,%eax
  802aae:	8b 00                	mov    (%eax),%eax
  802ab0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ab3:	89 50 06             	mov    %edx,0x6(%eax)
  802ab6:	eb 16                	jmp    802ace <realloc_block+0x10e>
  802ab8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802abb:	8a 00                	mov    (%eax),%al
  802abd:	0f b6 c0             	movzbl %al,%eax
  802ac0:	c1 e0 04             	shl    $0x4,%eax
  802ac3:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802ac9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802acc:	89 02                	mov    %eax,(%edx)
  802ace:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ad1:	8a 00                	mov    (%eax),%al
  802ad3:	0f b6 c0             	movzbl %al,%eax
  802ad6:	c1 e0 04             	shl    $0x4,%eax
  802ad9:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802adf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ae2:	89 02                	mov    %eax,(%edx)
  802ae4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ae7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802aee:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802af1:	8a 00                	mov    (%eax),%al
  802af3:	0f b6 c0             	movzbl %al,%eax
  802af6:	89 c2                	mov    %eax,%edx
  802af8:	c1 e2 04             	shl    $0x4,%edx
  802afb:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b01:	8b 12                	mov    (%edx),%edx
  802b03:	42                   	inc    %edx
  802b04:	c1 e0 04             	shl    $0x4,%eax
  802b07:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b0c:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802b0e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b11:	8a 00                	mov    (%eax),%al
  802b13:	0f b6 c0             	movzbl %al,%eax
  802b16:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b19:	0f 8f 02 ff ff ff    	jg     802a21 <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802b1f:	8b 45 08             	mov    0x8(%ebp),%eax
  802b22:	e9 11 02 00 00       	jmp    802d38 <realloc_block+0x378>
	}
	uint32 check_address=address;
  802b27:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b2a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802b2d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b30:	8a 00                	mov    (%eax),%al
  802b32:	0f b6 c0             	movzbl %al,%eax
  802b35:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802b38:	eb 42                	jmp    802b7c <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802b3a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b3d:	ba 01 00 00 00       	mov    $0x1,%edx
  802b42:	88 c1                	mov    %al,%cl
  802b44:	d3 e2                	shl    %cl,%edx
  802b46:	89 d0                	mov    %edx,%eax
  802b48:	33 45 ec             	xor    -0x14(%ebp),%eax
  802b4b:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802b4e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b51:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802b54:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b57:	8a 40 01             	mov    0x1(%eax),%al
  802b5a:	3c 01                	cmp    $0x1,%al
  802b5c:	75 26                	jne    802b84 <realloc_block+0x1c4>
  802b5e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b61:	8a 00                	mov    (%eax),%al
  802b63:	0f b6 c0             	movzbl %al,%eax
  802b66:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802b69:	75 19                	jne    802b84 <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  802b6b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b6e:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802b71:	73 06                	jae    802b79 <realloc_block+0x1b9>
  802b73:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b76:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802b79:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802b7c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b7f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b82:	7c b6                	jl     802b3a <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802b84:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802b87:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b8a:	0f 85 56 01 00 00    	jne    802ce6 <realloc_block+0x326>
		check_address=address;
  802b90:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b93:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802b96:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b99:	8a 00                	mov    (%eax),%al
  802b9b:	0f b6 c0             	movzbl %al,%eax
  802b9e:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802ba1:	e9 e4 00 00 00       	jmp    802c8a <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802ba6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ba9:	ba 01 00 00 00       	mov    $0x1,%edx
  802bae:	88 c1                	mov    %al,%cl
  802bb0:	d3 e2                	shl    %cl,%edx
  802bb2:	89 d0                	mov    %edx,%eax
  802bb4:	33 45 ec             	xor    -0x14(%ebp),%eax
  802bb7:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802bba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bbd:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802bc0:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802bc4:	75 17                	jne    802bdd <realloc_block+0x21d>
  802bc6:	83 ec 04             	sub    $0x4,%esp
  802bc9:	68 43 3a 80 00       	push   $0x803a43
  802bce:	68 c4 00 00 00       	push   $0xc4
  802bd3:	68 2b 3a 80 00       	push   $0x803a2b
  802bd8:	e8 4a 03 00 00       	call   802f27 <_panic>
  802bdd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802be0:	8b 40 02             	mov    0x2(%eax),%eax
  802be3:	85 c0                	test   %eax,%eax
  802be5:	74 11                	je     802bf8 <realloc_block+0x238>
  802be7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bea:	8b 40 02             	mov    0x2(%eax),%eax
  802bed:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802bf0:	8b 52 06             	mov    0x6(%edx),%edx
  802bf3:	89 50 06             	mov    %edx,0x6(%eax)
  802bf6:	eb 19                	jmp    802c11 <realloc_block+0x251>
  802bf8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bfb:	8a 00                	mov    (%eax),%al
  802bfd:	0f b6 d0             	movzbl %al,%edx
  802c00:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c03:	8b 40 06             	mov    0x6(%eax),%eax
  802c06:	c1 e2 04             	shl    $0x4,%edx
  802c09:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802c0f:	89 02                	mov    %eax,(%edx)
  802c11:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c14:	8b 40 06             	mov    0x6(%eax),%eax
  802c17:	85 c0                	test   %eax,%eax
  802c19:	74 11                	je     802c2c <realloc_block+0x26c>
  802c1b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c1e:	8b 40 06             	mov    0x6(%eax),%eax
  802c21:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802c24:	8b 52 02             	mov    0x2(%edx),%edx
  802c27:	89 50 02             	mov    %edx,0x2(%eax)
  802c2a:	eb 19                	jmp    802c45 <realloc_block+0x285>
  802c2c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c2f:	8a 00                	mov    (%eax),%al
  802c31:	0f b6 d0             	movzbl %al,%edx
  802c34:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c37:	8b 40 02             	mov    0x2(%eax),%eax
  802c3a:	c1 e2 04             	shl    $0x4,%edx
  802c3d:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802c43:	89 02                	mov    %eax,(%edx)
  802c45:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c48:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c4f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c52:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c59:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c5c:	8a 00                	mov    (%eax),%al
  802c5e:	0f b6 c0             	movzbl %al,%eax
  802c61:	89 c2                	mov    %eax,%edx
  802c63:	c1 e2 04             	shl    $0x4,%edx
  802c66:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802c6c:	8b 12                	mov    (%edx),%edx
  802c6e:	4a                   	dec    %edx
  802c6f:	c1 e0 04             	shl    $0x4,%eax
  802c72:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c77:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802c79:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c7c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c7f:	73 06                	jae    802c87 <realloc_block+0x2c7>
  802c81:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c84:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c87:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802c8a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c8d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c90:	0f 8c 10 ff ff ff    	jl     802ba6 <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802c96:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c99:	83 c0 0a             	add    $0xa,%eax
  802c9c:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802c9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca2:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802ca5:	74 23                	je     802cca <realloc_block+0x30a>
  802ca7:	83 ec 0c             	sub    $0xc,%esp
  802caa:	ff 75 08             	pushl  0x8(%ebp)
  802cad:	e8 09 f6 ff ff       	call   8022bb <get_block_size>
  802cb2:	83 c4 10             	add    $0x10,%esp
  802cb5:	83 e8 0a             	sub    $0xa,%eax
  802cb8:	83 ec 04             	sub    $0x4,%esp
  802cbb:	50                   	push   %eax
  802cbc:	ff 75 08             	pushl  0x8(%ebp)
  802cbf:	ff 75 c0             	pushl  -0x40(%ebp)
  802cc2:	e8 1b e3 ff ff       	call   800fe2 <memmove>
  802cc7:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802cca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ccd:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802cd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cd3:	88 c2                	mov    %al,%dl
  802cd5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cd8:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802cda:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cdd:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802ce1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ce4:	eb 52                	jmp    802d38 <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  802ce6:	83 ec 0c             	sub    $0xc,%esp
  802ce9:	ff 75 0c             	pushl  0xc(%ebp)
  802cec:	e8 fa f5 ff ff       	call   8022eb <alloc_block>
  802cf1:	83 c4 10             	add    $0x10,%esp
  802cf4:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802cf7:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802cfb:	74 36                	je     802d33 <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802cfd:	83 ec 0c             	sub    $0xc,%esp
  802d00:	ff 75 08             	pushl  0x8(%ebp)
  802d03:	e8 b3 f5 ff ff       	call   8022bb <get_block_size>
  802d08:	83 c4 10             	add    $0x10,%esp
  802d0b:	83 e8 0a             	sub    $0xa,%eax
  802d0e:	83 ec 04             	sub    $0x4,%esp
  802d11:	50                   	push   %eax
  802d12:	ff 75 08             	pushl  0x8(%ebp)
  802d15:	ff 75 b8             	pushl  -0x48(%ebp)
  802d18:	e8 4d e2 ff ff       	call   800f6a <memcpy>
  802d1d:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802d20:	83 ec 0c             	sub    $0xc,%esp
  802d23:	ff 75 08             	pushl  0x8(%ebp)
  802d26:	e8 76 fa ff ff       	call   8027a1 <free_block>
  802d2b:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802d2e:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802d31:	eb 05                	jmp    802d38 <realloc_block+0x378>
	}
	return NULL;
  802d33:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802d38:	c9                   	leave  
  802d39:	c3                   	ret    

00802d3a <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802d3a:	55                   	push   %ebp
  802d3b:	89 e5                	mov    %esp,%ebp
  802d3d:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802d40:	83 ec 04             	sub    $0x4,%esp
  802d43:	68 64 3a 80 00       	push   $0x803a64
  802d48:	6a 07                	push   $0x7
  802d4a:	68 93 3a 80 00       	push   $0x803a93
  802d4f:	e8 d3 01 00 00       	call   802f27 <_panic>

00802d54 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802d54:	55                   	push   %ebp
  802d55:	89 e5                	mov    %esp,%ebp
  802d57:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802d5a:	83 ec 04             	sub    $0x4,%esp
  802d5d:	68 a4 3a 80 00       	push   $0x803aa4
  802d62:	6a 0b                	push   $0xb
  802d64:	68 93 3a 80 00       	push   $0x803a93
  802d69:	e8 b9 01 00 00       	call   802f27 <_panic>

00802d6e <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802d6e:	55                   	push   %ebp
  802d6f:	89 e5                	mov    %esp,%ebp
  802d71:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802d74:	83 ec 04             	sub    $0x4,%esp
  802d77:	68 d0 3a 80 00       	push   $0x803ad0
  802d7c:	6a 10                	push   $0x10
  802d7e:	68 93 3a 80 00       	push   $0x803a93
  802d83:	e8 9f 01 00 00       	call   802f27 <_panic>

00802d88 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802d88:	55                   	push   %ebp
  802d89:	89 e5                	mov    %esp,%ebp
  802d8b:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802d8e:	83 ec 04             	sub    $0x4,%esp
  802d91:	68 00 3b 80 00       	push   $0x803b00
  802d96:	6a 15                	push   $0x15
  802d98:	68 93 3a 80 00       	push   $0x803a93
  802d9d:	e8 85 01 00 00       	call   802f27 <_panic>

00802da2 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802da2:	55                   	push   %ebp
  802da3:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802da5:	8b 45 08             	mov    0x8(%ebp),%eax
  802da8:	8b 40 10             	mov    0x10(%eax),%eax
}
  802dab:	5d                   	pop    %ebp
  802dac:	c3                   	ret    

00802dad <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  802dad:	55                   	push   %ebp
  802dae:	89 e5                	mov    %esp,%ebp
  802db0:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  802db3:	8b 55 08             	mov    0x8(%ebp),%edx
  802db6:	89 d0                	mov    %edx,%eax
  802db8:	c1 e0 02             	shl    $0x2,%eax
  802dbb:	01 d0                	add    %edx,%eax
  802dbd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dc4:	01 d0                	add    %edx,%eax
  802dc6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dcd:	01 d0                	add    %edx,%eax
  802dcf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802dd6:	01 d0                	add    %edx,%eax
  802dd8:	c1 e0 04             	shl    $0x4,%eax
  802ddb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  802dde:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802de5:	0f 31                	rdtsc  
  802de7:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802dea:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802ded:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802df0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802df3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802df6:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802df9:	eb 46                	jmp    802e41 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  802dfb:	0f 31                	rdtsc  
  802dfd:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802e00:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  802e03:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802e06:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802e09:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802e0c:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  802e0f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802e12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e15:	29 c2                	sub    %eax,%edx
  802e17:	89 d0                	mov    %edx,%eax
  802e19:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  802e1c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e1f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e22:	89 d1                	mov    %edx,%ecx
  802e24:	29 c1                	sub    %eax,%ecx
  802e26:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802e29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802e2c:	39 c2                	cmp    %eax,%edx
  802e2e:	0f 97 c0             	seta   %al
  802e31:	0f b6 c0             	movzbl %al,%eax
  802e34:	29 c1                	sub    %eax,%ecx
  802e36:	89 c8                	mov    %ecx,%eax
  802e38:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  802e3b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802e3e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  802e41:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e44:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802e47:	72 b2                	jb     802dfb <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  802e49:	90                   	nop
  802e4a:	c9                   	leave  
  802e4b:	c3                   	ret    

00802e4c <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  802e4c:	55                   	push   %ebp
  802e4d:	89 e5                	mov    %esp,%ebp
  802e4f:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  802e52:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  802e59:	eb 03                	jmp    802e5e <busy_wait+0x12>
  802e5b:	ff 45 fc             	incl   -0x4(%ebp)
  802e5e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e61:	3b 45 08             	cmp    0x8(%ebp),%eax
  802e64:	72 f5                	jb     802e5b <busy_wait+0xf>
	return i;
  802e66:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802e69:	c9                   	leave  
  802e6a:	c3                   	ret    

00802e6b <init_uspinlock>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.ALL] PROTECTION - [0] GIVEN USER SPIN LOCK

void init_uspinlock(struct uspinlock *lk, char *name, bool isOpened)
{
  802e6b:	55                   	push   %ebp
  802e6c:	89 e5                	mov    %esp,%ebp
  802e6e:	83 ec 08             	sub    $0x8,%esp
	assert(isOpened == 0 || isOpened == 1);
  802e71:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e75:	74 1c                	je     802e93 <init_uspinlock+0x28>
  802e77:	83 7d 10 01          	cmpl   $0x1,0x10(%ebp)
  802e7b:	74 16                	je     802e93 <init_uspinlock+0x28>
  802e7d:	68 30 3b 80 00       	push   $0x803b30
  802e82:	68 4f 3b 80 00       	push   $0x803b4f
  802e87:	6a 15                	push   $0x15
  802e89:	68 64 3b 80 00       	push   $0x803b64
  802e8e:	e8 94 00 00 00       	call   802f27 <_panic>
	strcpy(lk->name, name);
  802e93:	8b 45 08             	mov    0x8(%ebp),%eax
  802e96:	83 c0 04             	add    $0x4,%eax
  802e99:	83 ec 08             	sub    $0x8,%esp
  802e9c:	ff 75 0c             	pushl  0xc(%ebp)
  802e9f:	50                   	push   %eax
  802ea0:	e8 83 de ff ff       	call   800d28 <strcpy>
  802ea5:	83 c4 10             	add    $0x10,%esp
	lk->locked = (1 - isOpened);
  802ea8:	b8 01 00 00 00       	mov    $0x1,%eax
  802ead:	2b 45 10             	sub    0x10(%ebp),%eax
  802eb0:	89 c2                	mov    %eax,%edx
  802eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb5:	89 10                	mov    %edx,(%eax)
}
  802eb7:	90                   	nop
  802eb8:	c9                   	leave  
  802eb9:	c3                   	ret    

00802eba <acquire_uspinlock>:
// Acquire the lock.
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void acquire_uspinlock(struct uspinlock *lk)
{
  802eba:	55                   	push   %ebp
  802ebb:	89 e5                	mov    %esp,%ebp
  802ebd:	83 ec 10             	sub    $0x10,%esp
	// The xchg is atomic.
	while(xchg(&lk->locked, 1) != 0) ;
  802ec0:	90                   	nop
  802ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec4:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802ec7:	c7 45 f8 01 00 00 00 	movl   $0x1,-0x8(%ebp)
xchg(volatile uint32 *addr, uint32 newval)
{
  uint32 result;

  // The + in "+m" denotes a read-modify-write operand.
  __asm __volatile("lock; xchgl %0, %1" :
  802ece:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ed1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ed4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802ed7:	f0 87 02             	lock xchg %eax,(%edx)
  802eda:	89 45 f4             	mov    %eax,-0xc(%ebp)
               "+m" (*addr), "=a" (result) :
               "1" (newval) :
               "cc");
  return result;
  802edd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ee0:	85 c0                	test   %eax,%eax
  802ee2:	75 dd                	jne    802ec1 <acquire_uspinlock+0x7>
	//cprintf("[%d: %s] ACQUIRED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);

	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that the critical section's memory
	// references happen after the lock is acquired.
	__sync_synchronize();
  802ee4:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
}
  802ee9:	90                   	nop
  802eea:	c9                   	leave  
  802eeb:	c3                   	ret    

00802eec <release_uspinlock>:

// Release the lock.
void release_uspinlock(struct uspinlock *lk)
{
  802eec:	55                   	push   %ebp
  802eed:	89 e5                	mov    %esp,%ebp
  802eef:	83 ec 08             	sub    $0x8,%esp
	if(!(lk->locked))
  802ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef5:	8b 00                	mov    (%eax),%eax
  802ef7:	85 c0                	test   %eax,%eax
  802ef9:	75 18                	jne    802f13 <release_uspinlock+0x27>
	{
		panic("release: lock \"%s\" is not held!", lk->name);
  802efb:	8b 45 08             	mov    0x8(%ebp),%eax
  802efe:	83 c0 04             	add    $0x4,%eax
  802f01:	50                   	push   %eax
  802f02:	68 74 3b 80 00       	push   $0x803b74
  802f07:	6a 30                	push   $0x30
  802f09:	68 64 3b 80 00       	push   $0x803b64
  802f0e:	e8 14 00 00 00       	call   802f27 <_panic>
	// Tell the C compiler and the processor to not move loads or stores
	// past this point, to ensure that all the stores in the critical
	// section are visible to other cores before the lock is released.
	// Both the C compiler and the hardware may re-order loads and
	// stores; __sync_synchronize() tells them both not to.
	__sync_synchronize();
  802f13:	f0 83 0c 24 00       	lock orl $0x0,(%esp)

	// Release the lock, equivalent to lk->locked = 0.
	// This code can't use a C assignment, since it might
	// not be atomic. A real OS would use C atomics here.
	asm volatile("movl $0, %0" : "+m" (lk->locked) : );
  802f18:	8b 45 08             	mov    0x8(%ebp),%eax
  802f1b:	8b 55 08             	mov    0x8(%ebp),%edx
  802f1e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	//cprintf("[%d: %s] RELEASED spinlock [%s]\n", myEnv->env_id, myEnv->prog_name, lk->name);
}
  802f24:	90                   	nop
  802f25:	c9                   	leave  
  802f26:	c3                   	ret    

00802f27 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802f27:	55                   	push   %ebp
  802f28:	89 e5                	mov    %esp,%ebp
  802f2a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802f2d:	8d 45 10             	lea    0x10(%ebp),%eax
  802f30:	83 c0 04             	add    $0x4,%eax
  802f33:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802f36:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802f3b:	85 c0                	test   %eax,%eax
  802f3d:	74 16                	je     802f55 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802f3f:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802f44:	83 ec 08             	sub    $0x8,%esp
  802f47:	50                   	push   %eax
  802f48:	68 94 3b 80 00       	push   $0x803b94
  802f4d:	e8 ae d6 ff ff       	call   800600 <cprintf>
  802f52:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802f55:	a1 04 40 80 00       	mov    0x804004,%eax
  802f5a:	83 ec 0c             	sub    $0xc,%esp
  802f5d:	ff 75 0c             	pushl  0xc(%ebp)
  802f60:	ff 75 08             	pushl  0x8(%ebp)
  802f63:	50                   	push   %eax
  802f64:	68 9c 3b 80 00       	push   $0x803b9c
  802f69:	6a 74                	push   $0x74
  802f6b:	e8 bd d6 ff ff       	call   80062d <cprintf_colored>
  802f70:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802f73:	8b 45 10             	mov    0x10(%ebp),%eax
  802f76:	83 ec 08             	sub    $0x8,%esp
  802f79:	ff 75 f4             	pushl  -0xc(%ebp)
  802f7c:	50                   	push   %eax
  802f7d:	e8 0f d6 ff ff       	call   800591 <vcprintf>
  802f82:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802f85:	83 ec 08             	sub    $0x8,%esp
  802f88:	6a 00                	push   $0x0
  802f8a:	68 c4 3b 80 00       	push   $0x803bc4
  802f8f:	e8 fd d5 ff ff       	call   800591 <vcprintf>
  802f94:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802f97:	e8 76 d5 ff ff       	call   800512 <exit>

	// should not return here
	while (1) ;
  802f9c:	eb fe                	jmp    802f9c <_panic+0x75>

00802f9e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802f9e:	55                   	push   %ebp
  802f9f:	89 e5                	mov    %esp,%ebp
  802fa1:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802fa4:	a1 20 40 80 00       	mov    0x804020,%eax
  802fa9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802faf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fb2:	39 c2                	cmp    %eax,%edx
  802fb4:	74 14                	je     802fca <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802fb6:	83 ec 04             	sub    $0x4,%esp
  802fb9:	68 c8 3b 80 00       	push   $0x803bc8
  802fbe:	6a 26                	push   $0x26
  802fc0:	68 14 3c 80 00       	push   $0x803c14
  802fc5:	e8 5d ff ff ff       	call   802f27 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802fca:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802fd1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802fd8:	e9 c5 00 00 00       	jmp    8030a2 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802fdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802fe7:	8b 45 08             	mov    0x8(%ebp),%eax
  802fea:	01 d0                	add    %edx,%eax
  802fec:	8b 00                	mov    (%eax),%eax
  802fee:	85 c0                	test   %eax,%eax
  802ff0:	75 08                	jne    802ffa <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802ff2:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802ff5:	e9 a5 00 00 00       	jmp    80309f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802ffa:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803001:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803008:	eb 69                	jmp    803073 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80300a:	a1 20 40 80 00       	mov    0x804020,%eax
  80300f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803015:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803018:	89 d0                	mov    %edx,%eax
  80301a:	01 c0                	add    %eax,%eax
  80301c:	01 d0                	add    %edx,%eax
  80301e:	c1 e0 03             	shl    $0x3,%eax
  803021:	01 c8                	add    %ecx,%eax
  803023:	8a 40 04             	mov    0x4(%eax),%al
  803026:	84 c0                	test   %al,%al
  803028:	75 46                	jne    803070 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80302a:	a1 20 40 80 00       	mov    0x804020,%eax
  80302f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803035:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803038:	89 d0                	mov    %edx,%eax
  80303a:	01 c0                	add    %eax,%eax
  80303c:	01 d0                	add    %edx,%eax
  80303e:	c1 e0 03             	shl    $0x3,%eax
  803041:	01 c8                	add    %ecx,%eax
  803043:	8b 00                	mov    (%eax),%eax
  803045:	89 45 dc             	mov    %eax,-0x24(%ebp)
  803048:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80304b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803050:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  803052:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803055:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80305c:	8b 45 08             	mov    0x8(%ebp),%eax
  80305f:	01 c8                	add    %ecx,%eax
  803061:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803063:	39 c2                	cmp    %eax,%edx
  803065:	75 09                	jne    803070 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  803067:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80306e:	eb 15                	jmp    803085 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803070:	ff 45 e8             	incl   -0x18(%ebp)
  803073:	a1 20 40 80 00       	mov    0x804020,%eax
  803078:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80307e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803081:	39 c2                	cmp    %eax,%edx
  803083:	77 85                	ja     80300a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803085:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803089:	75 14                	jne    80309f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80308b:	83 ec 04             	sub    $0x4,%esp
  80308e:	68 20 3c 80 00       	push   $0x803c20
  803093:	6a 3a                	push   $0x3a
  803095:	68 14 3c 80 00       	push   $0x803c14
  80309a:	e8 88 fe ff ff       	call   802f27 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80309f:	ff 45 f0             	incl   -0x10(%ebp)
  8030a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8030a8:	0f 8c 2f ff ff ff    	jl     802fdd <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8030ae:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030b5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8030bc:	eb 26                	jmp    8030e4 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8030be:	a1 20 40 80 00       	mov    0x804020,%eax
  8030c3:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8030c9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8030cc:	89 d0                	mov    %edx,%eax
  8030ce:	01 c0                	add    %eax,%eax
  8030d0:	01 d0                	add    %edx,%eax
  8030d2:	c1 e0 03             	shl    $0x3,%eax
  8030d5:	01 c8                	add    %ecx,%eax
  8030d7:	8a 40 04             	mov    0x4(%eax),%al
  8030da:	3c 01                	cmp    $0x1,%al
  8030dc:	75 03                	jne    8030e1 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8030de:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030e1:	ff 45 e0             	incl   -0x20(%ebp)
  8030e4:	a1 20 40 80 00       	mov    0x804020,%eax
  8030e9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8030ef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030f2:	39 c2                	cmp    %eax,%edx
  8030f4:	77 c8                	ja     8030be <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8030f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030f9:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8030fc:	74 14                	je     803112 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8030fe:	83 ec 04             	sub    $0x4,%esp
  803101:	68 74 3c 80 00       	push   $0x803c74
  803106:	6a 44                	push   $0x44
  803108:	68 14 3c 80 00       	push   $0x803c14
  80310d:	e8 15 fe ff ff       	call   802f27 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803112:	90                   	nop
  803113:	c9                   	leave  
  803114:	c3                   	ret    
  803115:	66 90                	xchg   %ax,%ax
  803117:	90                   	nop

00803118 <__udivdi3>:
  803118:	55                   	push   %ebp
  803119:	57                   	push   %edi
  80311a:	56                   	push   %esi
  80311b:	53                   	push   %ebx
  80311c:	83 ec 1c             	sub    $0x1c,%esp
  80311f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803123:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803127:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80312b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80312f:	89 ca                	mov    %ecx,%edx
  803131:	89 f8                	mov    %edi,%eax
  803133:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803137:	85 f6                	test   %esi,%esi
  803139:	75 2d                	jne    803168 <__udivdi3+0x50>
  80313b:	39 cf                	cmp    %ecx,%edi
  80313d:	77 65                	ja     8031a4 <__udivdi3+0x8c>
  80313f:	89 fd                	mov    %edi,%ebp
  803141:	85 ff                	test   %edi,%edi
  803143:	75 0b                	jne    803150 <__udivdi3+0x38>
  803145:	b8 01 00 00 00       	mov    $0x1,%eax
  80314a:	31 d2                	xor    %edx,%edx
  80314c:	f7 f7                	div    %edi
  80314e:	89 c5                	mov    %eax,%ebp
  803150:	31 d2                	xor    %edx,%edx
  803152:	89 c8                	mov    %ecx,%eax
  803154:	f7 f5                	div    %ebp
  803156:	89 c1                	mov    %eax,%ecx
  803158:	89 d8                	mov    %ebx,%eax
  80315a:	f7 f5                	div    %ebp
  80315c:	89 cf                	mov    %ecx,%edi
  80315e:	89 fa                	mov    %edi,%edx
  803160:	83 c4 1c             	add    $0x1c,%esp
  803163:	5b                   	pop    %ebx
  803164:	5e                   	pop    %esi
  803165:	5f                   	pop    %edi
  803166:	5d                   	pop    %ebp
  803167:	c3                   	ret    
  803168:	39 ce                	cmp    %ecx,%esi
  80316a:	77 28                	ja     803194 <__udivdi3+0x7c>
  80316c:	0f bd fe             	bsr    %esi,%edi
  80316f:	83 f7 1f             	xor    $0x1f,%edi
  803172:	75 40                	jne    8031b4 <__udivdi3+0x9c>
  803174:	39 ce                	cmp    %ecx,%esi
  803176:	72 0a                	jb     803182 <__udivdi3+0x6a>
  803178:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80317c:	0f 87 9e 00 00 00    	ja     803220 <__udivdi3+0x108>
  803182:	b8 01 00 00 00       	mov    $0x1,%eax
  803187:	89 fa                	mov    %edi,%edx
  803189:	83 c4 1c             	add    $0x1c,%esp
  80318c:	5b                   	pop    %ebx
  80318d:	5e                   	pop    %esi
  80318e:	5f                   	pop    %edi
  80318f:	5d                   	pop    %ebp
  803190:	c3                   	ret    
  803191:	8d 76 00             	lea    0x0(%esi),%esi
  803194:	31 ff                	xor    %edi,%edi
  803196:	31 c0                	xor    %eax,%eax
  803198:	89 fa                	mov    %edi,%edx
  80319a:	83 c4 1c             	add    $0x1c,%esp
  80319d:	5b                   	pop    %ebx
  80319e:	5e                   	pop    %esi
  80319f:	5f                   	pop    %edi
  8031a0:	5d                   	pop    %ebp
  8031a1:	c3                   	ret    
  8031a2:	66 90                	xchg   %ax,%ax
  8031a4:	89 d8                	mov    %ebx,%eax
  8031a6:	f7 f7                	div    %edi
  8031a8:	31 ff                	xor    %edi,%edi
  8031aa:	89 fa                	mov    %edi,%edx
  8031ac:	83 c4 1c             	add    $0x1c,%esp
  8031af:	5b                   	pop    %ebx
  8031b0:	5e                   	pop    %esi
  8031b1:	5f                   	pop    %edi
  8031b2:	5d                   	pop    %ebp
  8031b3:	c3                   	ret    
  8031b4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8031b9:	89 eb                	mov    %ebp,%ebx
  8031bb:	29 fb                	sub    %edi,%ebx
  8031bd:	89 f9                	mov    %edi,%ecx
  8031bf:	d3 e6                	shl    %cl,%esi
  8031c1:	89 c5                	mov    %eax,%ebp
  8031c3:	88 d9                	mov    %bl,%cl
  8031c5:	d3 ed                	shr    %cl,%ebp
  8031c7:	89 e9                	mov    %ebp,%ecx
  8031c9:	09 f1                	or     %esi,%ecx
  8031cb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8031cf:	89 f9                	mov    %edi,%ecx
  8031d1:	d3 e0                	shl    %cl,%eax
  8031d3:	89 c5                	mov    %eax,%ebp
  8031d5:	89 d6                	mov    %edx,%esi
  8031d7:	88 d9                	mov    %bl,%cl
  8031d9:	d3 ee                	shr    %cl,%esi
  8031db:	89 f9                	mov    %edi,%ecx
  8031dd:	d3 e2                	shl    %cl,%edx
  8031df:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031e3:	88 d9                	mov    %bl,%cl
  8031e5:	d3 e8                	shr    %cl,%eax
  8031e7:	09 c2                	or     %eax,%edx
  8031e9:	89 d0                	mov    %edx,%eax
  8031eb:	89 f2                	mov    %esi,%edx
  8031ed:	f7 74 24 0c          	divl   0xc(%esp)
  8031f1:	89 d6                	mov    %edx,%esi
  8031f3:	89 c3                	mov    %eax,%ebx
  8031f5:	f7 e5                	mul    %ebp
  8031f7:	39 d6                	cmp    %edx,%esi
  8031f9:	72 19                	jb     803214 <__udivdi3+0xfc>
  8031fb:	74 0b                	je     803208 <__udivdi3+0xf0>
  8031fd:	89 d8                	mov    %ebx,%eax
  8031ff:	31 ff                	xor    %edi,%edi
  803201:	e9 58 ff ff ff       	jmp    80315e <__udivdi3+0x46>
  803206:	66 90                	xchg   %ax,%ax
  803208:	8b 54 24 08          	mov    0x8(%esp),%edx
  80320c:	89 f9                	mov    %edi,%ecx
  80320e:	d3 e2                	shl    %cl,%edx
  803210:	39 c2                	cmp    %eax,%edx
  803212:	73 e9                	jae    8031fd <__udivdi3+0xe5>
  803214:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803217:	31 ff                	xor    %edi,%edi
  803219:	e9 40 ff ff ff       	jmp    80315e <__udivdi3+0x46>
  80321e:	66 90                	xchg   %ax,%ax
  803220:	31 c0                	xor    %eax,%eax
  803222:	e9 37 ff ff ff       	jmp    80315e <__udivdi3+0x46>
  803227:	90                   	nop

00803228 <__umoddi3>:
  803228:	55                   	push   %ebp
  803229:	57                   	push   %edi
  80322a:	56                   	push   %esi
  80322b:	53                   	push   %ebx
  80322c:	83 ec 1c             	sub    $0x1c,%esp
  80322f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803233:	8b 74 24 34          	mov    0x34(%esp),%esi
  803237:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80323b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80323f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803243:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803247:	89 f3                	mov    %esi,%ebx
  803249:	89 fa                	mov    %edi,%edx
  80324b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80324f:	89 34 24             	mov    %esi,(%esp)
  803252:	85 c0                	test   %eax,%eax
  803254:	75 1a                	jne    803270 <__umoddi3+0x48>
  803256:	39 f7                	cmp    %esi,%edi
  803258:	0f 86 a2 00 00 00    	jbe    803300 <__umoddi3+0xd8>
  80325e:	89 c8                	mov    %ecx,%eax
  803260:	89 f2                	mov    %esi,%edx
  803262:	f7 f7                	div    %edi
  803264:	89 d0                	mov    %edx,%eax
  803266:	31 d2                	xor    %edx,%edx
  803268:	83 c4 1c             	add    $0x1c,%esp
  80326b:	5b                   	pop    %ebx
  80326c:	5e                   	pop    %esi
  80326d:	5f                   	pop    %edi
  80326e:	5d                   	pop    %ebp
  80326f:	c3                   	ret    
  803270:	39 f0                	cmp    %esi,%eax
  803272:	0f 87 ac 00 00 00    	ja     803324 <__umoddi3+0xfc>
  803278:	0f bd e8             	bsr    %eax,%ebp
  80327b:	83 f5 1f             	xor    $0x1f,%ebp
  80327e:	0f 84 ac 00 00 00    	je     803330 <__umoddi3+0x108>
  803284:	bf 20 00 00 00       	mov    $0x20,%edi
  803289:	29 ef                	sub    %ebp,%edi
  80328b:	89 fe                	mov    %edi,%esi
  80328d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803291:	89 e9                	mov    %ebp,%ecx
  803293:	d3 e0                	shl    %cl,%eax
  803295:	89 d7                	mov    %edx,%edi
  803297:	89 f1                	mov    %esi,%ecx
  803299:	d3 ef                	shr    %cl,%edi
  80329b:	09 c7                	or     %eax,%edi
  80329d:	89 e9                	mov    %ebp,%ecx
  80329f:	d3 e2                	shl    %cl,%edx
  8032a1:	89 14 24             	mov    %edx,(%esp)
  8032a4:	89 d8                	mov    %ebx,%eax
  8032a6:	d3 e0                	shl    %cl,%eax
  8032a8:	89 c2                	mov    %eax,%edx
  8032aa:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032ae:	d3 e0                	shl    %cl,%eax
  8032b0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8032b4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032b8:	89 f1                	mov    %esi,%ecx
  8032ba:	d3 e8                	shr    %cl,%eax
  8032bc:	09 d0                	or     %edx,%eax
  8032be:	d3 eb                	shr    %cl,%ebx
  8032c0:	89 da                	mov    %ebx,%edx
  8032c2:	f7 f7                	div    %edi
  8032c4:	89 d3                	mov    %edx,%ebx
  8032c6:	f7 24 24             	mull   (%esp)
  8032c9:	89 c6                	mov    %eax,%esi
  8032cb:	89 d1                	mov    %edx,%ecx
  8032cd:	39 d3                	cmp    %edx,%ebx
  8032cf:	0f 82 87 00 00 00    	jb     80335c <__umoddi3+0x134>
  8032d5:	0f 84 91 00 00 00    	je     80336c <__umoddi3+0x144>
  8032db:	8b 54 24 04          	mov    0x4(%esp),%edx
  8032df:	29 f2                	sub    %esi,%edx
  8032e1:	19 cb                	sbb    %ecx,%ebx
  8032e3:	89 d8                	mov    %ebx,%eax
  8032e5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8032e9:	d3 e0                	shl    %cl,%eax
  8032eb:	89 e9                	mov    %ebp,%ecx
  8032ed:	d3 ea                	shr    %cl,%edx
  8032ef:	09 d0                	or     %edx,%eax
  8032f1:	89 e9                	mov    %ebp,%ecx
  8032f3:	d3 eb                	shr    %cl,%ebx
  8032f5:	89 da                	mov    %ebx,%edx
  8032f7:	83 c4 1c             	add    $0x1c,%esp
  8032fa:	5b                   	pop    %ebx
  8032fb:	5e                   	pop    %esi
  8032fc:	5f                   	pop    %edi
  8032fd:	5d                   	pop    %ebp
  8032fe:	c3                   	ret    
  8032ff:	90                   	nop
  803300:	89 fd                	mov    %edi,%ebp
  803302:	85 ff                	test   %edi,%edi
  803304:	75 0b                	jne    803311 <__umoddi3+0xe9>
  803306:	b8 01 00 00 00       	mov    $0x1,%eax
  80330b:	31 d2                	xor    %edx,%edx
  80330d:	f7 f7                	div    %edi
  80330f:	89 c5                	mov    %eax,%ebp
  803311:	89 f0                	mov    %esi,%eax
  803313:	31 d2                	xor    %edx,%edx
  803315:	f7 f5                	div    %ebp
  803317:	89 c8                	mov    %ecx,%eax
  803319:	f7 f5                	div    %ebp
  80331b:	89 d0                	mov    %edx,%eax
  80331d:	e9 44 ff ff ff       	jmp    803266 <__umoddi3+0x3e>
  803322:	66 90                	xchg   %ax,%ax
  803324:	89 c8                	mov    %ecx,%eax
  803326:	89 f2                	mov    %esi,%edx
  803328:	83 c4 1c             	add    $0x1c,%esp
  80332b:	5b                   	pop    %ebx
  80332c:	5e                   	pop    %esi
  80332d:	5f                   	pop    %edi
  80332e:	5d                   	pop    %ebp
  80332f:	c3                   	ret    
  803330:	3b 04 24             	cmp    (%esp),%eax
  803333:	72 06                	jb     80333b <__umoddi3+0x113>
  803335:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803339:	77 0f                	ja     80334a <__umoddi3+0x122>
  80333b:	89 f2                	mov    %esi,%edx
  80333d:	29 f9                	sub    %edi,%ecx
  80333f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803343:	89 14 24             	mov    %edx,(%esp)
  803346:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80334a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80334e:	8b 14 24             	mov    (%esp),%edx
  803351:	83 c4 1c             	add    $0x1c,%esp
  803354:	5b                   	pop    %ebx
  803355:	5e                   	pop    %esi
  803356:	5f                   	pop    %edi
  803357:	5d                   	pop    %ebp
  803358:	c3                   	ret    
  803359:	8d 76 00             	lea    0x0(%esi),%esi
  80335c:	2b 04 24             	sub    (%esp),%eax
  80335f:	19 fa                	sbb    %edi,%edx
  803361:	89 d1                	mov    %edx,%ecx
  803363:	89 c6                	mov    %eax,%esi
  803365:	e9 71 ff ff ff       	jmp    8032db <__umoddi3+0xb3>
  80336a:	66 90                	xchg   %ax,%ax
  80336c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803370:	72 ea                	jb     80335c <__umoddi3+0x134>
  803372:	89 d9                	mov    %ebx,%ecx
  803374:	e9 62 ff ff ff       	jmp    8032db <__umoddi3+0xb3>
