
obj/user/ef_MidTermEx_Master:     file format elf32-i386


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
  800031:	e8 87 02 00 00       	call   8002bd <libmain>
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
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec 9c 00 00 00    	sub    $0x9c,%esp
	/*[1] CREATE SHARED VARIABLE & INITIALIZE IT*/
	int *X = smalloc("X", sizeof(int) , 1) ;
  800044:	83 ec 04             	sub    $0x4,%esp
  800047:	6a 01                	push   $0x1
  800049:	6a 04                	push   $0x4
  80004b:	68 a0 2e 80 00       	push   $0x802ea0
  800050:	e8 e8 1c 00 00       	call   801d3d <smalloc>
  800055:	83 c4 10             	add    $0x10,%esp
  800058:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	*X = 5 ;
  80005b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80005e:	c7 00 05 00 00 00    	movl   $0x5,(%eax)

	/*[2] SPECIFY WHETHER TO USE SEMAPHORE OR NOT*/
	//cprintf("Do you want to use semaphore (y/n)? ") ;
	//char select = getchar() ;
	char select = 'y';
  800064:	c6 45 e3 79          	movb   $0x79,-0x1d(%ebp)
	//cputchar(select);
	//cputchar('\n');

	/*[3] SHARE THIS SELECTION WITH OTHER PROCESSES*/
	int *useSem = smalloc("useSem", sizeof(int) , 0) ;
  800068:	83 ec 04             	sub    $0x4,%esp
  80006b:	6a 00                	push   $0x0
  80006d:	6a 04                	push   $0x4
  80006f:	68 a2 2e 80 00       	push   $0x802ea2
  800074:	e8 c4 1c 00 00       	call   801d3d <smalloc>
  800079:	83 c4 10             	add    $0x10,%esp
  80007c:	89 45 dc             	mov    %eax,-0x24(%ebp)
	*useSem = 0 ;
  80007f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800082:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	if (select == 'Y' || select == 'y')
  800088:	80 7d e3 59          	cmpb   $0x59,-0x1d(%ebp)
  80008c:	74 06                	je     800094 <_main+0x5c>
  80008e:	80 7d e3 79          	cmpb   $0x79,-0x1d(%ebp)
  800092:	75 09                	jne    80009d <_main+0x65>
		*useSem = 1 ;
  800094:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800097:	c7 00 01 00 00 00    	movl   $0x1,(%eax)

	struct semaphore T, finished, finishedCountMutex ;
	int *numOfFinished ;
	//Create the check-finishing counter
	numOfFinished = smalloc("finishedCount", sizeof(int), 1) ;
  80009d:	83 ec 04             	sub    $0x4,%esp
  8000a0:	6a 01                	push   $0x1
  8000a2:	6a 04                	push   $0x4
  8000a4:	68 a9 2e 80 00       	push   $0x802ea9
  8000a9:	e8 8f 1c 00 00       	call   801d3d <smalloc>
  8000ae:	83 c4 10             	add    $0x10,%esp
  8000b1:	89 45 d8             	mov    %eax,-0x28(%ebp)
	*numOfFinished = 0 ;
  8000b4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8000b7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)

	if (*useSem == 1)
  8000bd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8000c0:	8b 00                	mov    (%eax),%eax
  8000c2:	83 f8 01             	cmp    $0x1,%eax
  8000c5:	75 42                	jne    800109 <_main+0xd1>
	{
		T = create_semaphore("T", 0);
  8000c7:	8d 45 c4             	lea    -0x3c(%ebp),%eax
  8000ca:	83 ec 04             	sub    $0x4,%esp
  8000cd:	6a 00                	push   $0x0
  8000cf:	68 b7 2e 80 00       	push   $0x802eb7
  8000d4:	50                   	push   %eax
  8000d5:	e8 ee 2a 00 00       	call   802bc8 <create_semaphore>
  8000da:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  8000dd:	8d 45 c0             	lea    -0x40(%ebp),%eax
  8000e0:	83 ec 04             	sub    $0x4,%esp
  8000e3:	6a 00                	push   $0x0
  8000e5:	68 b9 2e 80 00       	push   $0x802eb9
  8000ea:	50                   	push   %eax
  8000eb:	e8 d8 2a 00 00       	call   802bc8 <create_semaphore>
  8000f0:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  8000f3:	8d 45 bc             	lea    -0x44(%ebp),%eax
  8000f6:	83 ec 04             	sub    $0x4,%esp
  8000f9:	6a 01                	push   $0x1
  8000fb:	68 c2 2e 80 00       	push   $0x802ec2
  800100:	50                   	push   %eax
  800101:	e8 c2 2a 00 00       	call   802bc8 <create_semaphore>
  800106:	83 c4 0c             	add    $0xc,%esp
	}

	/*[4] CREATE AND RUN ProcessA & ProcessB*/

	//Create the 2 processes
	int32 envIdProcessA = sys_create_env("midterm_a", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), 50);
  800109:	a1 20 40 80 00       	mov    0x804020,%eax
  80010e:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  800114:	a1 20 40 80 00       	mov    0x804020,%eax
  800119:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80011f:	6a 32                	push   $0x32
  800121:	52                   	push   %edx
  800122:	50                   	push   %eax
  800123:	68 d5 2e 80 00       	push   $0x802ed5
  800128:	e8 f5 1f 00 00       	call   802122 <sys_create_env>
  80012d:	83 c4 10             	add    $0x10,%esp
  800130:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	int32 envIdProcessB = sys_create_env("midterm_b", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), 50);
  800133:	a1 20 40 80 00       	mov    0x804020,%eax
  800138:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  80013e:	a1 20 40 80 00       	mov    0x804020,%eax
  800143:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  800149:	6a 32                	push   $0x32
  80014b:	52                   	push   %edx
  80014c:	50                   	push   %eax
  80014d:	68 df 2e 80 00       	push   $0x802edf
  800152:	e8 cb 1f 00 00       	call   802122 <sys_create_env>
  800157:	83 c4 10             	add    $0x10,%esp
  80015a:	89 45 d0             	mov    %eax,-0x30(%ebp)
	if (envIdProcessA == E_ENV_CREATION_ERROR || envIdProcessB == E_ENV_CREATION_ERROR)
  80015d:	83 7d d4 ee          	cmpl   $0xffffffee,-0x2c(%ebp)
  800161:	74 06                	je     800169 <_main+0x131>
  800163:	83 7d d0 ee          	cmpl   $0xffffffee,-0x30(%ebp)
  800167:	75 14                	jne    80017d <_main+0x145>
		panic("NO AVAILABLE ENVs...");
  800169:	83 ec 04             	sub    $0x4,%esp
  80016c:	68 e9 2e 80 00       	push   $0x802ee9
  800171:	6a 2b                	push   $0x2b
  800173:	68 fe 2e 80 00       	push   $0x802efe
  800178:	e8 a0 03 00 00       	call   80051d <_panic>

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  80017d:	83 ec 0c             	sub    $0xc,%esp
  800180:	ff 75 d4             	pushl  -0x2c(%ebp)
  800183:	e8 b8 1f 00 00       	call   802140 <sys_run_env>
  800188:	83 c4 10             	add    $0x10,%esp
	//env_sleep(10000);
	sys_run_env(envIdProcessB);
  80018b:	83 ec 0c             	sub    $0xc,%esp
  80018e:	ff 75 d0             	pushl  -0x30(%ebp)
  800191:	e8 aa 1f 00 00       	call   802140 <sys_run_env>
  800196:	83 c4 10             	add    $0x10,%esp

	/*[5] BUSY-WAIT TILL FINISHING BOTH PROCESSES*/
	if (*useSem == 1)
  800199:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80019c:	8b 00                	mov    (%eax),%eax
  80019e:	83 f8 01             	cmp    $0x1,%eax
  8001a1:	75 1e                	jne    8001c1 <_main+0x189>
	{
		wait_semaphore(finished);
  8001a3:	83 ec 0c             	sub    $0xc,%esp
  8001a6:	ff 75 c0             	pushl  -0x40(%ebp)
  8001a9:	e8 4e 2a 00 00       	call   802bfc <wait_semaphore>
  8001ae:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  8001b1:	83 ec 0c             	sub    $0xc,%esp
  8001b4:	ff 75 c0             	pushl  -0x40(%ebp)
  8001b7:	e8 40 2a 00 00       	call   802bfc <wait_semaphore>
  8001bc:	83 c4 10             	add    $0x10,%esp
  8001bf:	eb 0b                	jmp    8001cc <_main+0x194>
	}
	else
	{
		while (*numOfFinished != 2) ;
  8001c1:	90                   	nop
  8001c2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001c5:	8b 00                	mov    (%eax),%eax
  8001c7:	83 f8 02             	cmp    $0x2,%eax
  8001ca:	75 f6                	jne    8001c2 <_main+0x18a>
	}

	/*[6] PRINT X*/
	atomic_cprintf("Final value of X = %d\n", *X);
  8001cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001cf:	8b 00                	mov    (%eax),%eax
  8001d1:	83 ec 08             	sub    $0x8,%esp
  8001d4:	50                   	push   %eax
  8001d5:	68 19 2f 80 00       	push   $0x802f19
  8001da:	e8 7e 06 00 00       	call   80085d <atomic_cprintf>
  8001df:	83 c4 10             	add    $0x10,%esp

	//ensure that X has the expected value (=11)
	if (*X != 11)
  8001e2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001e5:	8b 00                	mov    (%eax),%eax
  8001e7:	83 f8 0b             	cmp    $0xb,%eax
  8001ea:	74 14                	je     800200 <_main+0x1c8>
		panic("Final value of X is not correct. Semaphore and/or shared variables are not working correctly\n");
  8001ec:	83 ec 04             	sub    $0x4,%esp
  8001ef:	68 30 2f 80 00       	push   $0x802f30
  8001f4:	6a 42                	push   $0x42
  8001f6:	68 fe 2e 80 00       	push   $0x802efe
  8001fb:	e8 1d 03 00 00       	call   80051d <_panic>

	int32 parentenvID = sys_getparentenvid();
  800200:	e8 a4 1f 00 00       	call   8021a9 <sys_getparentenvid>
  800205:	89 45 cc             	mov    %eax,-0x34(%ebp)
	if(parentenvID > 0)
  800208:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  80020c:	0f 8e a2 00 00 00    	jle    8002b4 <_main+0x27c>
	{
		//Get the check-finishing counter
		int *AllFinish = NULL;
  800212:	c7 45 c8 00 00 00 00 	movl   $0x0,-0x38(%ebp)
		AllFinish = sget(parentenvID, "finishedCount") ;
  800219:	83 ec 08             	sub    $0x8,%esp
  80021c:	68 a9 2e 80 00       	push   $0x802ea9
  800221:	ff 75 cc             	pushl  -0x34(%ebp)
  800224:	e8 be 1b 00 00       	call   801de7 <sget>
  800229:	83 c4 10             	add    $0x10,%esp
  80022c:	89 45 c8             	mov    %eax,-0x38(%ebp)

		//DISABLE the interrupt to ensure the env_free is done as a whole without preemption
		//to avoid context switch (due to clock interrupt) while freeing the env to prevent:
		//	1. context switching to a wrong process specially in the part of temporarily switching the CPU process for freeing shared variables
		//	2. changing the # free frames
		char changeIntCmd[100] = "__changeInterruptStatus__";
  80022f:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800235:	bb 8e 2f 80 00       	mov    $0x802f8e,%ebx
  80023a:	ba 1a 00 00 00       	mov    $0x1a,%edx
  80023f:	89 c7                	mov    %eax,%edi
  800241:	89 de                	mov    %ebx,%esi
  800243:	89 d1                	mov    %edx,%ecx
  800245:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800247:	8d 95 72 ff ff ff    	lea    -0x8e(%ebp),%edx
  80024d:	b9 4a 00 00 00       	mov    $0x4a,%ecx
  800252:	b0 00                	mov    $0x0,%al
  800254:	89 d7                	mov    %edx,%edi
  800256:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(changeIntCmd, 0);
  800258:	83 ec 08             	sub    $0x8,%esp
  80025b:	6a 00                	push   $0x0
  80025d:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800263:	50                   	push   %eax
  800264:	e8 27 21 00 00       	call   802390 <sys_utilities>
  800269:	83 c4 10             	add    $0x10,%esp
		{
			sys_destroy_env(envIdProcessA);
  80026c:	83 ec 0c             	sub    $0xc,%esp
  80026f:	ff 75 d4             	pushl  -0x2c(%ebp)
  800272:	e8 e5 1e 00 00       	call   80215c <sys_destroy_env>
  800277:	83 c4 10             	add    $0x10,%esp
			sys_destroy_env(envIdProcessB);
  80027a:	83 ec 0c             	sub    $0xc,%esp
  80027d:	ff 75 d0             	pushl  -0x30(%ebp)
  800280:	e8 d7 1e 00 00       	call   80215c <sys_destroy_env>
  800285:	83 c4 10             	add    $0x10,%esp
		}
		sys_utilities(changeIntCmd, 1);
  800288:	83 ec 08             	sub    $0x8,%esp
  80028b:	6a 01                	push   $0x1
  80028d:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800293:	50                   	push   %eax
  800294:	e8 f7 20 00 00       	call   802390 <sys_utilities>
  800299:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80029c:	e8 77 1c 00 00       	call   801f18 <sys_lock_cons>
		{
			(*AllFinish)++ ;
  8002a1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8002a4:	8b 00                	mov    (%eax),%eax
  8002a6:	8d 50 01             	lea    0x1(%eax),%edx
  8002a9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8002ac:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  8002ae:	e8 7f 1c 00 00       	call   801f32 <sys_unlock_cons>
	}

	return;
  8002b3:	90                   	nop
  8002b4:	90                   	nop
}
  8002b5:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002b8:	5b                   	pop    %ebx
  8002b9:	5e                   	pop    %esi
  8002ba:	5f                   	pop    %edi
  8002bb:	5d                   	pop    %ebp
  8002bc:	c3                   	ret    

008002bd <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8002bd:	55                   	push   %ebp
  8002be:	89 e5                	mov    %esp,%ebp
  8002c0:	57                   	push   %edi
  8002c1:	56                   	push   %esi
  8002c2:	53                   	push   %ebx
  8002c3:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8002c9:	e8 c2 1e 00 00       	call   802190 <sys_getenvindex>
  8002ce:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002d1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002d4:	89 d0                	mov    %edx,%eax
  8002d6:	c1 e0 03             	shl    $0x3,%eax
  8002d9:	01 d0                	add    %edx,%eax
  8002db:	c1 e0 07             	shl    $0x7,%eax
  8002de:	29 d0                	sub    %edx,%eax
  8002e0:	c1 e0 02             	shl    $0x2,%eax
  8002e3:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002e8:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002ed:	a1 20 40 80 00       	mov    0x804020,%eax
  8002f2:	8a 40 10             	mov    0x10(%eax),%al
  8002f5:	84 c0                	test   %al,%al
  8002f7:	74 0d                	je     800306 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002f9:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fe:	83 c0 10             	add    $0x10,%eax
  800301:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800306:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80030a:	7e 0a                	jle    800316 <libmain+0x59>
		binaryname = argv[0];
  80030c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80030f:	8b 00                	mov    (%eax),%eax
  800311:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800316:	83 ec 08             	sub    $0x8,%esp
  800319:	ff 75 0c             	pushl  0xc(%ebp)
  80031c:	ff 75 08             	pushl  0x8(%ebp)
  80031f:	e8 14 fd ff ff       	call   800038 <_main>
  800324:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800327:	a1 00 40 80 00       	mov    0x804000,%eax
  80032c:	85 c0                	test   %eax,%eax
  80032e:	0f 84 b7 01 00 00    	je     8004eb <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800334:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80033a:	bb 30 31 80 00       	mov    $0x803130,%ebx
  80033f:	ba 0e 00 00 00       	mov    $0xe,%edx
  800344:	89 c7                	mov    %eax,%edi
  800346:	89 de                	mov    %ebx,%esi
  800348:	89 d1                	mov    %edx,%ecx
  80034a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80034c:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800352:	b9 56 00 00 00       	mov    $0x56,%ecx
  800357:	b0 00                	mov    $0x0,%al
  800359:	89 d7                	mov    %edx,%edi
  80035b:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80035d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800364:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800367:	83 ec 08             	sub    $0x8,%esp
  80036a:	50                   	push   %eax
  80036b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800371:	50                   	push   %eax
  800372:	e8 19 20 00 00       	call   802390 <sys_utilities>
  800377:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80037a:	e8 99 1b 00 00       	call   801f18 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80037f:	83 ec 0c             	sub    $0xc,%esp
  800382:	68 0c 30 80 00       	push   $0x80300c
  800387:	e8 5f 04 00 00       	call   8007eb <cprintf>
  80038c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80038f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800392:	85 c0                	test   %eax,%eax
  800394:	74 58                	je     8003ee <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800396:	e8 13 20 00 00       	call   8023ae <sys_get_optimal_num_faults>
  80039b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80039e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003a4:	bb 94 31 80 00       	mov    $0x803194,%ebx
  8003a9:	ba 11 00 00 00       	mov    $0x11,%edx
  8003ae:	89 c7                	mov    %eax,%edi
  8003b0:	89 de                	mov    %ebx,%esi
  8003b2:	89 d1                	mov    %edx,%ecx
  8003b4:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8003b6:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8003b9:	b9 53 00 00 00       	mov    $0x53,%ecx
  8003be:	b0 00                	mov    $0x0,%al
  8003c0:	89 d7                	mov    %edx,%edi
  8003c2:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8003c4:	83 ec 08             	sub    $0x8,%esp
  8003c7:	ff 75 dc             	pushl  -0x24(%ebp)
  8003ca:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003d0:	50                   	push   %eax
  8003d1:	e8 ba 1f 00 00       	call   802390 <sys_utilities>
  8003d6:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003d9:	83 ec 08             	sub    $0x8,%esp
  8003dc:	ff 75 dc             	pushl  -0x24(%ebp)
  8003df:	68 34 30 80 00       	push   $0x803034
  8003e4:	e8 02 04 00 00       	call   8007eb <cprintf>
  8003e9:	83 c4 10             	add    $0x10,%esp
  8003ec:	eb 59                	jmp    800447 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003ee:	a1 20 40 80 00       	mov    0x804020,%eax
  8003f3:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8003f9:	a1 20 40 80 00       	mov    0x804020,%eax
  8003fe:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  800404:	83 ec 04             	sub    $0x4,%esp
  800407:	52                   	push   %edx
  800408:	50                   	push   %eax
  800409:	68 58 30 80 00       	push   $0x803058
  80040e:	e8 d8 03 00 00       	call   8007eb <cprintf>
  800413:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800416:	a1 20 40 80 00       	mov    0x804020,%eax
  80041b:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800421:	a1 20 40 80 00       	mov    0x804020,%eax
  800426:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  80042c:	a1 20 40 80 00       	mov    0x804020,%eax
  800431:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800437:	51                   	push   %ecx
  800438:	52                   	push   %edx
  800439:	50                   	push   %eax
  80043a:	68 80 30 80 00       	push   $0x803080
  80043f:	e8 a7 03 00 00       	call   8007eb <cprintf>
  800444:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800447:	a1 20 40 80 00       	mov    0x804020,%eax
  80044c:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800452:	83 ec 08             	sub    $0x8,%esp
  800455:	50                   	push   %eax
  800456:	68 d8 30 80 00       	push   $0x8030d8
  80045b:	e8 8b 03 00 00       	call   8007eb <cprintf>
  800460:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800463:	83 ec 0c             	sub    $0xc,%esp
  800466:	68 ec 30 80 00       	push   $0x8030ec
  80046b:	e8 7b 03 00 00       	call   8007eb <cprintf>
  800470:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800473:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80047a:	eb 28                	jmp    8004a4 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80047c:	a1 20 40 80 00       	mov    0x804020,%eax
  800481:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800484:	81 c2 74 04 00 00    	add    $0x474,%edx
  80048a:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80048d:	83 ec 04             	sub    $0x4,%esp
  800490:	50                   	push   %eax
  800491:	ff 75 e4             	pushl  -0x1c(%ebp)
  800494:	68 03 31 80 00       	push   $0x803103
  800499:	e8 4d 03 00 00       	call   8007eb <cprintf>
  80049e:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004a1:	ff 45 e4             	incl   -0x1c(%ebp)
  8004a4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004a8:	7e d2                	jle    80047c <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004aa:	83 ec 0c             	sub    $0xc,%esp
  8004ad:	68 12 31 80 00       	push   $0x803112
  8004b2:	e8 34 03 00 00       	call   8007eb <cprintf>
  8004b7:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8004ba:	a1 20 40 80 00       	mov    0x804020,%eax
  8004bf:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8004c5:	83 ec 08             	sub    $0x8,%esp
  8004c8:	50                   	push   %eax
  8004c9:	68 16 31 80 00       	push   $0x803116
  8004ce:	e8 18 03 00 00       	call   8007eb <cprintf>
  8004d3:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d6:	83 ec 0c             	sub    $0xc,%esp
  8004d9:	68 0c 30 80 00       	push   $0x80300c
  8004de:	e8 08 03 00 00       	call   8007eb <cprintf>
  8004e3:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e6:	e8 47 1a 00 00       	call   801f32 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004eb:	e8 1f 00 00 00       	call   80050f <exit>
}
  8004f0:	90                   	nop
  8004f1:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004f4:	5b                   	pop    %ebx
  8004f5:	5e                   	pop    %esi
  8004f6:	5f                   	pop    %edi
  8004f7:	5d                   	pop    %ebp
  8004f8:	c3                   	ret    

008004f9 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004f9:	55                   	push   %ebp
  8004fa:	89 e5                	mov    %esp,%ebp
  8004fc:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004ff:	83 ec 0c             	sub    $0xc,%esp
  800502:	6a 00                	push   $0x0
  800504:	e8 53 1c 00 00       	call   80215c <sys_destroy_env>
  800509:	83 c4 10             	add    $0x10,%esp
}
  80050c:	90                   	nop
  80050d:	c9                   	leave  
  80050e:	c3                   	ret    

0080050f <exit>:

void
exit(void)
{
  80050f:	55                   	push   %ebp
  800510:	89 e5                	mov    %esp,%ebp
  800512:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800515:	e8 a8 1c 00 00       	call   8021c2 <sys_exit_env>
}
  80051a:	90                   	nop
  80051b:	c9                   	leave  
  80051c:	c3                   	ret    

0080051d <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80051d:	55                   	push   %ebp
  80051e:	89 e5                	mov    %esp,%ebp
  800520:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800523:	8d 45 10             	lea    0x10(%ebp),%eax
  800526:	83 c0 04             	add    $0x4,%eax
  800529:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80052c:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800531:	85 c0                	test   %eax,%eax
  800533:	74 16                	je     80054b <_panic+0x2e>
		cprintf("%s: ", argv0);
  800535:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  80053a:	83 ec 08             	sub    $0x8,%esp
  80053d:	50                   	push   %eax
  80053e:	68 f8 31 80 00       	push   $0x8031f8
  800543:	e8 a3 02 00 00       	call   8007eb <cprintf>
  800548:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80054b:	a1 04 40 80 00       	mov    0x804004,%eax
  800550:	83 ec 0c             	sub    $0xc,%esp
  800553:	ff 75 0c             	pushl  0xc(%ebp)
  800556:	ff 75 08             	pushl  0x8(%ebp)
  800559:	50                   	push   %eax
  80055a:	68 00 32 80 00       	push   $0x803200
  80055f:	6a 74                	push   $0x74
  800561:	e8 b2 02 00 00       	call   800818 <cprintf_colored>
  800566:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800569:	8b 45 10             	mov    0x10(%ebp),%eax
  80056c:	83 ec 08             	sub    $0x8,%esp
  80056f:	ff 75 f4             	pushl  -0xc(%ebp)
  800572:	50                   	push   %eax
  800573:	e8 04 02 00 00       	call   80077c <vcprintf>
  800578:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80057b:	83 ec 08             	sub    $0x8,%esp
  80057e:	6a 00                	push   $0x0
  800580:	68 28 32 80 00       	push   $0x803228
  800585:	e8 f2 01 00 00       	call   80077c <vcprintf>
  80058a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80058d:	e8 7d ff ff ff       	call   80050f <exit>

	// should not return here
	while (1) ;
  800592:	eb fe                	jmp    800592 <_panic+0x75>

00800594 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800594:	55                   	push   %ebp
  800595:	89 e5                	mov    %esp,%ebp
  800597:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80059a:	a1 20 40 80 00       	mov    0x804020,%eax
  80059f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a8:	39 c2                	cmp    %eax,%edx
  8005aa:	74 14                	je     8005c0 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005ac:	83 ec 04             	sub    $0x4,%esp
  8005af:	68 2c 32 80 00       	push   $0x80322c
  8005b4:	6a 26                	push   $0x26
  8005b6:	68 78 32 80 00       	push   $0x803278
  8005bb:	e8 5d ff ff ff       	call   80051d <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005c0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005c7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005ce:	e9 c5 00 00 00       	jmp    800698 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005d6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e0:	01 d0                	add    %edx,%eax
  8005e2:	8b 00                	mov    (%eax),%eax
  8005e4:	85 c0                	test   %eax,%eax
  8005e6:	75 08                	jne    8005f0 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005e8:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005eb:	e9 a5 00 00 00       	jmp    800695 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005f0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005f7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005fe:	eb 69                	jmp    800669 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800600:	a1 20 40 80 00       	mov    0x804020,%eax
  800605:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80060b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80060e:	89 d0                	mov    %edx,%eax
  800610:	01 c0                	add    %eax,%eax
  800612:	01 d0                	add    %edx,%eax
  800614:	c1 e0 03             	shl    $0x3,%eax
  800617:	01 c8                	add    %ecx,%eax
  800619:	8a 40 04             	mov    0x4(%eax),%al
  80061c:	84 c0                	test   %al,%al
  80061e:	75 46                	jne    800666 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800620:	a1 20 40 80 00       	mov    0x804020,%eax
  800625:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80062b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80062e:	89 d0                	mov    %edx,%eax
  800630:	01 c0                	add    %eax,%eax
  800632:	01 d0                	add    %edx,%eax
  800634:	c1 e0 03             	shl    $0x3,%eax
  800637:	01 c8                	add    %ecx,%eax
  800639:	8b 00                	mov    (%eax),%eax
  80063b:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80063e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800641:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800646:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800648:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80064b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800652:	8b 45 08             	mov    0x8(%ebp),%eax
  800655:	01 c8                	add    %ecx,%eax
  800657:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800659:	39 c2                	cmp    %eax,%edx
  80065b:	75 09                	jne    800666 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80065d:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800664:	eb 15                	jmp    80067b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800666:	ff 45 e8             	incl   -0x18(%ebp)
  800669:	a1 20 40 80 00       	mov    0x804020,%eax
  80066e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800674:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800677:	39 c2                	cmp    %eax,%edx
  800679:	77 85                	ja     800600 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80067b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80067f:	75 14                	jne    800695 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800681:	83 ec 04             	sub    $0x4,%esp
  800684:	68 84 32 80 00       	push   $0x803284
  800689:	6a 3a                	push   $0x3a
  80068b:	68 78 32 80 00       	push   $0x803278
  800690:	e8 88 fe ff ff       	call   80051d <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800695:	ff 45 f0             	incl   -0x10(%ebp)
  800698:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80069b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80069e:	0f 8c 2f ff ff ff    	jl     8005d3 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006a4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006ab:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006b2:	eb 26                	jmp    8006da <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006b4:	a1 20 40 80 00       	mov    0x804020,%eax
  8006b9:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8006bf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006c2:	89 d0                	mov    %edx,%eax
  8006c4:	01 c0                	add    %eax,%eax
  8006c6:	01 d0                	add    %edx,%eax
  8006c8:	c1 e0 03             	shl    $0x3,%eax
  8006cb:	01 c8                	add    %ecx,%eax
  8006cd:	8a 40 04             	mov    0x4(%eax),%al
  8006d0:	3c 01                	cmp    $0x1,%al
  8006d2:	75 03                	jne    8006d7 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006d4:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006d7:	ff 45 e0             	incl   -0x20(%ebp)
  8006da:	a1 20 40 80 00       	mov    0x804020,%eax
  8006df:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8006e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006e8:	39 c2                	cmp    %eax,%edx
  8006ea:	77 c8                	ja     8006b4 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006ef:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006f2:	74 14                	je     800708 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006f4:	83 ec 04             	sub    $0x4,%esp
  8006f7:	68 d8 32 80 00       	push   $0x8032d8
  8006fc:	6a 44                	push   $0x44
  8006fe:	68 78 32 80 00       	push   $0x803278
  800703:	e8 15 fe ff ff       	call   80051d <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800708:	90                   	nop
  800709:	c9                   	leave  
  80070a:	c3                   	ret    

0080070b <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80070b:	55                   	push   %ebp
  80070c:	89 e5                	mov    %esp,%ebp
  80070e:	53                   	push   %ebx
  80070f:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800712:	8b 45 0c             	mov    0xc(%ebp),%eax
  800715:	8b 00                	mov    (%eax),%eax
  800717:	8d 48 01             	lea    0x1(%eax),%ecx
  80071a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80071d:	89 0a                	mov    %ecx,(%edx)
  80071f:	8b 55 08             	mov    0x8(%ebp),%edx
  800722:	88 d1                	mov    %dl,%cl
  800724:	8b 55 0c             	mov    0xc(%ebp),%edx
  800727:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80072b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80072e:	8b 00                	mov    (%eax),%eax
  800730:	3d ff 00 00 00       	cmp    $0xff,%eax
  800735:	75 30                	jne    800767 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800737:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  80073d:	a0 40 40 80 00       	mov    0x804040,%al
  800742:	0f b6 c0             	movzbl %al,%eax
  800745:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800748:	8b 09                	mov    (%ecx),%ecx
  80074a:	89 cb                	mov    %ecx,%ebx
  80074c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80074f:	83 c1 08             	add    $0x8,%ecx
  800752:	52                   	push   %edx
  800753:	50                   	push   %eax
  800754:	53                   	push   %ebx
  800755:	51                   	push   %ecx
  800756:	e8 79 17 00 00       	call   801ed4 <sys_cputs>
  80075b:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80075e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800761:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800767:	8b 45 0c             	mov    0xc(%ebp),%eax
  80076a:	8b 40 04             	mov    0x4(%eax),%eax
  80076d:	8d 50 01             	lea    0x1(%eax),%edx
  800770:	8b 45 0c             	mov    0xc(%ebp),%eax
  800773:	89 50 04             	mov    %edx,0x4(%eax)
}
  800776:	90                   	nop
  800777:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80077a:	c9                   	leave  
  80077b:	c3                   	ret    

0080077c <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80077c:	55                   	push   %ebp
  80077d:	89 e5                	mov    %esp,%ebp
  80077f:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800785:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80078c:	00 00 00 
	b.cnt = 0;
  80078f:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800796:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800799:	ff 75 0c             	pushl  0xc(%ebp)
  80079c:	ff 75 08             	pushl  0x8(%ebp)
  80079f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007a5:	50                   	push   %eax
  8007a6:	68 0b 07 80 00       	push   $0x80070b
  8007ab:	e8 5a 02 00 00       	call   800a0a <vprintfmt>
  8007b0:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007b3:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  8007b9:	a0 40 40 80 00       	mov    0x804040,%al
  8007be:	0f b6 c0             	movzbl %al,%eax
  8007c1:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007c7:	52                   	push   %edx
  8007c8:	50                   	push   %eax
  8007c9:	51                   	push   %ecx
  8007ca:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007d0:	83 c0 08             	add    $0x8,%eax
  8007d3:	50                   	push   %eax
  8007d4:	e8 fb 16 00 00       	call   801ed4 <sys_cputs>
  8007d9:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007dc:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8007e3:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007e9:	c9                   	leave  
  8007ea:	c3                   	ret    

008007eb <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007eb:	55                   	push   %ebp
  8007ec:	89 e5                	mov    %esp,%ebp
  8007ee:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007f1:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8007f8:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800801:	83 ec 08             	sub    $0x8,%esp
  800804:	ff 75 f4             	pushl  -0xc(%ebp)
  800807:	50                   	push   %eax
  800808:	e8 6f ff ff ff       	call   80077c <vcprintf>
  80080d:	83 c4 10             	add    $0x10,%esp
  800810:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800813:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800816:	c9                   	leave  
  800817:	c3                   	ret    

00800818 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800818:	55                   	push   %ebp
  800819:	89 e5                	mov    %esp,%ebp
  80081b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80081e:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800825:	8b 45 08             	mov    0x8(%ebp),%eax
  800828:	c1 e0 08             	shl    $0x8,%eax
  80082b:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800830:	8d 45 0c             	lea    0xc(%ebp),%eax
  800833:	83 c0 04             	add    $0x4,%eax
  800836:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800839:	8b 45 0c             	mov    0xc(%ebp),%eax
  80083c:	83 ec 08             	sub    $0x8,%esp
  80083f:	ff 75 f4             	pushl  -0xc(%ebp)
  800842:	50                   	push   %eax
  800843:	e8 34 ff ff ff       	call   80077c <vcprintf>
  800848:	83 c4 10             	add    $0x10,%esp
  80084b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80084e:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800855:	07 00 00 

	return cnt;
  800858:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80085b:	c9                   	leave  
  80085c:	c3                   	ret    

0080085d <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80085d:	55                   	push   %ebp
  80085e:	89 e5                	mov    %esp,%ebp
  800860:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800863:	e8 b0 16 00 00       	call   801f18 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800868:	8d 45 0c             	lea    0xc(%ebp),%eax
  80086b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80086e:	8b 45 08             	mov    0x8(%ebp),%eax
  800871:	83 ec 08             	sub    $0x8,%esp
  800874:	ff 75 f4             	pushl  -0xc(%ebp)
  800877:	50                   	push   %eax
  800878:	e8 ff fe ff ff       	call   80077c <vcprintf>
  80087d:	83 c4 10             	add    $0x10,%esp
  800880:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800883:	e8 aa 16 00 00       	call   801f32 <sys_unlock_cons>
	return cnt;
  800888:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80088b:	c9                   	leave  
  80088c:	c3                   	ret    

0080088d <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80088d:	55                   	push   %ebp
  80088e:	89 e5                	mov    %esp,%ebp
  800890:	53                   	push   %ebx
  800891:	83 ec 14             	sub    $0x14,%esp
  800894:	8b 45 10             	mov    0x10(%ebp),%eax
  800897:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80089a:	8b 45 14             	mov    0x14(%ebp),%eax
  80089d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008a0:	8b 45 18             	mov    0x18(%ebp),%eax
  8008a3:	ba 00 00 00 00       	mov    $0x0,%edx
  8008a8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008ab:	77 55                	ja     800902 <printnum+0x75>
  8008ad:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008b0:	72 05                	jb     8008b7 <printnum+0x2a>
  8008b2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008b5:	77 4b                	ja     800902 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008b7:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008ba:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008bd:	8b 45 18             	mov    0x18(%ebp),%eax
  8008c0:	ba 00 00 00 00       	mov    $0x0,%edx
  8008c5:	52                   	push   %edx
  8008c6:	50                   	push   %eax
  8008c7:	ff 75 f4             	pushl  -0xc(%ebp)
  8008ca:	ff 75 f0             	pushl  -0x10(%ebp)
  8008cd:	e8 6a 23 00 00       	call   802c3c <__udivdi3>
  8008d2:	83 c4 10             	add    $0x10,%esp
  8008d5:	83 ec 04             	sub    $0x4,%esp
  8008d8:	ff 75 20             	pushl  0x20(%ebp)
  8008db:	53                   	push   %ebx
  8008dc:	ff 75 18             	pushl  0x18(%ebp)
  8008df:	52                   	push   %edx
  8008e0:	50                   	push   %eax
  8008e1:	ff 75 0c             	pushl  0xc(%ebp)
  8008e4:	ff 75 08             	pushl  0x8(%ebp)
  8008e7:	e8 a1 ff ff ff       	call   80088d <printnum>
  8008ec:	83 c4 20             	add    $0x20,%esp
  8008ef:	eb 1a                	jmp    80090b <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008f1:	83 ec 08             	sub    $0x8,%esp
  8008f4:	ff 75 0c             	pushl  0xc(%ebp)
  8008f7:	ff 75 20             	pushl  0x20(%ebp)
  8008fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fd:	ff d0                	call   *%eax
  8008ff:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800902:	ff 4d 1c             	decl   0x1c(%ebp)
  800905:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800909:	7f e6                	jg     8008f1 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80090b:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80090e:	bb 00 00 00 00       	mov    $0x0,%ebx
  800913:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800916:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800919:	53                   	push   %ebx
  80091a:	51                   	push   %ecx
  80091b:	52                   	push   %edx
  80091c:	50                   	push   %eax
  80091d:	e8 2a 24 00 00       	call   802d4c <__umoddi3>
  800922:	83 c4 10             	add    $0x10,%esp
  800925:	05 54 35 80 00       	add    $0x803554,%eax
  80092a:	8a 00                	mov    (%eax),%al
  80092c:	0f be c0             	movsbl %al,%eax
  80092f:	83 ec 08             	sub    $0x8,%esp
  800932:	ff 75 0c             	pushl  0xc(%ebp)
  800935:	50                   	push   %eax
  800936:	8b 45 08             	mov    0x8(%ebp),%eax
  800939:	ff d0                	call   *%eax
  80093b:	83 c4 10             	add    $0x10,%esp
}
  80093e:	90                   	nop
  80093f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800942:	c9                   	leave  
  800943:	c3                   	ret    

00800944 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800944:	55                   	push   %ebp
  800945:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800947:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80094b:	7e 1c                	jle    800969 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80094d:	8b 45 08             	mov    0x8(%ebp),%eax
  800950:	8b 00                	mov    (%eax),%eax
  800952:	8d 50 08             	lea    0x8(%eax),%edx
  800955:	8b 45 08             	mov    0x8(%ebp),%eax
  800958:	89 10                	mov    %edx,(%eax)
  80095a:	8b 45 08             	mov    0x8(%ebp),%eax
  80095d:	8b 00                	mov    (%eax),%eax
  80095f:	83 e8 08             	sub    $0x8,%eax
  800962:	8b 50 04             	mov    0x4(%eax),%edx
  800965:	8b 00                	mov    (%eax),%eax
  800967:	eb 40                	jmp    8009a9 <getuint+0x65>
	else if (lflag)
  800969:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80096d:	74 1e                	je     80098d <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80096f:	8b 45 08             	mov    0x8(%ebp),%eax
  800972:	8b 00                	mov    (%eax),%eax
  800974:	8d 50 04             	lea    0x4(%eax),%edx
  800977:	8b 45 08             	mov    0x8(%ebp),%eax
  80097a:	89 10                	mov    %edx,(%eax)
  80097c:	8b 45 08             	mov    0x8(%ebp),%eax
  80097f:	8b 00                	mov    (%eax),%eax
  800981:	83 e8 04             	sub    $0x4,%eax
  800984:	8b 00                	mov    (%eax),%eax
  800986:	ba 00 00 00 00       	mov    $0x0,%edx
  80098b:	eb 1c                	jmp    8009a9 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80098d:	8b 45 08             	mov    0x8(%ebp),%eax
  800990:	8b 00                	mov    (%eax),%eax
  800992:	8d 50 04             	lea    0x4(%eax),%edx
  800995:	8b 45 08             	mov    0x8(%ebp),%eax
  800998:	89 10                	mov    %edx,(%eax)
  80099a:	8b 45 08             	mov    0x8(%ebp),%eax
  80099d:	8b 00                	mov    (%eax),%eax
  80099f:	83 e8 04             	sub    $0x4,%eax
  8009a2:	8b 00                	mov    (%eax),%eax
  8009a4:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009a9:	5d                   	pop    %ebp
  8009aa:	c3                   	ret    

008009ab <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009ab:	55                   	push   %ebp
  8009ac:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009ae:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009b2:	7e 1c                	jle    8009d0 <getint+0x25>
		return va_arg(*ap, long long);
  8009b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b7:	8b 00                	mov    (%eax),%eax
  8009b9:	8d 50 08             	lea    0x8(%eax),%edx
  8009bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bf:	89 10                	mov    %edx,(%eax)
  8009c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c4:	8b 00                	mov    (%eax),%eax
  8009c6:	83 e8 08             	sub    $0x8,%eax
  8009c9:	8b 50 04             	mov    0x4(%eax),%edx
  8009cc:	8b 00                	mov    (%eax),%eax
  8009ce:	eb 38                	jmp    800a08 <getint+0x5d>
	else if (lflag)
  8009d0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009d4:	74 1a                	je     8009f0 <getint+0x45>
		return va_arg(*ap, long);
  8009d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d9:	8b 00                	mov    (%eax),%eax
  8009db:	8d 50 04             	lea    0x4(%eax),%edx
  8009de:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e1:	89 10                	mov    %edx,(%eax)
  8009e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e6:	8b 00                	mov    (%eax),%eax
  8009e8:	83 e8 04             	sub    $0x4,%eax
  8009eb:	8b 00                	mov    (%eax),%eax
  8009ed:	99                   	cltd   
  8009ee:	eb 18                	jmp    800a08 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f3:	8b 00                	mov    (%eax),%eax
  8009f5:	8d 50 04             	lea    0x4(%eax),%edx
  8009f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fb:	89 10                	mov    %edx,(%eax)
  8009fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800a00:	8b 00                	mov    (%eax),%eax
  800a02:	83 e8 04             	sub    $0x4,%eax
  800a05:	8b 00                	mov    (%eax),%eax
  800a07:	99                   	cltd   
}
  800a08:	5d                   	pop    %ebp
  800a09:	c3                   	ret    

00800a0a <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a0a:	55                   	push   %ebp
  800a0b:	89 e5                	mov    %esp,%ebp
  800a0d:	56                   	push   %esi
  800a0e:	53                   	push   %ebx
  800a0f:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a12:	eb 17                	jmp    800a2b <vprintfmt+0x21>
			if (ch == '\0')
  800a14:	85 db                	test   %ebx,%ebx
  800a16:	0f 84 c1 03 00 00    	je     800ddd <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a1c:	83 ec 08             	sub    $0x8,%esp
  800a1f:	ff 75 0c             	pushl  0xc(%ebp)
  800a22:	53                   	push   %ebx
  800a23:	8b 45 08             	mov    0x8(%ebp),%eax
  800a26:	ff d0                	call   *%eax
  800a28:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a2b:	8b 45 10             	mov    0x10(%ebp),%eax
  800a2e:	8d 50 01             	lea    0x1(%eax),%edx
  800a31:	89 55 10             	mov    %edx,0x10(%ebp)
  800a34:	8a 00                	mov    (%eax),%al
  800a36:	0f b6 d8             	movzbl %al,%ebx
  800a39:	83 fb 25             	cmp    $0x25,%ebx
  800a3c:	75 d6                	jne    800a14 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a3e:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a42:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a49:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a50:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a57:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a5e:	8b 45 10             	mov    0x10(%ebp),%eax
  800a61:	8d 50 01             	lea    0x1(%eax),%edx
  800a64:	89 55 10             	mov    %edx,0x10(%ebp)
  800a67:	8a 00                	mov    (%eax),%al
  800a69:	0f b6 d8             	movzbl %al,%ebx
  800a6c:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a6f:	83 f8 5b             	cmp    $0x5b,%eax
  800a72:	0f 87 3d 03 00 00    	ja     800db5 <vprintfmt+0x3ab>
  800a78:	8b 04 85 78 35 80 00 	mov    0x803578(,%eax,4),%eax
  800a7f:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a81:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a85:	eb d7                	jmp    800a5e <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a87:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a8b:	eb d1                	jmp    800a5e <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a8d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a94:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a97:	89 d0                	mov    %edx,%eax
  800a99:	c1 e0 02             	shl    $0x2,%eax
  800a9c:	01 d0                	add    %edx,%eax
  800a9e:	01 c0                	add    %eax,%eax
  800aa0:	01 d8                	add    %ebx,%eax
  800aa2:	83 e8 30             	sub    $0x30,%eax
  800aa5:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800aa8:	8b 45 10             	mov    0x10(%ebp),%eax
  800aab:	8a 00                	mov    (%eax),%al
  800aad:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ab0:	83 fb 2f             	cmp    $0x2f,%ebx
  800ab3:	7e 3e                	jle    800af3 <vprintfmt+0xe9>
  800ab5:	83 fb 39             	cmp    $0x39,%ebx
  800ab8:	7f 39                	jg     800af3 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800aba:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800abd:	eb d5                	jmp    800a94 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800abf:	8b 45 14             	mov    0x14(%ebp),%eax
  800ac2:	83 c0 04             	add    $0x4,%eax
  800ac5:	89 45 14             	mov    %eax,0x14(%ebp)
  800ac8:	8b 45 14             	mov    0x14(%ebp),%eax
  800acb:	83 e8 04             	sub    $0x4,%eax
  800ace:	8b 00                	mov    (%eax),%eax
  800ad0:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800ad3:	eb 1f                	jmp    800af4 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800ad5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ad9:	79 83                	jns    800a5e <vprintfmt+0x54>
				width = 0;
  800adb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ae2:	e9 77 ff ff ff       	jmp    800a5e <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800ae7:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800aee:	e9 6b ff ff ff       	jmp    800a5e <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800af3:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800af4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800af8:	0f 89 60 ff ff ff    	jns    800a5e <vprintfmt+0x54>
				width = precision, precision = -1;
  800afe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b01:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b04:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b0b:	e9 4e ff ff ff       	jmp    800a5e <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b10:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b13:	e9 46 ff ff ff       	jmp    800a5e <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b18:	8b 45 14             	mov    0x14(%ebp),%eax
  800b1b:	83 c0 04             	add    $0x4,%eax
  800b1e:	89 45 14             	mov    %eax,0x14(%ebp)
  800b21:	8b 45 14             	mov    0x14(%ebp),%eax
  800b24:	83 e8 04             	sub    $0x4,%eax
  800b27:	8b 00                	mov    (%eax),%eax
  800b29:	83 ec 08             	sub    $0x8,%esp
  800b2c:	ff 75 0c             	pushl  0xc(%ebp)
  800b2f:	50                   	push   %eax
  800b30:	8b 45 08             	mov    0x8(%ebp),%eax
  800b33:	ff d0                	call   *%eax
  800b35:	83 c4 10             	add    $0x10,%esp
			break;
  800b38:	e9 9b 02 00 00       	jmp    800dd8 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800b40:	83 c0 04             	add    $0x4,%eax
  800b43:	89 45 14             	mov    %eax,0x14(%ebp)
  800b46:	8b 45 14             	mov    0x14(%ebp),%eax
  800b49:	83 e8 04             	sub    $0x4,%eax
  800b4c:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b4e:	85 db                	test   %ebx,%ebx
  800b50:	79 02                	jns    800b54 <vprintfmt+0x14a>
				err = -err;
  800b52:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b54:	83 fb 64             	cmp    $0x64,%ebx
  800b57:	7f 0b                	jg     800b64 <vprintfmt+0x15a>
  800b59:	8b 34 9d c0 33 80 00 	mov    0x8033c0(,%ebx,4),%esi
  800b60:	85 f6                	test   %esi,%esi
  800b62:	75 19                	jne    800b7d <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b64:	53                   	push   %ebx
  800b65:	68 65 35 80 00       	push   $0x803565
  800b6a:	ff 75 0c             	pushl  0xc(%ebp)
  800b6d:	ff 75 08             	pushl  0x8(%ebp)
  800b70:	e8 70 02 00 00       	call   800de5 <printfmt>
  800b75:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b78:	e9 5b 02 00 00       	jmp    800dd8 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b7d:	56                   	push   %esi
  800b7e:	68 6e 35 80 00       	push   $0x80356e
  800b83:	ff 75 0c             	pushl  0xc(%ebp)
  800b86:	ff 75 08             	pushl  0x8(%ebp)
  800b89:	e8 57 02 00 00       	call   800de5 <printfmt>
  800b8e:	83 c4 10             	add    $0x10,%esp
			break;
  800b91:	e9 42 02 00 00       	jmp    800dd8 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b96:	8b 45 14             	mov    0x14(%ebp),%eax
  800b99:	83 c0 04             	add    $0x4,%eax
  800b9c:	89 45 14             	mov    %eax,0x14(%ebp)
  800b9f:	8b 45 14             	mov    0x14(%ebp),%eax
  800ba2:	83 e8 04             	sub    $0x4,%eax
  800ba5:	8b 30                	mov    (%eax),%esi
  800ba7:	85 f6                	test   %esi,%esi
  800ba9:	75 05                	jne    800bb0 <vprintfmt+0x1a6>
				p = "(null)";
  800bab:	be 71 35 80 00       	mov    $0x803571,%esi
			if (width > 0 && padc != '-')
  800bb0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bb4:	7e 6d                	jle    800c23 <vprintfmt+0x219>
  800bb6:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800bba:	74 67                	je     800c23 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800bbc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bbf:	83 ec 08             	sub    $0x8,%esp
  800bc2:	50                   	push   %eax
  800bc3:	56                   	push   %esi
  800bc4:	e8 1e 03 00 00       	call   800ee7 <strnlen>
  800bc9:	83 c4 10             	add    $0x10,%esp
  800bcc:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bcf:	eb 16                	jmp    800be7 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bd1:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bd5:	83 ec 08             	sub    $0x8,%esp
  800bd8:	ff 75 0c             	pushl  0xc(%ebp)
  800bdb:	50                   	push   %eax
  800bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800bdf:	ff d0                	call   *%eax
  800be1:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800be4:	ff 4d e4             	decl   -0x1c(%ebp)
  800be7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800beb:	7f e4                	jg     800bd1 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bed:	eb 34                	jmp    800c23 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bef:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bf3:	74 1c                	je     800c11 <vprintfmt+0x207>
  800bf5:	83 fb 1f             	cmp    $0x1f,%ebx
  800bf8:	7e 05                	jle    800bff <vprintfmt+0x1f5>
  800bfa:	83 fb 7e             	cmp    $0x7e,%ebx
  800bfd:	7e 12                	jle    800c11 <vprintfmt+0x207>
					putch('?', putdat);
  800bff:	83 ec 08             	sub    $0x8,%esp
  800c02:	ff 75 0c             	pushl  0xc(%ebp)
  800c05:	6a 3f                	push   $0x3f
  800c07:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0a:	ff d0                	call   *%eax
  800c0c:	83 c4 10             	add    $0x10,%esp
  800c0f:	eb 0f                	jmp    800c20 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c11:	83 ec 08             	sub    $0x8,%esp
  800c14:	ff 75 0c             	pushl  0xc(%ebp)
  800c17:	53                   	push   %ebx
  800c18:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1b:	ff d0                	call   *%eax
  800c1d:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c20:	ff 4d e4             	decl   -0x1c(%ebp)
  800c23:	89 f0                	mov    %esi,%eax
  800c25:	8d 70 01             	lea    0x1(%eax),%esi
  800c28:	8a 00                	mov    (%eax),%al
  800c2a:	0f be d8             	movsbl %al,%ebx
  800c2d:	85 db                	test   %ebx,%ebx
  800c2f:	74 24                	je     800c55 <vprintfmt+0x24b>
  800c31:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c35:	78 b8                	js     800bef <vprintfmt+0x1e5>
  800c37:	ff 4d e0             	decl   -0x20(%ebp)
  800c3a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c3e:	79 af                	jns    800bef <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c40:	eb 13                	jmp    800c55 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c42:	83 ec 08             	sub    $0x8,%esp
  800c45:	ff 75 0c             	pushl  0xc(%ebp)
  800c48:	6a 20                	push   $0x20
  800c4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4d:	ff d0                	call   *%eax
  800c4f:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c52:	ff 4d e4             	decl   -0x1c(%ebp)
  800c55:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c59:	7f e7                	jg     800c42 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c5b:	e9 78 01 00 00       	jmp    800dd8 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c60:	83 ec 08             	sub    $0x8,%esp
  800c63:	ff 75 e8             	pushl  -0x18(%ebp)
  800c66:	8d 45 14             	lea    0x14(%ebp),%eax
  800c69:	50                   	push   %eax
  800c6a:	e8 3c fd ff ff       	call   8009ab <getint>
  800c6f:	83 c4 10             	add    $0x10,%esp
  800c72:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c75:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c7b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7e:	85 d2                	test   %edx,%edx
  800c80:	79 23                	jns    800ca5 <vprintfmt+0x29b>
				putch('-', putdat);
  800c82:	83 ec 08             	sub    $0x8,%esp
  800c85:	ff 75 0c             	pushl  0xc(%ebp)
  800c88:	6a 2d                	push   $0x2d
  800c8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8d:	ff d0                	call   *%eax
  800c8f:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c95:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c98:	f7 d8                	neg    %eax
  800c9a:	83 d2 00             	adc    $0x0,%edx
  800c9d:	f7 da                	neg    %edx
  800c9f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ca2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ca5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cac:	e9 bc 00 00 00       	jmp    800d6d <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800cb1:	83 ec 08             	sub    $0x8,%esp
  800cb4:	ff 75 e8             	pushl  -0x18(%ebp)
  800cb7:	8d 45 14             	lea    0x14(%ebp),%eax
  800cba:	50                   	push   %eax
  800cbb:	e8 84 fc ff ff       	call   800944 <getuint>
  800cc0:	83 c4 10             	add    $0x10,%esp
  800cc3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cc6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800cc9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cd0:	e9 98 00 00 00       	jmp    800d6d <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cd5:	83 ec 08             	sub    $0x8,%esp
  800cd8:	ff 75 0c             	pushl  0xc(%ebp)
  800cdb:	6a 58                	push   $0x58
  800cdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce0:	ff d0                	call   *%eax
  800ce2:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ce5:	83 ec 08             	sub    $0x8,%esp
  800ce8:	ff 75 0c             	pushl  0xc(%ebp)
  800ceb:	6a 58                	push   $0x58
  800ced:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf0:	ff d0                	call   *%eax
  800cf2:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cf5:	83 ec 08             	sub    $0x8,%esp
  800cf8:	ff 75 0c             	pushl  0xc(%ebp)
  800cfb:	6a 58                	push   $0x58
  800cfd:	8b 45 08             	mov    0x8(%ebp),%eax
  800d00:	ff d0                	call   *%eax
  800d02:	83 c4 10             	add    $0x10,%esp
			break;
  800d05:	e9 ce 00 00 00       	jmp    800dd8 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d0a:	83 ec 08             	sub    $0x8,%esp
  800d0d:	ff 75 0c             	pushl  0xc(%ebp)
  800d10:	6a 30                	push   $0x30
  800d12:	8b 45 08             	mov    0x8(%ebp),%eax
  800d15:	ff d0                	call   *%eax
  800d17:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d1a:	83 ec 08             	sub    $0x8,%esp
  800d1d:	ff 75 0c             	pushl  0xc(%ebp)
  800d20:	6a 78                	push   $0x78
  800d22:	8b 45 08             	mov    0x8(%ebp),%eax
  800d25:	ff d0                	call   *%eax
  800d27:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d2a:	8b 45 14             	mov    0x14(%ebp),%eax
  800d2d:	83 c0 04             	add    $0x4,%eax
  800d30:	89 45 14             	mov    %eax,0x14(%ebp)
  800d33:	8b 45 14             	mov    0x14(%ebp),%eax
  800d36:	83 e8 04             	sub    $0x4,%eax
  800d39:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d3e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d45:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d4c:	eb 1f                	jmp    800d6d <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d4e:	83 ec 08             	sub    $0x8,%esp
  800d51:	ff 75 e8             	pushl  -0x18(%ebp)
  800d54:	8d 45 14             	lea    0x14(%ebp),%eax
  800d57:	50                   	push   %eax
  800d58:	e8 e7 fb ff ff       	call   800944 <getuint>
  800d5d:	83 c4 10             	add    $0x10,%esp
  800d60:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d63:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d66:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d6d:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d71:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d74:	83 ec 04             	sub    $0x4,%esp
  800d77:	52                   	push   %edx
  800d78:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d7b:	50                   	push   %eax
  800d7c:	ff 75 f4             	pushl  -0xc(%ebp)
  800d7f:	ff 75 f0             	pushl  -0x10(%ebp)
  800d82:	ff 75 0c             	pushl  0xc(%ebp)
  800d85:	ff 75 08             	pushl  0x8(%ebp)
  800d88:	e8 00 fb ff ff       	call   80088d <printnum>
  800d8d:	83 c4 20             	add    $0x20,%esp
			break;
  800d90:	eb 46                	jmp    800dd8 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d92:	83 ec 08             	sub    $0x8,%esp
  800d95:	ff 75 0c             	pushl  0xc(%ebp)
  800d98:	53                   	push   %ebx
  800d99:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9c:	ff d0                	call   *%eax
  800d9e:	83 c4 10             	add    $0x10,%esp
			break;
  800da1:	eb 35                	jmp    800dd8 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800da3:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800daa:	eb 2c                	jmp    800dd8 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800dac:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800db3:	eb 23                	jmp    800dd8 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800db5:	83 ec 08             	sub    $0x8,%esp
  800db8:	ff 75 0c             	pushl  0xc(%ebp)
  800dbb:	6a 25                	push   $0x25
  800dbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc0:	ff d0                	call   *%eax
  800dc2:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800dc5:	ff 4d 10             	decl   0x10(%ebp)
  800dc8:	eb 03                	jmp    800dcd <vprintfmt+0x3c3>
  800dca:	ff 4d 10             	decl   0x10(%ebp)
  800dcd:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd0:	48                   	dec    %eax
  800dd1:	8a 00                	mov    (%eax),%al
  800dd3:	3c 25                	cmp    $0x25,%al
  800dd5:	75 f3                	jne    800dca <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800dd7:	90                   	nop
		}
	}
  800dd8:	e9 35 fc ff ff       	jmp    800a12 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ddd:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800dde:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800de1:	5b                   	pop    %ebx
  800de2:	5e                   	pop    %esi
  800de3:	5d                   	pop    %ebp
  800de4:	c3                   	ret    

00800de5 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800de5:	55                   	push   %ebp
  800de6:	89 e5                	mov    %esp,%ebp
  800de8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800deb:	8d 45 10             	lea    0x10(%ebp),%eax
  800dee:	83 c0 04             	add    $0x4,%eax
  800df1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800df4:	8b 45 10             	mov    0x10(%ebp),%eax
  800df7:	ff 75 f4             	pushl  -0xc(%ebp)
  800dfa:	50                   	push   %eax
  800dfb:	ff 75 0c             	pushl  0xc(%ebp)
  800dfe:	ff 75 08             	pushl  0x8(%ebp)
  800e01:	e8 04 fc ff ff       	call   800a0a <vprintfmt>
  800e06:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e09:	90                   	nop
  800e0a:	c9                   	leave  
  800e0b:	c3                   	ret    

00800e0c <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e0c:	55                   	push   %ebp
  800e0d:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e12:	8b 40 08             	mov    0x8(%eax),%eax
  800e15:	8d 50 01             	lea    0x1(%eax),%edx
  800e18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1b:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e21:	8b 10                	mov    (%eax),%edx
  800e23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e26:	8b 40 04             	mov    0x4(%eax),%eax
  800e29:	39 c2                	cmp    %eax,%edx
  800e2b:	73 12                	jae    800e3f <sprintputch+0x33>
		*b->buf++ = ch;
  800e2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e30:	8b 00                	mov    (%eax),%eax
  800e32:	8d 48 01             	lea    0x1(%eax),%ecx
  800e35:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e38:	89 0a                	mov    %ecx,(%edx)
  800e3a:	8b 55 08             	mov    0x8(%ebp),%edx
  800e3d:	88 10                	mov    %dl,(%eax)
}
  800e3f:	90                   	nop
  800e40:	5d                   	pop    %ebp
  800e41:	c3                   	ret    

00800e42 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e42:	55                   	push   %ebp
  800e43:	89 e5                	mov    %esp,%ebp
  800e45:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e48:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4b:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e51:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	01 d0                	add    %edx,%eax
  800e59:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e5c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e63:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e67:	74 06                	je     800e6f <vsnprintf+0x2d>
  800e69:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e6d:	7f 07                	jg     800e76 <vsnprintf+0x34>
		return -E_INVAL;
  800e6f:	b8 03 00 00 00       	mov    $0x3,%eax
  800e74:	eb 20                	jmp    800e96 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e76:	ff 75 14             	pushl  0x14(%ebp)
  800e79:	ff 75 10             	pushl  0x10(%ebp)
  800e7c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e7f:	50                   	push   %eax
  800e80:	68 0c 0e 80 00       	push   $0x800e0c
  800e85:	e8 80 fb ff ff       	call   800a0a <vprintfmt>
  800e8a:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e90:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e93:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e96:	c9                   	leave  
  800e97:	c3                   	ret    

00800e98 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e98:	55                   	push   %ebp
  800e99:	89 e5                	mov    %esp,%ebp
  800e9b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e9e:	8d 45 10             	lea    0x10(%ebp),%eax
  800ea1:	83 c0 04             	add    $0x4,%eax
  800ea4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ea7:	8b 45 10             	mov    0x10(%ebp),%eax
  800eaa:	ff 75 f4             	pushl  -0xc(%ebp)
  800ead:	50                   	push   %eax
  800eae:	ff 75 0c             	pushl  0xc(%ebp)
  800eb1:	ff 75 08             	pushl  0x8(%ebp)
  800eb4:	e8 89 ff ff ff       	call   800e42 <vsnprintf>
  800eb9:	83 c4 10             	add    $0x10,%esp
  800ebc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ebf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ec2:	c9                   	leave  
  800ec3:	c3                   	ret    

00800ec4 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ec4:	55                   	push   %ebp
  800ec5:	89 e5                	mov    %esp,%ebp
  800ec7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800eca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ed1:	eb 06                	jmp    800ed9 <strlen+0x15>
		n++;
  800ed3:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ed6:	ff 45 08             	incl   0x8(%ebp)
  800ed9:	8b 45 08             	mov    0x8(%ebp),%eax
  800edc:	8a 00                	mov    (%eax),%al
  800ede:	84 c0                	test   %al,%al
  800ee0:	75 f1                	jne    800ed3 <strlen+0xf>
		n++;
	return n;
  800ee2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ee5:	c9                   	leave  
  800ee6:	c3                   	ret    

00800ee7 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ee7:	55                   	push   %ebp
  800ee8:	89 e5                	mov    %esp,%ebp
  800eea:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800eed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ef4:	eb 09                	jmp    800eff <strnlen+0x18>
		n++;
  800ef6:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ef9:	ff 45 08             	incl   0x8(%ebp)
  800efc:	ff 4d 0c             	decl   0xc(%ebp)
  800eff:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f03:	74 09                	je     800f0e <strnlen+0x27>
  800f05:	8b 45 08             	mov    0x8(%ebp),%eax
  800f08:	8a 00                	mov    (%eax),%al
  800f0a:	84 c0                	test   %al,%al
  800f0c:	75 e8                	jne    800ef6 <strnlen+0xf>
		n++;
	return n;
  800f0e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f11:	c9                   	leave  
  800f12:	c3                   	ret    

00800f13 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f13:	55                   	push   %ebp
  800f14:	89 e5                	mov    %esp,%ebp
  800f16:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f19:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f1f:	90                   	nop
  800f20:	8b 45 08             	mov    0x8(%ebp),%eax
  800f23:	8d 50 01             	lea    0x1(%eax),%edx
  800f26:	89 55 08             	mov    %edx,0x8(%ebp)
  800f29:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f2c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f2f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f32:	8a 12                	mov    (%edx),%dl
  800f34:	88 10                	mov    %dl,(%eax)
  800f36:	8a 00                	mov    (%eax),%al
  800f38:	84 c0                	test   %al,%al
  800f3a:	75 e4                	jne    800f20 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f3c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f3f:	c9                   	leave  
  800f40:	c3                   	ret    

00800f41 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f41:	55                   	push   %ebp
  800f42:	89 e5                	mov    %esp,%ebp
  800f44:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f47:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f4d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f54:	eb 1f                	jmp    800f75 <strncpy+0x34>
		*dst++ = *src;
  800f56:	8b 45 08             	mov    0x8(%ebp),%eax
  800f59:	8d 50 01             	lea    0x1(%eax),%edx
  800f5c:	89 55 08             	mov    %edx,0x8(%ebp)
  800f5f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f62:	8a 12                	mov    (%edx),%dl
  800f64:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f69:	8a 00                	mov    (%eax),%al
  800f6b:	84 c0                	test   %al,%al
  800f6d:	74 03                	je     800f72 <strncpy+0x31>
			src++;
  800f6f:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f72:	ff 45 fc             	incl   -0x4(%ebp)
  800f75:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f78:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f7b:	72 d9                	jb     800f56 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f7d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f80:	c9                   	leave  
  800f81:	c3                   	ret    

00800f82 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f82:	55                   	push   %ebp
  800f83:	89 e5                	mov    %esp,%ebp
  800f85:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f88:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f8e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f92:	74 30                	je     800fc4 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f94:	eb 16                	jmp    800fac <strlcpy+0x2a>
			*dst++ = *src++;
  800f96:	8b 45 08             	mov    0x8(%ebp),%eax
  800f99:	8d 50 01             	lea    0x1(%eax),%edx
  800f9c:	89 55 08             	mov    %edx,0x8(%ebp)
  800f9f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fa2:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fa5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fa8:	8a 12                	mov    (%edx),%dl
  800faa:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fac:	ff 4d 10             	decl   0x10(%ebp)
  800faf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb3:	74 09                	je     800fbe <strlcpy+0x3c>
  800fb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb8:	8a 00                	mov    (%eax),%al
  800fba:	84 c0                	test   %al,%al
  800fbc:	75 d8                	jne    800f96 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc1:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fc4:	8b 55 08             	mov    0x8(%ebp),%edx
  800fc7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fca:	29 c2                	sub    %eax,%edx
  800fcc:	89 d0                	mov    %edx,%eax
}
  800fce:	c9                   	leave  
  800fcf:	c3                   	ret    

00800fd0 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fd0:	55                   	push   %ebp
  800fd1:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fd3:	eb 06                	jmp    800fdb <strcmp+0xb>
		p++, q++;
  800fd5:	ff 45 08             	incl   0x8(%ebp)
  800fd8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fde:	8a 00                	mov    (%eax),%al
  800fe0:	84 c0                	test   %al,%al
  800fe2:	74 0e                	je     800ff2 <strcmp+0x22>
  800fe4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe7:	8a 10                	mov    (%eax),%dl
  800fe9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fec:	8a 00                	mov    (%eax),%al
  800fee:	38 c2                	cmp    %al,%dl
  800ff0:	74 e3                	je     800fd5 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ff2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff5:	8a 00                	mov    (%eax),%al
  800ff7:	0f b6 d0             	movzbl %al,%edx
  800ffa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ffd:	8a 00                	mov    (%eax),%al
  800fff:	0f b6 c0             	movzbl %al,%eax
  801002:	29 c2                	sub    %eax,%edx
  801004:	89 d0                	mov    %edx,%eax
}
  801006:	5d                   	pop    %ebp
  801007:	c3                   	ret    

00801008 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801008:	55                   	push   %ebp
  801009:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80100b:	eb 09                	jmp    801016 <strncmp+0xe>
		n--, p++, q++;
  80100d:	ff 4d 10             	decl   0x10(%ebp)
  801010:	ff 45 08             	incl   0x8(%ebp)
  801013:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801016:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101a:	74 17                	je     801033 <strncmp+0x2b>
  80101c:	8b 45 08             	mov    0x8(%ebp),%eax
  80101f:	8a 00                	mov    (%eax),%al
  801021:	84 c0                	test   %al,%al
  801023:	74 0e                	je     801033 <strncmp+0x2b>
  801025:	8b 45 08             	mov    0x8(%ebp),%eax
  801028:	8a 10                	mov    (%eax),%dl
  80102a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102d:	8a 00                	mov    (%eax),%al
  80102f:	38 c2                	cmp    %al,%dl
  801031:	74 da                	je     80100d <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801033:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801037:	75 07                	jne    801040 <strncmp+0x38>
		return 0;
  801039:	b8 00 00 00 00       	mov    $0x0,%eax
  80103e:	eb 14                	jmp    801054 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801040:	8b 45 08             	mov    0x8(%ebp),%eax
  801043:	8a 00                	mov    (%eax),%al
  801045:	0f b6 d0             	movzbl %al,%edx
  801048:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104b:	8a 00                	mov    (%eax),%al
  80104d:	0f b6 c0             	movzbl %al,%eax
  801050:	29 c2                	sub    %eax,%edx
  801052:	89 d0                	mov    %edx,%eax
}
  801054:	5d                   	pop    %ebp
  801055:	c3                   	ret    

00801056 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801056:	55                   	push   %ebp
  801057:	89 e5                	mov    %esp,%ebp
  801059:	83 ec 04             	sub    $0x4,%esp
  80105c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80105f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801062:	eb 12                	jmp    801076 <strchr+0x20>
		if (*s == c)
  801064:	8b 45 08             	mov    0x8(%ebp),%eax
  801067:	8a 00                	mov    (%eax),%al
  801069:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80106c:	75 05                	jne    801073 <strchr+0x1d>
			return (char *) s;
  80106e:	8b 45 08             	mov    0x8(%ebp),%eax
  801071:	eb 11                	jmp    801084 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801073:	ff 45 08             	incl   0x8(%ebp)
  801076:	8b 45 08             	mov    0x8(%ebp),%eax
  801079:	8a 00                	mov    (%eax),%al
  80107b:	84 c0                	test   %al,%al
  80107d:	75 e5                	jne    801064 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80107f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801084:	c9                   	leave  
  801085:	c3                   	ret    

00801086 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801086:	55                   	push   %ebp
  801087:	89 e5                	mov    %esp,%ebp
  801089:	83 ec 04             	sub    $0x4,%esp
  80108c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801092:	eb 0d                	jmp    8010a1 <strfind+0x1b>
		if (*s == c)
  801094:	8b 45 08             	mov    0x8(%ebp),%eax
  801097:	8a 00                	mov    (%eax),%al
  801099:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80109c:	74 0e                	je     8010ac <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80109e:	ff 45 08             	incl   0x8(%ebp)
  8010a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a4:	8a 00                	mov    (%eax),%al
  8010a6:	84 c0                	test   %al,%al
  8010a8:	75 ea                	jne    801094 <strfind+0xe>
  8010aa:	eb 01                	jmp    8010ad <strfind+0x27>
		if (*s == c)
			break;
  8010ac:	90                   	nop
	return (char *) s;
  8010ad:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010b0:	c9                   	leave  
  8010b1:	c3                   	ret    

008010b2 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010b2:	55                   	push   %ebp
  8010b3:	89 e5                	mov    %esp,%ebp
  8010b5:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010be:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010c2:	76 63                	jbe    801127 <memset+0x75>
		uint64 data_block = c;
  8010c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c7:	99                   	cltd   
  8010c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010cb:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010d4:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010d8:	c1 e0 08             	shl    $0x8,%eax
  8010db:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010de:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e7:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010eb:	c1 e0 10             	shl    $0x10,%eax
  8010ee:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010f1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fa:	89 c2                	mov    %eax,%edx
  8010fc:	b8 00 00 00 00       	mov    $0x0,%eax
  801101:	09 45 f0             	or     %eax,-0x10(%ebp)
  801104:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801107:	eb 18                	jmp    801121 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801109:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80110c:	8d 41 08             	lea    0x8(%ecx),%eax
  80110f:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801112:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801115:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801118:	89 01                	mov    %eax,(%ecx)
  80111a:	89 51 04             	mov    %edx,0x4(%ecx)
  80111d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801121:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801125:	77 e2                	ja     801109 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801127:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80112b:	74 23                	je     801150 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80112d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801130:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801133:	eb 0e                	jmp    801143 <memset+0x91>
			*p8++ = (uint8)c;
  801135:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801138:	8d 50 01             	lea    0x1(%eax),%edx
  80113b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80113e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801141:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801143:	8b 45 10             	mov    0x10(%ebp),%eax
  801146:	8d 50 ff             	lea    -0x1(%eax),%edx
  801149:	89 55 10             	mov    %edx,0x10(%ebp)
  80114c:	85 c0                	test   %eax,%eax
  80114e:	75 e5                	jne    801135 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801150:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801153:	c9                   	leave  
  801154:	c3                   	ret    

00801155 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801155:	55                   	push   %ebp
  801156:	89 e5                	mov    %esp,%ebp
  801158:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80115b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801161:	8b 45 08             	mov    0x8(%ebp),%eax
  801164:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801167:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80116b:	76 24                	jbe    801191 <memcpy+0x3c>
		while(n >= 8){
  80116d:	eb 1c                	jmp    80118b <memcpy+0x36>
			*d64 = *s64;
  80116f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801172:	8b 50 04             	mov    0x4(%eax),%edx
  801175:	8b 00                	mov    (%eax),%eax
  801177:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80117a:	89 01                	mov    %eax,(%ecx)
  80117c:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80117f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801183:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801187:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80118b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80118f:	77 de                	ja     80116f <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801191:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801195:	74 31                	je     8011c8 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801197:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80119a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80119d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011a3:	eb 16                	jmp    8011bb <memcpy+0x66>
			*d8++ = *s8++;
  8011a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011a8:	8d 50 01             	lea    0x1(%eax),%edx
  8011ab:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011ae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011b1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011b4:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011b7:	8a 12                	mov    (%edx),%dl
  8011b9:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8011be:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c1:	89 55 10             	mov    %edx,0x10(%ebp)
  8011c4:	85 c0                	test   %eax,%eax
  8011c6:	75 dd                	jne    8011a5 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011c8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011cb:	c9                   	leave  
  8011cc:	c3                   	ret    

008011cd <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011cd:	55                   	push   %ebp
  8011ce:	89 e5                	mov    %esp,%ebp
  8011d0:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011d6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011df:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011e2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011e5:	73 50                	jae    801237 <memmove+0x6a>
  8011e7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ed:	01 d0                	add    %edx,%eax
  8011ef:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011f2:	76 43                	jbe    801237 <memmove+0x6a>
		s += n;
  8011f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f7:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011fa:	8b 45 10             	mov    0x10(%ebp),%eax
  8011fd:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801200:	eb 10                	jmp    801212 <memmove+0x45>
			*--d = *--s;
  801202:	ff 4d f8             	decl   -0x8(%ebp)
  801205:	ff 4d fc             	decl   -0x4(%ebp)
  801208:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80120b:	8a 10                	mov    (%eax),%dl
  80120d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801210:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801212:	8b 45 10             	mov    0x10(%ebp),%eax
  801215:	8d 50 ff             	lea    -0x1(%eax),%edx
  801218:	89 55 10             	mov    %edx,0x10(%ebp)
  80121b:	85 c0                	test   %eax,%eax
  80121d:	75 e3                	jne    801202 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80121f:	eb 23                	jmp    801244 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801221:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801224:	8d 50 01             	lea    0x1(%eax),%edx
  801227:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80122a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80122d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801230:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801233:	8a 12                	mov    (%edx),%dl
  801235:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801237:	8b 45 10             	mov    0x10(%ebp),%eax
  80123a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80123d:	89 55 10             	mov    %edx,0x10(%ebp)
  801240:	85 c0                	test   %eax,%eax
  801242:	75 dd                	jne    801221 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801244:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801247:	c9                   	leave  
  801248:	c3                   	ret    

00801249 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801249:	55                   	push   %ebp
  80124a:	89 e5                	mov    %esp,%ebp
  80124c:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80124f:	8b 45 08             	mov    0x8(%ebp),%eax
  801252:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801255:	8b 45 0c             	mov    0xc(%ebp),%eax
  801258:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80125b:	eb 2a                	jmp    801287 <memcmp+0x3e>
		if (*s1 != *s2)
  80125d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801260:	8a 10                	mov    (%eax),%dl
  801262:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801265:	8a 00                	mov    (%eax),%al
  801267:	38 c2                	cmp    %al,%dl
  801269:	74 16                	je     801281 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80126b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80126e:	8a 00                	mov    (%eax),%al
  801270:	0f b6 d0             	movzbl %al,%edx
  801273:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801276:	8a 00                	mov    (%eax),%al
  801278:	0f b6 c0             	movzbl %al,%eax
  80127b:	29 c2                	sub    %eax,%edx
  80127d:	89 d0                	mov    %edx,%eax
  80127f:	eb 18                	jmp    801299 <memcmp+0x50>
		s1++, s2++;
  801281:	ff 45 fc             	incl   -0x4(%ebp)
  801284:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801287:	8b 45 10             	mov    0x10(%ebp),%eax
  80128a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80128d:	89 55 10             	mov    %edx,0x10(%ebp)
  801290:	85 c0                	test   %eax,%eax
  801292:	75 c9                	jne    80125d <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801294:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801299:	c9                   	leave  
  80129a:	c3                   	ret    

0080129b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80129b:	55                   	push   %ebp
  80129c:	89 e5                	mov    %esp,%ebp
  80129e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012a1:	8b 55 08             	mov    0x8(%ebp),%edx
  8012a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8012a7:	01 d0                	add    %edx,%eax
  8012a9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012ac:	eb 15                	jmp    8012c3 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b1:	8a 00                	mov    (%eax),%al
  8012b3:	0f b6 d0             	movzbl %al,%edx
  8012b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b9:	0f b6 c0             	movzbl %al,%eax
  8012bc:	39 c2                	cmp    %eax,%edx
  8012be:	74 0d                	je     8012cd <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012c0:	ff 45 08             	incl   0x8(%ebp)
  8012c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012c9:	72 e3                	jb     8012ae <memfind+0x13>
  8012cb:	eb 01                	jmp    8012ce <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012cd:	90                   	nop
	return (void *) s;
  8012ce:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012d1:	c9                   	leave  
  8012d2:	c3                   	ret    

008012d3 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012d3:	55                   	push   %ebp
  8012d4:	89 e5                	mov    %esp,%ebp
  8012d6:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012d9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012e0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012e7:	eb 03                	jmp    8012ec <strtol+0x19>
		s++;
  8012e9:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ef:	8a 00                	mov    (%eax),%al
  8012f1:	3c 20                	cmp    $0x20,%al
  8012f3:	74 f4                	je     8012e9 <strtol+0x16>
  8012f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f8:	8a 00                	mov    (%eax),%al
  8012fa:	3c 09                	cmp    $0x9,%al
  8012fc:	74 eb                	je     8012e9 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801301:	8a 00                	mov    (%eax),%al
  801303:	3c 2b                	cmp    $0x2b,%al
  801305:	75 05                	jne    80130c <strtol+0x39>
		s++;
  801307:	ff 45 08             	incl   0x8(%ebp)
  80130a:	eb 13                	jmp    80131f <strtol+0x4c>
	else if (*s == '-')
  80130c:	8b 45 08             	mov    0x8(%ebp),%eax
  80130f:	8a 00                	mov    (%eax),%al
  801311:	3c 2d                	cmp    $0x2d,%al
  801313:	75 0a                	jne    80131f <strtol+0x4c>
		s++, neg = 1;
  801315:	ff 45 08             	incl   0x8(%ebp)
  801318:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80131f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801323:	74 06                	je     80132b <strtol+0x58>
  801325:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801329:	75 20                	jne    80134b <strtol+0x78>
  80132b:	8b 45 08             	mov    0x8(%ebp),%eax
  80132e:	8a 00                	mov    (%eax),%al
  801330:	3c 30                	cmp    $0x30,%al
  801332:	75 17                	jne    80134b <strtol+0x78>
  801334:	8b 45 08             	mov    0x8(%ebp),%eax
  801337:	40                   	inc    %eax
  801338:	8a 00                	mov    (%eax),%al
  80133a:	3c 78                	cmp    $0x78,%al
  80133c:	75 0d                	jne    80134b <strtol+0x78>
		s += 2, base = 16;
  80133e:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801342:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801349:	eb 28                	jmp    801373 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80134b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80134f:	75 15                	jne    801366 <strtol+0x93>
  801351:	8b 45 08             	mov    0x8(%ebp),%eax
  801354:	8a 00                	mov    (%eax),%al
  801356:	3c 30                	cmp    $0x30,%al
  801358:	75 0c                	jne    801366 <strtol+0x93>
		s++, base = 8;
  80135a:	ff 45 08             	incl   0x8(%ebp)
  80135d:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801364:	eb 0d                	jmp    801373 <strtol+0xa0>
	else if (base == 0)
  801366:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80136a:	75 07                	jne    801373 <strtol+0xa0>
		base = 10;
  80136c:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801373:	8b 45 08             	mov    0x8(%ebp),%eax
  801376:	8a 00                	mov    (%eax),%al
  801378:	3c 2f                	cmp    $0x2f,%al
  80137a:	7e 19                	jle    801395 <strtol+0xc2>
  80137c:	8b 45 08             	mov    0x8(%ebp),%eax
  80137f:	8a 00                	mov    (%eax),%al
  801381:	3c 39                	cmp    $0x39,%al
  801383:	7f 10                	jg     801395 <strtol+0xc2>
			dig = *s - '0';
  801385:	8b 45 08             	mov    0x8(%ebp),%eax
  801388:	8a 00                	mov    (%eax),%al
  80138a:	0f be c0             	movsbl %al,%eax
  80138d:	83 e8 30             	sub    $0x30,%eax
  801390:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801393:	eb 42                	jmp    8013d7 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801395:	8b 45 08             	mov    0x8(%ebp),%eax
  801398:	8a 00                	mov    (%eax),%al
  80139a:	3c 60                	cmp    $0x60,%al
  80139c:	7e 19                	jle    8013b7 <strtol+0xe4>
  80139e:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a1:	8a 00                	mov    (%eax),%al
  8013a3:	3c 7a                	cmp    $0x7a,%al
  8013a5:	7f 10                	jg     8013b7 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013aa:	8a 00                	mov    (%eax),%al
  8013ac:	0f be c0             	movsbl %al,%eax
  8013af:	83 e8 57             	sub    $0x57,%eax
  8013b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013b5:	eb 20                	jmp    8013d7 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ba:	8a 00                	mov    (%eax),%al
  8013bc:	3c 40                	cmp    $0x40,%al
  8013be:	7e 39                	jle    8013f9 <strtol+0x126>
  8013c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c3:	8a 00                	mov    (%eax),%al
  8013c5:	3c 5a                	cmp    $0x5a,%al
  8013c7:	7f 30                	jg     8013f9 <strtol+0x126>
			dig = *s - 'A' + 10;
  8013c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cc:	8a 00                	mov    (%eax),%al
  8013ce:	0f be c0             	movsbl %al,%eax
  8013d1:	83 e8 37             	sub    $0x37,%eax
  8013d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013da:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013dd:	7d 19                	jge    8013f8 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013df:	ff 45 08             	incl   0x8(%ebp)
  8013e2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e5:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013e9:	89 c2                	mov    %eax,%edx
  8013eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ee:	01 d0                	add    %edx,%eax
  8013f0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013f3:	e9 7b ff ff ff       	jmp    801373 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013f8:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013f9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013fd:	74 08                	je     801407 <strtol+0x134>
		*endptr = (char *) s;
  8013ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801402:	8b 55 08             	mov    0x8(%ebp),%edx
  801405:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801407:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80140b:	74 07                	je     801414 <strtol+0x141>
  80140d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801410:	f7 d8                	neg    %eax
  801412:	eb 03                	jmp    801417 <strtol+0x144>
  801414:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801417:	c9                   	leave  
  801418:	c3                   	ret    

00801419 <ltostr>:

void
ltostr(long value, char *str)
{
  801419:	55                   	push   %ebp
  80141a:	89 e5                	mov    %esp,%ebp
  80141c:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80141f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801426:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80142d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801431:	79 13                	jns    801446 <ltostr+0x2d>
	{
		neg = 1;
  801433:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80143a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143d:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801440:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801443:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801446:	8b 45 08             	mov    0x8(%ebp),%eax
  801449:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80144e:	99                   	cltd   
  80144f:	f7 f9                	idiv   %ecx
  801451:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801454:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801457:	8d 50 01             	lea    0x1(%eax),%edx
  80145a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80145d:	89 c2                	mov    %eax,%edx
  80145f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801462:	01 d0                	add    %edx,%eax
  801464:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801467:	83 c2 30             	add    $0x30,%edx
  80146a:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80146c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80146f:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801474:	f7 e9                	imul   %ecx
  801476:	c1 fa 02             	sar    $0x2,%edx
  801479:	89 c8                	mov    %ecx,%eax
  80147b:	c1 f8 1f             	sar    $0x1f,%eax
  80147e:	29 c2                	sub    %eax,%edx
  801480:	89 d0                	mov    %edx,%eax
  801482:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801485:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801489:	75 bb                	jne    801446 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80148b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801492:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801495:	48                   	dec    %eax
  801496:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801499:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80149d:	74 3d                	je     8014dc <ltostr+0xc3>
		start = 1 ;
  80149f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014a6:	eb 34                	jmp    8014dc <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014a8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ae:	01 d0                	add    %edx,%eax
  8014b0:	8a 00                	mov    (%eax),%al
  8014b2:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bb:	01 c2                	add    %eax,%edx
  8014bd:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c3:	01 c8                	add    %ecx,%eax
  8014c5:	8a 00                	mov    (%eax),%al
  8014c7:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014c9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014cf:	01 c2                	add    %eax,%edx
  8014d1:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014d4:	88 02                	mov    %al,(%edx)
		start++ ;
  8014d6:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014d9:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014df:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014e2:	7c c4                	jl     8014a8 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014e4:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ea:	01 d0                	add    %edx,%eax
  8014ec:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014ef:	90                   	nop
  8014f0:	c9                   	leave  
  8014f1:	c3                   	ret    

008014f2 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014f2:	55                   	push   %ebp
  8014f3:	89 e5                	mov    %esp,%ebp
  8014f5:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014f8:	ff 75 08             	pushl  0x8(%ebp)
  8014fb:	e8 c4 f9 ff ff       	call   800ec4 <strlen>
  801500:	83 c4 04             	add    $0x4,%esp
  801503:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801506:	ff 75 0c             	pushl  0xc(%ebp)
  801509:	e8 b6 f9 ff ff       	call   800ec4 <strlen>
  80150e:	83 c4 04             	add    $0x4,%esp
  801511:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801514:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80151b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801522:	eb 17                	jmp    80153b <strcconcat+0x49>
		final[s] = str1[s] ;
  801524:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801527:	8b 45 10             	mov    0x10(%ebp),%eax
  80152a:	01 c2                	add    %eax,%edx
  80152c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80152f:	8b 45 08             	mov    0x8(%ebp),%eax
  801532:	01 c8                	add    %ecx,%eax
  801534:	8a 00                	mov    (%eax),%al
  801536:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801538:	ff 45 fc             	incl   -0x4(%ebp)
  80153b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80153e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801541:	7c e1                	jl     801524 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801543:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80154a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801551:	eb 1f                	jmp    801572 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801553:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801556:	8d 50 01             	lea    0x1(%eax),%edx
  801559:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80155c:	89 c2                	mov    %eax,%edx
  80155e:	8b 45 10             	mov    0x10(%ebp),%eax
  801561:	01 c2                	add    %eax,%edx
  801563:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801566:	8b 45 0c             	mov    0xc(%ebp),%eax
  801569:	01 c8                	add    %ecx,%eax
  80156b:	8a 00                	mov    (%eax),%al
  80156d:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80156f:	ff 45 f8             	incl   -0x8(%ebp)
  801572:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801575:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801578:	7c d9                	jl     801553 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80157a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80157d:	8b 45 10             	mov    0x10(%ebp),%eax
  801580:	01 d0                	add    %edx,%eax
  801582:	c6 00 00             	movb   $0x0,(%eax)
}
  801585:	90                   	nop
  801586:	c9                   	leave  
  801587:	c3                   	ret    

00801588 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801588:	55                   	push   %ebp
  801589:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80158b:	8b 45 14             	mov    0x14(%ebp),%eax
  80158e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801594:	8b 45 14             	mov    0x14(%ebp),%eax
  801597:	8b 00                	mov    (%eax),%eax
  801599:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a3:	01 d0                	add    %edx,%eax
  8015a5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015ab:	eb 0c                	jmp    8015b9 <strsplit+0x31>
			*string++ = 0;
  8015ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b0:	8d 50 01             	lea    0x1(%eax),%edx
  8015b3:	89 55 08             	mov    %edx,0x8(%ebp)
  8015b6:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015bc:	8a 00                	mov    (%eax),%al
  8015be:	84 c0                	test   %al,%al
  8015c0:	74 18                	je     8015da <strsplit+0x52>
  8015c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c5:	8a 00                	mov    (%eax),%al
  8015c7:	0f be c0             	movsbl %al,%eax
  8015ca:	50                   	push   %eax
  8015cb:	ff 75 0c             	pushl  0xc(%ebp)
  8015ce:	e8 83 fa ff ff       	call   801056 <strchr>
  8015d3:	83 c4 08             	add    $0x8,%esp
  8015d6:	85 c0                	test   %eax,%eax
  8015d8:	75 d3                	jne    8015ad <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015da:	8b 45 08             	mov    0x8(%ebp),%eax
  8015dd:	8a 00                	mov    (%eax),%al
  8015df:	84 c0                	test   %al,%al
  8015e1:	74 5a                	je     80163d <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e6:	8b 00                	mov    (%eax),%eax
  8015e8:	83 f8 0f             	cmp    $0xf,%eax
  8015eb:	75 07                	jne    8015f4 <strsplit+0x6c>
		{
			return 0;
  8015ed:	b8 00 00 00 00       	mov    $0x0,%eax
  8015f2:	eb 66                	jmp    80165a <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8015f7:	8b 00                	mov    (%eax),%eax
  8015f9:	8d 48 01             	lea    0x1(%eax),%ecx
  8015fc:	8b 55 14             	mov    0x14(%ebp),%edx
  8015ff:	89 0a                	mov    %ecx,(%edx)
  801601:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801608:	8b 45 10             	mov    0x10(%ebp),%eax
  80160b:	01 c2                	add    %eax,%edx
  80160d:	8b 45 08             	mov    0x8(%ebp),%eax
  801610:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801612:	eb 03                	jmp    801617 <strsplit+0x8f>
			string++;
  801614:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801617:	8b 45 08             	mov    0x8(%ebp),%eax
  80161a:	8a 00                	mov    (%eax),%al
  80161c:	84 c0                	test   %al,%al
  80161e:	74 8b                	je     8015ab <strsplit+0x23>
  801620:	8b 45 08             	mov    0x8(%ebp),%eax
  801623:	8a 00                	mov    (%eax),%al
  801625:	0f be c0             	movsbl %al,%eax
  801628:	50                   	push   %eax
  801629:	ff 75 0c             	pushl  0xc(%ebp)
  80162c:	e8 25 fa ff ff       	call   801056 <strchr>
  801631:	83 c4 08             	add    $0x8,%esp
  801634:	85 c0                	test   %eax,%eax
  801636:	74 dc                	je     801614 <strsplit+0x8c>
			string++;
	}
  801638:	e9 6e ff ff ff       	jmp    8015ab <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80163d:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80163e:	8b 45 14             	mov    0x14(%ebp),%eax
  801641:	8b 00                	mov    (%eax),%eax
  801643:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80164a:	8b 45 10             	mov    0x10(%ebp),%eax
  80164d:	01 d0                	add    %edx,%eax
  80164f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801655:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80165a:	c9                   	leave  
  80165b:	c3                   	ret    

0080165c <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80165c:	55                   	push   %ebp
  80165d:	89 e5                	mov    %esp,%ebp
  80165f:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801662:	8b 45 08             	mov    0x8(%ebp),%eax
  801665:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801668:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80166f:	eb 4a                	jmp    8016bb <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801671:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801674:	8b 45 08             	mov    0x8(%ebp),%eax
  801677:	01 c2                	add    %eax,%edx
  801679:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80167c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80167f:	01 c8                	add    %ecx,%eax
  801681:	8a 00                	mov    (%eax),%al
  801683:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801685:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801688:	8b 45 0c             	mov    0xc(%ebp),%eax
  80168b:	01 d0                	add    %edx,%eax
  80168d:	8a 00                	mov    (%eax),%al
  80168f:	3c 40                	cmp    $0x40,%al
  801691:	7e 25                	jle    8016b8 <str2lower+0x5c>
  801693:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801696:	8b 45 0c             	mov    0xc(%ebp),%eax
  801699:	01 d0                	add    %edx,%eax
  80169b:	8a 00                	mov    (%eax),%al
  80169d:	3c 5a                	cmp    $0x5a,%al
  80169f:	7f 17                	jg     8016b8 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a7:	01 d0                	add    %edx,%eax
  8016a9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8016af:	01 ca                	add    %ecx,%edx
  8016b1:	8a 12                	mov    (%edx),%dl
  8016b3:	83 c2 20             	add    $0x20,%edx
  8016b6:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016b8:	ff 45 fc             	incl   -0x4(%ebp)
  8016bb:	ff 75 0c             	pushl  0xc(%ebp)
  8016be:	e8 01 f8 ff ff       	call   800ec4 <strlen>
  8016c3:	83 c4 04             	add    $0x4,%esp
  8016c6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016c9:	7f a6                	jg     801671 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016ce:	c9                   	leave  
  8016cf:	c3                   	ret    

008016d0 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8016d0:	55                   	push   %ebp
  8016d1:	89 e5                	mov    %esp,%ebp
  8016d3:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8016d6:	a1 10 40 80 00       	mov    0x804010,%eax
  8016db:	85 c0                	test   %eax,%eax
  8016dd:	74 2d                	je     80170c <uheap_init+0x3c>
	{
		buddy_init();
  8016df:	e8 38 0d 00 00       	call   80241c <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8016e4:	e8 e2 0b 00 00       	call   8022cb <sys_get_uheap_strategy>
  8016e9:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  8016ee:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  8016f5:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8016f8:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  8016ff:	00 00 80 
		__firstTimeFlag = 0;
  801702:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801709:	00 00 00 
	}
}
  80170c:	90                   	nop
  80170d:	c9                   	leave  
  80170e:	c3                   	ret    

0080170f <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  80170f:	55                   	push   %ebp
  801710:	89 e5                	mov    %esp,%ebp
  801712:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801715:	8b 45 08             	mov    0x8(%ebp),%eax
  801718:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80171b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80171e:	05 00 00 00 80       	add    $0x80000000,%eax
  801723:	c1 e8 0c             	shr    $0xc,%eax
  801726:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801729:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80172c:	c9                   	leave  
  80172d:	c3                   	ret    

0080172e <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80172e:	55                   	push   %ebp
  80172f:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801731:	8b 45 08             	mov    0x8(%ebp),%eax
  801734:	05 00 00 08 00       	add    $0x80000,%eax
  801739:	c1 e0 0c             	shl    $0xc,%eax
}
  80173c:	5d                   	pop    %ebp
  80173d:	c3                   	ret    

0080173e <uremgap>:

void uremgap(uint32 curgap)
{
  80173e:	55                   	push   %ebp
  80173f:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801741:	8b 45 08             	mov    0x8(%ebp),%eax
  801744:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80174b:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801750:	74 1d                	je     80176f <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801752:	8b 45 08             	mov    0x8(%ebp),%eax
  801755:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80175c:	8b 55 08             	mov    0x8(%ebp),%edx
  80175f:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801766:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  80176d:	eb 0f                	jmp    80177e <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80176f:	8b 45 08             	mov    0x8(%ebp),%eax
  801772:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801779:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80177e:	8b 45 08             	mov    0x8(%ebp),%eax
  801781:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801788:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80178d:	74 1d                	je     8017ac <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80178f:	8b 45 08             	mov    0x8(%ebp),%eax
  801792:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801799:	8b 55 08             	mov    0x8(%ebp),%edx
  80179c:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  8017a3:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  8017aa:	eb 0f                	jmp    8017bb <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8017ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8017af:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8017b6:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8017bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017be:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  8017c5:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8017c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cc:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  8017d3:	00 00 00 a0 
}
  8017d7:	90                   	nop
  8017d8:	5d                   	pop    %ebp
  8017d9:	c3                   	ret    

008017da <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8017da:	55                   	push   %ebp
  8017db:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8017dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e0:	8b 55 08             	mov    0x8(%ebp),%edx
  8017e3:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  8017ea:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8017f1:	75 1a                	jne    80180d <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8017f3:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8017f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017fc:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801803:	8b 45 0c             	mov    0xc(%ebp),%eax
  801806:	a3 08 40 80 00       	mov    %eax,0x804008
  80180b:	eb 21                	jmp    80182e <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80180d:	8b 45 08             	mov    0x8(%ebp),%eax
  801810:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801817:	8b 45 0c             	mov    0xc(%ebp),%eax
  80181a:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801821:	8b 45 08             	mov    0x8(%ebp),%eax
  801824:	8b 55 0c             	mov    0xc(%ebp),%edx
  801827:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80182e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801831:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801838:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80183d:	74 16                	je     801855 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80183f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801842:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801849:	8b 55 0c             	mov    0xc(%ebp),%edx
  80184c:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801853:	eb 08                	jmp    80185d <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801855:	8b 45 0c             	mov    0xc(%ebp),%eax
  801858:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  80185d:	90                   	nop
  80185e:	5d                   	pop    %ebp
  80185f:	c3                   	ret    

00801860 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801860:	55                   	push   %ebp
  801861:	89 e5                	mov    %esp,%ebp
  801863:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801866:	83 ec 0c             	sub    $0xc,%esp
  801869:	68 00 10 00 00       	push   $0x1000
  80186e:	e8 6a 00 00 00       	call   8018dd <malloc>
  801873:	83 c4 10             	add    $0x10,%esp
  801876:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801879:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80187d:	75 07                	jne    801886 <create_buddy_space+0x26>
  80187f:	b8 00 00 00 00       	mov    $0x0,%eax
  801884:	eb 22                	jmp    8018a8 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801886:	83 ec 0c             	sub    $0xc,%esp
  801889:	ff 75 f4             	pushl  -0xc(%ebp)
  80188c:	e8 7e fe ff ff       	call   80170f <ugetindex>
  801891:	83 c4 10             	add    $0x10,%esp
  801894:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801897:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80189a:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  8018a1:	01 00 00 00 
	return va;
  8018a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8018a8:	c9                   	leave  
  8018a9:	c3                   	ret    

008018aa <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8018aa:	55                   	push   %ebp
  8018ab:	89 e5                	mov    %esp,%ebp
  8018ad:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8018b0:	ff 75 08             	pushl  0x8(%ebp)
  8018b3:	e8 57 fe ff ff       	call   80170f <ugetindex>
  8018b8:	83 c4 04             	add    $0x4,%esp
  8018bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8018be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018c1:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  8018c8:	00 00 00 00 
	free(va);
  8018cc:	83 ec 0c             	sub    $0xc,%esp
  8018cf:	ff 75 08             	pushl  0x8(%ebp)
  8018d2:	e8 4c 02 00 00       	call   801b23 <free>
  8018d7:	83 c4 10             	add    $0x10,%esp
}
  8018da:	90                   	nop
  8018db:	c9                   	leave  
  8018dc:	c3                   	ret    

008018dd <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8018dd:	55                   	push   %ebp
  8018de:	89 e5                	mov    %esp,%ebp
  8018e0:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8018e3:	e8 e8 fd ff ff       	call   8016d0 <uheap_init>
	if (size == 0) return NULL ;
  8018e8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018ec:	75 0a                	jne    8018f8 <malloc+0x1b>
  8018ee:	b8 00 00 00 00       	mov    $0x0,%eax
  8018f3:	e9 29 02 00 00       	jmp    801b21 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8018f8:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8018ff:	77 13                	ja     801914 <malloc+0x37>
  801901:	83 ec 0c             	sub    $0xc,%esp
  801904:	ff 75 08             	pushl  0x8(%ebp)
  801907:	e8 ca 0b 00 00       	call   8024d6 <alloc_block>
  80190c:	83 c4 10             	add    $0x10,%esp
  80190f:	e9 0d 02 00 00       	jmp    801b21 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801914:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80191b:	76 0a                	jbe    801927 <malloc+0x4a>
  80191d:	b8 00 00 00 00       	mov    $0x0,%eax
  801922:	e9 fa 01 00 00       	jmp    801b21 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801927:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80192e:	8b 55 08             	mov    0x8(%ebp),%edx
  801931:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801934:	01 d0                	add    %edx,%eax
  801936:	48                   	dec    %eax
  801937:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80193a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80193d:	ba 00 00 00 00       	mov    $0x0,%edx
  801942:	f7 75 ec             	divl   -0x14(%ebp)
  801945:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801948:	29 d0                	sub    %edx,%eax
  80194a:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80194d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801954:	a1 08 40 80 00       	mov    0x804008,%eax
  801959:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80195c:	eb 4b                	jmp    8019a9 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80195e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801961:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801968:	3b 45 08             	cmp    0x8(%ebp),%eax
  80196b:	75 08                	jne    801975 <malloc+0x98>
			mx = cur;
  80196d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801970:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801973:	eb 3d                	jmp    8019b2 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801975:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80197c:	74 18                	je     801996 <malloc+0xb9>
  80197e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801981:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801988:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80198b:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801992:	39 c2                	cmp    %eax,%edx
  801994:	73 06                	jae    80199c <malloc+0xbf>
  801996:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801999:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80199c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80199f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8019a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019a9:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8019b0:	75 ac                	jne    80195e <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8019b2:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8019b9:	0f 84 a3 00 00 00    	je     801a62 <malloc+0x185>
  8019bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019c2:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8019c9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019cc:	0f 86 90 00 00 00    	jbe    801a62 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8019d2:	83 ec 0c             	sub    $0xc,%esp
  8019d5:	ff 75 f0             	pushl  -0x10(%ebp)
  8019d8:	e8 51 fd ff ff       	call   80172e <ugetaddr>
  8019dd:	83 c4 10             	add    $0x10,%esp
  8019e0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8019e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019e6:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8019ed:	2b 45 08             	sub    0x8(%ebp),%eax
  8019f0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8019f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f6:	c1 e8 0c             	shr    $0xc,%eax
  8019f9:	89 c2                	mov    %eax,%edx
  8019fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019fe:	01 d0                	add    %edx,%eax
  801a00:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801a03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a06:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801a0d:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801a10:	83 ec 0c             	sub    $0xc,%esp
  801a13:	ff 75 f0             	pushl  -0x10(%ebp)
  801a16:	e8 23 fd ff ff       	call   80173e <uremgap>
  801a1b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801a1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a21:	8b 55 08             	mov    0x8(%ebp),%edx
  801a24:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801a2b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a2e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a31:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801a38:	83 ec 08             	sub    $0x8,%esp
  801a3b:	ff 75 dc             	pushl  -0x24(%ebp)
  801a3e:	ff 75 d8             	pushl  -0x28(%ebp)
  801a41:	e8 94 fd ff ff       	call   8017da <uaddgap>
  801a46:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801a49:	83 ec 08             	sub    $0x8,%esp
  801a4c:	ff 75 08             	pushl  0x8(%ebp)
  801a4f:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a52:	e8 a9 09 00 00       	call   802400 <sys_allocate_user_mem>
  801a57:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a5a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801a5d:	e9 bf 00 00 00       	jmp    801b21 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801a62:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801a69:	74 51                	je     801abc <malloc+0x1df>
  801a6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a6e:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a75:	3b 45 08             	cmp    0x8(%ebp),%eax
  801a78:	75 42                	jne    801abc <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801a7a:	83 ec 0c             	sub    $0xc,%esp
  801a7d:	ff 75 f0             	pushl  -0x10(%ebp)
  801a80:	e8 a9 fc ff ff       	call   80172e <ugetaddr>
  801a85:	83 c4 10             	add    $0x10,%esp
  801a88:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801a8b:	83 ec 0c             	sub    $0xc,%esp
  801a8e:	ff 75 f0             	pushl  -0x10(%ebp)
  801a91:	e8 a8 fc ff ff       	call   80173e <uremgap>
  801a96:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801a99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a9c:	8b 55 08             	mov    0x8(%ebp),%edx
  801a9f:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801aa6:	83 ec 08             	sub    $0x8,%esp
  801aa9:	ff 75 08             	pushl  0x8(%ebp)
  801aac:	ff 75 d4             	pushl  -0x2c(%ebp)
  801aaf:	e8 4c 09 00 00       	call   802400 <sys_allocate_user_mem>
  801ab4:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801ab7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801aba:	eb 65                	jmp    801b21 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801abc:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801ac1:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801ac6:	29 c2                	sub    %eax,%edx
  801ac8:	89 d0                	mov    %edx,%eax
  801aca:	3b 45 08             	cmp    0x8(%ebp),%eax
  801acd:	73 07                	jae    801ad6 <malloc+0x1f9>
  801acf:	b8 00 00 00 00       	mov    $0x0,%eax
  801ad4:	eb 4b                	jmp    801b21 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801ad6:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801adb:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801ade:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ae1:	83 ec 0c             	sub    $0xc,%esp
  801ae4:	50                   	push   %eax
  801ae5:	e8 25 fc ff ff       	call   80170f <ugetindex>
  801aea:	83 c4 10             	add    $0x10,%esp
  801aed:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801af0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801af3:	8b 55 08             	mov    0x8(%ebp),%edx
  801af6:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801afd:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801b03:	8b 45 08             	mov    0x8(%ebp),%eax
  801b06:	01 d0                	add    %edx,%eax
  801b08:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801b0d:	83 ec 08             	sub    $0x8,%esp
  801b10:	ff 75 08             	pushl  0x8(%ebp)
  801b13:	ff 75 d0             	pushl  -0x30(%ebp)
  801b16:	e8 e5 08 00 00       	call   802400 <sys_allocate_user_mem>
  801b1b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801b1e:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801b21:	c9                   	leave  
  801b22:	c3                   	ret    

00801b23 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801b23:	55                   	push   %ebp
  801b24:	89 e5                	mov    %esp,%ebp
  801b26:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801b29:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801b2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b32:	85 c0                	test   %eax,%eax
  801b34:	0f 89 fd 01 00 00    	jns    801d37 <free+0x214>
  801b3a:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801b3f:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801b42:	0f 83 ef 01 00 00    	jae    801d37 <free+0x214>
  801b48:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b4c:	0f 84 e5 01 00 00    	je     801d37 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801b52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b55:	50                   	push   %eax
  801b56:	e8 b4 fb ff ff       	call   80170f <ugetindex>
  801b5b:	83 c4 04             	add    $0x4,%esp
  801b5e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801b61:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b64:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801b6b:	85 c0                	test   %eax,%eax
  801b6d:	74 13                	je     801b82 <free+0x5f>
		free_block(virtual_address);
  801b6f:	83 ec 0c             	sub    $0xc,%esp
  801b72:	ff 75 08             	pushl  0x8(%ebp)
  801b75:	e8 12 0e 00 00       	call   80298c <free_block>
  801b7a:	83 c4 10             	add    $0x10,%esp
		return;
  801b7d:	e9 b9 01 00 00       	jmp    801d3b <free+0x218>
	}
	uint32 size = usz[index];
  801b82:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b85:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b8c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801b8f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b92:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801b95:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801b9c:	a1 08 40 80 00       	mov    0x804008,%eax
  801ba1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ba4:	eb 1b                	jmp    801bc1 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ba6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ba9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801bac:	73 1e                	jae    801bcc <free+0xa9>
  801bae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bb1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801bb4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bb7:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bbe:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801bc1:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801bc8:	75 dc                	jne    801ba6 <free+0x83>
  801bca:	eb 01                	jmp    801bcd <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801bcc:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801bcd:	83 ec 08             	sub    $0x8,%esp
  801bd0:	ff 75 e0             	pushl  -0x20(%ebp)
  801bd3:	ff 75 f0             	pushl  -0x10(%ebp)
  801bd6:	e8 ff fb ff ff       	call   8017da <uaddgap>
  801bdb:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801bde:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801be1:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801be8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801beb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bee:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801bf5:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801bf8:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801bff:	74 55                	je     801c56 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801c01:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c04:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c0b:	c1 e8 0c             	shr    $0xc,%eax
  801c0e:	89 c2                	mov    %eax,%edx
  801c10:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c13:	01 d0                	add    %edx,%eax
  801c15:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801c18:	75 3c                	jne    801c56 <free+0x133>
			usz[cur] += usz[nxt];
  801c1a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c1d:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801c24:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c27:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c2e:	01 c2                	add    %eax,%edx
  801c30:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c33:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801c3a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c3d:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801c44:	00 00 00 00 
			uremgap(nxt);
  801c48:	83 ec 0c             	sub    $0xc,%esp
  801c4b:	ff 75 dc             	pushl  -0x24(%ebp)
  801c4e:	e8 eb fa ff ff       	call   80173e <uremgap>
  801c53:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801c56:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801c5d:	74 5b                	je     801cba <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801c5f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c62:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c69:	c1 e8 0c             	shr    $0xc,%eax
  801c6c:	89 c2                	mov    %eax,%edx
  801c6e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c71:	01 d0                	add    %edx,%eax
  801c73:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801c76:	75 42                	jne    801cba <free+0x197>
			usz[prv] += usz[cur];
  801c78:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c7b:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801c82:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c85:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c8c:	01 c2                	add    %eax,%edx
  801c8e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c91:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801c98:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c9b:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801ca2:	00 00 00 00 
			uremgap(cur);
  801ca6:	83 ec 0c             	sub    $0xc,%esp
  801ca9:	ff 75 e0             	pushl  -0x20(%ebp)
  801cac:	e8 8d fa ff ff       	call   80173e <uremgap>
  801cb1:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801cb4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cb7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801cba:	83 ec 08             	sub    $0x8,%esp
  801cbd:	ff 75 e4             	pushl  -0x1c(%ebp)
  801cc0:	ff 75 ec             	pushl  -0x14(%ebp)
  801cc3:	e8 1c 07 00 00       	call   8023e4 <sys_free_user_mem>
  801cc8:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801ccb:	eb 5c                	jmp    801d29 <free+0x206>
		uint32 tmp = ULastGap;
  801ccd:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801cd2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801cd5:	83 ec 0c             	sub    $0xc,%esp
  801cd8:	ff 75 d4             	pushl  -0x2c(%ebp)
  801cdb:	e8 4e fa ff ff       	call   80172e <ugetaddr>
  801ce0:	83 c4 10             	add    $0x10,%esp
  801ce3:	89 c2                	mov    %eax,%edx
  801ce5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ce8:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801cef:	01 c2                	add    %eax,%edx
  801cf1:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801cf6:	39 c2                	cmp    %eax,%edx
  801cf8:	75 40                	jne    801d3a <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801cfa:	83 ec 0c             	sub    $0xc,%esp
  801cfd:	ff 75 d4             	pushl  -0x2c(%ebp)
  801d00:	e8 29 fa ff ff       	call   80172e <ugetaddr>
  801d05:	83 c4 10             	add    $0x10,%esp
  801d08:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801d0d:	83 ec 0c             	sub    $0xc,%esp
  801d10:	ff 75 d4             	pushl  -0x2c(%ebp)
  801d13:	e8 26 fa ff ff       	call   80173e <uremgap>
  801d18:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801d1b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d1e:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801d25:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801d29:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801d2e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d33:	75 98                	jne    801ccd <free+0x1aa>
  801d35:	eb 04                	jmp    801d3b <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801d37:	90                   	nop
  801d38:	eb 01                	jmp    801d3b <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801d3a:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801d3b:	c9                   	leave  
  801d3c:	c3                   	ret    

00801d3d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801d3d:	55                   	push   %ebp
  801d3e:	89 e5                	mov    %esp,%ebp
  801d40:	83 ec 38             	sub    $0x38,%esp
  801d43:	8b 45 10             	mov    0x10(%ebp),%eax
  801d46:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d49:	e8 82 f9 ff ff       	call   8016d0 <uheap_init>
	if (size == 0) return NULL ;
  801d4e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d52:	75 0a                	jne    801d5e <smalloc+0x21>
  801d54:	b8 00 00 00 00       	mov    $0x0,%eax
  801d59:	e9 87 00 00 00       	jmp    801de5 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801d5e:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801d65:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d6b:	01 d0                	add    %edx,%eax
  801d6d:	48                   	dec    %eax
  801d6e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801d71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d74:	ba 00 00 00 00       	mov    $0x0,%edx
  801d79:	f7 75 f4             	divl   -0xc(%ebp)
  801d7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d7f:	29 d0                	sub    %edx,%eax
  801d81:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801d84:	83 ec 0c             	sub    $0xc,%esp
  801d87:	ff 75 ec             	pushl  -0x14(%ebp)
  801d8a:	e8 4e fb ff ff       	call   8018dd <malloc>
  801d8f:	83 c4 10             	add    $0x10,%esp
  801d92:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d95:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d99:	75 07                	jne    801da2 <smalloc+0x65>
  801d9b:	b8 00 00 00 00       	mov    $0x0,%eax
  801da0:	eb 43                	jmp    801de5 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801da2:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801da6:	ff 75 e8             	pushl  -0x18(%ebp)
  801da9:	50                   	push   %eax
  801daa:	ff 75 0c             	pushl  0xc(%ebp)
  801dad:	ff 75 08             	pushl  0x8(%ebp)
  801db0:	e8 eb 02 00 00       	call   8020a0 <sys_create_shared_object>
  801db5:	83 c4 10             	add    $0x10,%esp
  801db8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801dbb:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801dbf:	74 0c                	je     801dcd <smalloc+0x90>
  801dc1:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801dc5:	74 06                	je     801dcd <smalloc+0x90>
  801dc7:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801dcb:	75 15                	jne    801de2 <smalloc+0xa5>
		free(va);
  801dcd:	83 ec 0c             	sub    $0xc,%esp
  801dd0:	ff 75 e8             	pushl  -0x18(%ebp)
  801dd3:	e8 4b fd ff ff       	call   801b23 <free>
  801dd8:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801ddb:	b8 00 00 00 00       	mov    $0x0,%eax
  801de0:	eb 03                	jmp    801de5 <smalloc+0xa8>
	}
	return va;
  801de2:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801de5:	c9                   	leave  
  801de6:	c3                   	ret    

00801de7 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801de7:	55                   	push   %ebp
  801de8:	89 e5                	mov    %esp,%ebp
  801dea:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ded:	e8 de f8 ff ff       	call   8016d0 <uheap_init>
	//==============================================================
	int size = 0;
  801df2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801df9:	8b 45 08             	mov    0x8(%ebp),%eax
  801dfc:	83 ec 04             	sub    $0x4,%esp
  801dff:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801e02:	52                   	push   %edx
  801e03:	ff 75 0c             	pushl  0xc(%ebp)
  801e06:	50                   	push   %eax
  801e07:	e8 be 02 00 00       	call   8020ca <sys_get_share_info>
  801e0c:	83 c4 10             	add    $0x10,%esp
  801e0f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801e12:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801e16:	75 07                	jne    801e1f <sget+0x38>
  801e18:	b8 00 00 00 00       	mov    $0x0,%eax
  801e1d:	eb 6b                	jmp    801e8a <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801e1f:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801e26:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e29:	89 c2                	mov    %eax,%edx
  801e2b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e2e:	01 d0                	add    %edx,%eax
  801e30:	48                   	dec    %eax
  801e31:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801e34:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e37:	ba 00 00 00 00       	mov    $0x0,%edx
  801e3c:	f7 75 f0             	divl   -0x10(%ebp)
  801e3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e42:	29 d0                	sub    %edx,%eax
  801e44:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801e47:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e4a:	83 ec 0c             	sub    $0xc,%esp
  801e4d:	50                   	push   %eax
  801e4e:	e8 8a fa ff ff       	call   8018dd <malloc>
  801e53:	83 c4 10             	add    $0x10,%esp
  801e56:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801e59:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801e5d:	75 07                	jne    801e66 <sget+0x7f>
  801e5f:	b8 00 00 00 00       	mov    $0x0,%eax
  801e64:	eb 24                	jmp    801e8a <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801e66:	83 ec 08             	sub    $0x8,%esp
  801e69:	ff 75 e8             	pushl  -0x18(%ebp)
  801e6c:	ff 75 f4             	pushl  -0xc(%ebp)
  801e6f:	e8 74 02 00 00       	call   8020e8 <sys_get_shared_object>
  801e74:	83 c4 10             	add    $0x10,%esp
  801e77:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801e7a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801e7e:	75 05                	jne    801e85 <sget+0x9e>
  801e80:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e83:	eb 05                	jmp    801e8a <sget+0xa3>
	else return NULL;
  801e85:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e8a:	c9                   	leave  
  801e8b:	c3                   	ret    

00801e8c <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801e8c:	55                   	push   %ebp
  801e8d:	89 e5                	mov    %esp,%ebp
  801e8f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801e92:	83 ec 04             	sub    $0x4,%esp
  801e95:	68 e8 36 80 00       	push   $0x8036e8
  801e9a:	68 0b 01 00 00       	push   $0x10b
  801e9f:	68 0c 37 80 00       	push   $0x80370c
  801ea4:	e8 74 e6 ff ff       	call   80051d <_panic>

00801ea9 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801ea9:	55                   	push   %ebp
  801eaa:	89 e5                	mov    %esp,%ebp
  801eac:	57                   	push   %edi
  801ead:	56                   	push   %esi
  801eae:	53                   	push   %ebx
  801eaf:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eb8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ebb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ebe:	8b 7d 18             	mov    0x18(%ebp),%edi
  801ec1:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801ec4:	cd 30                	int    $0x30
  801ec6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801ec9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ecc:	83 c4 10             	add    $0x10,%esp
  801ecf:	5b                   	pop    %ebx
  801ed0:	5e                   	pop    %esi
  801ed1:	5f                   	pop    %edi
  801ed2:	5d                   	pop    %ebp
  801ed3:	c3                   	ret    

00801ed4 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801ed4:	55                   	push   %ebp
  801ed5:	89 e5                	mov    %esp,%ebp
  801ed7:	83 ec 04             	sub    $0x4,%esp
  801eda:	8b 45 10             	mov    0x10(%ebp),%eax
  801edd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801ee0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ee3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  801eea:	6a 00                	push   $0x0
  801eec:	51                   	push   %ecx
  801eed:	52                   	push   %edx
  801eee:	ff 75 0c             	pushl  0xc(%ebp)
  801ef1:	50                   	push   %eax
  801ef2:	6a 00                	push   $0x0
  801ef4:	e8 b0 ff ff ff       	call   801ea9 <syscall>
  801ef9:	83 c4 18             	add    $0x18,%esp
}
  801efc:	90                   	nop
  801efd:	c9                   	leave  
  801efe:	c3                   	ret    

00801eff <sys_cgetc>:

int
sys_cgetc(void)
{
  801eff:	55                   	push   %ebp
  801f00:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801f02:	6a 00                	push   $0x0
  801f04:	6a 00                	push   $0x0
  801f06:	6a 00                	push   $0x0
  801f08:	6a 00                	push   $0x0
  801f0a:	6a 00                	push   $0x0
  801f0c:	6a 02                	push   $0x2
  801f0e:	e8 96 ff ff ff       	call   801ea9 <syscall>
  801f13:	83 c4 18             	add    $0x18,%esp
}
  801f16:	c9                   	leave  
  801f17:	c3                   	ret    

00801f18 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801f18:	55                   	push   %ebp
  801f19:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801f1b:	6a 00                	push   $0x0
  801f1d:	6a 00                	push   $0x0
  801f1f:	6a 00                	push   $0x0
  801f21:	6a 00                	push   $0x0
  801f23:	6a 00                	push   $0x0
  801f25:	6a 03                	push   $0x3
  801f27:	e8 7d ff ff ff       	call   801ea9 <syscall>
  801f2c:	83 c4 18             	add    $0x18,%esp
}
  801f2f:	90                   	nop
  801f30:	c9                   	leave  
  801f31:	c3                   	ret    

00801f32 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801f32:	55                   	push   %ebp
  801f33:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801f35:	6a 00                	push   $0x0
  801f37:	6a 00                	push   $0x0
  801f39:	6a 00                	push   $0x0
  801f3b:	6a 00                	push   $0x0
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 04                	push   $0x4
  801f41:	e8 63 ff ff ff       	call   801ea9 <syscall>
  801f46:	83 c4 18             	add    $0x18,%esp
}
  801f49:	90                   	nop
  801f4a:	c9                   	leave  
  801f4b:	c3                   	ret    

00801f4c <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801f4c:	55                   	push   %ebp
  801f4d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801f4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f52:	8b 45 08             	mov    0x8(%ebp),%eax
  801f55:	6a 00                	push   $0x0
  801f57:	6a 00                	push   $0x0
  801f59:	6a 00                	push   $0x0
  801f5b:	52                   	push   %edx
  801f5c:	50                   	push   %eax
  801f5d:	6a 08                	push   $0x8
  801f5f:	e8 45 ff ff ff       	call   801ea9 <syscall>
  801f64:	83 c4 18             	add    $0x18,%esp
}
  801f67:	c9                   	leave  
  801f68:	c3                   	ret    

00801f69 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801f69:	55                   	push   %ebp
  801f6a:	89 e5                	mov    %esp,%ebp
  801f6c:	56                   	push   %esi
  801f6d:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801f6e:	8b 75 18             	mov    0x18(%ebp),%esi
  801f71:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f74:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f77:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f7a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7d:	56                   	push   %esi
  801f7e:	53                   	push   %ebx
  801f7f:	51                   	push   %ecx
  801f80:	52                   	push   %edx
  801f81:	50                   	push   %eax
  801f82:	6a 09                	push   $0x9
  801f84:	e8 20 ff ff ff       	call   801ea9 <syscall>
  801f89:	83 c4 18             	add    $0x18,%esp
}
  801f8c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801f8f:	5b                   	pop    %ebx
  801f90:	5e                   	pop    %esi
  801f91:	5d                   	pop    %ebp
  801f92:	c3                   	ret    

00801f93 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801f93:	55                   	push   %ebp
  801f94:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801f96:	6a 00                	push   $0x0
  801f98:	6a 00                	push   $0x0
  801f9a:	6a 00                	push   $0x0
  801f9c:	6a 00                	push   $0x0
  801f9e:	ff 75 08             	pushl  0x8(%ebp)
  801fa1:	6a 0a                	push   $0xa
  801fa3:	e8 01 ff ff ff       	call   801ea9 <syscall>
  801fa8:	83 c4 18             	add    $0x18,%esp
}
  801fab:	c9                   	leave  
  801fac:	c3                   	ret    

00801fad <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801fad:	55                   	push   %ebp
  801fae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801fb0:	6a 00                	push   $0x0
  801fb2:	6a 00                	push   $0x0
  801fb4:	6a 00                	push   $0x0
  801fb6:	ff 75 0c             	pushl  0xc(%ebp)
  801fb9:	ff 75 08             	pushl  0x8(%ebp)
  801fbc:	6a 0b                	push   $0xb
  801fbe:	e8 e6 fe ff ff       	call   801ea9 <syscall>
  801fc3:	83 c4 18             	add    $0x18,%esp
}
  801fc6:	c9                   	leave  
  801fc7:	c3                   	ret    

00801fc8 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801fc8:	55                   	push   %ebp
  801fc9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801fcb:	6a 00                	push   $0x0
  801fcd:	6a 00                	push   $0x0
  801fcf:	6a 00                	push   $0x0
  801fd1:	6a 00                	push   $0x0
  801fd3:	6a 00                	push   $0x0
  801fd5:	6a 0c                	push   $0xc
  801fd7:	e8 cd fe ff ff       	call   801ea9 <syscall>
  801fdc:	83 c4 18             	add    $0x18,%esp
}
  801fdf:	c9                   	leave  
  801fe0:	c3                   	ret    

00801fe1 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801fe1:	55                   	push   %ebp
  801fe2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801fe4:	6a 00                	push   $0x0
  801fe6:	6a 00                	push   $0x0
  801fe8:	6a 00                	push   $0x0
  801fea:	6a 00                	push   $0x0
  801fec:	6a 00                	push   $0x0
  801fee:	6a 0d                	push   $0xd
  801ff0:	e8 b4 fe ff ff       	call   801ea9 <syscall>
  801ff5:	83 c4 18             	add    $0x18,%esp
}
  801ff8:	c9                   	leave  
  801ff9:	c3                   	ret    

00801ffa <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801ffa:	55                   	push   %ebp
  801ffb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 00                	push   $0x0
  802001:	6a 00                	push   $0x0
  802003:	6a 00                	push   $0x0
  802005:	6a 00                	push   $0x0
  802007:	6a 0e                	push   $0xe
  802009:	e8 9b fe ff ff       	call   801ea9 <syscall>
  80200e:	83 c4 18             	add    $0x18,%esp
}
  802011:	c9                   	leave  
  802012:	c3                   	ret    

00802013 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802013:	55                   	push   %ebp
  802014:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802016:	6a 00                	push   $0x0
  802018:	6a 00                	push   $0x0
  80201a:	6a 00                	push   $0x0
  80201c:	6a 00                	push   $0x0
  80201e:	6a 00                	push   $0x0
  802020:	6a 0f                	push   $0xf
  802022:	e8 82 fe ff ff       	call   801ea9 <syscall>
  802027:	83 c4 18             	add    $0x18,%esp
}
  80202a:	c9                   	leave  
  80202b:	c3                   	ret    

0080202c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80202c:	55                   	push   %ebp
  80202d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	6a 00                	push   $0x0
  802037:	ff 75 08             	pushl  0x8(%ebp)
  80203a:	6a 10                	push   $0x10
  80203c:	e8 68 fe ff ff       	call   801ea9 <syscall>
  802041:	83 c4 18             	add    $0x18,%esp
}
  802044:	c9                   	leave  
  802045:	c3                   	ret    

00802046 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802046:	55                   	push   %ebp
  802047:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802049:	6a 00                	push   $0x0
  80204b:	6a 00                	push   $0x0
  80204d:	6a 00                	push   $0x0
  80204f:	6a 00                	push   $0x0
  802051:	6a 00                	push   $0x0
  802053:	6a 11                	push   $0x11
  802055:	e8 4f fe ff ff       	call   801ea9 <syscall>
  80205a:	83 c4 18             	add    $0x18,%esp
}
  80205d:	90                   	nop
  80205e:	c9                   	leave  
  80205f:	c3                   	ret    

00802060 <sys_cputc>:

void
sys_cputc(const char c)
{
  802060:	55                   	push   %ebp
  802061:	89 e5                	mov    %esp,%ebp
  802063:	83 ec 04             	sub    $0x4,%esp
  802066:	8b 45 08             	mov    0x8(%ebp),%eax
  802069:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80206c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802070:	6a 00                	push   $0x0
  802072:	6a 00                	push   $0x0
  802074:	6a 00                	push   $0x0
  802076:	6a 00                	push   $0x0
  802078:	50                   	push   %eax
  802079:	6a 01                	push   $0x1
  80207b:	e8 29 fe ff ff       	call   801ea9 <syscall>
  802080:	83 c4 18             	add    $0x18,%esp
}
  802083:	90                   	nop
  802084:	c9                   	leave  
  802085:	c3                   	ret    

00802086 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802086:	55                   	push   %ebp
  802087:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802089:	6a 00                	push   $0x0
  80208b:	6a 00                	push   $0x0
  80208d:	6a 00                	push   $0x0
  80208f:	6a 00                	push   $0x0
  802091:	6a 00                	push   $0x0
  802093:	6a 14                	push   $0x14
  802095:	e8 0f fe ff ff       	call   801ea9 <syscall>
  80209a:	83 c4 18             	add    $0x18,%esp
}
  80209d:	90                   	nop
  80209e:	c9                   	leave  
  80209f:	c3                   	ret    

008020a0 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8020a0:	55                   	push   %ebp
  8020a1:	89 e5                	mov    %esp,%ebp
  8020a3:	83 ec 04             	sub    $0x4,%esp
  8020a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8020a9:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8020ac:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8020af:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8020b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b6:	6a 00                	push   $0x0
  8020b8:	51                   	push   %ecx
  8020b9:	52                   	push   %edx
  8020ba:	ff 75 0c             	pushl  0xc(%ebp)
  8020bd:	50                   	push   %eax
  8020be:	6a 15                	push   $0x15
  8020c0:	e8 e4 fd ff ff       	call   801ea9 <syscall>
  8020c5:	83 c4 18             	add    $0x18,%esp
}
  8020c8:	c9                   	leave  
  8020c9:	c3                   	ret    

008020ca <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8020ca:	55                   	push   %ebp
  8020cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8020cd:	8b 55 10             	mov    0x10(%ebp),%edx
  8020d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020d3:	6a 00                	push   $0x0
  8020d5:	6a 00                	push   $0x0
  8020d7:	52                   	push   %edx
  8020d8:	50                   	push   %eax
  8020d9:	ff 75 08             	pushl  0x8(%ebp)
  8020dc:	6a 16                	push   $0x16
  8020de:	e8 c6 fd ff ff       	call   801ea9 <syscall>
  8020e3:	83 c4 18             	add    $0x18,%esp
}
  8020e6:	c9                   	leave  
  8020e7:	c3                   	ret    

008020e8 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8020e8:	55                   	push   %ebp
  8020e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8020eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8020f1:	6a 00                	push   $0x0
  8020f3:	6a 00                	push   $0x0
  8020f5:	6a 00                	push   $0x0
  8020f7:	52                   	push   %edx
  8020f8:	50                   	push   %eax
  8020f9:	6a 17                	push   $0x17
  8020fb:	e8 a9 fd ff ff       	call   801ea9 <syscall>
  802100:	83 c4 18             	add    $0x18,%esp
}
  802103:	c9                   	leave  
  802104:	c3                   	ret    

00802105 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802105:	55                   	push   %ebp
  802106:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802108:	8b 55 0c             	mov    0xc(%ebp),%edx
  80210b:	8b 45 08             	mov    0x8(%ebp),%eax
  80210e:	6a 00                	push   $0x0
  802110:	6a 00                	push   $0x0
  802112:	6a 00                	push   $0x0
  802114:	52                   	push   %edx
  802115:	50                   	push   %eax
  802116:	6a 18                	push   $0x18
  802118:	e8 8c fd ff ff       	call   801ea9 <syscall>
  80211d:	83 c4 18             	add    $0x18,%esp
}
  802120:	c9                   	leave  
  802121:	c3                   	ret    

00802122 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802122:	55                   	push   %ebp
  802123:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802125:	8b 45 08             	mov    0x8(%ebp),%eax
  802128:	6a 00                	push   $0x0
  80212a:	ff 75 14             	pushl  0x14(%ebp)
  80212d:	ff 75 10             	pushl  0x10(%ebp)
  802130:	ff 75 0c             	pushl  0xc(%ebp)
  802133:	50                   	push   %eax
  802134:	6a 19                	push   $0x19
  802136:	e8 6e fd ff ff       	call   801ea9 <syscall>
  80213b:	83 c4 18             	add    $0x18,%esp
}
  80213e:	c9                   	leave  
  80213f:	c3                   	ret    

00802140 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802140:	55                   	push   %ebp
  802141:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802143:	8b 45 08             	mov    0x8(%ebp),%eax
  802146:	6a 00                	push   $0x0
  802148:	6a 00                	push   $0x0
  80214a:	6a 00                	push   $0x0
  80214c:	6a 00                	push   $0x0
  80214e:	50                   	push   %eax
  80214f:	6a 1a                	push   $0x1a
  802151:	e8 53 fd ff ff       	call   801ea9 <syscall>
  802156:	83 c4 18             	add    $0x18,%esp
}
  802159:	90                   	nop
  80215a:	c9                   	leave  
  80215b:	c3                   	ret    

0080215c <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80215c:	55                   	push   %ebp
  80215d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80215f:	8b 45 08             	mov    0x8(%ebp),%eax
  802162:	6a 00                	push   $0x0
  802164:	6a 00                	push   $0x0
  802166:	6a 00                	push   $0x0
  802168:	6a 00                	push   $0x0
  80216a:	50                   	push   %eax
  80216b:	6a 1b                	push   $0x1b
  80216d:	e8 37 fd ff ff       	call   801ea9 <syscall>
  802172:	83 c4 18             	add    $0x18,%esp
}
  802175:	c9                   	leave  
  802176:	c3                   	ret    

00802177 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802177:	55                   	push   %ebp
  802178:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80217a:	6a 00                	push   $0x0
  80217c:	6a 00                	push   $0x0
  80217e:	6a 00                	push   $0x0
  802180:	6a 00                	push   $0x0
  802182:	6a 00                	push   $0x0
  802184:	6a 05                	push   $0x5
  802186:	e8 1e fd ff ff       	call   801ea9 <syscall>
  80218b:	83 c4 18             	add    $0x18,%esp
}
  80218e:	c9                   	leave  
  80218f:	c3                   	ret    

00802190 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802190:	55                   	push   %ebp
  802191:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802193:	6a 00                	push   $0x0
  802195:	6a 00                	push   $0x0
  802197:	6a 00                	push   $0x0
  802199:	6a 00                	push   $0x0
  80219b:	6a 00                	push   $0x0
  80219d:	6a 06                	push   $0x6
  80219f:	e8 05 fd ff ff       	call   801ea9 <syscall>
  8021a4:	83 c4 18             	add    $0x18,%esp
}
  8021a7:	c9                   	leave  
  8021a8:	c3                   	ret    

008021a9 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8021a9:	55                   	push   %ebp
  8021aa:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8021ac:	6a 00                	push   $0x0
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 00                	push   $0x0
  8021b2:	6a 00                	push   $0x0
  8021b4:	6a 00                	push   $0x0
  8021b6:	6a 07                	push   $0x7
  8021b8:	e8 ec fc ff ff       	call   801ea9 <syscall>
  8021bd:	83 c4 18             	add    $0x18,%esp
}
  8021c0:	c9                   	leave  
  8021c1:	c3                   	ret    

008021c2 <sys_exit_env>:


void sys_exit_env(void)
{
  8021c2:	55                   	push   %ebp
  8021c3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8021c5:	6a 00                	push   $0x0
  8021c7:	6a 00                	push   $0x0
  8021c9:	6a 00                	push   $0x0
  8021cb:	6a 00                	push   $0x0
  8021cd:	6a 00                	push   $0x0
  8021cf:	6a 1c                	push   $0x1c
  8021d1:	e8 d3 fc ff ff       	call   801ea9 <syscall>
  8021d6:	83 c4 18             	add    $0x18,%esp
}
  8021d9:	90                   	nop
  8021da:	c9                   	leave  
  8021db:	c3                   	ret    

008021dc <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8021dc:	55                   	push   %ebp
  8021dd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8021df:	6a 00                	push   $0x0
  8021e1:	6a 00                	push   $0x0
  8021e3:	ff 75 10             	pushl  0x10(%ebp)
  8021e6:	ff 75 0c             	pushl  0xc(%ebp)
  8021e9:	ff 75 08             	pushl  0x8(%ebp)
  8021ec:	6a 13                	push   $0x13
  8021ee:	e8 b6 fc ff ff       	call   801ea9 <syscall>
  8021f3:	83 c4 18             	add    $0x18,%esp
	return ;
  8021f6:	90                   	nop
}
  8021f7:	c9                   	leave  
  8021f8:	c3                   	ret    

008021f9 <sys_rcr2>:
uint32 sys_rcr2()
{
  8021f9:	55                   	push   %ebp
  8021fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8021fc:	6a 00                	push   $0x0
  8021fe:	6a 00                	push   $0x0
  802200:	6a 00                	push   $0x0
  802202:	6a 00                	push   $0x0
  802204:	6a 00                	push   $0x0
  802206:	6a 1e                	push   $0x1e
  802208:	e8 9c fc ff ff       	call   801ea9 <syscall>
  80220d:	83 c4 18             	add    $0x18,%esp
}
  802210:	c9                   	leave  
  802211:	c3                   	ret    

00802212 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802212:	55                   	push   %ebp
  802213:	89 e5                	mov    %esp,%ebp
  802215:	83 ec 04             	sub    $0x4,%esp
  802218:	8b 45 08             	mov    0x8(%ebp),%eax
  80221b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80221e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802222:	6a 00                	push   $0x0
  802224:	6a 00                	push   $0x0
  802226:	6a 00                	push   $0x0
  802228:	6a 00                	push   $0x0
  80222a:	50                   	push   %eax
  80222b:	6a 1f                	push   $0x1f
  80222d:	e8 77 fc ff ff       	call   801ea9 <syscall>
  802232:	83 c4 18             	add    $0x18,%esp
	return ;
  802235:	90                   	nop
}
  802236:	c9                   	leave  
  802237:	c3                   	ret    

00802238 <rsttst>:
void rsttst()
{
  802238:	55                   	push   %ebp
  802239:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80223b:	6a 00                	push   $0x0
  80223d:	6a 00                	push   $0x0
  80223f:	6a 00                	push   $0x0
  802241:	6a 00                	push   $0x0
  802243:	6a 00                	push   $0x0
  802245:	6a 21                	push   $0x21
  802247:	e8 5d fc ff ff       	call   801ea9 <syscall>
  80224c:	83 c4 18             	add    $0x18,%esp
	return ;
  80224f:	90                   	nop
}
  802250:	c9                   	leave  
  802251:	c3                   	ret    

00802252 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802252:	55                   	push   %ebp
  802253:	89 e5                	mov    %esp,%ebp
  802255:	83 ec 04             	sub    $0x4,%esp
  802258:	8b 45 14             	mov    0x14(%ebp),%eax
  80225b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80225e:	8b 55 18             	mov    0x18(%ebp),%edx
  802261:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802265:	52                   	push   %edx
  802266:	50                   	push   %eax
  802267:	ff 75 10             	pushl  0x10(%ebp)
  80226a:	ff 75 0c             	pushl  0xc(%ebp)
  80226d:	ff 75 08             	pushl  0x8(%ebp)
  802270:	6a 20                	push   $0x20
  802272:	e8 32 fc ff ff       	call   801ea9 <syscall>
  802277:	83 c4 18             	add    $0x18,%esp
	return ;
  80227a:	90                   	nop
}
  80227b:	c9                   	leave  
  80227c:	c3                   	ret    

0080227d <chktst>:
void chktst(uint32 n)
{
  80227d:	55                   	push   %ebp
  80227e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802280:	6a 00                	push   $0x0
  802282:	6a 00                	push   $0x0
  802284:	6a 00                	push   $0x0
  802286:	6a 00                	push   $0x0
  802288:	ff 75 08             	pushl  0x8(%ebp)
  80228b:	6a 22                	push   $0x22
  80228d:	e8 17 fc ff ff       	call   801ea9 <syscall>
  802292:	83 c4 18             	add    $0x18,%esp
	return ;
  802295:	90                   	nop
}
  802296:	c9                   	leave  
  802297:	c3                   	ret    

00802298 <inctst>:

void inctst()
{
  802298:	55                   	push   %ebp
  802299:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80229b:	6a 00                	push   $0x0
  80229d:	6a 00                	push   $0x0
  80229f:	6a 00                	push   $0x0
  8022a1:	6a 00                	push   $0x0
  8022a3:	6a 00                	push   $0x0
  8022a5:	6a 23                	push   $0x23
  8022a7:	e8 fd fb ff ff       	call   801ea9 <syscall>
  8022ac:	83 c4 18             	add    $0x18,%esp
	return ;
  8022af:	90                   	nop
}
  8022b0:	c9                   	leave  
  8022b1:	c3                   	ret    

008022b2 <gettst>:
uint32 gettst()
{
  8022b2:	55                   	push   %ebp
  8022b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8022b5:	6a 00                	push   $0x0
  8022b7:	6a 00                	push   $0x0
  8022b9:	6a 00                	push   $0x0
  8022bb:	6a 00                	push   $0x0
  8022bd:	6a 00                	push   $0x0
  8022bf:	6a 24                	push   $0x24
  8022c1:	e8 e3 fb ff ff       	call   801ea9 <syscall>
  8022c6:	83 c4 18             	add    $0x18,%esp
}
  8022c9:	c9                   	leave  
  8022ca:	c3                   	ret    

008022cb <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8022cb:	55                   	push   %ebp
  8022cc:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8022ce:	6a 00                	push   $0x0
  8022d0:	6a 00                	push   $0x0
  8022d2:	6a 00                	push   $0x0
  8022d4:	6a 00                	push   $0x0
  8022d6:	6a 00                	push   $0x0
  8022d8:	6a 25                	push   $0x25
  8022da:	e8 ca fb ff ff       	call   801ea9 <syscall>
  8022df:	83 c4 18             	add    $0x18,%esp
  8022e2:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  8022e7:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  8022ec:	c9                   	leave  
  8022ed:	c3                   	ret    

008022ee <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8022ee:	55                   	push   %ebp
  8022ef:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8022f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f4:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8022f9:	6a 00                	push   $0x0
  8022fb:	6a 00                	push   $0x0
  8022fd:	6a 00                	push   $0x0
  8022ff:	6a 00                	push   $0x0
  802301:	ff 75 08             	pushl  0x8(%ebp)
  802304:	6a 26                	push   $0x26
  802306:	e8 9e fb ff ff       	call   801ea9 <syscall>
  80230b:	83 c4 18             	add    $0x18,%esp
	return ;
  80230e:	90                   	nop
}
  80230f:	c9                   	leave  
  802310:	c3                   	ret    

00802311 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802311:	55                   	push   %ebp
  802312:	89 e5                	mov    %esp,%ebp
  802314:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802315:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802318:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80231b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80231e:	8b 45 08             	mov    0x8(%ebp),%eax
  802321:	6a 00                	push   $0x0
  802323:	53                   	push   %ebx
  802324:	51                   	push   %ecx
  802325:	52                   	push   %edx
  802326:	50                   	push   %eax
  802327:	6a 27                	push   $0x27
  802329:	e8 7b fb ff ff       	call   801ea9 <syscall>
  80232e:	83 c4 18             	add    $0x18,%esp
}
  802331:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802334:	c9                   	leave  
  802335:	c3                   	ret    

00802336 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802336:	55                   	push   %ebp
  802337:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802339:	8b 55 0c             	mov    0xc(%ebp),%edx
  80233c:	8b 45 08             	mov    0x8(%ebp),%eax
  80233f:	6a 00                	push   $0x0
  802341:	6a 00                	push   $0x0
  802343:	6a 00                	push   $0x0
  802345:	52                   	push   %edx
  802346:	50                   	push   %eax
  802347:	6a 28                	push   $0x28
  802349:	e8 5b fb ff ff       	call   801ea9 <syscall>
  80234e:	83 c4 18             	add    $0x18,%esp
}
  802351:	c9                   	leave  
  802352:	c3                   	ret    

00802353 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802353:	55                   	push   %ebp
  802354:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802356:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802359:	8b 55 0c             	mov    0xc(%ebp),%edx
  80235c:	8b 45 08             	mov    0x8(%ebp),%eax
  80235f:	6a 00                	push   $0x0
  802361:	51                   	push   %ecx
  802362:	ff 75 10             	pushl  0x10(%ebp)
  802365:	52                   	push   %edx
  802366:	50                   	push   %eax
  802367:	6a 29                	push   $0x29
  802369:	e8 3b fb ff ff       	call   801ea9 <syscall>
  80236e:	83 c4 18             	add    $0x18,%esp
}
  802371:	c9                   	leave  
  802372:	c3                   	ret    

00802373 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802373:	55                   	push   %ebp
  802374:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802376:	6a 00                	push   $0x0
  802378:	6a 00                	push   $0x0
  80237a:	ff 75 10             	pushl  0x10(%ebp)
  80237d:	ff 75 0c             	pushl  0xc(%ebp)
  802380:	ff 75 08             	pushl  0x8(%ebp)
  802383:	6a 12                	push   $0x12
  802385:	e8 1f fb ff ff       	call   801ea9 <syscall>
  80238a:	83 c4 18             	add    $0x18,%esp
	return ;
  80238d:	90                   	nop
}
  80238e:	c9                   	leave  
  80238f:	c3                   	ret    

00802390 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802390:	55                   	push   %ebp
  802391:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802393:	8b 55 0c             	mov    0xc(%ebp),%edx
  802396:	8b 45 08             	mov    0x8(%ebp),%eax
  802399:	6a 00                	push   $0x0
  80239b:	6a 00                	push   $0x0
  80239d:	6a 00                	push   $0x0
  80239f:	52                   	push   %edx
  8023a0:	50                   	push   %eax
  8023a1:	6a 2a                	push   $0x2a
  8023a3:	e8 01 fb ff ff       	call   801ea9 <syscall>
  8023a8:	83 c4 18             	add    $0x18,%esp
	return;
  8023ab:	90                   	nop
}
  8023ac:	c9                   	leave  
  8023ad:	c3                   	ret    

008023ae <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8023ae:	55                   	push   %ebp
  8023af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8023b1:	6a 00                	push   $0x0
  8023b3:	6a 00                	push   $0x0
  8023b5:	6a 00                	push   $0x0
  8023b7:	6a 00                	push   $0x0
  8023b9:	6a 00                	push   $0x0
  8023bb:	6a 2b                	push   $0x2b
  8023bd:	e8 e7 fa ff ff       	call   801ea9 <syscall>
  8023c2:	83 c4 18             	add    $0x18,%esp
}
  8023c5:	c9                   	leave  
  8023c6:	c3                   	ret    

008023c7 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8023c7:	55                   	push   %ebp
  8023c8:	89 e5                	mov    %esp,%ebp
  8023ca:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8023cd:	83 ec 04             	sub    $0x4,%esp
  8023d0:	68 18 37 80 00       	push   $0x803718
  8023d5:	68 0a 01 00 00       	push   $0x10a
  8023da:	68 28 37 80 00       	push   $0x803728
  8023df:	e8 39 e1 ff ff       	call   80051d <_panic>

008023e4 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8023e4:	55                   	push   %ebp
  8023e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8023e7:	6a 00                	push   $0x0
  8023e9:	6a 00                	push   $0x0
  8023eb:	6a 00                	push   $0x0
  8023ed:	ff 75 0c             	pushl  0xc(%ebp)
  8023f0:	ff 75 08             	pushl  0x8(%ebp)
  8023f3:	6a 33                	push   $0x33
  8023f5:	e8 af fa ff ff       	call   801ea9 <syscall>
  8023fa:	83 c4 18             	add    $0x18,%esp
	return;
  8023fd:	90                   	nop
}
  8023fe:	c9                   	leave  
  8023ff:	c3                   	ret    

00802400 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802400:	55                   	push   %ebp
  802401:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802403:	6a 00                	push   $0x0
  802405:	6a 00                	push   $0x0
  802407:	6a 00                	push   $0x0
  802409:	ff 75 0c             	pushl  0xc(%ebp)
  80240c:	ff 75 08             	pushl  0x8(%ebp)
  80240f:	6a 34                	push   $0x34
  802411:	e8 93 fa ff ff       	call   801ea9 <syscall>
  802416:	83 c4 18             	add    $0x18,%esp
	return ;
  802419:	90                   	nop
}
  80241a:	c9                   	leave  
  80241b:	c3                   	ret    

0080241c <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80241c:	55                   	push   %ebp
  80241d:	89 e5                	mov    %esp,%ebp
  80241f:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802422:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802429:	eb 36                	jmp    802461 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80242b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80242e:	c1 e0 04             	shl    $0x4,%eax
  802431:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802436:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80243c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80243f:	c1 e0 04             	shl    $0x4,%eax
  802442:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802447:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80244d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802450:	c1 e0 04             	shl    $0x4,%eax
  802453:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802458:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80245e:	ff 45 fc             	incl   -0x4(%ebp)
  802461:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802465:	7e c4                	jle    80242b <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802467:	90                   	nop
  802468:	c9                   	leave  
  802469:	c3                   	ret    

0080246a <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80246a:	55                   	push   %ebp
  80246b:	89 e5                	mov    %esp,%ebp
  80246d:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802470:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802477:	eb 24                	jmp    80249d <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802479:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80247c:	c1 e0 04             	shl    $0x4,%eax
  80247f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802484:	8b 00                	mov    (%eax),%eax
  802486:	83 ec 04             	sub    $0x4,%esp
  802489:	50                   	push   %eax
  80248a:	ff 75 f4             	pushl  -0xc(%ebp)
  80248d:	68 38 37 80 00       	push   $0x803738
  802492:	e8 54 e3 ff ff       	call   8007eb <cprintf>
  802497:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80249a:	ff 45 f4             	incl   -0xc(%ebp)
  80249d:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8024a1:	7e d6                	jle    802479 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8024a3:	90                   	nop
  8024a4:	c9                   	leave  
  8024a5:	c3                   	ret    

008024a6 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8024a6:	55                   	push   %ebp
  8024a7:	89 e5                	mov    %esp,%ebp
  8024a9:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8024ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8024af:	83 e8 0a             	sub    $0xa,%eax
  8024b2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8024b5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8024b8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8024bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8024be:	8a 00                	mov    (%eax),%al
  8024c0:	0f b6 c0             	movzbl %al,%eax
  8024c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8024c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024c9:	ba 01 00 00 00       	mov    $0x1,%edx
  8024ce:	88 c1                	mov    %al,%cl
  8024d0:	d3 e2                	shl    %cl,%edx
  8024d2:	89 d0                	mov    %edx,%eax

}
  8024d4:	c9                   	leave  
  8024d5:	c3                   	ret    

008024d6 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8024d6:	55                   	push   %ebp
  8024d7:	89 e5                	mov    %esp,%ebp
  8024d9:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8024dc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8024e0:	75 0a                	jne    8024ec <alloc_block+0x16>
  8024e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8024e7:	e9 9e 04 00 00       	jmp    80298a <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8024ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ef:	83 c0 0a             	add    $0xa,%eax
  8024f2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8024f5:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8024fc:	eb 1e                	jmp    80251c <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8024fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802501:	ba 01 00 00 00       	mov    $0x1,%edx
  802506:	88 c1                	mov    %al,%cl
  802508:	d3 e2                	shl    %cl,%edx
  80250a:	89 d0                	mov    %edx,%eax
  80250c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80250f:	72 08                	jb     802519 <alloc_block+0x43>
			level=i;
  802511:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802514:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802517:	eb 09                	jmp    802522 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802519:	ff 45 f0             	incl   -0x10(%ebp)
  80251c:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802520:	7e dc                	jle    8024fe <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802522:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802529:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80252c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80252f:	eb 23                	jmp    802554 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802531:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802534:	c1 e0 04             	shl    $0x4,%eax
  802537:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80253c:	8b 00                	mov    (%eax),%eax
  80253e:	85 c0                	test   %eax,%eax
  802540:	74 0f                	je     802551 <alloc_block+0x7b>
			found = 1;
  802542:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802549:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80254c:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80254f:	eb 09                	jmp    80255a <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802551:	ff 45 e4             	incl   -0x1c(%ebp)
  802554:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802558:	7e d7                	jle    802531 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80255a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80255e:	0f 85 4e 03 00 00    	jne    8028b2 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802564:	e8 f7 f2 ff ff       	call   801860 <create_buddy_space>
  802569:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80256c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802570:	75 0a                	jne    80257c <alloc_block+0xa6>
  802572:	b8 00 00 00 00       	mov    $0x0,%eax
  802577:	e9 0e 04 00 00       	jmp    80298a <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80257c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80257f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802582:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802585:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802588:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80258b:	05 00 08 00 00       	add    $0x800,%eax
  802590:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802593:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802596:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802599:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80259c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8025a0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025a3:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8025a6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025a9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8025ad:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025b0:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8025b3:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8025b7:	75 14                	jne    8025cd <alloc_block+0xf7>
  8025b9:	83 ec 04             	sub    $0x4,%esp
  8025bc:	68 48 37 80 00       	push   $0x803748
  8025c1:	6a 5a                	push   $0x5a
  8025c3:	68 6b 37 80 00       	push   $0x80376b
  8025c8:	e8 50 df ff ff       	call   80051d <_panic>
  8025cd:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8025d3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025d6:	89 50 02             	mov    %edx,0x2(%eax)
  8025d9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025dc:	8b 40 02             	mov    0x2(%eax),%eax
  8025df:	85 c0                	test   %eax,%eax
  8025e1:	74 0d                	je     8025f0 <alloc_block+0x11a>
  8025e3:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8025e8:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8025eb:	89 50 06             	mov    %edx,0x6(%eax)
  8025ee:	eb 08                	jmp    8025f8 <alloc_block+0x122>
  8025f0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025f3:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8025f8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025fb:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802600:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802603:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80260a:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  80260f:	40                   	inc    %eax
  802610:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802615:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802619:	75 14                	jne    80262f <alloc_block+0x159>
  80261b:	83 ec 04             	sub    $0x4,%esp
  80261e:	68 48 37 80 00       	push   $0x803748
  802623:	6a 5b                	push   $0x5b
  802625:	68 6b 37 80 00       	push   $0x80376b
  80262a:	e8 ee de ff ff       	call   80051d <_panic>
  80262f:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802635:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802638:	89 50 02             	mov    %edx,0x2(%eax)
  80263b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80263e:	8b 40 02             	mov    0x2(%eax),%eax
  802641:	85 c0                	test   %eax,%eax
  802643:	74 0d                	je     802652 <alloc_block+0x17c>
  802645:	a1 90 41 a0 00       	mov    0xa04190,%eax
  80264a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80264d:	89 50 06             	mov    %edx,0x6(%eax)
  802650:	eb 08                	jmp    80265a <alloc_block+0x184>
  802652:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802655:	a3 94 41 a0 00       	mov    %eax,0xa04194
  80265a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80265d:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802662:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802665:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80266c:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802671:	40                   	inc    %eax
  802672:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802677:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80267e:	e9 2f 02 00 00       	jmp    8028b2 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802683:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802686:	c1 e0 04             	shl    $0x4,%eax
  802689:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80268e:	8b 00                	mov    (%eax),%eax
  802690:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802693:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802697:	75 14                	jne    8026ad <alloc_block+0x1d7>
  802699:	83 ec 04             	sub    $0x4,%esp
  80269c:	68 83 37 80 00       	push   $0x803783
  8026a1:	6a 62                	push   $0x62
  8026a3:	68 6b 37 80 00       	push   $0x80376b
  8026a8:	e8 70 de ff ff       	call   80051d <_panic>
  8026ad:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026b0:	8b 40 02             	mov    0x2(%eax),%eax
  8026b3:	85 c0                	test   %eax,%eax
  8026b5:	74 11                	je     8026c8 <alloc_block+0x1f2>
  8026b7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026ba:	8b 40 02             	mov    0x2(%eax),%eax
  8026bd:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8026c0:	8b 52 06             	mov    0x6(%edx),%edx
  8026c3:	89 50 06             	mov    %edx,0x6(%eax)
  8026c6:	eb 14                	jmp    8026dc <alloc_block+0x206>
  8026c8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026cb:	8b 40 06             	mov    0x6(%eax),%eax
  8026ce:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8026d1:	c1 e2 04             	shl    $0x4,%edx
  8026d4:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8026da:	89 02                	mov    %eax,(%edx)
  8026dc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026df:	8b 40 06             	mov    0x6(%eax),%eax
  8026e2:	85 c0                	test   %eax,%eax
  8026e4:	74 11                	je     8026f7 <alloc_block+0x221>
  8026e6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026e9:	8b 40 06             	mov    0x6(%eax),%eax
  8026ec:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8026ef:	8b 52 02             	mov    0x2(%edx),%edx
  8026f2:	89 50 02             	mov    %edx,0x2(%eax)
  8026f5:	eb 14                	jmp    80270b <alloc_block+0x235>
  8026f7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026fa:	8b 40 02             	mov    0x2(%eax),%eax
  8026fd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802700:	c1 e2 04             	shl    $0x4,%edx
  802703:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802709:	89 02                	mov    %eax,(%edx)
  80270b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80270e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802715:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802718:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80271f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802722:	c1 e0 04             	shl    $0x4,%eax
  802725:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80272a:	8b 00                	mov    (%eax),%eax
  80272c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80272f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802732:	c1 e0 04             	shl    $0x4,%eax
  802735:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80273a:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80273c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80273f:	48                   	dec    %eax
  802740:	ba 01 00 00 00       	mov    $0x1,%edx
  802745:	88 c1                	mov    %al,%cl
  802747:	d3 e2                	shl    %cl,%edx
  802749:	89 d0                	mov    %edx,%eax
  80274b:	89 c2                	mov    %eax,%edx
  80274d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802750:	31 d0                	xor    %edx,%eax
  802752:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802755:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802758:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80275b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80275e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802761:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802764:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802766:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802769:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80276d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802770:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802774:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802777:	8d 50 ff             	lea    -0x1(%eax),%edx
  80277a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80277d:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80277f:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802783:	75 14                	jne    802799 <alloc_block+0x2c3>
  802785:	83 ec 04             	sub    $0x4,%esp
  802788:	68 48 37 80 00       	push   $0x803748
  80278d:	6a 69                	push   $0x69
  80278f:	68 6b 37 80 00       	push   $0x80376b
  802794:	e8 84 dd ff ff       	call   80051d <_panic>
  802799:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80279c:	48                   	dec    %eax
  80279d:	c1 e0 04             	shl    $0x4,%eax
  8027a0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027a5:	8b 10                	mov    (%eax),%edx
  8027a7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027aa:	89 50 02             	mov    %edx,0x2(%eax)
  8027ad:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027b0:	8b 40 02             	mov    0x2(%eax),%eax
  8027b3:	85 c0                	test   %eax,%eax
  8027b5:	74 16                	je     8027cd <alloc_block+0x2f7>
  8027b7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027ba:	48                   	dec    %eax
  8027bb:	c1 e0 04             	shl    $0x4,%eax
  8027be:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027c3:	8b 00                	mov    (%eax),%eax
  8027c5:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8027c8:	89 50 06             	mov    %edx,0x6(%eax)
  8027cb:	eb 12                	jmp    8027df <alloc_block+0x309>
  8027cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027d0:	48                   	dec    %eax
  8027d1:	c1 e0 04             	shl    $0x4,%eax
  8027d4:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8027da:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027dd:	89 02                	mov    %eax,(%edx)
  8027df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027e2:	48                   	dec    %eax
  8027e3:	c1 e0 04             	shl    $0x4,%eax
  8027e6:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8027ec:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027ef:	89 02                	mov    %eax,(%edx)
  8027f1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027f4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027fb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027fe:	48                   	dec    %eax
  8027ff:	89 c2                	mov    %eax,%edx
  802801:	c1 e2 04             	shl    $0x4,%edx
  802804:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80280a:	8b 12                	mov    (%edx),%edx
  80280c:	42                   	inc    %edx
  80280d:	c1 e0 04             	shl    $0x4,%eax
  802810:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802815:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802817:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80281b:	75 14                	jne    802831 <alloc_block+0x35b>
  80281d:	83 ec 04             	sub    $0x4,%esp
  802820:	68 48 37 80 00       	push   $0x803748
  802825:	6a 6a                	push   $0x6a
  802827:	68 6b 37 80 00       	push   $0x80376b
  80282c:	e8 ec dc ff ff       	call   80051d <_panic>
  802831:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802834:	48                   	dec    %eax
  802835:	c1 e0 04             	shl    $0x4,%eax
  802838:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80283d:	8b 10                	mov    (%eax),%edx
  80283f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802842:	89 50 02             	mov    %edx,0x2(%eax)
  802845:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802848:	8b 40 02             	mov    0x2(%eax),%eax
  80284b:	85 c0                	test   %eax,%eax
  80284d:	74 16                	je     802865 <alloc_block+0x38f>
  80284f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802852:	48                   	dec    %eax
  802853:	c1 e0 04             	shl    $0x4,%eax
  802856:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80285b:	8b 00                	mov    (%eax),%eax
  80285d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802860:	89 50 06             	mov    %edx,0x6(%eax)
  802863:	eb 12                	jmp    802877 <alloc_block+0x3a1>
  802865:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802868:	48                   	dec    %eax
  802869:	c1 e0 04             	shl    $0x4,%eax
  80286c:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802872:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802875:	89 02                	mov    %eax,(%edx)
  802877:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80287a:	48                   	dec    %eax
  80287b:	c1 e0 04             	shl    $0x4,%eax
  80287e:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802884:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802887:	89 02                	mov    %eax,(%edx)
  802889:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80288c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802893:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802896:	48                   	dec    %eax
  802897:	89 c2                	mov    %eax,%edx
  802899:	c1 e2 04             	shl    $0x4,%edx
  80289c:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8028a2:	8b 12                	mov    (%edx),%edx
  8028a4:	42                   	inc    %edx
  8028a5:	c1 e0 04             	shl    $0x4,%eax
  8028a8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028ad:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8028af:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8028b2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028b5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028b8:	0f 87 c5 fd ff ff    	ja     802683 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8028be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c1:	c1 e0 04             	shl    $0x4,%eax
  8028c4:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8028c9:	8b 00                	mov    (%eax),%eax
  8028cb:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8028ce:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8028d2:	75 14                	jne    8028e8 <alloc_block+0x412>
  8028d4:	83 ec 04             	sub    $0x4,%esp
  8028d7:	68 83 37 80 00       	push   $0x803783
  8028dc:	6a 6e                	push   $0x6e
  8028de:	68 6b 37 80 00       	push   $0x80376b
  8028e3:	e8 35 dc ff ff       	call   80051d <_panic>
  8028e8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028eb:	8b 40 02             	mov    0x2(%eax),%eax
  8028ee:	85 c0                	test   %eax,%eax
  8028f0:	74 11                	je     802903 <alloc_block+0x42d>
  8028f2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028f5:	8b 40 02             	mov    0x2(%eax),%eax
  8028f8:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8028fb:	8b 52 06             	mov    0x6(%edx),%edx
  8028fe:	89 50 06             	mov    %edx,0x6(%eax)
  802901:	eb 14                	jmp    802917 <alloc_block+0x441>
  802903:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802906:	8b 40 06             	mov    0x6(%eax),%eax
  802909:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80290c:	c1 e2 04             	shl    $0x4,%edx
  80290f:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802915:	89 02                	mov    %eax,(%edx)
  802917:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80291a:	8b 40 06             	mov    0x6(%eax),%eax
  80291d:	85 c0                	test   %eax,%eax
  80291f:	74 11                	je     802932 <alloc_block+0x45c>
  802921:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802924:	8b 40 06             	mov    0x6(%eax),%eax
  802927:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80292a:	8b 52 02             	mov    0x2(%edx),%edx
  80292d:	89 50 02             	mov    %edx,0x2(%eax)
  802930:	eb 14                	jmp    802946 <alloc_block+0x470>
  802932:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802935:	8b 40 02             	mov    0x2(%eax),%eax
  802938:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80293b:	c1 e2 04             	shl    $0x4,%edx
  80293e:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802944:	89 02                	mov    %eax,(%edx)
  802946:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802949:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802950:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802953:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80295a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80295d:	c1 e0 04             	shl    $0x4,%eax
  802960:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802965:	8b 00                	mov    (%eax),%eax
  802967:	8d 50 ff             	lea    -0x1(%eax),%edx
  80296a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80296d:	c1 e0 04             	shl    $0x4,%eax
  802970:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802975:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802977:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80297a:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80297e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802981:	83 c0 0a             	add    $0xa,%eax
  802984:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802987:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80298a:	c9                   	leave  
  80298b:	c3                   	ret    

0080298c <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80298c:	55                   	push   %ebp
  80298d:	89 e5                	mov    %esp,%ebp
  80298f:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802992:	8b 45 08             	mov    0x8(%ebp),%eax
  802995:	83 e8 0a             	sub    $0xa,%eax
  802998:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80299b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80299e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8029a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a4:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8029a8:	e9 1a 01 00 00       	jmp    802ac7 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b0:	83 c0 0a             	add    $0xa,%eax
  8029b3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8029b6:	ff 75 ec             	pushl  -0x14(%ebp)
  8029b9:	e8 e8 fa ff ff       	call   8024a6 <get_block_size>
  8029be:	83 c4 04             	add    $0x4,%esp
  8029c1:	33 45 f4             	xor    -0xc(%ebp),%eax
  8029c4:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8029c7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029ca:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8029cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029d0:	8a 40 01             	mov    0x1(%eax),%al
  8029d3:	3c 01                	cmp    $0x1,%al
  8029d5:	0f 85 f9 00 00 00    	jne    802ad4 <free_block+0x148>
  8029db:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029de:	8a 10                	mov    (%eax),%dl
  8029e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e3:	8a 00                	mov    (%eax),%al
  8029e5:	38 c2                	cmp    %al,%dl
  8029e7:	0f 85 e7 00 00 00    	jne    802ad4 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8029ed:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029f0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8029f3:	73 06                	jae    8029fb <free_block+0x6f>
  8029f5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029f8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8029fb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029ff:	75 17                	jne    802a18 <free_block+0x8c>
  802a01:	83 ec 04             	sub    $0x4,%esp
  802a04:	68 83 37 80 00       	push   $0x803783
  802a09:	68 83 00 00 00       	push   $0x83
  802a0e:	68 6b 37 80 00       	push   $0x80376b
  802a13:	e8 05 db ff ff       	call   80051d <_panic>
  802a18:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a1b:	8b 40 02             	mov    0x2(%eax),%eax
  802a1e:	85 c0                	test   %eax,%eax
  802a20:	74 11                	je     802a33 <free_block+0xa7>
  802a22:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a25:	8b 40 02             	mov    0x2(%eax),%eax
  802a28:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a2b:	8b 52 06             	mov    0x6(%edx),%edx
  802a2e:	89 50 06             	mov    %edx,0x6(%eax)
  802a31:	eb 19                	jmp    802a4c <free_block+0xc0>
  802a33:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a36:	8a 00                	mov    (%eax),%al
  802a38:	0f b6 d0             	movzbl %al,%edx
  802a3b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a3e:	8b 40 06             	mov    0x6(%eax),%eax
  802a41:	c1 e2 04             	shl    $0x4,%edx
  802a44:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802a4a:	89 02                	mov    %eax,(%edx)
  802a4c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a4f:	8b 40 06             	mov    0x6(%eax),%eax
  802a52:	85 c0                	test   %eax,%eax
  802a54:	74 11                	je     802a67 <free_block+0xdb>
  802a56:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a59:	8b 40 06             	mov    0x6(%eax),%eax
  802a5c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a5f:	8b 52 02             	mov    0x2(%edx),%edx
  802a62:	89 50 02             	mov    %edx,0x2(%eax)
  802a65:	eb 19                	jmp    802a80 <free_block+0xf4>
  802a67:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a6a:	8a 00                	mov    (%eax),%al
  802a6c:	0f b6 d0             	movzbl %al,%edx
  802a6f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a72:	8b 40 02             	mov    0x2(%eax),%eax
  802a75:	c1 e2 04             	shl    $0x4,%edx
  802a78:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802a7e:	89 02                	mov    %eax,(%edx)
  802a80:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a83:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a8a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a8d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a94:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a97:	8a 00                	mov    (%eax),%al
  802a99:	0f b6 c0             	movzbl %al,%eax
  802a9c:	89 c2                	mov    %eax,%edx
  802a9e:	c1 e2 04             	shl    $0x4,%edx
  802aa1:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802aa7:	8b 12                	mov    (%edx),%edx
  802aa9:	4a                   	dec    %edx
  802aaa:	c1 e0 04             	shl    $0x4,%eax
  802aad:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ab2:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802ab4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ab7:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802aba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802abd:	8a 00                	mov    (%eax),%al
  802abf:	8d 50 01             	lea    0x1(%eax),%edx
  802ac2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac5:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802ac7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aca:	8a 00                	mov    (%eax),%al
  802acc:	3c 0b                	cmp    $0xb,%al
  802ace:	0f 86 d9 fe ff ff    	jbe    8029ad <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802ad4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad7:	8a 00                	mov    (%eax),%al
  802ad9:	3c 0b                	cmp    $0xb,%al
  802adb:	76 1c                	jbe    802af9 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802add:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ae0:	83 c0 0a             	add    $0xa,%eax
  802ae3:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802ae6:	83 ec 0c             	sub    $0xc,%esp
  802ae9:	ff 75 e0             	pushl  -0x20(%ebp)
  802aec:	e8 b9 ed ff ff       	call   8018aa <delete_buddy_space>
  802af1:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802af4:	e9 af 00 00 00       	jmp    802ba8 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802af9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802afd:	75 17                	jne    802b16 <free_block+0x18a>
  802aff:	83 ec 04             	sub    $0x4,%esp
  802b02:	68 48 37 80 00       	push   $0x803748
  802b07:	68 8d 00 00 00       	push   $0x8d
  802b0c:	68 6b 37 80 00       	push   $0x80376b
  802b11:	e8 07 da ff ff       	call   80051d <_panic>
  802b16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b19:	8a 00                	mov    (%eax),%al
  802b1b:	0f b6 c0             	movzbl %al,%eax
  802b1e:	c1 e0 04             	shl    $0x4,%eax
  802b21:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b26:	8b 10                	mov    (%eax),%edx
  802b28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b2b:	89 50 02             	mov    %edx,0x2(%eax)
  802b2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b31:	8b 40 02             	mov    0x2(%eax),%eax
  802b34:	85 c0                	test   %eax,%eax
  802b36:	74 1a                	je     802b52 <free_block+0x1c6>
  802b38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b3b:	8a 00                	mov    (%eax),%al
  802b3d:	0f b6 c0             	movzbl %al,%eax
  802b40:	c1 e0 04             	shl    $0x4,%eax
  802b43:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b48:	8b 00                	mov    (%eax),%eax
  802b4a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b4d:	89 50 06             	mov    %edx,0x6(%eax)
  802b50:	eb 16                	jmp    802b68 <free_block+0x1dc>
  802b52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b55:	8a 00                	mov    (%eax),%al
  802b57:	0f b6 c0             	movzbl %al,%eax
  802b5a:	c1 e0 04             	shl    $0x4,%eax
  802b5d:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802b63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b66:	89 02                	mov    %eax,(%edx)
  802b68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b6b:	8a 00                	mov    (%eax),%al
  802b6d:	0f b6 c0             	movzbl %al,%eax
  802b70:	c1 e0 04             	shl    $0x4,%eax
  802b73:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802b79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b7c:	89 02                	mov    %eax,(%edx)
  802b7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b81:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b8b:	8a 00                	mov    (%eax),%al
  802b8d:	0f b6 c0             	movzbl %al,%eax
  802b90:	89 c2                	mov    %eax,%edx
  802b92:	c1 e2 04             	shl    $0x4,%edx
  802b95:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802b9b:	8b 12                	mov    (%edx),%edx
  802b9d:	42                   	inc    %edx
  802b9e:	c1 e0 04             	shl    $0x4,%eax
  802ba1:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ba6:	89 10                	mov    %edx,(%eax)
}
  802ba8:	90                   	nop
  802ba9:	c9                   	leave  
  802baa:	c3                   	ret    

00802bab <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802bab:	55                   	push   %ebp
  802bac:	89 e5                	mov    %esp,%ebp
  802bae:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802bb1:	83 ec 04             	sub    $0x4,%esp
  802bb4:	68 a4 37 80 00       	push   $0x8037a4
  802bb9:	68 9c 00 00 00       	push   $0x9c
  802bbe:	68 6b 37 80 00       	push   $0x80376b
  802bc3:	e8 55 d9 ff ff       	call   80051d <_panic>

00802bc8 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802bc8:	55                   	push   %ebp
  802bc9:	89 e5                	mov    %esp,%ebp
  802bcb:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802bce:	83 ec 04             	sub    $0x4,%esp
  802bd1:	68 c8 37 80 00       	push   $0x8037c8
  802bd6:	6a 07                	push   $0x7
  802bd8:	68 f7 37 80 00       	push   $0x8037f7
  802bdd:	e8 3b d9 ff ff       	call   80051d <_panic>

00802be2 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802be2:	55                   	push   %ebp
  802be3:	89 e5                	mov    %esp,%ebp
  802be5:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802be8:	83 ec 04             	sub    $0x4,%esp
  802beb:	68 08 38 80 00       	push   $0x803808
  802bf0:	6a 0b                	push   $0xb
  802bf2:	68 f7 37 80 00       	push   $0x8037f7
  802bf7:	e8 21 d9 ff ff       	call   80051d <_panic>

00802bfc <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802bfc:	55                   	push   %ebp
  802bfd:	89 e5                	mov    %esp,%ebp
  802bff:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802c02:	83 ec 04             	sub    $0x4,%esp
  802c05:	68 34 38 80 00       	push   $0x803834
  802c0a:	6a 10                	push   $0x10
  802c0c:	68 f7 37 80 00       	push   $0x8037f7
  802c11:	e8 07 d9 ff ff       	call   80051d <_panic>

00802c16 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802c16:	55                   	push   %ebp
  802c17:	89 e5                	mov    %esp,%ebp
  802c19:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802c1c:	83 ec 04             	sub    $0x4,%esp
  802c1f:	68 64 38 80 00       	push   $0x803864
  802c24:	6a 15                	push   $0x15
  802c26:	68 f7 37 80 00       	push   $0x8037f7
  802c2b:	e8 ed d8 ff ff       	call   80051d <_panic>

00802c30 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802c30:	55                   	push   %ebp
  802c31:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802c33:	8b 45 08             	mov    0x8(%ebp),%eax
  802c36:	8b 40 10             	mov    0x10(%eax),%eax
}
  802c39:	5d                   	pop    %ebp
  802c3a:	c3                   	ret    
  802c3b:	90                   	nop

00802c3c <__udivdi3>:
  802c3c:	55                   	push   %ebp
  802c3d:	57                   	push   %edi
  802c3e:	56                   	push   %esi
  802c3f:	53                   	push   %ebx
  802c40:	83 ec 1c             	sub    $0x1c,%esp
  802c43:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802c47:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802c4b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802c4f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802c53:	89 ca                	mov    %ecx,%edx
  802c55:	89 f8                	mov    %edi,%eax
  802c57:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802c5b:	85 f6                	test   %esi,%esi
  802c5d:	75 2d                	jne    802c8c <__udivdi3+0x50>
  802c5f:	39 cf                	cmp    %ecx,%edi
  802c61:	77 65                	ja     802cc8 <__udivdi3+0x8c>
  802c63:	89 fd                	mov    %edi,%ebp
  802c65:	85 ff                	test   %edi,%edi
  802c67:	75 0b                	jne    802c74 <__udivdi3+0x38>
  802c69:	b8 01 00 00 00       	mov    $0x1,%eax
  802c6e:	31 d2                	xor    %edx,%edx
  802c70:	f7 f7                	div    %edi
  802c72:	89 c5                	mov    %eax,%ebp
  802c74:	31 d2                	xor    %edx,%edx
  802c76:	89 c8                	mov    %ecx,%eax
  802c78:	f7 f5                	div    %ebp
  802c7a:	89 c1                	mov    %eax,%ecx
  802c7c:	89 d8                	mov    %ebx,%eax
  802c7e:	f7 f5                	div    %ebp
  802c80:	89 cf                	mov    %ecx,%edi
  802c82:	89 fa                	mov    %edi,%edx
  802c84:	83 c4 1c             	add    $0x1c,%esp
  802c87:	5b                   	pop    %ebx
  802c88:	5e                   	pop    %esi
  802c89:	5f                   	pop    %edi
  802c8a:	5d                   	pop    %ebp
  802c8b:	c3                   	ret    
  802c8c:	39 ce                	cmp    %ecx,%esi
  802c8e:	77 28                	ja     802cb8 <__udivdi3+0x7c>
  802c90:	0f bd fe             	bsr    %esi,%edi
  802c93:	83 f7 1f             	xor    $0x1f,%edi
  802c96:	75 40                	jne    802cd8 <__udivdi3+0x9c>
  802c98:	39 ce                	cmp    %ecx,%esi
  802c9a:	72 0a                	jb     802ca6 <__udivdi3+0x6a>
  802c9c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802ca0:	0f 87 9e 00 00 00    	ja     802d44 <__udivdi3+0x108>
  802ca6:	b8 01 00 00 00       	mov    $0x1,%eax
  802cab:	89 fa                	mov    %edi,%edx
  802cad:	83 c4 1c             	add    $0x1c,%esp
  802cb0:	5b                   	pop    %ebx
  802cb1:	5e                   	pop    %esi
  802cb2:	5f                   	pop    %edi
  802cb3:	5d                   	pop    %ebp
  802cb4:	c3                   	ret    
  802cb5:	8d 76 00             	lea    0x0(%esi),%esi
  802cb8:	31 ff                	xor    %edi,%edi
  802cba:	31 c0                	xor    %eax,%eax
  802cbc:	89 fa                	mov    %edi,%edx
  802cbe:	83 c4 1c             	add    $0x1c,%esp
  802cc1:	5b                   	pop    %ebx
  802cc2:	5e                   	pop    %esi
  802cc3:	5f                   	pop    %edi
  802cc4:	5d                   	pop    %ebp
  802cc5:	c3                   	ret    
  802cc6:	66 90                	xchg   %ax,%ax
  802cc8:	89 d8                	mov    %ebx,%eax
  802cca:	f7 f7                	div    %edi
  802ccc:	31 ff                	xor    %edi,%edi
  802cce:	89 fa                	mov    %edi,%edx
  802cd0:	83 c4 1c             	add    $0x1c,%esp
  802cd3:	5b                   	pop    %ebx
  802cd4:	5e                   	pop    %esi
  802cd5:	5f                   	pop    %edi
  802cd6:	5d                   	pop    %ebp
  802cd7:	c3                   	ret    
  802cd8:	bd 20 00 00 00       	mov    $0x20,%ebp
  802cdd:	89 eb                	mov    %ebp,%ebx
  802cdf:	29 fb                	sub    %edi,%ebx
  802ce1:	89 f9                	mov    %edi,%ecx
  802ce3:	d3 e6                	shl    %cl,%esi
  802ce5:	89 c5                	mov    %eax,%ebp
  802ce7:	88 d9                	mov    %bl,%cl
  802ce9:	d3 ed                	shr    %cl,%ebp
  802ceb:	89 e9                	mov    %ebp,%ecx
  802ced:	09 f1                	or     %esi,%ecx
  802cef:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802cf3:	89 f9                	mov    %edi,%ecx
  802cf5:	d3 e0                	shl    %cl,%eax
  802cf7:	89 c5                	mov    %eax,%ebp
  802cf9:	89 d6                	mov    %edx,%esi
  802cfb:	88 d9                	mov    %bl,%cl
  802cfd:	d3 ee                	shr    %cl,%esi
  802cff:	89 f9                	mov    %edi,%ecx
  802d01:	d3 e2                	shl    %cl,%edx
  802d03:	8b 44 24 08          	mov    0x8(%esp),%eax
  802d07:	88 d9                	mov    %bl,%cl
  802d09:	d3 e8                	shr    %cl,%eax
  802d0b:	09 c2                	or     %eax,%edx
  802d0d:	89 d0                	mov    %edx,%eax
  802d0f:	89 f2                	mov    %esi,%edx
  802d11:	f7 74 24 0c          	divl   0xc(%esp)
  802d15:	89 d6                	mov    %edx,%esi
  802d17:	89 c3                	mov    %eax,%ebx
  802d19:	f7 e5                	mul    %ebp
  802d1b:	39 d6                	cmp    %edx,%esi
  802d1d:	72 19                	jb     802d38 <__udivdi3+0xfc>
  802d1f:	74 0b                	je     802d2c <__udivdi3+0xf0>
  802d21:	89 d8                	mov    %ebx,%eax
  802d23:	31 ff                	xor    %edi,%edi
  802d25:	e9 58 ff ff ff       	jmp    802c82 <__udivdi3+0x46>
  802d2a:	66 90                	xchg   %ax,%ax
  802d2c:	8b 54 24 08          	mov    0x8(%esp),%edx
  802d30:	89 f9                	mov    %edi,%ecx
  802d32:	d3 e2                	shl    %cl,%edx
  802d34:	39 c2                	cmp    %eax,%edx
  802d36:	73 e9                	jae    802d21 <__udivdi3+0xe5>
  802d38:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802d3b:	31 ff                	xor    %edi,%edi
  802d3d:	e9 40 ff ff ff       	jmp    802c82 <__udivdi3+0x46>
  802d42:	66 90                	xchg   %ax,%ax
  802d44:	31 c0                	xor    %eax,%eax
  802d46:	e9 37 ff ff ff       	jmp    802c82 <__udivdi3+0x46>
  802d4b:	90                   	nop

00802d4c <__umoddi3>:
  802d4c:	55                   	push   %ebp
  802d4d:	57                   	push   %edi
  802d4e:	56                   	push   %esi
  802d4f:	53                   	push   %ebx
  802d50:	83 ec 1c             	sub    $0x1c,%esp
  802d53:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802d57:	8b 74 24 34          	mov    0x34(%esp),%esi
  802d5b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802d5f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802d63:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802d67:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802d6b:	89 f3                	mov    %esi,%ebx
  802d6d:	89 fa                	mov    %edi,%edx
  802d6f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802d73:	89 34 24             	mov    %esi,(%esp)
  802d76:	85 c0                	test   %eax,%eax
  802d78:	75 1a                	jne    802d94 <__umoddi3+0x48>
  802d7a:	39 f7                	cmp    %esi,%edi
  802d7c:	0f 86 a2 00 00 00    	jbe    802e24 <__umoddi3+0xd8>
  802d82:	89 c8                	mov    %ecx,%eax
  802d84:	89 f2                	mov    %esi,%edx
  802d86:	f7 f7                	div    %edi
  802d88:	89 d0                	mov    %edx,%eax
  802d8a:	31 d2                	xor    %edx,%edx
  802d8c:	83 c4 1c             	add    $0x1c,%esp
  802d8f:	5b                   	pop    %ebx
  802d90:	5e                   	pop    %esi
  802d91:	5f                   	pop    %edi
  802d92:	5d                   	pop    %ebp
  802d93:	c3                   	ret    
  802d94:	39 f0                	cmp    %esi,%eax
  802d96:	0f 87 ac 00 00 00    	ja     802e48 <__umoddi3+0xfc>
  802d9c:	0f bd e8             	bsr    %eax,%ebp
  802d9f:	83 f5 1f             	xor    $0x1f,%ebp
  802da2:	0f 84 ac 00 00 00    	je     802e54 <__umoddi3+0x108>
  802da8:	bf 20 00 00 00       	mov    $0x20,%edi
  802dad:	29 ef                	sub    %ebp,%edi
  802daf:	89 fe                	mov    %edi,%esi
  802db1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802db5:	89 e9                	mov    %ebp,%ecx
  802db7:	d3 e0                	shl    %cl,%eax
  802db9:	89 d7                	mov    %edx,%edi
  802dbb:	89 f1                	mov    %esi,%ecx
  802dbd:	d3 ef                	shr    %cl,%edi
  802dbf:	09 c7                	or     %eax,%edi
  802dc1:	89 e9                	mov    %ebp,%ecx
  802dc3:	d3 e2                	shl    %cl,%edx
  802dc5:	89 14 24             	mov    %edx,(%esp)
  802dc8:	89 d8                	mov    %ebx,%eax
  802dca:	d3 e0                	shl    %cl,%eax
  802dcc:	89 c2                	mov    %eax,%edx
  802dce:	8b 44 24 08          	mov    0x8(%esp),%eax
  802dd2:	d3 e0                	shl    %cl,%eax
  802dd4:	89 44 24 04          	mov    %eax,0x4(%esp)
  802dd8:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ddc:	89 f1                	mov    %esi,%ecx
  802dde:	d3 e8                	shr    %cl,%eax
  802de0:	09 d0                	or     %edx,%eax
  802de2:	d3 eb                	shr    %cl,%ebx
  802de4:	89 da                	mov    %ebx,%edx
  802de6:	f7 f7                	div    %edi
  802de8:	89 d3                	mov    %edx,%ebx
  802dea:	f7 24 24             	mull   (%esp)
  802ded:	89 c6                	mov    %eax,%esi
  802def:	89 d1                	mov    %edx,%ecx
  802df1:	39 d3                	cmp    %edx,%ebx
  802df3:	0f 82 87 00 00 00    	jb     802e80 <__umoddi3+0x134>
  802df9:	0f 84 91 00 00 00    	je     802e90 <__umoddi3+0x144>
  802dff:	8b 54 24 04          	mov    0x4(%esp),%edx
  802e03:	29 f2                	sub    %esi,%edx
  802e05:	19 cb                	sbb    %ecx,%ebx
  802e07:	89 d8                	mov    %ebx,%eax
  802e09:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802e0d:	d3 e0                	shl    %cl,%eax
  802e0f:	89 e9                	mov    %ebp,%ecx
  802e11:	d3 ea                	shr    %cl,%edx
  802e13:	09 d0                	or     %edx,%eax
  802e15:	89 e9                	mov    %ebp,%ecx
  802e17:	d3 eb                	shr    %cl,%ebx
  802e19:	89 da                	mov    %ebx,%edx
  802e1b:	83 c4 1c             	add    $0x1c,%esp
  802e1e:	5b                   	pop    %ebx
  802e1f:	5e                   	pop    %esi
  802e20:	5f                   	pop    %edi
  802e21:	5d                   	pop    %ebp
  802e22:	c3                   	ret    
  802e23:	90                   	nop
  802e24:	89 fd                	mov    %edi,%ebp
  802e26:	85 ff                	test   %edi,%edi
  802e28:	75 0b                	jne    802e35 <__umoddi3+0xe9>
  802e2a:	b8 01 00 00 00       	mov    $0x1,%eax
  802e2f:	31 d2                	xor    %edx,%edx
  802e31:	f7 f7                	div    %edi
  802e33:	89 c5                	mov    %eax,%ebp
  802e35:	89 f0                	mov    %esi,%eax
  802e37:	31 d2                	xor    %edx,%edx
  802e39:	f7 f5                	div    %ebp
  802e3b:	89 c8                	mov    %ecx,%eax
  802e3d:	f7 f5                	div    %ebp
  802e3f:	89 d0                	mov    %edx,%eax
  802e41:	e9 44 ff ff ff       	jmp    802d8a <__umoddi3+0x3e>
  802e46:	66 90                	xchg   %ax,%ax
  802e48:	89 c8                	mov    %ecx,%eax
  802e4a:	89 f2                	mov    %esi,%edx
  802e4c:	83 c4 1c             	add    $0x1c,%esp
  802e4f:	5b                   	pop    %ebx
  802e50:	5e                   	pop    %esi
  802e51:	5f                   	pop    %edi
  802e52:	5d                   	pop    %ebp
  802e53:	c3                   	ret    
  802e54:	3b 04 24             	cmp    (%esp),%eax
  802e57:	72 06                	jb     802e5f <__umoddi3+0x113>
  802e59:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802e5d:	77 0f                	ja     802e6e <__umoddi3+0x122>
  802e5f:	89 f2                	mov    %esi,%edx
  802e61:	29 f9                	sub    %edi,%ecx
  802e63:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802e67:	89 14 24             	mov    %edx,(%esp)
  802e6a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802e6e:	8b 44 24 04          	mov    0x4(%esp),%eax
  802e72:	8b 14 24             	mov    (%esp),%edx
  802e75:	83 c4 1c             	add    $0x1c,%esp
  802e78:	5b                   	pop    %ebx
  802e79:	5e                   	pop    %esi
  802e7a:	5f                   	pop    %edi
  802e7b:	5d                   	pop    %ebp
  802e7c:	c3                   	ret    
  802e7d:	8d 76 00             	lea    0x0(%esi),%esi
  802e80:	2b 04 24             	sub    (%esp),%eax
  802e83:	19 fa                	sbb    %edi,%edx
  802e85:	89 d1                	mov    %edx,%ecx
  802e87:	89 c6                	mov    %eax,%esi
  802e89:	e9 71 ff ff ff       	jmp    802dff <__umoddi3+0xb3>
  802e8e:	66 90                	xchg   %ax,%ax
  802e90:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802e94:	72 ea                	jb     802e80 <__umoddi3+0x134>
  802e96:	89 d9                	mov    %ebx,%ecx
  802e98:	e9 62 ff ff ff       	jmp    802dff <__umoddi3+0xb3>
