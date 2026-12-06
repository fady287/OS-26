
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
  80004b:	68 80 32 80 00       	push   $0x803280
  800050:	e8 09 1d 00 00       	call   801d5e <smalloc>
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
  80006f:	68 82 32 80 00       	push   $0x803282
  800074:	e8 e5 1c 00 00       	call   801d5e <smalloc>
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
  8000a4:	68 89 32 80 00       	push   $0x803289
  8000a9:	e8 b0 1c 00 00       	call   801d5e <smalloc>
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
  8000cf:	68 97 32 80 00       	push   $0x803297
  8000d4:	50                   	push   %eax
  8000d5:	e8 ba 2e 00 00       	call   802f94 <create_semaphore>
  8000da:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  8000dd:	8d 45 c0             	lea    -0x40(%ebp),%eax
  8000e0:	83 ec 04             	sub    $0x4,%esp
  8000e3:	6a 00                	push   $0x0
  8000e5:	68 99 32 80 00       	push   $0x803299
  8000ea:	50                   	push   %eax
  8000eb:	e8 a4 2e 00 00       	call   802f94 <create_semaphore>
  8000f0:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  8000f3:	8d 45 bc             	lea    -0x44(%ebp),%eax
  8000f6:	83 ec 04             	sub    $0x4,%esp
  8000f9:	6a 01                	push   $0x1
  8000fb:	68 a2 32 80 00       	push   $0x8032a2
  800100:	50                   	push   %eax
  800101:	e8 8e 2e 00 00       	call   802f94 <create_semaphore>
  800106:	83 c4 0c             	add    $0xc,%esp
	}

	/*[4] CREATE AND RUN ProcessA & ProcessB*/

	//Create the 2 processes
	int32 envIdProcessA = sys_create_env("midterm_a", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), 50);
  800109:	a1 20 40 80 00       	mov    0x804020,%eax
  80010e:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  800114:	a1 20 40 80 00       	mov    0x804020,%eax
  800119:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  80011f:	6a 32                	push   $0x32
  800121:	52                   	push   %edx
  800122:	50                   	push   %eax
  800123:	68 b5 32 80 00       	push   $0x8032b5
  800128:	e8 16 20 00 00       	call   802143 <sys_create_env>
  80012d:	83 c4 10             	add    $0x10,%esp
  800130:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	int32 envIdProcessB = sys_create_env("midterm_b", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), 50);
  800133:	a1 20 40 80 00       	mov    0x804020,%eax
  800138:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  80013e:	a1 20 40 80 00       	mov    0x804020,%eax
  800143:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  800149:	6a 32                	push   $0x32
  80014b:	52                   	push   %edx
  80014c:	50                   	push   %eax
  80014d:	68 bf 32 80 00       	push   $0x8032bf
  800152:	e8 ec 1f 00 00       	call   802143 <sys_create_env>
  800157:	83 c4 10             	add    $0x10,%esp
  80015a:	89 45 d0             	mov    %eax,-0x30(%ebp)
	if (envIdProcessA == E_ENV_CREATION_ERROR || envIdProcessB == E_ENV_CREATION_ERROR)
  80015d:	83 7d d4 ee          	cmpl   $0xffffffee,-0x2c(%ebp)
  800161:	74 06                	je     800169 <_main+0x131>
  800163:	83 7d d0 ee          	cmpl   $0xffffffee,-0x30(%ebp)
  800167:	75 14                	jne    80017d <_main+0x145>
		panic("NO AVAILABLE ENVs...");
  800169:	83 ec 04             	sub    $0x4,%esp
  80016c:	68 c9 32 80 00       	push   $0x8032c9
  800171:	6a 2b                	push   $0x2b
  800173:	68 de 32 80 00       	push   $0x8032de
  800178:	e8 bd 03 00 00       	call   80053a <_panic>

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  80017d:	83 ec 0c             	sub    $0xc,%esp
  800180:	ff 75 d4             	pushl  -0x2c(%ebp)
  800183:	e8 d9 1f 00 00       	call   802161 <sys_run_env>
  800188:	83 c4 10             	add    $0x10,%esp
	//env_sleep(10000);
	sys_run_env(envIdProcessB);
  80018b:	83 ec 0c             	sub    $0xc,%esp
  80018e:	ff 75 d0             	pushl  -0x30(%ebp)
  800191:	e8 cb 1f 00 00       	call   802161 <sys_run_env>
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
  8001a9:	e8 1a 2e 00 00       	call   802fc8 <wait_semaphore>
  8001ae:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  8001b1:	83 ec 0c             	sub    $0xc,%esp
  8001b4:	ff 75 c0             	pushl  -0x40(%ebp)
  8001b7:	e8 0c 2e 00 00       	call   802fc8 <wait_semaphore>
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
  8001d5:	68 f9 32 80 00       	push   $0x8032f9
  8001da:	e8 9b 06 00 00       	call   80087a <atomic_cprintf>
  8001df:	83 c4 10             	add    $0x10,%esp

	//ensure that X has the expected value (=11)
	if (*X != 11)
  8001e2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8001e5:	8b 00                	mov    (%eax),%eax
  8001e7:	83 f8 0b             	cmp    $0xb,%eax
  8001ea:	74 14                	je     800200 <_main+0x1c8>
		panic("Final value of X is not correct. Semaphore and/or shared variables are not working correctly\n");
  8001ec:	83 ec 04             	sub    $0x4,%esp
  8001ef:	68 10 33 80 00       	push   $0x803310
  8001f4:	6a 42                	push   $0x42
  8001f6:	68 de 32 80 00       	push   $0x8032de
  8001fb:	e8 3a 03 00 00       	call   80053a <_panic>

	int32 parentenvID = sys_getparentenvid();
  800200:	e8 c5 1f 00 00       	call   8021ca <sys_getparentenvid>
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
  80021c:	68 89 32 80 00       	push   $0x803289
  800221:	ff 75 cc             	pushl  -0x34(%ebp)
  800224:	e8 df 1b 00 00       	call   801e08 <sget>
  800229:	83 c4 10             	add    $0x10,%esp
  80022c:	89 45 c8             	mov    %eax,-0x38(%ebp)

		//DISABLE the interrupt to ensure the env_free is done as a whole without preemption
		//to avoid context switch (due to clock interrupt) while freeing the env to prevent:
		//	1. context switching to a wrong process specially in the part of temporarily switching the CPU process for freeing shared variables
		//	2. changing the # free frames
		char changeIntCmd[100] = "__changeInterruptStatus__";
  80022f:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800235:	bb 6e 33 80 00       	mov    $0x80336e,%ebx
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
  800264:	e8 48 21 00 00       	call   8023b1 <sys_utilities>
  800269:	83 c4 10             	add    $0x10,%esp
		{
			sys_destroy_env(envIdProcessA);
  80026c:	83 ec 0c             	sub    $0xc,%esp
  80026f:	ff 75 d4             	pushl  -0x2c(%ebp)
  800272:	e8 06 1f 00 00       	call   80217d <sys_destroy_env>
  800277:	83 c4 10             	add    $0x10,%esp
			sys_destroy_env(envIdProcessB);
  80027a:	83 ec 0c             	sub    $0xc,%esp
  80027d:	ff 75 d0             	pushl  -0x30(%ebp)
  800280:	e8 f8 1e 00 00       	call   80217d <sys_destroy_env>
  800285:	83 c4 10             	add    $0x10,%esp
		}
		sys_utilities(changeIntCmd, 1);
  800288:	83 ec 08             	sub    $0x8,%esp
  80028b:	6a 01                	push   $0x1
  80028d:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800293:	50                   	push   %eax
  800294:	e8 18 21 00 00       	call   8023b1 <sys_utilities>
  800299:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80029c:	e8 98 1c 00 00       	call   801f39 <sys_lock_cons>
		{
			(*AllFinish)++ ;
  8002a1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8002a4:	8b 00                	mov    (%eax),%eax
  8002a6:	8d 50 01             	lea    0x1(%eax),%edx
  8002a9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8002ac:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  8002ae:	e8 a0 1c 00 00       	call   801f53 <sys_unlock_cons>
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
  8002c9:	e8 e3 1e 00 00       	call   8021b1 <sys_getenvindex>
  8002ce:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002d1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002d4:	89 d0                	mov    %edx,%eax
  8002d6:	c1 e0 03             	shl    $0x3,%eax
  8002d9:	01 d0                	add    %edx,%eax
  8002db:	c1 e0 07             	shl    $0x7,%eax
  8002de:	01 d0                	add    %edx,%eax
  8002e0:	c1 e0 02             	shl    $0x2,%eax
  8002e3:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002e8:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002ed:	a1 20 40 80 00       	mov    0x804020,%eax
  8002f2:	8a 40 18             	mov    0x18(%eax),%al
  8002f5:	84 c0                	test   %al,%al
  8002f7:	74 0d                	je     800306 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002f9:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fe:	83 c0 18             	add    $0x18,%eax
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
  80032e:	0f 84 d4 01 00 00    	je     800508 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800334:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80033a:	bb 4f 35 80 00       	mov    $0x80354f,%ebx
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
  800372:	e8 3a 20 00 00       	call   8023b1 <sys_utilities>
  800377:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80037a:	e8 ba 1b 00 00       	call   801f39 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80037f:	83 ec 0c             	sub    $0xc,%esp
  800382:	68 ec 33 80 00       	push   $0x8033ec
  800387:	e8 7c 04 00 00       	call   800808 <cprintf>
  80038c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80038f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800392:	85 c0                	test   %eax,%eax
  800394:	74 58                	je     8003ee <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800396:	e8 34 20 00 00       	call   8023cf <sys_get_optimal_num_faults>
  80039b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80039e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003a4:	bb b3 35 80 00       	mov    $0x8035b3,%ebx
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
  8003d1:	e8 db 1f 00 00       	call   8023b1 <sys_utilities>
  8003d6:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003d9:	83 ec 08             	sub    $0x8,%esp
  8003dc:	ff 75 dc             	pushl  -0x24(%ebp)
  8003df:	68 14 34 80 00       	push   $0x803414
  8003e4:	e8 1f 04 00 00       	call   800808 <cprintf>
  8003e9:	83 c4 10             	add    $0x10,%esp
  8003ec:	eb 59                	jmp    800447 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003ee:	a1 20 40 80 00       	mov    0x804020,%eax
  8003f3:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8003f9:	a1 20 40 80 00       	mov    0x804020,%eax
  8003fe:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800404:	83 ec 04             	sub    $0x4,%esp
  800407:	52                   	push   %edx
  800408:	50                   	push   %eax
  800409:	68 38 34 80 00       	push   $0x803438
  80040e:	e8 f5 03 00 00       	call   800808 <cprintf>
  800413:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800416:	a1 20 40 80 00       	mov    0x804020,%eax
  80041b:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800421:	a1 20 40 80 00       	mov    0x804020,%eax
  800426:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80042c:	a1 20 40 80 00       	mov    0x804020,%eax
  800431:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800437:	51                   	push   %ecx
  800438:	52                   	push   %edx
  800439:	50                   	push   %eax
  80043a:	68 64 34 80 00       	push   $0x803464
  80043f:	e8 c4 03 00 00       	call   800808 <cprintf>
  800444:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800447:	a1 20 40 80 00       	mov    0x804020,%eax
  80044c:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800452:	83 ec 08             	sub    $0x8,%esp
  800455:	50                   	push   %eax
  800456:	68 c1 34 80 00       	push   $0x8034c1
  80045b:	e8 a8 03 00 00       	call   800808 <cprintf>
  800460:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800463:	83 ec 0c             	sub    $0xc,%esp
  800466:	68 da 34 80 00       	push   $0x8034da
  80046b:	e8 98 03 00 00       	call   800808 <cprintf>
  800470:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800473:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80047a:	eb 29                	jmp    8004a5 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80047c:	a1 20 40 80 00       	mov    0x804020,%eax
  800481:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800484:	81 c2 74 04 00 00    	add    $0x474,%edx
  80048a:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80048e:	83 ec 04             	sub    $0x4,%esp
  800491:	50                   	push   %eax
  800492:	ff 75 e4             	pushl  -0x1c(%ebp)
  800495:	68 f6 34 80 00       	push   $0x8034f6
  80049a:	e8 69 03 00 00       	call   800808 <cprintf>
  80049f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004a2:	ff 45 e4             	incl   -0x1c(%ebp)
  8004a5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004a9:	7e d1                	jle    80047c <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004ab:	83 ec 0c             	sub    $0xc,%esp
  8004ae:	68 05 35 80 00       	push   $0x803505
  8004b3:	e8 50 03 00 00       	call   800808 <cprintf>
  8004b8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8004bb:	a1 20 40 80 00       	mov    0x804020,%eax
  8004c0:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004c6:	83 ec 08             	sub    $0x8,%esp
  8004c9:	50                   	push   %eax
  8004ca:	68 0c 35 80 00       	push   $0x80350c
  8004cf:	e8 34 03 00 00       	call   800808 <cprintf>
  8004d4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004d7:	a1 20 40 80 00       	mov    0x804020,%eax
  8004dc:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8004e2:	83 ec 08             	sub    $0x8,%esp
  8004e5:	50                   	push   %eax
  8004e6:	68 2c 35 80 00       	push   $0x80352c
  8004eb:	e8 18 03 00 00       	call   800808 <cprintf>
  8004f0:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004f3:	83 ec 0c             	sub    $0xc,%esp
  8004f6:	68 ec 33 80 00       	push   $0x8033ec
  8004fb:	e8 08 03 00 00       	call   800808 <cprintf>
  800500:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800503:	e8 4b 1a 00 00       	call   801f53 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800508:	e8 1f 00 00 00       	call   80052c <exit>
}
  80050d:	90                   	nop
  80050e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800511:	5b                   	pop    %ebx
  800512:	5e                   	pop    %esi
  800513:	5f                   	pop    %edi
  800514:	5d                   	pop    %ebp
  800515:	c3                   	ret    

00800516 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800516:	55                   	push   %ebp
  800517:	89 e5                	mov    %esp,%ebp
  800519:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80051c:	83 ec 0c             	sub    $0xc,%esp
  80051f:	6a 00                	push   $0x0
  800521:	e8 57 1c 00 00       	call   80217d <sys_destroy_env>
  800526:	83 c4 10             	add    $0x10,%esp
}
  800529:	90                   	nop
  80052a:	c9                   	leave  
  80052b:	c3                   	ret    

0080052c <exit>:

void
exit(void)
{
  80052c:	55                   	push   %ebp
  80052d:	89 e5                	mov    %esp,%ebp
  80052f:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800532:	e8 ac 1c 00 00       	call   8021e3 <sys_exit_env>
}
  800537:	90                   	nop
  800538:	c9                   	leave  
  800539:	c3                   	ret    

0080053a <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80053a:	55                   	push   %ebp
  80053b:	89 e5                	mov    %esp,%ebp
  80053d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800540:	8d 45 10             	lea    0x10(%ebp),%eax
  800543:	83 c0 04             	add    $0x4,%eax
  800546:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800549:	a1 28 41 80 00       	mov    0x804128,%eax
  80054e:	85 c0                	test   %eax,%eax
  800550:	74 16                	je     800568 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800552:	a1 28 41 80 00       	mov    0x804128,%eax
  800557:	83 ec 08             	sub    $0x8,%esp
  80055a:	50                   	push   %eax
  80055b:	68 18 36 80 00       	push   $0x803618
  800560:	e8 a3 02 00 00       	call   800808 <cprintf>
  800565:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800568:	a1 04 40 80 00       	mov    0x804004,%eax
  80056d:	83 ec 0c             	sub    $0xc,%esp
  800570:	ff 75 0c             	pushl  0xc(%ebp)
  800573:	ff 75 08             	pushl  0x8(%ebp)
  800576:	50                   	push   %eax
  800577:	68 20 36 80 00       	push   $0x803620
  80057c:	6a 74                	push   $0x74
  80057e:	e8 b2 02 00 00       	call   800835 <cprintf_colored>
  800583:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800586:	8b 45 10             	mov    0x10(%ebp),%eax
  800589:	83 ec 08             	sub    $0x8,%esp
  80058c:	ff 75 f4             	pushl  -0xc(%ebp)
  80058f:	50                   	push   %eax
  800590:	e8 04 02 00 00       	call   800799 <vcprintf>
  800595:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800598:	83 ec 08             	sub    $0x8,%esp
  80059b:	6a 00                	push   $0x0
  80059d:	68 48 36 80 00       	push   $0x803648
  8005a2:	e8 f2 01 00 00       	call   800799 <vcprintf>
  8005a7:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8005aa:	e8 7d ff ff ff       	call   80052c <exit>

	// should not return here
	while (1) ;
  8005af:	eb fe                	jmp    8005af <_panic+0x75>

008005b1 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8005b1:	55                   	push   %ebp
  8005b2:	89 e5                	mov    %esp,%ebp
  8005b4:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8005b7:	a1 20 40 80 00       	mov    0x804020,%eax
  8005bc:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005c5:	39 c2                	cmp    %eax,%edx
  8005c7:	74 14                	je     8005dd <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005c9:	83 ec 04             	sub    $0x4,%esp
  8005cc:	68 4c 36 80 00       	push   $0x80364c
  8005d1:	6a 26                	push   $0x26
  8005d3:	68 98 36 80 00       	push   $0x803698
  8005d8:	e8 5d ff ff ff       	call   80053a <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005dd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005e4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005eb:	e9 c5 00 00 00       	jmp    8006b5 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005f3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fd:	01 d0                	add    %edx,%eax
  8005ff:	8b 00                	mov    (%eax),%eax
  800601:	85 c0                	test   %eax,%eax
  800603:	75 08                	jne    80060d <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800605:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800608:	e9 a5 00 00 00       	jmp    8006b2 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80060d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800614:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80061b:	eb 69                	jmp    800686 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80061d:	a1 20 40 80 00       	mov    0x804020,%eax
  800622:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800628:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80062b:	89 d0                	mov    %edx,%eax
  80062d:	01 c0                	add    %eax,%eax
  80062f:	01 d0                	add    %edx,%eax
  800631:	c1 e0 03             	shl    $0x3,%eax
  800634:	01 c8                	add    %ecx,%eax
  800636:	8a 40 04             	mov    0x4(%eax),%al
  800639:	84 c0                	test   %al,%al
  80063b:	75 46                	jne    800683 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80063d:	a1 20 40 80 00       	mov    0x804020,%eax
  800642:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800648:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80064b:	89 d0                	mov    %edx,%eax
  80064d:	01 c0                	add    %eax,%eax
  80064f:	01 d0                	add    %edx,%eax
  800651:	c1 e0 03             	shl    $0x3,%eax
  800654:	01 c8                	add    %ecx,%eax
  800656:	8b 00                	mov    (%eax),%eax
  800658:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80065b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80065e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800663:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800665:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800668:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80066f:	8b 45 08             	mov    0x8(%ebp),%eax
  800672:	01 c8                	add    %ecx,%eax
  800674:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800676:	39 c2                	cmp    %eax,%edx
  800678:	75 09                	jne    800683 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80067a:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800681:	eb 15                	jmp    800698 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800683:	ff 45 e8             	incl   -0x18(%ebp)
  800686:	a1 20 40 80 00       	mov    0x804020,%eax
  80068b:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800691:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800694:	39 c2                	cmp    %eax,%edx
  800696:	77 85                	ja     80061d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800698:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80069c:	75 14                	jne    8006b2 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80069e:	83 ec 04             	sub    $0x4,%esp
  8006a1:	68 a4 36 80 00       	push   $0x8036a4
  8006a6:	6a 3a                	push   $0x3a
  8006a8:	68 98 36 80 00       	push   $0x803698
  8006ad:	e8 88 fe ff ff       	call   80053a <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8006b2:	ff 45 f0             	incl   -0x10(%ebp)
  8006b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b8:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8006bb:	0f 8c 2f ff ff ff    	jl     8005f0 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006c1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006c8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006cf:	eb 26                	jmp    8006f7 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006d1:	a1 20 40 80 00       	mov    0x804020,%eax
  8006d6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8006dc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006df:	89 d0                	mov    %edx,%eax
  8006e1:	01 c0                	add    %eax,%eax
  8006e3:	01 d0                	add    %edx,%eax
  8006e5:	c1 e0 03             	shl    $0x3,%eax
  8006e8:	01 c8                	add    %ecx,%eax
  8006ea:	8a 40 04             	mov    0x4(%eax),%al
  8006ed:	3c 01                	cmp    $0x1,%al
  8006ef:	75 03                	jne    8006f4 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006f1:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006f4:	ff 45 e0             	incl   -0x20(%ebp)
  8006f7:	a1 20 40 80 00       	mov    0x804020,%eax
  8006fc:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800702:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800705:	39 c2                	cmp    %eax,%edx
  800707:	77 c8                	ja     8006d1 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800709:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80070c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80070f:	74 14                	je     800725 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800711:	83 ec 04             	sub    $0x4,%esp
  800714:	68 f8 36 80 00       	push   $0x8036f8
  800719:	6a 44                	push   $0x44
  80071b:	68 98 36 80 00       	push   $0x803698
  800720:	e8 15 fe ff ff       	call   80053a <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800725:	90                   	nop
  800726:	c9                   	leave  
  800727:	c3                   	ret    

00800728 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800728:	55                   	push   %ebp
  800729:	89 e5                	mov    %esp,%ebp
  80072b:	53                   	push   %ebx
  80072c:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80072f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800732:	8b 00                	mov    (%eax),%eax
  800734:	8d 48 01             	lea    0x1(%eax),%ecx
  800737:	8b 55 0c             	mov    0xc(%ebp),%edx
  80073a:	89 0a                	mov    %ecx,(%edx)
  80073c:	8b 55 08             	mov    0x8(%ebp),%edx
  80073f:	88 d1                	mov    %dl,%cl
  800741:	8b 55 0c             	mov    0xc(%ebp),%edx
  800744:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800748:	8b 45 0c             	mov    0xc(%ebp),%eax
  80074b:	8b 00                	mov    (%eax),%eax
  80074d:	3d ff 00 00 00       	cmp    $0xff,%eax
  800752:	75 30                	jne    800784 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800754:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  80075a:	a0 40 40 80 00       	mov    0x804040,%al
  80075f:	0f b6 c0             	movzbl %al,%eax
  800762:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800765:	8b 09                	mov    (%ecx),%ecx
  800767:	89 cb                	mov    %ecx,%ebx
  800769:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80076c:	83 c1 08             	add    $0x8,%ecx
  80076f:	52                   	push   %edx
  800770:	50                   	push   %eax
  800771:	53                   	push   %ebx
  800772:	51                   	push   %ecx
  800773:	e8 7d 17 00 00       	call   801ef5 <sys_cputs>
  800778:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80077b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80077e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800784:	8b 45 0c             	mov    0xc(%ebp),%eax
  800787:	8b 40 04             	mov    0x4(%eax),%eax
  80078a:	8d 50 01             	lea    0x1(%eax),%edx
  80078d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800790:	89 50 04             	mov    %edx,0x4(%eax)
}
  800793:	90                   	nop
  800794:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800797:	c9                   	leave  
  800798:	c3                   	ret    

00800799 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800799:	55                   	push   %ebp
  80079a:	89 e5                	mov    %esp,%ebp
  80079c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8007a2:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8007a9:	00 00 00 
	b.cnt = 0;
  8007ac:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8007b3:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8007b6:	ff 75 0c             	pushl  0xc(%ebp)
  8007b9:	ff 75 08             	pushl  0x8(%ebp)
  8007bc:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007c2:	50                   	push   %eax
  8007c3:	68 28 07 80 00       	push   $0x800728
  8007c8:	e8 5a 02 00 00       	call   800a27 <vprintfmt>
  8007cd:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007d0:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  8007d6:	a0 40 40 80 00       	mov    0x804040,%al
  8007db:	0f b6 c0             	movzbl %al,%eax
  8007de:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007e4:	52                   	push   %edx
  8007e5:	50                   	push   %eax
  8007e6:	51                   	push   %ecx
  8007e7:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007ed:	83 c0 08             	add    $0x8,%eax
  8007f0:	50                   	push   %eax
  8007f1:	e8 ff 16 00 00       	call   801ef5 <sys_cputs>
  8007f6:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007f9:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800800:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800806:	c9                   	leave  
  800807:	c3                   	ret    

00800808 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800808:	55                   	push   %ebp
  800809:	89 e5                	mov    %esp,%ebp
  80080b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80080e:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800815:	8d 45 0c             	lea    0xc(%ebp),%eax
  800818:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80081b:	8b 45 08             	mov    0x8(%ebp),%eax
  80081e:	83 ec 08             	sub    $0x8,%esp
  800821:	ff 75 f4             	pushl  -0xc(%ebp)
  800824:	50                   	push   %eax
  800825:	e8 6f ff ff ff       	call   800799 <vcprintf>
  80082a:	83 c4 10             	add    $0x10,%esp
  80082d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800830:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800833:	c9                   	leave  
  800834:	c3                   	ret    

00800835 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800835:	55                   	push   %ebp
  800836:	89 e5                	mov    %esp,%ebp
  800838:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80083b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800842:	8b 45 08             	mov    0x8(%ebp),%eax
  800845:	c1 e0 08             	shl    $0x8,%eax
  800848:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  80084d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800850:	83 c0 04             	add    $0x4,%eax
  800853:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800856:	8b 45 0c             	mov    0xc(%ebp),%eax
  800859:	83 ec 08             	sub    $0x8,%esp
  80085c:	ff 75 f4             	pushl  -0xc(%ebp)
  80085f:	50                   	push   %eax
  800860:	e8 34 ff ff ff       	call   800799 <vcprintf>
  800865:	83 c4 10             	add    $0x10,%esp
  800868:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80086b:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800872:	07 00 00 

	return cnt;
  800875:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800878:	c9                   	leave  
  800879:	c3                   	ret    

0080087a <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80087a:	55                   	push   %ebp
  80087b:	89 e5                	mov    %esp,%ebp
  80087d:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800880:	e8 b4 16 00 00       	call   801f39 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800885:	8d 45 0c             	lea    0xc(%ebp),%eax
  800888:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80088b:	8b 45 08             	mov    0x8(%ebp),%eax
  80088e:	83 ec 08             	sub    $0x8,%esp
  800891:	ff 75 f4             	pushl  -0xc(%ebp)
  800894:	50                   	push   %eax
  800895:	e8 ff fe ff ff       	call   800799 <vcprintf>
  80089a:	83 c4 10             	add    $0x10,%esp
  80089d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8008a0:	e8 ae 16 00 00       	call   801f53 <sys_unlock_cons>
	return cnt;
  8008a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8008a8:	c9                   	leave  
  8008a9:	c3                   	ret    

008008aa <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8008aa:	55                   	push   %ebp
  8008ab:	89 e5                	mov    %esp,%ebp
  8008ad:	53                   	push   %ebx
  8008ae:	83 ec 14             	sub    $0x14,%esp
  8008b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8008ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008bd:	8b 45 18             	mov    0x18(%ebp),%eax
  8008c0:	ba 00 00 00 00       	mov    $0x0,%edx
  8008c5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008c8:	77 55                	ja     80091f <printnum+0x75>
  8008ca:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008cd:	72 05                	jb     8008d4 <printnum+0x2a>
  8008cf:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008d2:	77 4b                	ja     80091f <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008d4:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008d7:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008da:	8b 45 18             	mov    0x18(%ebp),%eax
  8008dd:	ba 00 00 00 00       	mov    $0x0,%edx
  8008e2:	52                   	push   %edx
  8008e3:	50                   	push   %eax
  8008e4:	ff 75 f4             	pushl  -0xc(%ebp)
  8008e7:	ff 75 f0             	pushl  -0x10(%ebp)
  8008ea:	e8 19 27 00 00       	call   803008 <__udivdi3>
  8008ef:	83 c4 10             	add    $0x10,%esp
  8008f2:	83 ec 04             	sub    $0x4,%esp
  8008f5:	ff 75 20             	pushl  0x20(%ebp)
  8008f8:	53                   	push   %ebx
  8008f9:	ff 75 18             	pushl  0x18(%ebp)
  8008fc:	52                   	push   %edx
  8008fd:	50                   	push   %eax
  8008fe:	ff 75 0c             	pushl  0xc(%ebp)
  800901:	ff 75 08             	pushl  0x8(%ebp)
  800904:	e8 a1 ff ff ff       	call   8008aa <printnum>
  800909:	83 c4 20             	add    $0x20,%esp
  80090c:	eb 1a                	jmp    800928 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80090e:	83 ec 08             	sub    $0x8,%esp
  800911:	ff 75 0c             	pushl  0xc(%ebp)
  800914:	ff 75 20             	pushl  0x20(%ebp)
  800917:	8b 45 08             	mov    0x8(%ebp),%eax
  80091a:	ff d0                	call   *%eax
  80091c:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80091f:	ff 4d 1c             	decl   0x1c(%ebp)
  800922:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800926:	7f e6                	jg     80090e <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800928:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80092b:	bb 00 00 00 00       	mov    $0x0,%ebx
  800930:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800933:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800936:	53                   	push   %ebx
  800937:	51                   	push   %ecx
  800938:	52                   	push   %edx
  800939:	50                   	push   %eax
  80093a:	e8 d9 27 00 00       	call   803118 <__umoddi3>
  80093f:	83 c4 10             	add    $0x10,%esp
  800942:	05 74 39 80 00       	add    $0x803974,%eax
  800947:	8a 00                	mov    (%eax),%al
  800949:	0f be c0             	movsbl %al,%eax
  80094c:	83 ec 08             	sub    $0x8,%esp
  80094f:	ff 75 0c             	pushl  0xc(%ebp)
  800952:	50                   	push   %eax
  800953:	8b 45 08             	mov    0x8(%ebp),%eax
  800956:	ff d0                	call   *%eax
  800958:	83 c4 10             	add    $0x10,%esp
}
  80095b:	90                   	nop
  80095c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80095f:	c9                   	leave  
  800960:	c3                   	ret    

00800961 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800961:	55                   	push   %ebp
  800962:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800964:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800968:	7e 1c                	jle    800986 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80096a:	8b 45 08             	mov    0x8(%ebp),%eax
  80096d:	8b 00                	mov    (%eax),%eax
  80096f:	8d 50 08             	lea    0x8(%eax),%edx
  800972:	8b 45 08             	mov    0x8(%ebp),%eax
  800975:	89 10                	mov    %edx,(%eax)
  800977:	8b 45 08             	mov    0x8(%ebp),%eax
  80097a:	8b 00                	mov    (%eax),%eax
  80097c:	83 e8 08             	sub    $0x8,%eax
  80097f:	8b 50 04             	mov    0x4(%eax),%edx
  800982:	8b 00                	mov    (%eax),%eax
  800984:	eb 40                	jmp    8009c6 <getuint+0x65>
	else if (lflag)
  800986:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80098a:	74 1e                	je     8009aa <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80098c:	8b 45 08             	mov    0x8(%ebp),%eax
  80098f:	8b 00                	mov    (%eax),%eax
  800991:	8d 50 04             	lea    0x4(%eax),%edx
  800994:	8b 45 08             	mov    0x8(%ebp),%eax
  800997:	89 10                	mov    %edx,(%eax)
  800999:	8b 45 08             	mov    0x8(%ebp),%eax
  80099c:	8b 00                	mov    (%eax),%eax
  80099e:	83 e8 04             	sub    $0x4,%eax
  8009a1:	8b 00                	mov    (%eax),%eax
  8009a3:	ba 00 00 00 00       	mov    $0x0,%edx
  8009a8:	eb 1c                	jmp    8009c6 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8009aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ad:	8b 00                	mov    (%eax),%eax
  8009af:	8d 50 04             	lea    0x4(%eax),%edx
  8009b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b5:	89 10                	mov    %edx,(%eax)
  8009b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ba:	8b 00                	mov    (%eax),%eax
  8009bc:	83 e8 04             	sub    $0x4,%eax
  8009bf:	8b 00                	mov    (%eax),%eax
  8009c1:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009c6:	5d                   	pop    %ebp
  8009c7:	c3                   	ret    

008009c8 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009c8:	55                   	push   %ebp
  8009c9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009cb:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009cf:	7e 1c                	jle    8009ed <getint+0x25>
		return va_arg(*ap, long long);
  8009d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d4:	8b 00                	mov    (%eax),%eax
  8009d6:	8d 50 08             	lea    0x8(%eax),%edx
  8009d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009dc:	89 10                	mov    %edx,(%eax)
  8009de:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e1:	8b 00                	mov    (%eax),%eax
  8009e3:	83 e8 08             	sub    $0x8,%eax
  8009e6:	8b 50 04             	mov    0x4(%eax),%edx
  8009e9:	8b 00                	mov    (%eax),%eax
  8009eb:	eb 38                	jmp    800a25 <getint+0x5d>
	else if (lflag)
  8009ed:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009f1:	74 1a                	je     800a0d <getint+0x45>
		return va_arg(*ap, long);
  8009f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f6:	8b 00                	mov    (%eax),%eax
  8009f8:	8d 50 04             	lea    0x4(%eax),%edx
  8009fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fe:	89 10                	mov    %edx,(%eax)
  800a00:	8b 45 08             	mov    0x8(%ebp),%eax
  800a03:	8b 00                	mov    (%eax),%eax
  800a05:	83 e8 04             	sub    $0x4,%eax
  800a08:	8b 00                	mov    (%eax),%eax
  800a0a:	99                   	cltd   
  800a0b:	eb 18                	jmp    800a25 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800a0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a10:	8b 00                	mov    (%eax),%eax
  800a12:	8d 50 04             	lea    0x4(%eax),%edx
  800a15:	8b 45 08             	mov    0x8(%ebp),%eax
  800a18:	89 10                	mov    %edx,(%eax)
  800a1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1d:	8b 00                	mov    (%eax),%eax
  800a1f:	83 e8 04             	sub    $0x4,%eax
  800a22:	8b 00                	mov    (%eax),%eax
  800a24:	99                   	cltd   
}
  800a25:	5d                   	pop    %ebp
  800a26:	c3                   	ret    

00800a27 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a27:	55                   	push   %ebp
  800a28:	89 e5                	mov    %esp,%ebp
  800a2a:	56                   	push   %esi
  800a2b:	53                   	push   %ebx
  800a2c:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a2f:	eb 17                	jmp    800a48 <vprintfmt+0x21>
			if (ch == '\0')
  800a31:	85 db                	test   %ebx,%ebx
  800a33:	0f 84 c1 03 00 00    	je     800dfa <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a39:	83 ec 08             	sub    $0x8,%esp
  800a3c:	ff 75 0c             	pushl  0xc(%ebp)
  800a3f:	53                   	push   %ebx
  800a40:	8b 45 08             	mov    0x8(%ebp),%eax
  800a43:	ff d0                	call   *%eax
  800a45:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a48:	8b 45 10             	mov    0x10(%ebp),%eax
  800a4b:	8d 50 01             	lea    0x1(%eax),%edx
  800a4e:	89 55 10             	mov    %edx,0x10(%ebp)
  800a51:	8a 00                	mov    (%eax),%al
  800a53:	0f b6 d8             	movzbl %al,%ebx
  800a56:	83 fb 25             	cmp    $0x25,%ebx
  800a59:	75 d6                	jne    800a31 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a5b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a5f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a66:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a6d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a74:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a7b:	8b 45 10             	mov    0x10(%ebp),%eax
  800a7e:	8d 50 01             	lea    0x1(%eax),%edx
  800a81:	89 55 10             	mov    %edx,0x10(%ebp)
  800a84:	8a 00                	mov    (%eax),%al
  800a86:	0f b6 d8             	movzbl %al,%ebx
  800a89:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a8c:	83 f8 5b             	cmp    $0x5b,%eax
  800a8f:	0f 87 3d 03 00 00    	ja     800dd2 <vprintfmt+0x3ab>
  800a95:	8b 04 85 98 39 80 00 	mov    0x803998(,%eax,4),%eax
  800a9c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a9e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800aa2:	eb d7                	jmp    800a7b <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800aa4:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800aa8:	eb d1                	jmp    800a7b <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800aaa:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800ab1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ab4:	89 d0                	mov    %edx,%eax
  800ab6:	c1 e0 02             	shl    $0x2,%eax
  800ab9:	01 d0                	add    %edx,%eax
  800abb:	01 c0                	add    %eax,%eax
  800abd:	01 d8                	add    %ebx,%eax
  800abf:	83 e8 30             	sub    $0x30,%eax
  800ac2:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800ac5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ac8:	8a 00                	mov    (%eax),%al
  800aca:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800acd:	83 fb 2f             	cmp    $0x2f,%ebx
  800ad0:	7e 3e                	jle    800b10 <vprintfmt+0xe9>
  800ad2:	83 fb 39             	cmp    $0x39,%ebx
  800ad5:	7f 39                	jg     800b10 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ad7:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800ada:	eb d5                	jmp    800ab1 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800adc:	8b 45 14             	mov    0x14(%ebp),%eax
  800adf:	83 c0 04             	add    $0x4,%eax
  800ae2:	89 45 14             	mov    %eax,0x14(%ebp)
  800ae5:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae8:	83 e8 04             	sub    $0x4,%eax
  800aeb:	8b 00                	mov    (%eax),%eax
  800aed:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800af0:	eb 1f                	jmp    800b11 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800af2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800af6:	79 83                	jns    800a7b <vprintfmt+0x54>
				width = 0;
  800af8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800aff:	e9 77 ff ff ff       	jmp    800a7b <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800b04:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800b0b:	e9 6b ff ff ff       	jmp    800a7b <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800b10:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800b11:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b15:	0f 89 60 ff ff ff    	jns    800a7b <vprintfmt+0x54>
				width = precision, precision = -1;
  800b1b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b1e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b21:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b28:	e9 4e ff ff ff       	jmp    800a7b <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b2d:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b30:	e9 46 ff ff ff       	jmp    800a7b <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b35:	8b 45 14             	mov    0x14(%ebp),%eax
  800b38:	83 c0 04             	add    $0x4,%eax
  800b3b:	89 45 14             	mov    %eax,0x14(%ebp)
  800b3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b41:	83 e8 04             	sub    $0x4,%eax
  800b44:	8b 00                	mov    (%eax),%eax
  800b46:	83 ec 08             	sub    $0x8,%esp
  800b49:	ff 75 0c             	pushl  0xc(%ebp)
  800b4c:	50                   	push   %eax
  800b4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b50:	ff d0                	call   *%eax
  800b52:	83 c4 10             	add    $0x10,%esp
			break;
  800b55:	e9 9b 02 00 00       	jmp    800df5 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b5a:	8b 45 14             	mov    0x14(%ebp),%eax
  800b5d:	83 c0 04             	add    $0x4,%eax
  800b60:	89 45 14             	mov    %eax,0x14(%ebp)
  800b63:	8b 45 14             	mov    0x14(%ebp),%eax
  800b66:	83 e8 04             	sub    $0x4,%eax
  800b69:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b6b:	85 db                	test   %ebx,%ebx
  800b6d:	79 02                	jns    800b71 <vprintfmt+0x14a>
				err = -err;
  800b6f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b71:	83 fb 64             	cmp    $0x64,%ebx
  800b74:	7f 0b                	jg     800b81 <vprintfmt+0x15a>
  800b76:	8b 34 9d e0 37 80 00 	mov    0x8037e0(,%ebx,4),%esi
  800b7d:	85 f6                	test   %esi,%esi
  800b7f:	75 19                	jne    800b9a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b81:	53                   	push   %ebx
  800b82:	68 85 39 80 00       	push   $0x803985
  800b87:	ff 75 0c             	pushl  0xc(%ebp)
  800b8a:	ff 75 08             	pushl  0x8(%ebp)
  800b8d:	e8 70 02 00 00       	call   800e02 <printfmt>
  800b92:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b95:	e9 5b 02 00 00       	jmp    800df5 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b9a:	56                   	push   %esi
  800b9b:	68 8e 39 80 00       	push   $0x80398e
  800ba0:	ff 75 0c             	pushl  0xc(%ebp)
  800ba3:	ff 75 08             	pushl  0x8(%ebp)
  800ba6:	e8 57 02 00 00       	call   800e02 <printfmt>
  800bab:	83 c4 10             	add    $0x10,%esp
			break;
  800bae:	e9 42 02 00 00       	jmp    800df5 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800bb3:	8b 45 14             	mov    0x14(%ebp),%eax
  800bb6:	83 c0 04             	add    $0x4,%eax
  800bb9:	89 45 14             	mov    %eax,0x14(%ebp)
  800bbc:	8b 45 14             	mov    0x14(%ebp),%eax
  800bbf:	83 e8 04             	sub    $0x4,%eax
  800bc2:	8b 30                	mov    (%eax),%esi
  800bc4:	85 f6                	test   %esi,%esi
  800bc6:	75 05                	jne    800bcd <vprintfmt+0x1a6>
				p = "(null)";
  800bc8:	be 91 39 80 00       	mov    $0x803991,%esi
			if (width > 0 && padc != '-')
  800bcd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bd1:	7e 6d                	jle    800c40 <vprintfmt+0x219>
  800bd3:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800bd7:	74 67                	je     800c40 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800bd9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bdc:	83 ec 08             	sub    $0x8,%esp
  800bdf:	50                   	push   %eax
  800be0:	56                   	push   %esi
  800be1:	e8 1e 03 00 00       	call   800f04 <strnlen>
  800be6:	83 c4 10             	add    $0x10,%esp
  800be9:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bec:	eb 16                	jmp    800c04 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bee:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bf2:	83 ec 08             	sub    $0x8,%esp
  800bf5:	ff 75 0c             	pushl  0xc(%ebp)
  800bf8:	50                   	push   %eax
  800bf9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfc:	ff d0                	call   *%eax
  800bfe:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800c01:	ff 4d e4             	decl   -0x1c(%ebp)
  800c04:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c08:	7f e4                	jg     800bee <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c0a:	eb 34                	jmp    800c40 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800c0c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800c10:	74 1c                	je     800c2e <vprintfmt+0x207>
  800c12:	83 fb 1f             	cmp    $0x1f,%ebx
  800c15:	7e 05                	jle    800c1c <vprintfmt+0x1f5>
  800c17:	83 fb 7e             	cmp    $0x7e,%ebx
  800c1a:	7e 12                	jle    800c2e <vprintfmt+0x207>
					putch('?', putdat);
  800c1c:	83 ec 08             	sub    $0x8,%esp
  800c1f:	ff 75 0c             	pushl  0xc(%ebp)
  800c22:	6a 3f                	push   $0x3f
  800c24:	8b 45 08             	mov    0x8(%ebp),%eax
  800c27:	ff d0                	call   *%eax
  800c29:	83 c4 10             	add    $0x10,%esp
  800c2c:	eb 0f                	jmp    800c3d <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c2e:	83 ec 08             	sub    $0x8,%esp
  800c31:	ff 75 0c             	pushl  0xc(%ebp)
  800c34:	53                   	push   %ebx
  800c35:	8b 45 08             	mov    0x8(%ebp),%eax
  800c38:	ff d0                	call   *%eax
  800c3a:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c3d:	ff 4d e4             	decl   -0x1c(%ebp)
  800c40:	89 f0                	mov    %esi,%eax
  800c42:	8d 70 01             	lea    0x1(%eax),%esi
  800c45:	8a 00                	mov    (%eax),%al
  800c47:	0f be d8             	movsbl %al,%ebx
  800c4a:	85 db                	test   %ebx,%ebx
  800c4c:	74 24                	je     800c72 <vprintfmt+0x24b>
  800c4e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c52:	78 b8                	js     800c0c <vprintfmt+0x1e5>
  800c54:	ff 4d e0             	decl   -0x20(%ebp)
  800c57:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c5b:	79 af                	jns    800c0c <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c5d:	eb 13                	jmp    800c72 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c5f:	83 ec 08             	sub    $0x8,%esp
  800c62:	ff 75 0c             	pushl  0xc(%ebp)
  800c65:	6a 20                	push   $0x20
  800c67:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6a:	ff d0                	call   *%eax
  800c6c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c6f:	ff 4d e4             	decl   -0x1c(%ebp)
  800c72:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c76:	7f e7                	jg     800c5f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c78:	e9 78 01 00 00       	jmp    800df5 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c7d:	83 ec 08             	sub    $0x8,%esp
  800c80:	ff 75 e8             	pushl  -0x18(%ebp)
  800c83:	8d 45 14             	lea    0x14(%ebp),%eax
  800c86:	50                   	push   %eax
  800c87:	e8 3c fd ff ff       	call   8009c8 <getint>
  800c8c:	83 c4 10             	add    $0x10,%esp
  800c8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c92:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c98:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c9b:	85 d2                	test   %edx,%edx
  800c9d:	79 23                	jns    800cc2 <vprintfmt+0x29b>
				putch('-', putdat);
  800c9f:	83 ec 08             	sub    $0x8,%esp
  800ca2:	ff 75 0c             	pushl  0xc(%ebp)
  800ca5:	6a 2d                	push   $0x2d
  800ca7:	8b 45 08             	mov    0x8(%ebp),%eax
  800caa:	ff d0                	call   *%eax
  800cac:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800caf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cb2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cb5:	f7 d8                	neg    %eax
  800cb7:	83 d2 00             	adc    $0x0,%edx
  800cba:	f7 da                	neg    %edx
  800cbc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cbf:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800cc2:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cc9:	e9 bc 00 00 00       	jmp    800d8a <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800cce:	83 ec 08             	sub    $0x8,%esp
  800cd1:	ff 75 e8             	pushl  -0x18(%ebp)
  800cd4:	8d 45 14             	lea    0x14(%ebp),%eax
  800cd7:	50                   	push   %eax
  800cd8:	e8 84 fc ff ff       	call   800961 <getuint>
  800cdd:	83 c4 10             	add    $0x10,%esp
  800ce0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ce6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ced:	e9 98 00 00 00       	jmp    800d8a <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cf2:	83 ec 08             	sub    $0x8,%esp
  800cf5:	ff 75 0c             	pushl  0xc(%ebp)
  800cf8:	6a 58                	push   $0x58
  800cfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfd:	ff d0                	call   *%eax
  800cff:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d02:	83 ec 08             	sub    $0x8,%esp
  800d05:	ff 75 0c             	pushl  0xc(%ebp)
  800d08:	6a 58                	push   $0x58
  800d0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0d:	ff d0                	call   *%eax
  800d0f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800d12:	83 ec 08             	sub    $0x8,%esp
  800d15:	ff 75 0c             	pushl  0xc(%ebp)
  800d18:	6a 58                	push   $0x58
  800d1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1d:	ff d0                	call   *%eax
  800d1f:	83 c4 10             	add    $0x10,%esp
			break;
  800d22:	e9 ce 00 00 00       	jmp    800df5 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d27:	83 ec 08             	sub    $0x8,%esp
  800d2a:	ff 75 0c             	pushl  0xc(%ebp)
  800d2d:	6a 30                	push   $0x30
  800d2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d32:	ff d0                	call   *%eax
  800d34:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d37:	83 ec 08             	sub    $0x8,%esp
  800d3a:	ff 75 0c             	pushl  0xc(%ebp)
  800d3d:	6a 78                	push   $0x78
  800d3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d42:	ff d0                	call   *%eax
  800d44:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d47:	8b 45 14             	mov    0x14(%ebp),%eax
  800d4a:	83 c0 04             	add    $0x4,%eax
  800d4d:	89 45 14             	mov    %eax,0x14(%ebp)
  800d50:	8b 45 14             	mov    0x14(%ebp),%eax
  800d53:	83 e8 04             	sub    $0x4,%eax
  800d56:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d58:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d5b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d62:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d69:	eb 1f                	jmp    800d8a <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d6b:	83 ec 08             	sub    $0x8,%esp
  800d6e:	ff 75 e8             	pushl  -0x18(%ebp)
  800d71:	8d 45 14             	lea    0x14(%ebp),%eax
  800d74:	50                   	push   %eax
  800d75:	e8 e7 fb ff ff       	call   800961 <getuint>
  800d7a:	83 c4 10             	add    $0x10,%esp
  800d7d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d80:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d83:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d8a:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d8e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d91:	83 ec 04             	sub    $0x4,%esp
  800d94:	52                   	push   %edx
  800d95:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d98:	50                   	push   %eax
  800d99:	ff 75 f4             	pushl  -0xc(%ebp)
  800d9c:	ff 75 f0             	pushl  -0x10(%ebp)
  800d9f:	ff 75 0c             	pushl  0xc(%ebp)
  800da2:	ff 75 08             	pushl  0x8(%ebp)
  800da5:	e8 00 fb ff ff       	call   8008aa <printnum>
  800daa:	83 c4 20             	add    $0x20,%esp
			break;
  800dad:	eb 46                	jmp    800df5 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800daf:	83 ec 08             	sub    $0x8,%esp
  800db2:	ff 75 0c             	pushl  0xc(%ebp)
  800db5:	53                   	push   %ebx
  800db6:	8b 45 08             	mov    0x8(%ebp),%eax
  800db9:	ff d0                	call   *%eax
  800dbb:	83 c4 10             	add    $0x10,%esp
			break;
  800dbe:	eb 35                	jmp    800df5 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800dc0:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800dc7:	eb 2c                	jmp    800df5 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800dc9:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800dd0:	eb 23                	jmp    800df5 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800dd2:	83 ec 08             	sub    $0x8,%esp
  800dd5:	ff 75 0c             	pushl  0xc(%ebp)
  800dd8:	6a 25                	push   $0x25
  800dda:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddd:	ff d0                	call   *%eax
  800ddf:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800de2:	ff 4d 10             	decl   0x10(%ebp)
  800de5:	eb 03                	jmp    800dea <vprintfmt+0x3c3>
  800de7:	ff 4d 10             	decl   0x10(%ebp)
  800dea:	8b 45 10             	mov    0x10(%ebp),%eax
  800ded:	48                   	dec    %eax
  800dee:	8a 00                	mov    (%eax),%al
  800df0:	3c 25                	cmp    $0x25,%al
  800df2:	75 f3                	jne    800de7 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800df4:	90                   	nop
		}
	}
  800df5:	e9 35 fc ff ff       	jmp    800a2f <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800dfa:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800dfb:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800dfe:	5b                   	pop    %ebx
  800dff:	5e                   	pop    %esi
  800e00:	5d                   	pop    %ebp
  800e01:	c3                   	ret    

00800e02 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800e02:	55                   	push   %ebp
  800e03:	89 e5                	mov    %esp,%ebp
  800e05:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800e08:	8d 45 10             	lea    0x10(%ebp),%eax
  800e0b:	83 c0 04             	add    $0x4,%eax
  800e0e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800e11:	8b 45 10             	mov    0x10(%ebp),%eax
  800e14:	ff 75 f4             	pushl  -0xc(%ebp)
  800e17:	50                   	push   %eax
  800e18:	ff 75 0c             	pushl  0xc(%ebp)
  800e1b:	ff 75 08             	pushl  0x8(%ebp)
  800e1e:	e8 04 fc ff ff       	call   800a27 <vprintfmt>
  800e23:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e26:	90                   	nop
  800e27:	c9                   	leave  
  800e28:	c3                   	ret    

00800e29 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e29:	55                   	push   %ebp
  800e2a:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e2f:	8b 40 08             	mov    0x8(%eax),%eax
  800e32:	8d 50 01             	lea    0x1(%eax),%edx
  800e35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e38:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3e:	8b 10                	mov    (%eax),%edx
  800e40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e43:	8b 40 04             	mov    0x4(%eax),%eax
  800e46:	39 c2                	cmp    %eax,%edx
  800e48:	73 12                	jae    800e5c <sprintputch+0x33>
		*b->buf++ = ch;
  800e4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4d:	8b 00                	mov    (%eax),%eax
  800e4f:	8d 48 01             	lea    0x1(%eax),%ecx
  800e52:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e55:	89 0a                	mov    %ecx,(%edx)
  800e57:	8b 55 08             	mov    0x8(%ebp),%edx
  800e5a:	88 10                	mov    %dl,(%eax)
}
  800e5c:	90                   	nop
  800e5d:	5d                   	pop    %ebp
  800e5e:	c3                   	ret    

00800e5f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e5f:	55                   	push   %ebp
  800e60:	89 e5                	mov    %esp,%ebp
  800e62:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e65:	8b 45 08             	mov    0x8(%ebp),%eax
  800e68:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e71:	8b 45 08             	mov    0x8(%ebp),%eax
  800e74:	01 d0                	add    %edx,%eax
  800e76:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e79:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e80:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e84:	74 06                	je     800e8c <vsnprintf+0x2d>
  800e86:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e8a:	7f 07                	jg     800e93 <vsnprintf+0x34>
		return -E_INVAL;
  800e8c:	b8 03 00 00 00       	mov    $0x3,%eax
  800e91:	eb 20                	jmp    800eb3 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e93:	ff 75 14             	pushl  0x14(%ebp)
  800e96:	ff 75 10             	pushl  0x10(%ebp)
  800e99:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e9c:	50                   	push   %eax
  800e9d:	68 29 0e 80 00       	push   $0x800e29
  800ea2:	e8 80 fb ff ff       	call   800a27 <vprintfmt>
  800ea7:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800eaa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ead:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800eb0:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800eb3:	c9                   	leave  
  800eb4:	c3                   	ret    

00800eb5 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800eb5:	55                   	push   %ebp
  800eb6:	89 e5                	mov    %esp,%ebp
  800eb8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ebb:	8d 45 10             	lea    0x10(%ebp),%eax
  800ebe:	83 c0 04             	add    $0x4,%eax
  800ec1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ec4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec7:	ff 75 f4             	pushl  -0xc(%ebp)
  800eca:	50                   	push   %eax
  800ecb:	ff 75 0c             	pushl  0xc(%ebp)
  800ece:	ff 75 08             	pushl  0x8(%ebp)
  800ed1:	e8 89 ff ff ff       	call   800e5f <vsnprintf>
  800ed6:	83 c4 10             	add    $0x10,%esp
  800ed9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800edc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800edf:	c9                   	leave  
  800ee0:	c3                   	ret    

00800ee1 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ee1:	55                   	push   %ebp
  800ee2:	89 e5                	mov    %esp,%ebp
  800ee4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ee7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800eee:	eb 06                	jmp    800ef6 <strlen+0x15>
		n++;
  800ef0:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ef3:	ff 45 08             	incl   0x8(%ebp)
  800ef6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef9:	8a 00                	mov    (%eax),%al
  800efb:	84 c0                	test   %al,%al
  800efd:	75 f1                	jne    800ef0 <strlen+0xf>
		n++;
	return n;
  800eff:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f02:	c9                   	leave  
  800f03:	c3                   	ret    

00800f04 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800f04:	55                   	push   %ebp
  800f05:	89 e5                	mov    %esp,%ebp
  800f07:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f0a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f11:	eb 09                	jmp    800f1c <strnlen+0x18>
		n++;
  800f13:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800f16:	ff 45 08             	incl   0x8(%ebp)
  800f19:	ff 4d 0c             	decl   0xc(%ebp)
  800f1c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f20:	74 09                	je     800f2b <strnlen+0x27>
  800f22:	8b 45 08             	mov    0x8(%ebp),%eax
  800f25:	8a 00                	mov    (%eax),%al
  800f27:	84 c0                	test   %al,%al
  800f29:	75 e8                	jne    800f13 <strnlen+0xf>
		n++;
	return n;
  800f2b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f2e:	c9                   	leave  
  800f2f:	c3                   	ret    

00800f30 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f30:	55                   	push   %ebp
  800f31:	89 e5                	mov    %esp,%ebp
  800f33:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f36:	8b 45 08             	mov    0x8(%ebp),%eax
  800f39:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f3c:	90                   	nop
  800f3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f40:	8d 50 01             	lea    0x1(%eax),%edx
  800f43:	89 55 08             	mov    %edx,0x8(%ebp)
  800f46:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f49:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f4c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f4f:	8a 12                	mov    (%edx),%dl
  800f51:	88 10                	mov    %dl,(%eax)
  800f53:	8a 00                	mov    (%eax),%al
  800f55:	84 c0                	test   %al,%al
  800f57:	75 e4                	jne    800f3d <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f59:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f5c:	c9                   	leave  
  800f5d:	c3                   	ret    

00800f5e <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f5e:	55                   	push   %ebp
  800f5f:	89 e5                	mov    %esp,%ebp
  800f61:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f64:	8b 45 08             	mov    0x8(%ebp),%eax
  800f67:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f6a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f71:	eb 1f                	jmp    800f92 <strncpy+0x34>
		*dst++ = *src;
  800f73:	8b 45 08             	mov    0x8(%ebp),%eax
  800f76:	8d 50 01             	lea    0x1(%eax),%edx
  800f79:	89 55 08             	mov    %edx,0x8(%ebp)
  800f7c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f7f:	8a 12                	mov    (%edx),%dl
  800f81:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f83:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f86:	8a 00                	mov    (%eax),%al
  800f88:	84 c0                	test   %al,%al
  800f8a:	74 03                	je     800f8f <strncpy+0x31>
			src++;
  800f8c:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f8f:	ff 45 fc             	incl   -0x4(%ebp)
  800f92:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f95:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f98:	72 d9                	jb     800f73 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f9a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f9d:	c9                   	leave  
  800f9e:	c3                   	ret    

00800f9f <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f9f:	55                   	push   %ebp
  800fa0:	89 e5                	mov    %esp,%ebp
  800fa2:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800fa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800fab:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800faf:	74 30                	je     800fe1 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800fb1:	eb 16                	jmp    800fc9 <strlcpy+0x2a>
			*dst++ = *src++;
  800fb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb6:	8d 50 01             	lea    0x1(%eax),%edx
  800fb9:	89 55 08             	mov    %edx,0x8(%ebp)
  800fbc:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fbf:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fc2:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fc5:	8a 12                	mov    (%edx),%dl
  800fc7:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fc9:	ff 4d 10             	decl   0x10(%ebp)
  800fcc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fd0:	74 09                	je     800fdb <strlcpy+0x3c>
  800fd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd5:	8a 00                	mov    (%eax),%al
  800fd7:	84 c0                	test   %al,%al
  800fd9:	75 d8                	jne    800fb3 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fde:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fe1:	8b 55 08             	mov    0x8(%ebp),%edx
  800fe4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fe7:	29 c2                	sub    %eax,%edx
  800fe9:	89 d0                	mov    %edx,%eax
}
  800feb:	c9                   	leave  
  800fec:	c3                   	ret    

00800fed <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fed:	55                   	push   %ebp
  800fee:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ff0:	eb 06                	jmp    800ff8 <strcmp+0xb>
		p++, q++;
  800ff2:	ff 45 08             	incl   0x8(%ebp)
  800ff5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ff8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffb:	8a 00                	mov    (%eax),%al
  800ffd:	84 c0                	test   %al,%al
  800fff:	74 0e                	je     80100f <strcmp+0x22>
  801001:	8b 45 08             	mov    0x8(%ebp),%eax
  801004:	8a 10                	mov    (%eax),%dl
  801006:	8b 45 0c             	mov    0xc(%ebp),%eax
  801009:	8a 00                	mov    (%eax),%al
  80100b:	38 c2                	cmp    %al,%dl
  80100d:	74 e3                	je     800ff2 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80100f:	8b 45 08             	mov    0x8(%ebp),%eax
  801012:	8a 00                	mov    (%eax),%al
  801014:	0f b6 d0             	movzbl %al,%edx
  801017:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101a:	8a 00                	mov    (%eax),%al
  80101c:	0f b6 c0             	movzbl %al,%eax
  80101f:	29 c2                	sub    %eax,%edx
  801021:	89 d0                	mov    %edx,%eax
}
  801023:	5d                   	pop    %ebp
  801024:	c3                   	ret    

00801025 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801025:	55                   	push   %ebp
  801026:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801028:	eb 09                	jmp    801033 <strncmp+0xe>
		n--, p++, q++;
  80102a:	ff 4d 10             	decl   0x10(%ebp)
  80102d:	ff 45 08             	incl   0x8(%ebp)
  801030:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801033:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801037:	74 17                	je     801050 <strncmp+0x2b>
  801039:	8b 45 08             	mov    0x8(%ebp),%eax
  80103c:	8a 00                	mov    (%eax),%al
  80103e:	84 c0                	test   %al,%al
  801040:	74 0e                	je     801050 <strncmp+0x2b>
  801042:	8b 45 08             	mov    0x8(%ebp),%eax
  801045:	8a 10                	mov    (%eax),%dl
  801047:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104a:	8a 00                	mov    (%eax),%al
  80104c:	38 c2                	cmp    %al,%dl
  80104e:	74 da                	je     80102a <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801050:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801054:	75 07                	jne    80105d <strncmp+0x38>
		return 0;
  801056:	b8 00 00 00 00       	mov    $0x0,%eax
  80105b:	eb 14                	jmp    801071 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80105d:	8b 45 08             	mov    0x8(%ebp),%eax
  801060:	8a 00                	mov    (%eax),%al
  801062:	0f b6 d0             	movzbl %al,%edx
  801065:	8b 45 0c             	mov    0xc(%ebp),%eax
  801068:	8a 00                	mov    (%eax),%al
  80106a:	0f b6 c0             	movzbl %al,%eax
  80106d:	29 c2                	sub    %eax,%edx
  80106f:	89 d0                	mov    %edx,%eax
}
  801071:	5d                   	pop    %ebp
  801072:	c3                   	ret    

00801073 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801073:	55                   	push   %ebp
  801074:	89 e5                	mov    %esp,%ebp
  801076:	83 ec 04             	sub    $0x4,%esp
  801079:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80107f:	eb 12                	jmp    801093 <strchr+0x20>
		if (*s == c)
  801081:	8b 45 08             	mov    0x8(%ebp),%eax
  801084:	8a 00                	mov    (%eax),%al
  801086:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801089:	75 05                	jne    801090 <strchr+0x1d>
			return (char *) s;
  80108b:	8b 45 08             	mov    0x8(%ebp),%eax
  80108e:	eb 11                	jmp    8010a1 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801090:	ff 45 08             	incl   0x8(%ebp)
  801093:	8b 45 08             	mov    0x8(%ebp),%eax
  801096:	8a 00                	mov    (%eax),%al
  801098:	84 c0                	test   %al,%al
  80109a:	75 e5                	jne    801081 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80109c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010a1:	c9                   	leave  
  8010a2:	c3                   	ret    

008010a3 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8010a3:	55                   	push   %ebp
  8010a4:	89 e5                	mov    %esp,%ebp
  8010a6:	83 ec 04             	sub    $0x4,%esp
  8010a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8010af:	eb 0d                	jmp    8010be <strfind+0x1b>
		if (*s == c)
  8010b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b4:	8a 00                	mov    (%eax),%al
  8010b6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8010b9:	74 0e                	je     8010c9 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8010bb:	ff 45 08             	incl   0x8(%ebp)
  8010be:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c1:	8a 00                	mov    (%eax),%al
  8010c3:	84 c0                	test   %al,%al
  8010c5:	75 ea                	jne    8010b1 <strfind+0xe>
  8010c7:	eb 01                	jmp    8010ca <strfind+0x27>
		if (*s == c)
			break;
  8010c9:	90                   	nop
	return (char *) s;
  8010ca:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010cd:	c9                   	leave  
  8010ce:	c3                   	ret    

008010cf <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010cf:	55                   	push   %ebp
  8010d0:	89 e5                	mov    %esp,%ebp
  8010d2:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010db:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010df:	76 63                	jbe    801144 <memset+0x75>
		uint64 data_block = c;
  8010e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e4:	99                   	cltd   
  8010e5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010e8:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f1:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010f5:	c1 e0 08             	shl    $0x8,%eax
  8010f8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010fb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801101:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801104:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801108:	c1 e0 10             	shl    $0x10,%eax
  80110b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80110e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801111:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801114:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801117:	89 c2                	mov    %eax,%edx
  801119:	b8 00 00 00 00       	mov    $0x0,%eax
  80111e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801121:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801124:	eb 18                	jmp    80113e <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801126:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801129:	8d 41 08             	lea    0x8(%ecx),%eax
  80112c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80112f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801132:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801135:	89 01                	mov    %eax,(%ecx)
  801137:	89 51 04             	mov    %edx,0x4(%ecx)
  80113a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80113e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801142:	77 e2                	ja     801126 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801144:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801148:	74 23                	je     80116d <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80114a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80114d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801150:	eb 0e                	jmp    801160 <memset+0x91>
			*p8++ = (uint8)c;
  801152:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801155:	8d 50 01             	lea    0x1(%eax),%edx
  801158:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80115b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80115e:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801160:	8b 45 10             	mov    0x10(%ebp),%eax
  801163:	8d 50 ff             	lea    -0x1(%eax),%edx
  801166:	89 55 10             	mov    %edx,0x10(%ebp)
  801169:	85 c0                	test   %eax,%eax
  80116b:	75 e5                	jne    801152 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80116d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801170:	c9                   	leave  
  801171:	c3                   	ret    

00801172 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801172:	55                   	push   %ebp
  801173:	89 e5                	mov    %esp,%ebp
  801175:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801178:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
  801181:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801184:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801188:	76 24                	jbe    8011ae <memcpy+0x3c>
		while(n >= 8){
  80118a:	eb 1c                	jmp    8011a8 <memcpy+0x36>
			*d64 = *s64;
  80118c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80118f:	8b 50 04             	mov    0x4(%eax),%edx
  801192:	8b 00                	mov    (%eax),%eax
  801194:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801197:	89 01                	mov    %eax,(%ecx)
  801199:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80119c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8011a0:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8011a4:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8011a8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8011ac:	77 de                	ja     80118c <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8011ae:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011b2:	74 31                	je     8011e5 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8011b4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8011ba:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011c0:	eb 16                	jmp    8011d8 <memcpy+0x66>
			*d8++ = *s8++;
  8011c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011c5:	8d 50 01             	lea    0x1(%eax),%edx
  8011c8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011cb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011ce:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011d1:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011d4:	8a 12                	mov    (%edx),%dl
  8011d6:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011db:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011de:	89 55 10             	mov    %edx,0x10(%ebp)
  8011e1:	85 c0                	test   %eax,%eax
  8011e3:	75 dd                	jne    8011c2 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011e5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011e8:	c9                   	leave  
  8011e9:	c3                   	ret    

008011ea <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011ea:	55                   	push   %ebp
  8011eb:	89 e5                	mov    %esp,%ebp
  8011ed:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011f3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011fc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ff:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801202:	73 50                	jae    801254 <memmove+0x6a>
  801204:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801207:	8b 45 10             	mov    0x10(%ebp),%eax
  80120a:	01 d0                	add    %edx,%eax
  80120c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80120f:	76 43                	jbe    801254 <memmove+0x6a>
		s += n;
  801211:	8b 45 10             	mov    0x10(%ebp),%eax
  801214:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801217:	8b 45 10             	mov    0x10(%ebp),%eax
  80121a:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80121d:	eb 10                	jmp    80122f <memmove+0x45>
			*--d = *--s;
  80121f:	ff 4d f8             	decl   -0x8(%ebp)
  801222:	ff 4d fc             	decl   -0x4(%ebp)
  801225:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801228:	8a 10                	mov    (%eax),%dl
  80122a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80122d:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80122f:	8b 45 10             	mov    0x10(%ebp),%eax
  801232:	8d 50 ff             	lea    -0x1(%eax),%edx
  801235:	89 55 10             	mov    %edx,0x10(%ebp)
  801238:	85 c0                	test   %eax,%eax
  80123a:	75 e3                	jne    80121f <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80123c:	eb 23                	jmp    801261 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80123e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801241:	8d 50 01             	lea    0x1(%eax),%edx
  801244:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801247:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80124a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80124d:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801250:	8a 12                	mov    (%edx),%dl
  801252:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801254:	8b 45 10             	mov    0x10(%ebp),%eax
  801257:	8d 50 ff             	lea    -0x1(%eax),%edx
  80125a:	89 55 10             	mov    %edx,0x10(%ebp)
  80125d:	85 c0                	test   %eax,%eax
  80125f:	75 dd                	jne    80123e <memmove+0x54>
			*d++ = *s++;

	return dst;
  801261:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801264:	c9                   	leave  
  801265:	c3                   	ret    

00801266 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801266:	55                   	push   %ebp
  801267:	89 e5                	mov    %esp,%ebp
  801269:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
  80126f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801272:	8b 45 0c             	mov    0xc(%ebp),%eax
  801275:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801278:	eb 2a                	jmp    8012a4 <memcmp+0x3e>
		if (*s1 != *s2)
  80127a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80127d:	8a 10                	mov    (%eax),%dl
  80127f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801282:	8a 00                	mov    (%eax),%al
  801284:	38 c2                	cmp    %al,%dl
  801286:	74 16                	je     80129e <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801288:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80128b:	8a 00                	mov    (%eax),%al
  80128d:	0f b6 d0             	movzbl %al,%edx
  801290:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801293:	8a 00                	mov    (%eax),%al
  801295:	0f b6 c0             	movzbl %al,%eax
  801298:	29 c2                	sub    %eax,%edx
  80129a:	89 d0                	mov    %edx,%eax
  80129c:	eb 18                	jmp    8012b6 <memcmp+0x50>
		s1++, s2++;
  80129e:	ff 45 fc             	incl   -0x4(%ebp)
  8012a1:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8012a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8012a7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012aa:	89 55 10             	mov    %edx,0x10(%ebp)
  8012ad:	85 c0                	test   %eax,%eax
  8012af:	75 c9                	jne    80127a <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8012b1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8012b6:	c9                   	leave  
  8012b7:	c3                   	ret    

008012b8 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8012b8:	55                   	push   %ebp
  8012b9:	89 e5                	mov    %esp,%ebp
  8012bb:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012be:	8b 55 08             	mov    0x8(%ebp),%edx
  8012c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c4:	01 d0                	add    %edx,%eax
  8012c6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012c9:	eb 15                	jmp    8012e0 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ce:	8a 00                	mov    (%eax),%al
  8012d0:	0f b6 d0             	movzbl %al,%edx
  8012d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d6:	0f b6 c0             	movzbl %al,%eax
  8012d9:	39 c2                	cmp    %eax,%edx
  8012db:	74 0d                	je     8012ea <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012dd:	ff 45 08             	incl   0x8(%ebp)
  8012e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012e6:	72 e3                	jb     8012cb <memfind+0x13>
  8012e8:	eb 01                	jmp    8012eb <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012ea:	90                   	nop
	return (void *) s;
  8012eb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012ee:	c9                   	leave  
  8012ef:	c3                   	ret    

008012f0 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012f0:	55                   	push   %ebp
  8012f1:	89 e5                	mov    %esp,%ebp
  8012f3:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012f6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012fd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801304:	eb 03                	jmp    801309 <strtol+0x19>
		s++;
  801306:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801309:	8b 45 08             	mov    0x8(%ebp),%eax
  80130c:	8a 00                	mov    (%eax),%al
  80130e:	3c 20                	cmp    $0x20,%al
  801310:	74 f4                	je     801306 <strtol+0x16>
  801312:	8b 45 08             	mov    0x8(%ebp),%eax
  801315:	8a 00                	mov    (%eax),%al
  801317:	3c 09                	cmp    $0x9,%al
  801319:	74 eb                	je     801306 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80131b:	8b 45 08             	mov    0x8(%ebp),%eax
  80131e:	8a 00                	mov    (%eax),%al
  801320:	3c 2b                	cmp    $0x2b,%al
  801322:	75 05                	jne    801329 <strtol+0x39>
		s++;
  801324:	ff 45 08             	incl   0x8(%ebp)
  801327:	eb 13                	jmp    80133c <strtol+0x4c>
	else if (*s == '-')
  801329:	8b 45 08             	mov    0x8(%ebp),%eax
  80132c:	8a 00                	mov    (%eax),%al
  80132e:	3c 2d                	cmp    $0x2d,%al
  801330:	75 0a                	jne    80133c <strtol+0x4c>
		s++, neg = 1;
  801332:	ff 45 08             	incl   0x8(%ebp)
  801335:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80133c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801340:	74 06                	je     801348 <strtol+0x58>
  801342:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801346:	75 20                	jne    801368 <strtol+0x78>
  801348:	8b 45 08             	mov    0x8(%ebp),%eax
  80134b:	8a 00                	mov    (%eax),%al
  80134d:	3c 30                	cmp    $0x30,%al
  80134f:	75 17                	jne    801368 <strtol+0x78>
  801351:	8b 45 08             	mov    0x8(%ebp),%eax
  801354:	40                   	inc    %eax
  801355:	8a 00                	mov    (%eax),%al
  801357:	3c 78                	cmp    $0x78,%al
  801359:	75 0d                	jne    801368 <strtol+0x78>
		s += 2, base = 16;
  80135b:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80135f:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801366:	eb 28                	jmp    801390 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801368:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80136c:	75 15                	jne    801383 <strtol+0x93>
  80136e:	8b 45 08             	mov    0x8(%ebp),%eax
  801371:	8a 00                	mov    (%eax),%al
  801373:	3c 30                	cmp    $0x30,%al
  801375:	75 0c                	jne    801383 <strtol+0x93>
		s++, base = 8;
  801377:	ff 45 08             	incl   0x8(%ebp)
  80137a:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801381:	eb 0d                	jmp    801390 <strtol+0xa0>
	else if (base == 0)
  801383:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801387:	75 07                	jne    801390 <strtol+0xa0>
		base = 10;
  801389:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801390:	8b 45 08             	mov    0x8(%ebp),%eax
  801393:	8a 00                	mov    (%eax),%al
  801395:	3c 2f                	cmp    $0x2f,%al
  801397:	7e 19                	jle    8013b2 <strtol+0xc2>
  801399:	8b 45 08             	mov    0x8(%ebp),%eax
  80139c:	8a 00                	mov    (%eax),%al
  80139e:	3c 39                	cmp    $0x39,%al
  8013a0:	7f 10                	jg     8013b2 <strtol+0xc2>
			dig = *s - '0';
  8013a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a5:	8a 00                	mov    (%eax),%al
  8013a7:	0f be c0             	movsbl %al,%eax
  8013aa:	83 e8 30             	sub    $0x30,%eax
  8013ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013b0:	eb 42                	jmp    8013f4 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8013b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b5:	8a 00                	mov    (%eax),%al
  8013b7:	3c 60                	cmp    $0x60,%al
  8013b9:	7e 19                	jle    8013d4 <strtol+0xe4>
  8013bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013be:	8a 00                	mov    (%eax),%al
  8013c0:	3c 7a                	cmp    $0x7a,%al
  8013c2:	7f 10                	jg     8013d4 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c7:	8a 00                	mov    (%eax),%al
  8013c9:	0f be c0             	movsbl %al,%eax
  8013cc:	83 e8 57             	sub    $0x57,%eax
  8013cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013d2:	eb 20                	jmp    8013f4 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d7:	8a 00                	mov    (%eax),%al
  8013d9:	3c 40                	cmp    $0x40,%al
  8013db:	7e 39                	jle    801416 <strtol+0x126>
  8013dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e0:	8a 00                	mov    (%eax),%al
  8013e2:	3c 5a                	cmp    $0x5a,%al
  8013e4:	7f 30                	jg     801416 <strtol+0x126>
			dig = *s - 'A' + 10;
  8013e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e9:	8a 00                	mov    (%eax),%al
  8013eb:	0f be c0             	movsbl %al,%eax
  8013ee:	83 e8 37             	sub    $0x37,%eax
  8013f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013f7:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013fa:	7d 19                	jge    801415 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013fc:	ff 45 08             	incl   0x8(%ebp)
  8013ff:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801402:	0f af 45 10          	imul   0x10(%ebp),%eax
  801406:	89 c2                	mov    %eax,%edx
  801408:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80140b:	01 d0                	add    %edx,%eax
  80140d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801410:	e9 7b ff ff ff       	jmp    801390 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801415:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801416:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80141a:	74 08                	je     801424 <strtol+0x134>
		*endptr = (char *) s;
  80141c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141f:	8b 55 08             	mov    0x8(%ebp),%edx
  801422:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801424:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801428:	74 07                	je     801431 <strtol+0x141>
  80142a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80142d:	f7 d8                	neg    %eax
  80142f:	eb 03                	jmp    801434 <strtol+0x144>
  801431:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801434:	c9                   	leave  
  801435:	c3                   	ret    

00801436 <ltostr>:

void
ltostr(long value, char *str)
{
  801436:	55                   	push   %ebp
  801437:	89 e5                	mov    %esp,%ebp
  801439:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80143c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801443:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80144a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80144e:	79 13                	jns    801463 <ltostr+0x2d>
	{
		neg = 1;
  801450:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801457:	8b 45 0c             	mov    0xc(%ebp),%eax
  80145a:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80145d:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801460:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801463:	8b 45 08             	mov    0x8(%ebp),%eax
  801466:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80146b:	99                   	cltd   
  80146c:	f7 f9                	idiv   %ecx
  80146e:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801471:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801474:	8d 50 01             	lea    0x1(%eax),%edx
  801477:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80147a:	89 c2                	mov    %eax,%edx
  80147c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147f:	01 d0                	add    %edx,%eax
  801481:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801484:	83 c2 30             	add    $0x30,%edx
  801487:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801489:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80148c:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801491:	f7 e9                	imul   %ecx
  801493:	c1 fa 02             	sar    $0x2,%edx
  801496:	89 c8                	mov    %ecx,%eax
  801498:	c1 f8 1f             	sar    $0x1f,%eax
  80149b:	29 c2                	sub    %eax,%edx
  80149d:	89 d0                	mov    %edx,%eax
  80149f:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8014a2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014a6:	75 bb                	jne    801463 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8014a8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8014af:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014b2:	48                   	dec    %eax
  8014b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8014b6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8014ba:	74 3d                	je     8014f9 <ltostr+0xc3>
		start = 1 ;
  8014bc:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014c3:	eb 34                	jmp    8014f9 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014c5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014cb:	01 d0                	add    %edx,%eax
  8014cd:	8a 00                	mov    (%eax),%al
  8014cf:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014d2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d8:	01 c2                	add    %eax,%edx
  8014da:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e0:	01 c8                	add    %ecx,%eax
  8014e2:	8a 00                	mov    (%eax),%al
  8014e4:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014e6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ec:	01 c2                	add    %eax,%edx
  8014ee:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014f1:	88 02                	mov    %al,(%edx)
		start++ ;
  8014f3:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014f6:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014fc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014ff:	7c c4                	jl     8014c5 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801501:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801504:	8b 45 0c             	mov    0xc(%ebp),%eax
  801507:	01 d0                	add    %edx,%eax
  801509:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80150c:	90                   	nop
  80150d:	c9                   	leave  
  80150e:	c3                   	ret    

0080150f <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80150f:	55                   	push   %ebp
  801510:	89 e5                	mov    %esp,%ebp
  801512:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801515:	ff 75 08             	pushl  0x8(%ebp)
  801518:	e8 c4 f9 ff ff       	call   800ee1 <strlen>
  80151d:	83 c4 04             	add    $0x4,%esp
  801520:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801523:	ff 75 0c             	pushl  0xc(%ebp)
  801526:	e8 b6 f9 ff ff       	call   800ee1 <strlen>
  80152b:	83 c4 04             	add    $0x4,%esp
  80152e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801531:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801538:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80153f:	eb 17                	jmp    801558 <strcconcat+0x49>
		final[s] = str1[s] ;
  801541:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801544:	8b 45 10             	mov    0x10(%ebp),%eax
  801547:	01 c2                	add    %eax,%edx
  801549:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80154c:	8b 45 08             	mov    0x8(%ebp),%eax
  80154f:	01 c8                	add    %ecx,%eax
  801551:	8a 00                	mov    (%eax),%al
  801553:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801555:	ff 45 fc             	incl   -0x4(%ebp)
  801558:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80155b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80155e:	7c e1                	jl     801541 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801560:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801567:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80156e:	eb 1f                	jmp    80158f <strcconcat+0x80>
		final[s++] = str2[i] ;
  801570:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801573:	8d 50 01             	lea    0x1(%eax),%edx
  801576:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801579:	89 c2                	mov    %eax,%edx
  80157b:	8b 45 10             	mov    0x10(%ebp),%eax
  80157e:	01 c2                	add    %eax,%edx
  801580:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801583:	8b 45 0c             	mov    0xc(%ebp),%eax
  801586:	01 c8                	add    %ecx,%eax
  801588:	8a 00                	mov    (%eax),%al
  80158a:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80158c:	ff 45 f8             	incl   -0x8(%ebp)
  80158f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801592:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801595:	7c d9                	jl     801570 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801597:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80159a:	8b 45 10             	mov    0x10(%ebp),%eax
  80159d:	01 d0                	add    %edx,%eax
  80159f:	c6 00 00             	movb   $0x0,(%eax)
}
  8015a2:	90                   	nop
  8015a3:	c9                   	leave  
  8015a4:	c3                   	ret    

008015a5 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8015a5:	55                   	push   %ebp
  8015a6:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8015a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8015ab:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8015b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8015b4:	8b 00                	mov    (%eax),%eax
  8015b6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c0:	01 d0                	add    %edx,%eax
  8015c2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015c8:	eb 0c                	jmp    8015d6 <strsplit+0x31>
			*string++ = 0;
  8015ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8015cd:	8d 50 01             	lea    0x1(%eax),%edx
  8015d0:	89 55 08             	mov    %edx,0x8(%ebp)
  8015d3:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d9:	8a 00                	mov    (%eax),%al
  8015db:	84 c0                	test   %al,%al
  8015dd:	74 18                	je     8015f7 <strsplit+0x52>
  8015df:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e2:	8a 00                	mov    (%eax),%al
  8015e4:	0f be c0             	movsbl %al,%eax
  8015e7:	50                   	push   %eax
  8015e8:	ff 75 0c             	pushl  0xc(%ebp)
  8015eb:	e8 83 fa ff ff       	call   801073 <strchr>
  8015f0:	83 c4 08             	add    $0x8,%esp
  8015f3:	85 c0                	test   %eax,%eax
  8015f5:	75 d3                	jne    8015ca <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fa:	8a 00                	mov    (%eax),%al
  8015fc:	84 c0                	test   %al,%al
  8015fe:	74 5a                	je     80165a <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801600:	8b 45 14             	mov    0x14(%ebp),%eax
  801603:	8b 00                	mov    (%eax),%eax
  801605:	83 f8 0f             	cmp    $0xf,%eax
  801608:	75 07                	jne    801611 <strsplit+0x6c>
		{
			return 0;
  80160a:	b8 00 00 00 00       	mov    $0x0,%eax
  80160f:	eb 66                	jmp    801677 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801611:	8b 45 14             	mov    0x14(%ebp),%eax
  801614:	8b 00                	mov    (%eax),%eax
  801616:	8d 48 01             	lea    0x1(%eax),%ecx
  801619:	8b 55 14             	mov    0x14(%ebp),%edx
  80161c:	89 0a                	mov    %ecx,(%edx)
  80161e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801625:	8b 45 10             	mov    0x10(%ebp),%eax
  801628:	01 c2                	add    %eax,%edx
  80162a:	8b 45 08             	mov    0x8(%ebp),%eax
  80162d:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80162f:	eb 03                	jmp    801634 <strsplit+0x8f>
			string++;
  801631:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801634:	8b 45 08             	mov    0x8(%ebp),%eax
  801637:	8a 00                	mov    (%eax),%al
  801639:	84 c0                	test   %al,%al
  80163b:	74 8b                	je     8015c8 <strsplit+0x23>
  80163d:	8b 45 08             	mov    0x8(%ebp),%eax
  801640:	8a 00                	mov    (%eax),%al
  801642:	0f be c0             	movsbl %al,%eax
  801645:	50                   	push   %eax
  801646:	ff 75 0c             	pushl  0xc(%ebp)
  801649:	e8 25 fa ff ff       	call   801073 <strchr>
  80164e:	83 c4 08             	add    $0x8,%esp
  801651:	85 c0                	test   %eax,%eax
  801653:	74 dc                	je     801631 <strsplit+0x8c>
			string++;
	}
  801655:	e9 6e ff ff ff       	jmp    8015c8 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80165a:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80165b:	8b 45 14             	mov    0x14(%ebp),%eax
  80165e:	8b 00                	mov    (%eax),%eax
  801660:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801667:	8b 45 10             	mov    0x10(%ebp),%eax
  80166a:	01 d0                	add    %edx,%eax
  80166c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801672:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801677:	c9                   	leave  
  801678:	c3                   	ret    

00801679 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801679:	55                   	push   %ebp
  80167a:	89 e5                	mov    %esp,%ebp
  80167c:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80167f:	8b 45 08             	mov    0x8(%ebp),%eax
  801682:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801685:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80168c:	eb 4a                	jmp    8016d8 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80168e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801691:	8b 45 08             	mov    0x8(%ebp),%eax
  801694:	01 c2                	add    %eax,%edx
  801696:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801699:	8b 45 0c             	mov    0xc(%ebp),%eax
  80169c:	01 c8                	add    %ecx,%eax
  80169e:	8a 00                	mov    (%eax),%al
  8016a0:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8016a2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a8:	01 d0                	add    %edx,%eax
  8016aa:	8a 00                	mov    (%eax),%al
  8016ac:	3c 40                	cmp    $0x40,%al
  8016ae:	7e 25                	jle    8016d5 <str2lower+0x5c>
  8016b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b6:	01 d0                	add    %edx,%eax
  8016b8:	8a 00                	mov    (%eax),%al
  8016ba:	3c 5a                	cmp    $0x5a,%al
  8016bc:	7f 17                	jg     8016d5 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016be:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c4:	01 d0                	add    %edx,%eax
  8016c6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016c9:	8b 55 08             	mov    0x8(%ebp),%edx
  8016cc:	01 ca                	add    %ecx,%edx
  8016ce:	8a 12                	mov    (%edx),%dl
  8016d0:	83 c2 20             	add    $0x20,%edx
  8016d3:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016d5:	ff 45 fc             	incl   -0x4(%ebp)
  8016d8:	ff 75 0c             	pushl  0xc(%ebp)
  8016db:	e8 01 f8 ff ff       	call   800ee1 <strlen>
  8016e0:	83 c4 04             	add    $0x4,%esp
  8016e3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016e6:	7f a6                	jg     80168e <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016eb:	c9                   	leave  
  8016ec:	c3                   	ret    

008016ed <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8016ed:	55                   	push   %ebp
  8016ee:	89 e5                	mov    %esp,%ebp
  8016f0:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8016f3:	a1 10 40 80 00       	mov    0x804010,%eax
  8016f8:	85 c0                	test   %eax,%eax
  8016fa:	74 2d                	je     801729 <uheap_init+0x3c>
	{
		buddy_init();
  8016fc:	e8 3c 0d 00 00       	call   80243d <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801701:	e8 e6 0b 00 00       	call   8022ec <sys_get_uheap_strategy>
  801706:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  80170b:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801712:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801715:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  80171c:	00 00 80 
		__firstTimeFlag = 0;
  80171f:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801726:	00 00 00 
	}
}
  801729:	90                   	nop
  80172a:	c9                   	leave  
  80172b:	c3                   	ret    

0080172c <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  80172c:	55                   	push   %ebp
  80172d:	89 e5                	mov    %esp,%ebp
  80172f:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801732:	8b 45 08             	mov    0x8(%ebp),%eax
  801735:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801738:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80173b:	05 00 00 00 80       	add    $0x80000000,%eax
  801740:	c1 e8 0c             	shr    $0xc,%eax
  801743:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801746:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801749:	c9                   	leave  
  80174a:	c3                   	ret    

0080174b <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80174b:	55                   	push   %ebp
  80174c:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  80174e:	8b 45 08             	mov    0x8(%ebp),%eax
  801751:	05 00 00 08 00       	add    $0x80000,%eax
  801756:	c1 e0 0c             	shl    $0xc,%eax
}
  801759:	5d                   	pop    %ebp
  80175a:	c3                   	ret    

0080175b <uremgap>:

void uremgap(uint32 curgap)
{
  80175b:	55                   	push   %ebp
  80175c:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  80175e:	8b 45 08             	mov    0x8(%ebp),%eax
  801761:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801768:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80176d:	74 1d                	je     80178c <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  80176f:	8b 45 08             	mov    0x8(%ebp),%eax
  801772:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801779:	8b 55 08             	mov    0x8(%ebp),%edx
  80177c:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801783:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  80178a:	eb 0f                	jmp    80179b <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80178c:	8b 45 08             	mov    0x8(%ebp),%eax
  80178f:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801796:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80179b:	8b 45 08             	mov    0x8(%ebp),%eax
  80179e:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8017a5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8017aa:	74 1d                	je     8017c9 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  8017ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8017af:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8017b6:	8b 55 08             	mov    0x8(%ebp),%edx
  8017b9:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  8017c0:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  8017c7:	eb 0f                	jmp    8017d8 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8017c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cc:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8017d3:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8017d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017db:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  8017e2:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8017e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e9:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  8017f0:	00 00 00 a0 
}
  8017f4:	90                   	nop
  8017f5:	5d                   	pop    %ebp
  8017f6:	c3                   	ret    

008017f7 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8017f7:	55                   	push   %ebp
  8017f8:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8017fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017fd:	8b 55 08             	mov    0x8(%ebp),%edx
  801800:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  801807:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80180e:	75 1a                	jne    80182a <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801810:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801816:	8b 45 0c             	mov    0xc(%ebp),%eax
  801819:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  801820:	8b 45 0c             	mov    0xc(%ebp),%eax
  801823:	a3 08 40 80 00       	mov    %eax,0x804008
  801828:	eb 21                	jmp    80184b <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80182a:	8b 45 08             	mov    0x8(%ebp),%eax
  80182d:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801834:	8b 45 0c             	mov    0xc(%ebp),%eax
  801837:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  80183e:	8b 45 08             	mov    0x8(%ebp),%eax
  801841:	8b 55 0c             	mov    0xc(%ebp),%edx
  801844:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80184b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80184e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801855:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80185a:	74 16                	je     801872 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80185c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80185f:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801866:	8b 55 0c             	mov    0xc(%ebp),%edx
  801869:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  801870:	eb 08                	jmp    80187a <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801872:	8b 45 0c             	mov    0xc(%ebp),%eax
  801875:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  80187a:	90                   	nop
  80187b:	5d                   	pop    %ebp
  80187c:	c3                   	ret    

0080187d <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80187d:	55                   	push   %ebp
  80187e:	89 e5                	mov    %esp,%ebp
  801880:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801883:	83 ec 0c             	sub    $0xc,%esp
  801886:	68 00 10 00 00       	push   $0x1000
  80188b:	e8 6a 00 00 00       	call   8018fa <malloc>
  801890:	83 c4 10             	add    $0x10,%esp
  801893:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801896:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80189a:	75 07                	jne    8018a3 <create_buddy_space+0x26>
  80189c:	b8 00 00 00 00       	mov    $0x0,%eax
  8018a1:	eb 22                	jmp    8018c5 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  8018a3:	83 ec 0c             	sub    $0xc,%esp
  8018a6:	ff 75 f4             	pushl  -0xc(%ebp)
  8018a9:	e8 7e fe ff ff       	call   80172c <ugetindex>
  8018ae:	83 c4 10             	add    $0x10,%esp
  8018b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  8018b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b7:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  8018be:	01 00 00 00 
	return va;
  8018c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8018c5:	c9                   	leave  
  8018c6:	c3                   	ret    

008018c7 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8018c7:	55                   	push   %ebp
  8018c8:	89 e5                	mov    %esp,%ebp
  8018ca:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8018cd:	ff 75 08             	pushl  0x8(%ebp)
  8018d0:	e8 57 fe ff ff       	call   80172c <ugetindex>
  8018d5:	83 c4 04             	add    $0x4,%esp
  8018d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8018db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018de:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  8018e5:	00 00 00 00 
	free(va);
  8018e9:	83 ec 0c             	sub    $0xc,%esp
  8018ec:	ff 75 08             	pushl  0x8(%ebp)
  8018ef:	e8 50 02 00 00       	call   801b44 <free>
  8018f4:	83 c4 10             	add    $0x10,%esp
}
  8018f7:	90                   	nop
  8018f8:	c9                   	leave  
  8018f9:	c3                   	ret    

008018fa <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8018fa:	55                   	push   %ebp
  8018fb:	89 e5                	mov    %esp,%ebp
  8018fd:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801900:	e8 e8 fd ff ff       	call   8016ed <uheap_init>
	if (size == 0) return NULL ;
  801905:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801909:	75 0a                	jne    801915 <malloc+0x1b>
  80190b:	b8 00 00 00 00       	mov    $0x0,%eax
  801910:	e9 2d 02 00 00       	jmp    801b42 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801915:	8b 45 08             	mov    0x8(%ebp),%eax
  801918:	83 c0 0a             	add    $0xa,%eax
  80191b:	3d 00 08 00 00       	cmp    $0x800,%eax
  801920:	77 13                	ja     801935 <malloc+0x3b>
  801922:	83 ec 0c             	sub    $0xc,%esp
  801925:	ff 75 08             	pushl  0x8(%ebp)
  801928:	e8 ca 0b 00 00       	call   8024f7 <alloc_block>
  80192d:	83 c4 10             	add    $0x10,%esp
  801930:	e9 0d 02 00 00       	jmp    801b42 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801935:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80193c:	8b 55 08             	mov    0x8(%ebp),%edx
  80193f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801942:	01 d0                	add    %edx,%eax
  801944:	48                   	dec    %eax
  801945:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801948:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80194b:	ba 00 00 00 00       	mov    $0x0,%edx
  801950:	f7 75 ec             	divl   -0x14(%ebp)
  801953:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801956:	29 d0                	sub    %edx,%eax
  801958:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80195b:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801962:	76 0a                	jbe    80196e <malloc+0x74>
  801964:	b8 00 00 00 00       	mov    $0x0,%eax
  801969:	e9 d4 01 00 00       	jmp    801b42 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80196e:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801975:	a1 08 40 80 00       	mov    0x804008,%eax
  80197a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80197d:	eb 4b                	jmp    8019ca <malloc+0xd0>
	{
		if(usz[cur] == size){
  80197f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801982:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801989:	3b 45 08             	cmp    0x8(%ebp),%eax
  80198c:	75 08                	jne    801996 <malloc+0x9c>
			mx = cur;
  80198e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801991:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801994:	eb 3d                	jmp    8019d3 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801996:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80199d:	74 18                	je     8019b7 <malloc+0xbd>
  80199f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019a2:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8019a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019ac:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019b3:	39 c2                	cmp    %eax,%edx
  8019b5:	73 06                	jae    8019bd <malloc+0xc3>
  8019b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8019bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019c0:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8019c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019ca:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8019d1:	75 ac                	jne    80197f <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8019d3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8019da:	0f 84 a3 00 00 00    	je     801a83 <malloc+0x189>
  8019e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019e3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019ea:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019ed:	0f 86 90 00 00 00    	jbe    801a83 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8019f3:	83 ec 0c             	sub    $0xc,%esp
  8019f6:	ff 75 f0             	pushl  -0x10(%ebp)
  8019f9:	e8 4d fd ff ff       	call   80174b <ugetaddr>
  8019fe:	83 c4 10             	add    $0x10,%esp
  801a01:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801a04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a07:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a0e:	2b 45 08             	sub    0x8(%ebp),%eax
  801a11:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801a14:	8b 45 08             	mov    0x8(%ebp),%eax
  801a17:	c1 e8 0c             	shr    $0xc,%eax
  801a1a:	89 c2                	mov    %eax,%edx
  801a1c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a1f:	01 d0                	add    %edx,%eax
  801a21:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801a24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a27:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801a2e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801a31:	83 ec 0c             	sub    $0xc,%esp
  801a34:	ff 75 f0             	pushl  -0x10(%ebp)
  801a37:	e8 1f fd ff ff       	call   80175b <uremgap>
  801a3c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801a3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a42:	8b 55 08             	mov    0x8(%ebp),%edx
  801a45:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  801a4c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a4f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a52:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  801a59:	83 ec 08             	sub    $0x8,%esp
  801a5c:	ff 75 dc             	pushl  -0x24(%ebp)
  801a5f:	ff 75 d8             	pushl  -0x28(%ebp)
  801a62:	e8 90 fd ff ff       	call   8017f7 <uaddgap>
  801a67:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801a6a:	83 ec 08             	sub    $0x8,%esp
  801a6d:	ff 75 08             	pushl  0x8(%ebp)
  801a70:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a73:	e8 a9 09 00 00       	call   802421 <sys_allocate_user_mem>
  801a78:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a7b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801a7e:	e9 bf 00 00 00       	jmp    801b42 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801a83:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801a8a:	74 51                	je     801add <malloc+0x1e3>
  801a8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a8f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a96:	3b 45 08             	cmp    0x8(%ebp),%eax
  801a99:	75 42                	jne    801add <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801a9b:	83 ec 0c             	sub    $0xc,%esp
  801a9e:	ff 75 f0             	pushl  -0x10(%ebp)
  801aa1:	e8 a5 fc ff ff       	call   80174b <ugetaddr>
  801aa6:	83 c4 10             	add    $0x10,%esp
  801aa9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801aac:	83 ec 0c             	sub    $0xc,%esp
  801aaf:	ff 75 f0             	pushl  -0x10(%ebp)
  801ab2:	e8 a4 fc ff ff       	call   80175b <uremgap>
  801ab7:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801aba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801abd:	8b 55 08             	mov    0x8(%ebp),%edx
  801ac0:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801ac7:	83 ec 08             	sub    $0x8,%esp
  801aca:	ff 75 08             	pushl  0x8(%ebp)
  801acd:	ff 75 d4             	pushl  -0x2c(%ebp)
  801ad0:	e8 4c 09 00 00       	call   802421 <sys_allocate_user_mem>
  801ad5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801ad8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801adb:	eb 65                	jmp    801b42 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801add:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801ae2:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801ae7:	29 c2                	sub    %eax,%edx
  801ae9:	89 d0                	mov    %edx,%eax
  801aeb:	3b 45 08             	cmp    0x8(%ebp),%eax
  801aee:	73 07                	jae    801af7 <malloc+0x1fd>
  801af0:	b8 00 00 00 00       	mov    $0x0,%eax
  801af5:	eb 4b                	jmp    801b42 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801af7:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801afc:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801aff:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801b02:	83 ec 0c             	sub    $0xc,%esp
  801b05:	50                   	push   %eax
  801b06:	e8 21 fc ff ff       	call   80172c <ugetindex>
  801b0b:	83 c4 10             	add    $0x10,%esp
  801b0e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801b11:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801b14:	8b 55 08             	mov    0x8(%ebp),%edx
  801b17:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801b1e:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801b24:	8b 45 08             	mov    0x8(%ebp),%eax
  801b27:	01 d0                	add    %edx,%eax
  801b29:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801b2e:	83 ec 08             	sub    $0x8,%esp
  801b31:	ff 75 08             	pushl  0x8(%ebp)
  801b34:	ff 75 d0             	pushl  -0x30(%ebp)
  801b37:	e8 e5 08 00 00       	call   802421 <sys_allocate_user_mem>
  801b3c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801b3f:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801b42:	c9                   	leave  
  801b43:	c3                   	ret    

00801b44 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801b44:	55                   	push   %ebp
  801b45:	89 e5                	mov    %esp,%ebp
  801b47:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801b4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801b50:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b53:	85 c0                	test   %eax,%eax
  801b55:	0f 89 fd 01 00 00    	jns    801d58 <free+0x214>
  801b5b:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801b60:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801b63:	0f 83 ef 01 00 00    	jae    801d58 <free+0x214>
  801b69:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b6d:	0f 84 e5 01 00 00    	je     801d58 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801b73:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b76:	50                   	push   %eax
  801b77:	e8 b0 fb ff ff       	call   80172c <ugetindex>
  801b7c:	83 c4 04             	add    $0x4,%esp
  801b7f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801b82:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b85:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801b8c:	85 c0                	test   %eax,%eax
  801b8e:	74 13                	je     801ba3 <free+0x5f>
		free_block(virtual_address);
  801b90:	83 ec 0c             	sub    $0xc,%esp
  801b93:	ff 75 08             	pushl  0x8(%ebp)
  801b96:	e8 12 0e 00 00       	call   8029ad <free_block>
  801b9b:	83 c4 10             	add    $0x10,%esp
		return;
  801b9e:	e9 b9 01 00 00       	jmp    801d5c <free+0x218>
	}
	uint32 size = usz[index];
  801ba3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ba6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bad:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801bb0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bb3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801bb6:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801bbd:	a1 08 40 80 00       	mov    0x804008,%eax
  801bc2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801bc5:	eb 1b                	jmp    801be2 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801bc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bca:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801bcd:	73 1e                	jae    801bed <free+0xa9>
  801bcf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bd2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801bd5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bd8:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801bdf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801be2:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801be9:	75 dc                	jne    801bc7 <free+0x83>
  801beb:	eb 01                	jmp    801bee <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801bed:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801bee:	83 ec 08             	sub    $0x8,%esp
  801bf1:	ff 75 e0             	pushl  -0x20(%ebp)
  801bf4:	ff 75 f0             	pushl  -0x10(%ebp)
  801bf7:	e8 fb fb ff ff       	call   8017f7 <uaddgap>
  801bfc:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801bff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c02:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801c09:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801c0c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c0f:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801c16:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801c19:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801c20:	74 55                	je     801c77 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801c22:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c25:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c2c:	c1 e8 0c             	shr    $0xc,%eax
  801c2f:	89 c2                	mov    %eax,%edx
  801c31:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c34:	01 d0                	add    %edx,%eax
  801c36:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801c39:	75 3c                	jne    801c77 <free+0x133>
			usz[cur] += usz[nxt];
  801c3b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c3e:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801c45:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c48:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c4f:	01 c2                	add    %eax,%edx
  801c51:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c54:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801c5b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c5e:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c65:	00 00 00 00 
			uremgap(nxt);
  801c69:	83 ec 0c             	sub    $0xc,%esp
  801c6c:	ff 75 dc             	pushl  -0x24(%ebp)
  801c6f:	e8 e7 fa ff ff       	call   80175b <uremgap>
  801c74:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801c77:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801c7e:	74 5b                	je     801cdb <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801c80:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c83:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c8a:	c1 e8 0c             	shr    $0xc,%eax
  801c8d:	89 c2                	mov    %eax,%edx
  801c8f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c92:	01 d0                	add    %edx,%eax
  801c94:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801c97:	75 42                	jne    801cdb <free+0x197>
			usz[prv] += usz[cur];
  801c99:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c9c:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801ca3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ca6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801cad:	01 c2                	add    %eax,%edx
  801caf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cb2:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801cb9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cbc:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801cc3:	00 00 00 00 
			uremgap(cur);
  801cc7:	83 ec 0c             	sub    $0xc,%esp
  801cca:	ff 75 e0             	pushl  -0x20(%ebp)
  801ccd:	e8 89 fa ff ff       	call   80175b <uremgap>
  801cd2:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801cd5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cd8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801cdb:	83 ec 08             	sub    $0x8,%esp
  801cde:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ce1:	ff 75 ec             	pushl  -0x14(%ebp)
  801ce4:	e8 1c 07 00 00       	call   802405 <sys_free_user_mem>
  801ce9:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801cec:	eb 5c                	jmp    801d4a <free+0x206>
		uint32 tmp = ULastGap;
  801cee:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801cf3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801cf6:	83 ec 0c             	sub    $0xc,%esp
  801cf9:	ff 75 d4             	pushl  -0x2c(%ebp)
  801cfc:	e8 4a fa ff ff       	call   80174b <ugetaddr>
  801d01:	83 c4 10             	add    $0x10,%esp
  801d04:	89 c2                	mov    %eax,%edx
  801d06:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d09:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d10:	01 c2                	add    %eax,%edx
  801d12:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801d17:	39 c2                	cmp    %eax,%edx
  801d19:	75 40                	jne    801d5b <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801d1b:	83 ec 0c             	sub    $0xc,%esp
  801d1e:	ff 75 d4             	pushl  -0x2c(%ebp)
  801d21:	e8 25 fa ff ff       	call   80174b <ugetaddr>
  801d26:	83 c4 10             	add    $0x10,%esp
  801d29:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801d2e:	83 ec 0c             	sub    $0xc,%esp
  801d31:	ff 75 d4             	pushl  -0x2c(%ebp)
  801d34:	e8 22 fa ff ff       	call   80175b <uremgap>
  801d39:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801d3c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d3f:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801d46:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801d4a:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801d4f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d54:	75 98                	jne    801cee <free+0x1aa>
  801d56:	eb 04                	jmp    801d5c <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801d58:	90                   	nop
  801d59:	eb 01                	jmp    801d5c <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801d5b:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801d5c:	c9                   	leave  
  801d5d:	c3                   	ret    

00801d5e <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801d5e:	55                   	push   %ebp
  801d5f:	89 e5                	mov    %esp,%ebp
  801d61:	83 ec 38             	sub    $0x38,%esp
  801d64:	8b 45 10             	mov    0x10(%ebp),%eax
  801d67:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d6a:	e8 7e f9 ff ff       	call   8016ed <uheap_init>
	if (size == 0) return NULL ;
  801d6f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d73:	75 0a                	jne    801d7f <smalloc+0x21>
  801d75:	b8 00 00 00 00       	mov    $0x0,%eax
  801d7a:	e9 87 00 00 00       	jmp    801e06 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801d7f:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801d86:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d8c:	01 d0                	add    %edx,%eax
  801d8e:	48                   	dec    %eax
  801d8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801d92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d95:	ba 00 00 00 00       	mov    $0x0,%edx
  801d9a:	f7 75 f4             	divl   -0xc(%ebp)
  801d9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801da0:	29 d0                	sub    %edx,%eax
  801da2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801da5:	83 ec 0c             	sub    $0xc,%esp
  801da8:	ff 75 ec             	pushl  -0x14(%ebp)
  801dab:	e8 4a fb ff ff       	call   8018fa <malloc>
  801db0:	83 c4 10             	add    $0x10,%esp
  801db3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801db6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801dba:	75 07                	jne    801dc3 <smalloc+0x65>
  801dbc:	b8 00 00 00 00       	mov    $0x0,%eax
  801dc1:	eb 43                	jmp    801e06 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801dc3:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801dc7:	ff 75 e8             	pushl  -0x18(%ebp)
  801dca:	50                   	push   %eax
  801dcb:	ff 75 0c             	pushl  0xc(%ebp)
  801dce:	ff 75 08             	pushl  0x8(%ebp)
  801dd1:	e8 eb 02 00 00       	call   8020c1 <sys_create_shared_object>
  801dd6:	83 c4 10             	add    $0x10,%esp
  801dd9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801ddc:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801de0:	74 0c                	je     801dee <smalloc+0x90>
  801de2:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801de6:	74 06                	je     801dee <smalloc+0x90>
  801de8:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801dec:	75 15                	jne    801e03 <smalloc+0xa5>
		free(va);
  801dee:	83 ec 0c             	sub    $0xc,%esp
  801df1:	ff 75 e8             	pushl  -0x18(%ebp)
  801df4:	e8 4b fd ff ff       	call   801b44 <free>
  801df9:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801dfc:	b8 00 00 00 00       	mov    $0x0,%eax
  801e01:	eb 03                	jmp    801e06 <smalloc+0xa8>
	}
	return va;
  801e03:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801e06:	c9                   	leave  
  801e07:	c3                   	ret    

00801e08 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801e08:	55                   	push   %ebp
  801e09:	89 e5                	mov    %esp,%ebp
  801e0b:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e0e:	e8 da f8 ff ff       	call   8016ed <uheap_init>
	//==============================================================
	int size = 0;
  801e13:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801e1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801e1d:	83 ec 04             	sub    $0x4,%esp
  801e20:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801e23:	52                   	push   %edx
  801e24:	ff 75 0c             	pushl  0xc(%ebp)
  801e27:	50                   	push   %eax
  801e28:	e8 be 02 00 00       	call   8020eb <sys_get_share_info>
  801e2d:	83 c4 10             	add    $0x10,%esp
  801e30:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801e33:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801e37:	75 07                	jne    801e40 <sget+0x38>
  801e39:	b8 00 00 00 00       	mov    $0x0,%eax
  801e3e:	eb 6b                	jmp    801eab <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801e40:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801e47:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e4a:	89 c2                	mov    %eax,%edx
  801e4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e4f:	01 d0                	add    %edx,%eax
  801e51:	48                   	dec    %eax
  801e52:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801e55:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e58:	ba 00 00 00 00       	mov    $0x0,%edx
  801e5d:	f7 75 f0             	divl   -0x10(%ebp)
  801e60:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e63:	29 d0                	sub    %edx,%eax
  801e65:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801e68:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e6b:	83 ec 0c             	sub    $0xc,%esp
  801e6e:	50                   	push   %eax
  801e6f:	e8 86 fa ff ff       	call   8018fa <malloc>
  801e74:	83 c4 10             	add    $0x10,%esp
  801e77:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801e7a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801e7e:	75 07                	jne    801e87 <sget+0x7f>
  801e80:	b8 00 00 00 00       	mov    $0x0,%eax
  801e85:	eb 24                	jmp    801eab <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801e87:	83 ec 08             	sub    $0x8,%esp
  801e8a:	ff 75 e8             	pushl  -0x18(%ebp)
  801e8d:	ff 75 f4             	pushl  -0xc(%ebp)
  801e90:	e8 74 02 00 00       	call   802109 <sys_get_shared_object>
  801e95:	83 c4 10             	add    $0x10,%esp
  801e98:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801e9b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801e9f:	75 05                	jne    801ea6 <sget+0x9e>
  801ea1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ea4:	eb 05                	jmp    801eab <sget+0xa3>
	else return NULL;
  801ea6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801eab:	c9                   	leave  
  801eac:	c3                   	ret    

00801ead <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801ead:	55                   	push   %ebp
  801eae:	89 e5                	mov    %esp,%ebp
  801eb0:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801eb3:	83 ec 04             	sub    $0x4,%esp
  801eb6:	68 08 3b 80 00       	push   $0x803b08
  801ebb:	68 0f 01 00 00       	push   $0x10f
  801ec0:	68 2c 3b 80 00       	push   $0x803b2c
  801ec5:	e8 70 e6 ff ff       	call   80053a <_panic>

00801eca <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801eca:	55                   	push   %ebp
  801ecb:	89 e5                	mov    %esp,%ebp
  801ecd:	57                   	push   %edi
  801ece:	56                   	push   %esi
  801ecf:	53                   	push   %ebx
  801ed0:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801ed3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ed9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801edc:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801edf:	8b 7d 18             	mov    0x18(%ebp),%edi
  801ee2:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801ee5:	cd 30                	int    $0x30
  801ee7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801eea:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801eed:	83 c4 10             	add    $0x10,%esp
  801ef0:	5b                   	pop    %ebx
  801ef1:	5e                   	pop    %esi
  801ef2:	5f                   	pop    %edi
  801ef3:	5d                   	pop    %ebp
  801ef4:	c3                   	ret    

00801ef5 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801ef5:	55                   	push   %ebp
  801ef6:	89 e5                	mov    %esp,%ebp
  801ef8:	83 ec 04             	sub    $0x4,%esp
  801efb:	8b 45 10             	mov    0x10(%ebp),%eax
  801efe:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801f01:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f04:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f08:	8b 45 08             	mov    0x8(%ebp),%eax
  801f0b:	6a 00                	push   $0x0
  801f0d:	51                   	push   %ecx
  801f0e:	52                   	push   %edx
  801f0f:	ff 75 0c             	pushl  0xc(%ebp)
  801f12:	50                   	push   %eax
  801f13:	6a 00                	push   $0x0
  801f15:	e8 b0 ff ff ff       	call   801eca <syscall>
  801f1a:	83 c4 18             	add    $0x18,%esp
}
  801f1d:	90                   	nop
  801f1e:	c9                   	leave  
  801f1f:	c3                   	ret    

00801f20 <sys_cgetc>:

int
sys_cgetc(void)
{
  801f20:	55                   	push   %ebp
  801f21:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801f23:	6a 00                	push   $0x0
  801f25:	6a 00                	push   $0x0
  801f27:	6a 00                	push   $0x0
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	6a 02                	push   $0x2
  801f2f:	e8 96 ff ff ff       	call   801eca <syscall>
  801f34:	83 c4 18             	add    $0x18,%esp
}
  801f37:	c9                   	leave  
  801f38:	c3                   	ret    

00801f39 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801f39:	55                   	push   %ebp
  801f3a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801f3c:	6a 00                	push   $0x0
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 00                	push   $0x0
  801f42:	6a 00                	push   $0x0
  801f44:	6a 00                	push   $0x0
  801f46:	6a 03                	push   $0x3
  801f48:	e8 7d ff ff ff       	call   801eca <syscall>
  801f4d:	83 c4 18             	add    $0x18,%esp
}
  801f50:	90                   	nop
  801f51:	c9                   	leave  
  801f52:	c3                   	ret    

00801f53 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801f53:	55                   	push   %ebp
  801f54:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801f56:	6a 00                	push   $0x0
  801f58:	6a 00                	push   $0x0
  801f5a:	6a 00                	push   $0x0
  801f5c:	6a 00                	push   $0x0
  801f5e:	6a 00                	push   $0x0
  801f60:	6a 04                	push   $0x4
  801f62:	e8 63 ff ff ff       	call   801eca <syscall>
  801f67:	83 c4 18             	add    $0x18,%esp
}
  801f6a:	90                   	nop
  801f6b:	c9                   	leave  
  801f6c:	c3                   	ret    

00801f6d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801f6d:	55                   	push   %ebp
  801f6e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801f70:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f73:	8b 45 08             	mov    0x8(%ebp),%eax
  801f76:	6a 00                	push   $0x0
  801f78:	6a 00                	push   $0x0
  801f7a:	6a 00                	push   $0x0
  801f7c:	52                   	push   %edx
  801f7d:	50                   	push   %eax
  801f7e:	6a 08                	push   $0x8
  801f80:	e8 45 ff ff ff       	call   801eca <syscall>
  801f85:	83 c4 18             	add    $0x18,%esp
}
  801f88:	c9                   	leave  
  801f89:	c3                   	ret    

00801f8a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801f8a:	55                   	push   %ebp
  801f8b:	89 e5                	mov    %esp,%ebp
  801f8d:	56                   	push   %esi
  801f8e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801f8f:	8b 75 18             	mov    0x18(%ebp),%esi
  801f92:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f95:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f98:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9e:	56                   	push   %esi
  801f9f:	53                   	push   %ebx
  801fa0:	51                   	push   %ecx
  801fa1:	52                   	push   %edx
  801fa2:	50                   	push   %eax
  801fa3:	6a 09                	push   $0x9
  801fa5:	e8 20 ff ff ff       	call   801eca <syscall>
  801faa:	83 c4 18             	add    $0x18,%esp
}
  801fad:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801fb0:	5b                   	pop    %ebx
  801fb1:	5e                   	pop    %esi
  801fb2:	5d                   	pop    %ebp
  801fb3:	c3                   	ret    

00801fb4 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801fb4:	55                   	push   %ebp
  801fb5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801fb7:	6a 00                	push   $0x0
  801fb9:	6a 00                	push   $0x0
  801fbb:	6a 00                	push   $0x0
  801fbd:	6a 00                	push   $0x0
  801fbf:	ff 75 08             	pushl  0x8(%ebp)
  801fc2:	6a 0a                	push   $0xa
  801fc4:	e8 01 ff ff ff       	call   801eca <syscall>
  801fc9:	83 c4 18             	add    $0x18,%esp
}
  801fcc:	c9                   	leave  
  801fcd:	c3                   	ret    

00801fce <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801fce:	55                   	push   %ebp
  801fcf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801fd1:	6a 00                	push   $0x0
  801fd3:	6a 00                	push   $0x0
  801fd5:	6a 00                	push   $0x0
  801fd7:	ff 75 0c             	pushl  0xc(%ebp)
  801fda:	ff 75 08             	pushl  0x8(%ebp)
  801fdd:	6a 0b                	push   $0xb
  801fdf:	e8 e6 fe ff ff       	call   801eca <syscall>
  801fe4:	83 c4 18             	add    $0x18,%esp
}
  801fe7:	c9                   	leave  
  801fe8:	c3                   	ret    

00801fe9 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801fe9:	55                   	push   %ebp
  801fea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801fec:	6a 00                	push   $0x0
  801fee:	6a 00                	push   $0x0
  801ff0:	6a 00                	push   $0x0
  801ff2:	6a 00                	push   $0x0
  801ff4:	6a 00                	push   $0x0
  801ff6:	6a 0c                	push   $0xc
  801ff8:	e8 cd fe ff ff       	call   801eca <syscall>
  801ffd:	83 c4 18             	add    $0x18,%esp
}
  802000:	c9                   	leave  
  802001:	c3                   	ret    

00802002 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802002:	55                   	push   %ebp
  802003:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802005:	6a 00                	push   $0x0
  802007:	6a 00                	push   $0x0
  802009:	6a 00                	push   $0x0
  80200b:	6a 00                	push   $0x0
  80200d:	6a 00                	push   $0x0
  80200f:	6a 0d                	push   $0xd
  802011:	e8 b4 fe ff ff       	call   801eca <syscall>
  802016:	83 c4 18             	add    $0x18,%esp
}
  802019:	c9                   	leave  
  80201a:	c3                   	ret    

0080201b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80201b:	55                   	push   %ebp
  80201c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80201e:	6a 00                	push   $0x0
  802020:	6a 00                	push   $0x0
  802022:	6a 00                	push   $0x0
  802024:	6a 00                	push   $0x0
  802026:	6a 00                	push   $0x0
  802028:	6a 0e                	push   $0xe
  80202a:	e8 9b fe ff ff       	call   801eca <syscall>
  80202f:	83 c4 18             	add    $0x18,%esp
}
  802032:	c9                   	leave  
  802033:	c3                   	ret    

00802034 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802034:	55                   	push   %ebp
  802035:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802037:	6a 00                	push   $0x0
  802039:	6a 00                	push   $0x0
  80203b:	6a 00                	push   $0x0
  80203d:	6a 00                	push   $0x0
  80203f:	6a 00                	push   $0x0
  802041:	6a 0f                	push   $0xf
  802043:	e8 82 fe ff ff       	call   801eca <syscall>
  802048:	83 c4 18             	add    $0x18,%esp
}
  80204b:	c9                   	leave  
  80204c:	c3                   	ret    

0080204d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80204d:	55                   	push   %ebp
  80204e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802050:	6a 00                	push   $0x0
  802052:	6a 00                	push   $0x0
  802054:	6a 00                	push   $0x0
  802056:	6a 00                	push   $0x0
  802058:	ff 75 08             	pushl  0x8(%ebp)
  80205b:	6a 10                	push   $0x10
  80205d:	e8 68 fe ff ff       	call   801eca <syscall>
  802062:	83 c4 18             	add    $0x18,%esp
}
  802065:	c9                   	leave  
  802066:	c3                   	ret    

00802067 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802067:	55                   	push   %ebp
  802068:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80206a:	6a 00                	push   $0x0
  80206c:	6a 00                	push   $0x0
  80206e:	6a 00                	push   $0x0
  802070:	6a 00                	push   $0x0
  802072:	6a 00                	push   $0x0
  802074:	6a 11                	push   $0x11
  802076:	e8 4f fe ff ff       	call   801eca <syscall>
  80207b:	83 c4 18             	add    $0x18,%esp
}
  80207e:	90                   	nop
  80207f:	c9                   	leave  
  802080:	c3                   	ret    

00802081 <sys_cputc>:

void
sys_cputc(const char c)
{
  802081:	55                   	push   %ebp
  802082:	89 e5                	mov    %esp,%ebp
  802084:	83 ec 04             	sub    $0x4,%esp
  802087:	8b 45 08             	mov    0x8(%ebp),%eax
  80208a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80208d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802091:	6a 00                	push   $0x0
  802093:	6a 00                	push   $0x0
  802095:	6a 00                	push   $0x0
  802097:	6a 00                	push   $0x0
  802099:	50                   	push   %eax
  80209a:	6a 01                	push   $0x1
  80209c:	e8 29 fe ff ff       	call   801eca <syscall>
  8020a1:	83 c4 18             	add    $0x18,%esp
}
  8020a4:	90                   	nop
  8020a5:	c9                   	leave  
  8020a6:	c3                   	ret    

008020a7 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8020a7:	55                   	push   %ebp
  8020a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8020aa:	6a 00                	push   $0x0
  8020ac:	6a 00                	push   $0x0
  8020ae:	6a 00                	push   $0x0
  8020b0:	6a 00                	push   $0x0
  8020b2:	6a 00                	push   $0x0
  8020b4:	6a 14                	push   $0x14
  8020b6:	e8 0f fe ff ff       	call   801eca <syscall>
  8020bb:	83 c4 18             	add    $0x18,%esp
}
  8020be:	90                   	nop
  8020bf:	c9                   	leave  
  8020c0:	c3                   	ret    

008020c1 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8020c1:	55                   	push   %ebp
  8020c2:	89 e5                	mov    %esp,%ebp
  8020c4:	83 ec 04             	sub    $0x4,%esp
  8020c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8020ca:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8020cd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8020d0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8020d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d7:	6a 00                	push   $0x0
  8020d9:	51                   	push   %ecx
  8020da:	52                   	push   %edx
  8020db:	ff 75 0c             	pushl  0xc(%ebp)
  8020de:	50                   	push   %eax
  8020df:	6a 15                	push   $0x15
  8020e1:	e8 e4 fd ff ff       	call   801eca <syscall>
  8020e6:	83 c4 18             	add    $0x18,%esp
}
  8020e9:	c9                   	leave  
  8020ea:	c3                   	ret    

008020eb <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8020eb:	55                   	push   %ebp
  8020ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8020ee:	8b 55 10             	mov    0x10(%ebp),%edx
  8020f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020f4:	6a 00                	push   $0x0
  8020f6:	6a 00                	push   $0x0
  8020f8:	52                   	push   %edx
  8020f9:	50                   	push   %eax
  8020fa:	ff 75 08             	pushl  0x8(%ebp)
  8020fd:	6a 16                	push   $0x16
  8020ff:	e8 c6 fd ff ff       	call   801eca <syscall>
  802104:	83 c4 18             	add    $0x18,%esp
}
  802107:	c9                   	leave  
  802108:	c3                   	ret    

00802109 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802109:	55                   	push   %ebp
  80210a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80210c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80210f:	8b 45 08             	mov    0x8(%ebp),%eax
  802112:	6a 00                	push   $0x0
  802114:	6a 00                	push   $0x0
  802116:	6a 00                	push   $0x0
  802118:	52                   	push   %edx
  802119:	50                   	push   %eax
  80211a:	6a 17                	push   $0x17
  80211c:	e8 a9 fd ff ff       	call   801eca <syscall>
  802121:	83 c4 18             	add    $0x18,%esp
}
  802124:	c9                   	leave  
  802125:	c3                   	ret    

00802126 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802126:	55                   	push   %ebp
  802127:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802129:	8b 55 0c             	mov    0xc(%ebp),%edx
  80212c:	8b 45 08             	mov    0x8(%ebp),%eax
  80212f:	6a 00                	push   $0x0
  802131:	6a 00                	push   $0x0
  802133:	6a 00                	push   $0x0
  802135:	52                   	push   %edx
  802136:	50                   	push   %eax
  802137:	6a 18                	push   $0x18
  802139:	e8 8c fd ff ff       	call   801eca <syscall>
  80213e:	83 c4 18             	add    $0x18,%esp
}
  802141:	c9                   	leave  
  802142:	c3                   	ret    

00802143 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802143:	55                   	push   %ebp
  802144:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802146:	8b 45 08             	mov    0x8(%ebp),%eax
  802149:	6a 00                	push   $0x0
  80214b:	ff 75 14             	pushl  0x14(%ebp)
  80214e:	ff 75 10             	pushl  0x10(%ebp)
  802151:	ff 75 0c             	pushl  0xc(%ebp)
  802154:	50                   	push   %eax
  802155:	6a 19                	push   $0x19
  802157:	e8 6e fd ff ff       	call   801eca <syscall>
  80215c:	83 c4 18             	add    $0x18,%esp
}
  80215f:	c9                   	leave  
  802160:	c3                   	ret    

00802161 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802161:	55                   	push   %ebp
  802162:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802164:	8b 45 08             	mov    0x8(%ebp),%eax
  802167:	6a 00                	push   $0x0
  802169:	6a 00                	push   $0x0
  80216b:	6a 00                	push   $0x0
  80216d:	6a 00                	push   $0x0
  80216f:	50                   	push   %eax
  802170:	6a 1a                	push   $0x1a
  802172:	e8 53 fd ff ff       	call   801eca <syscall>
  802177:	83 c4 18             	add    $0x18,%esp
}
  80217a:	90                   	nop
  80217b:	c9                   	leave  
  80217c:	c3                   	ret    

0080217d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80217d:	55                   	push   %ebp
  80217e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802180:	8b 45 08             	mov    0x8(%ebp),%eax
  802183:	6a 00                	push   $0x0
  802185:	6a 00                	push   $0x0
  802187:	6a 00                	push   $0x0
  802189:	6a 00                	push   $0x0
  80218b:	50                   	push   %eax
  80218c:	6a 1b                	push   $0x1b
  80218e:	e8 37 fd ff ff       	call   801eca <syscall>
  802193:	83 c4 18             	add    $0x18,%esp
}
  802196:	c9                   	leave  
  802197:	c3                   	ret    

00802198 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802198:	55                   	push   %ebp
  802199:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80219b:	6a 00                	push   $0x0
  80219d:	6a 00                	push   $0x0
  80219f:	6a 00                	push   $0x0
  8021a1:	6a 00                	push   $0x0
  8021a3:	6a 00                	push   $0x0
  8021a5:	6a 05                	push   $0x5
  8021a7:	e8 1e fd ff ff       	call   801eca <syscall>
  8021ac:	83 c4 18             	add    $0x18,%esp
}
  8021af:	c9                   	leave  
  8021b0:	c3                   	ret    

008021b1 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8021b1:	55                   	push   %ebp
  8021b2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8021b4:	6a 00                	push   $0x0
  8021b6:	6a 00                	push   $0x0
  8021b8:	6a 00                	push   $0x0
  8021ba:	6a 00                	push   $0x0
  8021bc:	6a 00                	push   $0x0
  8021be:	6a 06                	push   $0x6
  8021c0:	e8 05 fd ff ff       	call   801eca <syscall>
  8021c5:	83 c4 18             	add    $0x18,%esp
}
  8021c8:	c9                   	leave  
  8021c9:	c3                   	ret    

008021ca <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8021ca:	55                   	push   %ebp
  8021cb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8021cd:	6a 00                	push   $0x0
  8021cf:	6a 00                	push   $0x0
  8021d1:	6a 00                	push   $0x0
  8021d3:	6a 00                	push   $0x0
  8021d5:	6a 00                	push   $0x0
  8021d7:	6a 07                	push   $0x7
  8021d9:	e8 ec fc ff ff       	call   801eca <syscall>
  8021de:	83 c4 18             	add    $0x18,%esp
}
  8021e1:	c9                   	leave  
  8021e2:	c3                   	ret    

008021e3 <sys_exit_env>:


void sys_exit_env(void)
{
  8021e3:	55                   	push   %ebp
  8021e4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8021e6:	6a 00                	push   $0x0
  8021e8:	6a 00                	push   $0x0
  8021ea:	6a 00                	push   $0x0
  8021ec:	6a 00                	push   $0x0
  8021ee:	6a 00                	push   $0x0
  8021f0:	6a 1c                	push   $0x1c
  8021f2:	e8 d3 fc ff ff       	call   801eca <syscall>
  8021f7:	83 c4 18             	add    $0x18,%esp
}
  8021fa:	90                   	nop
  8021fb:	c9                   	leave  
  8021fc:	c3                   	ret    

008021fd <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8021fd:	55                   	push   %ebp
  8021fe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802200:	6a 00                	push   $0x0
  802202:	6a 00                	push   $0x0
  802204:	ff 75 10             	pushl  0x10(%ebp)
  802207:	ff 75 0c             	pushl  0xc(%ebp)
  80220a:	ff 75 08             	pushl  0x8(%ebp)
  80220d:	6a 13                	push   $0x13
  80220f:	e8 b6 fc ff ff       	call   801eca <syscall>
  802214:	83 c4 18             	add    $0x18,%esp
	return ;
  802217:	90                   	nop
}
  802218:	c9                   	leave  
  802219:	c3                   	ret    

0080221a <sys_rcr2>:
uint32 sys_rcr2()
{
  80221a:	55                   	push   %ebp
  80221b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80221d:	6a 00                	push   $0x0
  80221f:	6a 00                	push   $0x0
  802221:	6a 00                	push   $0x0
  802223:	6a 00                	push   $0x0
  802225:	6a 00                	push   $0x0
  802227:	6a 1e                	push   $0x1e
  802229:	e8 9c fc ff ff       	call   801eca <syscall>
  80222e:	83 c4 18             	add    $0x18,%esp
}
  802231:	c9                   	leave  
  802232:	c3                   	ret    

00802233 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802233:	55                   	push   %ebp
  802234:	89 e5                	mov    %esp,%ebp
  802236:	83 ec 04             	sub    $0x4,%esp
  802239:	8b 45 08             	mov    0x8(%ebp),%eax
  80223c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80223f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802243:	6a 00                	push   $0x0
  802245:	6a 00                	push   $0x0
  802247:	6a 00                	push   $0x0
  802249:	6a 00                	push   $0x0
  80224b:	50                   	push   %eax
  80224c:	6a 1f                	push   $0x1f
  80224e:	e8 77 fc ff ff       	call   801eca <syscall>
  802253:	83 c4 18             	add    $0x18,%esp
	return ;
  802256:	90                   	nop
}
  802257:	c9                   	leave  
  802258:	c3                   	ret    

00802259 <rsttst>:
void rsttst()
{
  802259:	55                   	push   %ebp
  80225a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80225c:	6a 00                	push   $0x0
  80225e:	6a 00                	push   $0x0
  802260:	6a 00                	push   $0x0
  802262:	6a 00                	push   $0x0
  802264:	6a 00                	push   $0x0
  802266:	6a 21                	push   $0x21
  802268:	e8 5d fc ff ff       	call   801eca <syscall>
  80226d:	83 c4 18             	add    $0x18,%esp
	return ;
  802270:	90                   	nop
}
  802271:	c9                   	leave  
  802272:	c3                   	ret    

00802273 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802273:	55                   	push   %ebp
  802274:	89 e5                	mov    %esp,%ebp
  802276:	83 ec 04             	sub    $0x4,%esp
  802279:	8b 45 14             	mov    0x14(%ebp),%eax
  80227c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80227f:	8b 55 18             	mov    0x18(%ebp),%edx
  802282:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802286:	52                   	push   %edx
  802287:	50                   	push   %eax
  802288:	ff 75 10             	pushl  0x10(%ebp)
  80228b:	ff 75 0c             	pushl  0xc(%ebp)
  80228e:	ff 75 08             	pushl  0x8(%ebp)
  802291:	6a 20                	push   $0x20
  802293:	e8 32 fc ff ff       	call   801eca <syscall>
  802298:	83 c4 18             	add    $0x18,%esp
	return ;
  80229b:	90                   	nop
}
  80229c:	c9                   	leave  
  80229d:	c3                   	ret    

0080229e <chktst>:
void chktst(uint32 n)
{
  80229e:	55                   	push   %ebp
  80229f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8022a1:	6a 00                	push   $0x0
  8022a3:	6a 00                	push   $0x0
  8022a5:	6a 00                	push   $0x0
  8022a7:	6a 00                	push   $0x0
  8022a9:	ff 75 08             	pushl  0x8(%ebp)
  8022ac:	6a 22                	push   $0x22
  8022ae:	e8 17 fc ff ff       	call   801eca <syscall>
  8022b3:	83 c4 18             	add    $0x18,%esp
	return ;
  8022b6:	90                   	nop
}
  8022b7:	c9                   	leave  
  8022b8:	c3                   	ret    

008022b9 <inctst>:

void inctst()
{
  8022b9:	55                   	push   %ebp
  8022ba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8022bc:	6a 00                	push   $0x0
  8022be:	6a 00                	push   $0x0
  8022c0:	6a 00                	push   $0x0
  8022c2:	6a 00                	push   $0x0
  8022c4:	6a 00                	push   $0x0
  8022c6:	6a 23                	push   $0x23
  8022c8:	e8 fd fb ff ff       	call   801eca <syscall>
  8022cd:	83 c4 18             	add    $0x18,%esp
	return ;
  8022d0:	90                   	nop
}
  8022d1:	c9                   	leave  
  8022d2:	c3                   	ret    

008022d3 <gettst>:
uint32 gettst()
{
  8022d3:	55                   	push   %ebp
  8022d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8022d6:	6a 00                	push   $0x0
  8022d8:	6a 00                	push   $0x0
  8022da:	6a 00                	push   $0x0
  8022dc:	6a 00                	push   $0x0
  8022de:	6a 00                	push   $0x0
  8022e0:	6a 24                	push   $0x24
  8022e2:	e8 e3 fb ff ff       	call   801eca <syscall>
  8022e7:	83 c4 18             	add    $0x18,%esp
}
  8022ea:	c9                   	leave  
  8022eb:	c3                   	ret    

008022ec <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8022ec:	55                   	push   %ebp
  8022ed:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8022ef:	6a 00                	push   $0x0
  8022f1:	6a 00                	push   $0x0
  8022f3:	6a 00                	push   $0x0
  8022f5:	6a 00                	push   $0x0
  8022f7:	6a 00                	push   $0x0
  8022f9:	6a 25                	push   $0x25
  8022fb:	e8 ca fb ff ff       	call   801eca <syscall>
  802300:	83 c4 18             	add    $0x18,%esp
  802303:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802308:	a1 48 40 80 00       	mov    0x804048,%eax
}
  80230d:	c9                   	leave  
  80230e:	c3                   	ret    

0080230f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80230f:	55                   	push   %ebp
  802310:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802312:	8b 45 08             	mov    0x8(%ebp),%eax
  802315:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80231a:	6a 00                	push   $0x0
  80231c:	6a 00                	push   $0x0
  80231e:	6a 00                	push   $0x0
  802320:	6a 00                	push   $0x0
  802322:	ff 75 08             	pushl  0x8(%ebp)
  802325:	6a 26                	push   $0x26
  802327:	e8 9e fb ff ff       	call   801eca <syscall>
  80232c:	83 c4 18             	add    $0x18,%esp
	return ;
  80232f:	90                   	nop
}
  802330:	c9                   	leave  
  802331:	c3                   	ret    

00802332 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802332:	55                   	push   %ebp
  802333:	89 e5                	mov    %esp,%ebp
  802335:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802336:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802339:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80233c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80233f:	8b 45 08             	mov    0x8(%ebp),%eax
  802342:	6a 00                	push   $0x0
  802344:	53                   	push   %ebx
  802345:	51                   	push   %ecx
  802346:	52                   	push   %edx
  802347:	50                   	push   %eax
  802348:	6a 27                	push   $0x27
  80234a:	e8 7b fb ff ff       	call   801eca <syscall>
  80234f:	83 c4 18             	add    $0x18,%esp
}
  802352:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802355:	c9                   	leave  
  802356:	c3                   	ret    

00802357 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802357:	55                   	push   %ebp
  802358:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80235a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80235d:	8b 45 08             	mov    0x8(%ebp),%eax
  802360:	6a 00                	push   $0x0
  802362:	6a 00                	push   $0x0
  802364:	6a 00                	push   $0x0
  802366:	52                   	push   %edx
  802367:	50                   	push   %eax
  802368:	6a 28                	push   $0x28
  80236a:	e8 5b fb ff ff       	call   801eca <syscall>
  80236f:	83 c4 18             	add    $0x18,%esp
}
  802372:	c9                   	leave  
  802373:	c3                   	ret    

00802374 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802374:	55                   	push   %ebp
  802375:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802377:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80237a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80237d:	8b 45 08             	mov    0x8(%ebp),%eax
  802380:	6a 00                	push   $0x0
  802382:	51                   	push   %ecx
  802383:	ff 75 10             	pushl  0x10(%ebp)
  802386:	52                   	push   %edx
  802387:	50                   	push   %eax
  802388:	6a 29                	push   $0x29
  80238a:	e8 3b fb ff ff       	call   801eca <syscall>
  80238f:	83 c4 18             	add    $0x18,%esp
}
  802392:	c9                   	leave  
  802393:	c3                   	ret    

00802394 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802394:	55                   	push   %ebp
  802395:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802397:	6a 00                	push   $0x0
  802399:	6a 00                	push   $0x0
  80239b:	ff 75 10             	pushl  0x10(%ebp)
  80239e:	ff 75 0c             	pushl  0xc(%ebp)
  8023a1:	ff 75 08             	pushl  0x8(%ebp)
  8023a4:	6a 12                	push   $0x12
  8023a6:	e8 1f fb ff ff       	call   801eca <syscall>
  8023ab:	83 c4 18             	add    $0x18,%esp
	return ;
  8023ae:	90                   	nop
}
  8023af:	c9                   	leave  
  8023b0:	c3                   	ret    

008023b1 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8023b1:	55                   	push   %ebp
  8023b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8023b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ba:	6a 00                	push   $0x0
  8023bc:	6a 00                	push   $0x0
  8023be:	6a 00                	push   $0x0
  8023c0:	52                   	push   %edx
  8023c1:	50                   	push   %eax
  8023c2:	6a 2a                	push   $0x2a
  8023c4:	e8 01 fb ff ff       	call   801eca <syscall>
  8023c9:	83 c4 18             	add    $0x18,%esp
	return;
  8023cc:	90                   	nop
}
  8023cd:	c9                   	leave  
  8023ce:	c3                   	ret    

008023cf <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8023cf:	55                   	push   %ebp
  8023d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8023d2:	6a 00                	push   $0x0
  8023d4:	6a 00                	push   $0x0
  8023d6:	6a 00                	push   $0x0
  8023d8:	6a 00                	push   $0x0
  8023da:	6a 00                	push   $0x0
  8023dc:	6a 2b                	push   $0x2b
  8023de:	e8 e7 fa ff ff       	call   801eca <syscall>
  8023e3:	83 c4 18             	add    $0x18,%esp
}
  8023e6:	c9                   	leave  
  8023e7:	c3                   	ret    

008023e8 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8023e8:	55                   	push   %ebp
  8023e9:	89 e5                	mov    %esp,%ebp
  8023eb:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8023ee:	83 ec 04             	sub    $0x4,%esp
  8023f1:	68 38 3b 80 00       	push   $0x803b38
  8023f6:	68 0a 01 00 00       	push   $0x10a
  8023fb:	68 48 3b 80 00       	push   $0x803b48
  802400:	e8 35 e1 ff ff       	call   80053a <_panic>

00802405 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802405:	55                   	push   %ebp
  802406:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802408:	6a 00                	push   $0x0
  80240a:	6a 00                	push   $0x0
  80240c:	6a 00                	push   $0x0
  80240e:	ff 75 0c             	pushl  0xc(%ebp)
  802411:	ff 75 08             	pushl  0x8(%ebp)
  802414:	6a 33                	push   $0x33
  802416:	e8 af fa ff ff       	call   801eca <syscall>
  80241b:	83 c4 18             	add    $0x18,%esp
	return;
  80241e:	90                   	nop
}
  80241f:	c9                   	leave  
  802420:	c3                   	ret    

00802421 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802421:	55                   	push   %ebp
  802422:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802424:	6a 00                	push   $0x0
  802426:	6a 00                	push   $0x0
  802428:	6a 00                	push   $0x0
  80242a:	ff 75 0c             	pushl  0xc(%ebp)
  80242d:	ff 75 08             	pushl  0x8(%ebp)
  802430:	6a 34                	push   $0x34
  802432:	e8 93 fa ff ff       	call   801eca <syscall>
  802437:	83 c4 18             	add    $0x18,%esp
	return ;
  80243a:	90                   	nop
}
  80243b:	c9                   	leave  
  80243c:	c3                   	ret    

0080243d <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80243d:	55                   	push   %ebp
  80243e:	89 e5                	mov    %esp,%ebp
  802440:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802443:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80244a:	eb 36                	jmp    802482 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80244c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80244f:	c1 e0 04             	shl    $0x4,%eax
  802452:	05 60 40 80 00       	add    $0x804060,%eax
  802457:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80245d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802460:	c1 e0 04             	shl    $0x4,%eax
  802463:	05 64 40 80 00       	add    $0x804064,%eax
  802468:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80246e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802471:	c1 e0 04             	shl    $0x4,%eax
  802474:	05 6c 40 80 00       	add    $0x80406c,%eax
  802479:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80247f:	ff 45 fc             	incl   -0x4(%ebp)
  802482:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802486:	7e c4                	jle    80244c <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802488:	90                   	nop
  802489:	c9                   	leave  
  80248a:	c3                   	ret    

0080248b <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80248b:	55                   	push   %ebp
  80248c:	89 e5                	mov    %esp,%ebp
  80248e:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802491:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802498:	eb 24                	jmp    8024be <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80249a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80249d:	c1 e0 04             	shl    $0x4,%eax
  8024a0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024a5:	8b 00                	mov    (%eax),%eax
  8024a7:	83 ec 04             	sub    $0x4,%esp
  8024aa:	50                   	push   %eax
  8024ab:	ff 75 f4             	pushl  -0xc(%ebp)
  8024ae:	68 58 3b 80 00       	push   $0x803b58
  8024b3:	e8 50 e3 ff ff       	call   800808 <cprintf>
  8024b8:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8024bb:	ff 45 f4             	incl   -0xc(%ebp)
  8024be:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8024c2:	7e d6                	jle    80249a <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8024c4:	90                   	nop
  8024c5:	c9                   	leave  
  8024c6:	c3                   	ret    

008024c7 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8024c7:	55                   	push   %ebp
  8024c8:	89 e5                	mov    %esp,%ebp
  8024ca:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8024cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d0:	83 e8 0a             	sub    $0xa,%eax
  8024d3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8024d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8024d9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8024dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8024df:	8a 00                	mov    (%eax),%al
  8024e1:	0f b6 c0             	movzbl %al,%eax
  8024e4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8024e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024ea:	ba 01 00 00 00       	mov    $0x1,%edx
  8024ef:	88 c1                	mov    %al,%cl
  8024f1:	d3 e2                	shl    %cl,%edx
  8024f3:	89 d0                	mov    %edx,%eax

}
  8024f5:	c9                   	leave  
  8024f6:	c3                   	ret    

008024f7 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8024f7:	55                   	push   %ebp
  8024f8:	89 e5                	mov    %esp,%ebp
  8024fa:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8024fd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802501:	75 0a                	jne    80250d <alloc_block+0x16>
  802503:	b8 00 00 00 00       	mov    $0x0,%eax
  802508:	e9 9e 04 00 00       	jmp    8029ab <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80250d:	8b 45 08             	mov    0x8(%ebp),%eax
  802510:	83 c0 0a             	add    $0xa,%eax
  802513:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802516:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80251d:	eb 1e                	jmp    80253d <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80251f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802522:	ba 01 00 00 00       	mov    $0x1,%edx
  802527:	88 c1                	mov    %al,%cl
  802529:	d3 e2                	shl    %cl,%edx
  80252b:	89 d0                	mov    %edx,%eax
  80252d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802530:	72 08                	jb     80253a <alloc_block+0x43>
			level=i;
  802532:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802535:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802538:	eb 09                	jmp    802543 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80253a:	ff 45 f0             	incl   -0x10(%ebp)
  80253d:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802541:	7e dc                	jle    80251f <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802543:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80254a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80254d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802550:	eb 23                	jmp    802575 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802552:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802555:	c1 e0 04             	shl    $0x4,%eax
  802558:	05 6c 40 80 00       	add    $0x80406c,%eax
  80255d:	8b 00                	mov    (%eax),%eax
  80255f:	85 c0                	test   %eax,%eax
  802561:	74 0f                	je     802572 <alloc_block+0x7b>
			found = 1;
  802563:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80256a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80256d:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802570:	eb 09                	jmp    80257b <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802572:	ff 45 e4             	incl   -0x1c(%ebp)
  802575:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802579:	7e d7                	jle    802552 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80257b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80257f:	0f 85 4e 03 00 00    	jne    8028d3 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802585:	e8 f3 f2 ff ff       	call   80187d <create_buddy_space>
  80258a:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80258d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802591:	75 0a                	jne    80259d <alloc_block+0xa6>
  802593:	b8 00 00 00 00       	mov    $0x0,%eax
  802598:	e9 0e 04 00 00       	jmp    8029ab <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80259d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025a0:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8025a3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8025a6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8025a9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8025ac:	05 00 08 00 00       	add    $0x800,%eax
  8025b1:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8025b4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8025b7:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8025ba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025bd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8025c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025c4:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8025c7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025ca:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8025ce:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025d1:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8025d4:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8025d8:	75 14                	jne    8025ee <alloc_block+0xf7>
  8025da:	83 ec 04             	sub    $0x4,%esp
  8025dd:	68 68 3b 80 00       	push   $0x803b68
  8025e2:	6a 5a                	push   $0x5a
  8025e4:	68 8b 3b 80 00       	push   $0x803b8b
  8025e9:	e8 4c df ff ff       	call   80053a <_panic>
  8025ee:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8025f4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025f7:	89 50 02             	mov    %edx,0x2(%eax)
  8025fa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025fd:	8b 40 02             	mov    0x2(%eax),%eax
  802600:	85 c0                	test   %eax,%eax
  802602:	74 0d                	je     802611 <alloc_block+0x11a>
  802604:	a1 10 41 80 00       	mov    0x804110,%eax
  802609:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80260c:	89 50 06             	mov    %edx,0x6(%eax)
  80260f:	eb 08                	jmp    802619 <alloc_block+0x122>
  802611:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802614:	a3 14 41 80 00       	mov    %eax,0x804114
  802619:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80261c:	a3 10 41 80 00       	mov    %eax,0x804110
  802621:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802624:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80262b:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802630:	40                   	inc    %eax
  802631:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802636:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80263a:	75 14                	jne    802650 <alloc_block+0x159>
  80263c:	83 ec 04             	sub    $0x4,%esp
  80263f:	68 68 3b 80 00       	push   $0x803b68
  802644:	6a 5b                	push   $0x5b
  802646:	68 8b 3b 80 00       	push   $0x803b8b
  80264b:	e8 ea de ff ff       	call   80053a <_panic>
  802650:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802656:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802659:	89 50 02             	mov    %edx,0x2(%eax)
  80265c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80265f:	8b 40 02             	mov    0x2(%eax),%eax
  802662:	85 c0                	test   %eax,%eax
  802664:	74 0d                	je     802673 <alloc_block+0x17c>
  802666:	a1 10 41 80 00       	mov    0x804110,%eax
  80266b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80266e:	89 50 06             	mov    %edx,0x6(%eax)
  802671:	eb 08                	jmp    80267b <alloc_block+0x184>
  802673:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802676:	a3 14 41 80 00       	mov    %eax,0x804114
  80267b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80267e:	a3 10 41 80 00       	mov    %eax,0x804110
  802683:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802686:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80268d:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802692:	40                   	inc    %eax
  802693:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802698:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80269f:	e9 2f 02 00 00       	jmp    8028d3 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8026a4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026a7:	c1 e0 04             	shl    $0x4,%eax
  8026aa:	05 60 40 80 00       	add    $0x804060,%eax
  8026af:	8b 00                	mov    (%eax),%eax
  8026b1:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8026b4:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8026b8:	75 14                	jne    8026ce <alloc_block+0x1d7>
  8026ba:	83 ec 04             	sub    $0x4,%esp
  8026bd:	68 a3 3b 80 00       	push   $0x803ba3
  8026c2:	6a 62                	push   $0x62
  8026c4:	68 8b 3b 80 00       	push   $0x803b8b
  8026c9:	e8 6c de ff ff       	call   80053a <_panic>
  8026ce:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026d1:	8b 40 02             	mov    0x2(%eax),%eax
  8026d4:	85 c0                	test   %eax,%eax
  8026d6:	74 11                	je     8026e9 <alloc_block+0x1f2>
  8026d8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026db:	8b 40 02             	mov    0x2(%eax),%eax
  8026de:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8026e1:	8b 52 06             	mov    0x6(%edx),%edx
  8026e4:	89 50 06             	mov    %edx,0x6(%eax)
  8026e7:	eb 14                	jmp    8026fd <alloc_block+0x206>
  8026e9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026ec:	8b 40 06             	mov    0x6(%eax),%eax
  8026ef:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8026f2:	c1 e2 04             	shl    $0x4,%edx
  8026f5:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8026fb:	89 02                	mov    %eax,(%edx)
  8026fd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802700:	8b 40 06             	mov    0x6(%eax),%eax
  802703:	85 c0                	test   %eax,%eax
  802705:	74 11                	je     802718 <alloc_block+0x221>
  802707:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80270a:	8b 40 06             	mov    0x6(%eax),%eax
  80270d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802710:	8b 52 02             	mov    0x2(%edx),%edx
  802713:	89 50 02             	mov    %edx,0x2(%eax)
  802716:	eb 14                	jmp    80272c <alloc_block+0x235>
  802718:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80271b:	8b 40 02             	mov    0x2(%eax),%eax
  80271e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802721:	c1 e2 04             	shl    $0x4,%edx
  802724:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80272a:	89 02                	mov    %eax,(%edx)
  80272c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80272f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802736:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802739:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802740:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802743:	c1 e0 04             	shl    $0x4,%eax
  802746:	05 6c 40 80 00       	add    $0x80406c,%eax
  80274b:	8b 00                	mov    (%eax),%eax
  80274d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802750:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802753:	c1 e0 04             	shl    $0x4,%eax
  802756:	05 6c 40 80 00       	add    $0x80406c,%eax
  80275b:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80275d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802760:	48                   	dec    %eax
  802761:	ba 01 00 00 00       	mov    $0x1,%edx
  802766:	88 c1                	mov    %al,%cl
  802768:	d3 e2                	shl    %cl,%edx
  80276a:	89 d0                	mov    %edx,%eax
  80276c:	89 c2                	mov    %eax,%edx
  80276e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802771:	31 d0                	xor    %edx,%eax
  802773:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802776:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802779:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80277c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802782:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802785:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802787:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80278a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80278e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802791:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802795:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802798:	8d 50 ff             	lea    -0x1(%eax),%edx
  80279b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80279e:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8027a0:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8027a4:	75 14                	jne    8027ba <alloc_block+0x2c3>
  8027a6:	83 ec 04             	sub    $0x4,%esp
  8027a9:	68 68 3b 80 00       	push   $0x803b68
  8027ae:	6a 69                	push   $0x69
  8027b0:	68 8b 3b 80 00       	push   $0x803b8b
  8027b5:	e8 80 dd ff ff       	call   80053a <_panic>
  8027ba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027bd:	48                   	dec    %eax
  8027be:	c1 e0 04             	shl    $0x4,%eax
  8027c1:	05 60 40 80 00       	add    $0x804060,%eax
  8027c6:	8b 10                	mov    (%eax),%edx
  8027c8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027cb:	89 50 02             	mov    %edx,0x2(%eax)
  8027ce:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027d1:	8b 40 02             	mov    0x2(%eax),%eax
  8027d4:	85 c0                	test   %eax,%eax
  8027d6:	74 16                	je     8027ee <alloc_block+0x2f7>
  8027d8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027db:	48                   	dec    %eax
  8027dc:	c1 e0 04             	shl    $0x4,%eax
  8027df:	05 60 40 80 00       	add    $0x804060,%eax
  8027e4:	8b 00                	mov    (%eax),%eax
  8027e6:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8027e9:	89 50 06             	mov    %edx,0x6(%eax)
  8027ec:	eb 12                	jmp    802800 <alloc_block+0x309>
  8027ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027f1:	48                   	dec    %eax
  8027f2:	c1 e0 04             	shl    $0x4,%eax
  8027f5:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8027fb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027fe:	89 02                	mov    %eax,(%edx)
  802800:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802803:	48                   	dec    %eax
  802804:	c1 e0 04             	shl    $0x4,%eax
  802807:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80280d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802810:	89 02                	mov    %eax,(%edx)
  802812:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802815:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80281c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80281f:	48                   	dec    %eax
  802820:	89 c2                	mov    %eax,%edx
  802822:	c1 e2 04             	shl    $0x4,%edx
  802825:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80282b:	8b 12                	mov    (%edx),%edx
  80282d:	42                   	inc    %edx
  80282e:	c1 e0 04             	shl    $0x4,%eax
  802831:	05 6c 40 80 00       	add    $0x80406c,%eax
  802836:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802838:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80283c:	75 14                	jne    802852 <alloc_block+0x35b>
  80283e:	83 ec 04             	sub    $0x4,%esp
  802841:	68 68 3b 80 00       	push   $0x803b68
  802846:	6a 6a                	push   $0x6a
  802848:	68 8b 3b 80 00       	push   $0x803b8b
  80284d:	e8 e8 dc ff ff       	call   80053a <_panic>
  802852:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802855:	48                   	dec    %eax
  802856:	c1 e0 04             	shl    $0x4,%eax
  802859:	05 60 40 80 00       	add    $0x804060,%eax
  80285e:	8b 10                	mov    (%eax),%edx
  802860:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802863:	89 50 02             	mov    %edx,0x2(%eax)
  802866:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802869:	8b 40 02             	mov    0x2(%eax),%eax
  80286c:	85 c0                	test   %eax,%eax
  80286e:	74 16                	je     802886 <alloc_block+0x38f>
  802870:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802873:	48                   	dec    %eax
  802874:	c1 e0 04             	shl    $0x4,%eax
  802877:	05 60 40 80 00       	add    $0x804060,%eax
  80287c:	8b 00                	mov    (%eax),%eax
  80287e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802881:	89 50 06             	mov    %edx,0x6(%eax)
  802884:	eb 12                	jmp    802898 <alloc_block+0x3a1>
  802886:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802889:	48                   	dec    %eax
  80288a:	c1 e0 04             	shl    $0x4,%eax
  80288d:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802893:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802896:	89 02                	mov    %eax,(%edx)
  802898:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80289b:	48                   	dec    %eax
  80289c:	c1 e0 04             	shl    $0x4,%eax
  80289f:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8028a5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8028a8:	89 02                	mov    %eax,(%edx)
  8028aa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8028ad:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028b7:	48                   	dec    %eax
  8028b8:	89 c2                	mov    %eax,%edx
  8028ba:	c1 e2 04             	shl    $0x4,%edx
  8028bd:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8028c3:	8b 12                	mov    (%edx),%edx
  8028c5:	42                   	inc    %edx
  8028c6:	c1 e0 04             	shl    $0x4,%eax
  8028c9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028ce:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8028d0:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8028d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028d6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028d9:	0f 87 c5 fd ff ff    	ja     8026a4 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8028df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e2:	c1 e0 04             	shl    $0x4,%eax
  8028e5:	05 60 40 80 00       	add    $0x804060,%eax
  8028ea:	8b 00                	mov    (%eax),%eax
  8028ec:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8028ef:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8028f3:	75 14                	jne    802909 <alloc_block+0x412>
  8028f5:	83 ec 04             	sub    $0x4,%esp
  8028f8:	68 a3 3b 80 00       	push   $0x803ba3
  8028fd:	6a 6e                	push   $0x6e
  8028ff:	68 8b 3b 80 00       	push   $0x803b8b
  802904:	e8 31 dc ff ff       	call   80053a <_panic>
  802909:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80290c:	8b 40 02             	mov    0x2(%eax),%eax
  80290f:	85 c0                	test   %eax,%eax
  802911:	74 11                	je     802924 <alloc_block+0x42d>
  802913:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802916:	8b 40 02             	mov    0x2(%eax),%eax
  802919:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80291c:	8b 52 06             	mov    0x6(%edx),%edx
  80291f:	89 50 06             	mov    %edx,0x6(%eax)
  802922:	eb 14                	jmp    802938 <alloc_block+0x441>
  802924:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802927:	8b 40 06             	mov    0x6(%eax),%eax
  80292a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80292d:	c1 e2 04             	shl    $0x4,%edx
  802930:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802936:	89 02                	mov    %eax,(%edx)
  802938:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80293b:	8b 40 06             	mov    0x6(%eax),%eax
  80293e:	85 c0                	test   %eax,%eax
  802940:	74 11                	je     802953 <alloc_block+0x45c>
  802942:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802945:	8b 40 06             	mov    0x6(%eax),%eax
  802948:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80294b:	8b 52 02             	mov    0x2(%edx),%edx
  80294e:	89 50 02             	mov    %edx,0x2(%eax)
  802951:	eb 14                	jmp    802967 <alloc_block+0x470>
  802953:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802956:	8b 40 02             	mov    0x2(%eax),%eax
  802959:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80295c:	c1 e2 04             	shl    $0x4,%edx
  80295f:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802965:	89 02                	mov    %eax,(%edx)
  802967:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80296a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802971:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802974:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80297b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80297e:	c1 e0 04             	shl    $0x4,%eax
  802981:	05 6c 40 80 00       	add    $0x80406c,%eax
  802986:	8b 00                	mov    (%eax),%eax
  802988:	8d 50 ff             	lea    -0x1(%eax),%edx
  80298b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80298e:	c1 e0 04             	shl    $0x4,%eax
  802991:	05 6c 40 80 00       	add    $0x80406c,%eax
  802996:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802998:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80299b:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80299f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8029a2:	83 c0 0a             	add    $0xa,%eax
  8029a5:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8029a8:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8029ab:	c9                   	leave  
  8029ac:	c3                   	ret    

008029ad <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8029ad:	55                   	push   %ebp
  8029ae:	89 e5                	mov    %esp,%ebp
  8029b0:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8029b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b6:	83 e8 0a             	sub    $0xa,%eax
  8029b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8029bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8029c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029c5:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8029c9:	e9 1a 01 00 00       	jmp    802ae8 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029d1:	83 c0 0a             	add    $0xa,%eax
  8029d4:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8029d7:	ff 75 ec             	pushl  -0x14(%ebp)
  8029da:	e8 e8 fa ff ff       	call   8024c7 <get_block_size>
  8029df:	83 c4 04             	add    $0x4,%esp
  8029e2:	33 45 f4             	xor    -0xc(%ebp),%eax
  8029e5:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8029e8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029eb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8029ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029f1:	8a 40 01             	mov    0x1(%eax),%al
  8029f4:	3c 01                	cmp    $0x1,%al
  8029f6:	0f 85 f9 00 00 00    	jne    802af5 <free_block+0x148>
  8029fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ff:	8a 10                	mov    (%eax),%dl
  802a01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a04:	8a 00                	mov    (%eax),%al
  802a06:	38 c2                	cmp    %al,%dl
  802a08:	0f 85 e7 00 00 00    	jne    802af5 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802a0e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a11:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802a14:	73 06                	jae    802a1c <free_block+0x6f>
  802a16:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802a19:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802a1c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802a20:	75 17                	jne    802a39 <free_block+0x8c>
  802a22:	83 ec 04             	sub    $0x4,%esp
  802a25:	68 a3 3b 80 00       	push   $0x803ba3
  802a2a:	68 83 00 00 00       	push   $0x83
  802a2f:	68 8b 3b 80 00       	push   $0x803b8b
  802a34:	e8 01 db ff ff       	call   80053a <_panic>
  802a39:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a3c:	8b 40 02             	mov    0x2(%eax),%eax
  802a3f:	85 c0                	test   %eax,%eax
  802a41:	74 11                	je     802a54 <free_block+0xa7>
  802a43:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a46:	8b 40 02             	mov    0x2(%eax),%eax
  802a49:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a4c:	8b 52 06             	mov    0x6(%edx),%edx
  802a4f:	89 50 06             	mov    %edx,0x6(%eax)
  802a52:	eb 19                	jmp    802a6d <free_block+0xc0>
  802a54:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a57:	8a 00                	mov    (%eax),%al
  802a59:	0f b6 d0             	movzbl %al,%edx
  802a5c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a5f:	8b 40 06             	mov    0x6(%eax),%eax
  802a62:	c1 e2 04             	shl    $0x4,%edx
  802a65:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802a6b:	89 02                	mov    %eax,(%edx)
  802a6d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a70:	8b 40 06             	mov    0x6(%eax),%eax
  802a73:	85 c0                	test   %eax,%eax
  802a75:	74 11                	je     802a88 <free_block+0xdb>
  802a77:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a7a:	8b 40 06             	mov    0x6(%eax),%eax
  802a7d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a80:	8b 52 02             	mov    0x2(%edx),%edx
  802a83:	89 50 02             	mov    %edx,0x2(%eax)
  802a86:	eb 19                	jmp    802aa1 <free_block+0xf4>
  802a88:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a8b:	8a 00                	mov    (%eax),%al
  802a8d:	0f b6 d0             	movzbl %al,%edx
  802a90:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a93:	8b 40 02             	mov    0x2(%eax),%eax
  802a96:	c1 e2 04             	shl    $0x4,%edx
  802a99:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802a9f:	89 02                	mov    %eax,(%edx)
  802aa1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aa4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802aab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aae:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ab5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ab8:	8a 00                	mov    (%eax),%al
  802aba:	0f b6 c0             	movzbl %al,%eax
  802abd:	89 c2                	mov    %eax,%edx
  802abf:	c1 e2 04             	shl    $0x4,%edx
  802ac2:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802ac8:	8b 12                	mov    (%edx),%edx
  802aca:	4a                   	dec    %edx
  802acb:	c1 e0 04             	shl    $0x4,%eax
  802ace:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ad3:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802ad5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ad8:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802adb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ade:	8a 00                	mov    (%eax),%al
  802ae0:	8d 50 01             	lea    0x1(%eax),%edx
  802ae3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae6:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802ae8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aeb:	8a 00                	mov    (%eax),%al
  802aed:	3c 0b                	cmp    $0xb,%al
  802aef:	0f 86 d9 fe ff ff    	jbe    8029ce <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802af5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af8:	8a 00                	mov    (%eax),%al
  802afa:	3c 0b                	cmp    $0xb,%al
  802afc:	76 1c                	jbe    802b1a <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802afe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b01:	83 c0 0a             	add    $0xa,%eax
  802b04:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802b07:	83 ec 0c             	sub    $0xc,%esp
  802b0a:	ff 75 e0             	pushl  -0x20(%ebp)
  802b0d:	e8 b5 ed ff ff       	call   8018c7 <delete_buddy_space>
  802b12:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802b15:	e9 af 00 00 00       	jmp    802bc9 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802b1a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802b1e:	75 17                	jne    802b37 <free_block+0x18a>
  802b20:	83 ec 04             	sub    $0x4,%esp
  802b23:	68 68 3b 80 00       	push   $0x803b68
  802b28:	68 8d 00 00 00       	push   $0x8d
  802b2d:	68 8b 3b 80 00       	push   $0x803b8b
  802b32:	e8 03 da ff ff       	call   80053a <_panic>
  802b37:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b3a:	8a 00                	mov    (%eax),%al
  802b3c:	0f b6 c0             	movzbl %al,%eax
  802b3f:	c1 e0 04             	shl    $0x4,%eax
  802b42:	05 60 40 80 00       	add    $0x804060,%eax
  802b47:	8b 10                	mov    (%eax),%edx
  802b49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b4c:	89 50 02             	mov    %edx,0x2(%eax)
  802b4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b52:	8b 40 02             	mov    0x2(%eax),%eax
  802b55:	85 c0                	test   %eax,%eax
  802b57:	74 1a                	je     802b73 <free_block+0x1c6>
  802b59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b5c:	8a 00                	mov    (%eax),%al
  802b5e:	0f b6 c0             	movzbl %al,%eax
  802b61:	c1 e0 04             	shl    $0x4,%eax
  802b64:	05 60 40 80 00       	add    $0x804060,%eax
  802b69:	8b 00                	mov    (%eax),%eax
  802b6b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b6e:	89 50 06             	mov    %edx,0x6(%eax)
  802b71:	eb 16                	jmp    802b89 <free_block+0x1dc>
  802b73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b76:	8a 00                	mov    (%eax),%al
  802b78:	0f b6 c0             	movzbl %al,%eax
  802b7b:	c1 e0 04             	shl    $0x4,%eax
  802b7e:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b87:	89 02                	mov    %eax,(%edx)
  802b89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b8c:	8a 00                	mov    (%eax),%al
  802b8e:	0f b6 c0             	movzbl %al,%eax
  802b91:	c1 e0 04             	shl    $0x4,%eax
  802b94:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b9d:	89 02                	mov    %eax,(%edx)
  802b9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ba9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bac:	8a 00                	mov    (%eax),%al
  802bae:	0f b6 c0             	movzbl %al,%eax
  802bb1:	89 c2                	mov    %eax,%edx
  802bb3:	c1 e2 04             	shl    $0x4,%edx
  802bb6:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bbc:	8b 12                	mov    (%edx),%edx
  802bbe:	42                   	inc    %edx
  802bbf:	c1 e0 04             	shl    $0x4,%eax
  802bc2:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bc7:	89 10                	mov    %edx,(%eax)
}
  802bc9:	90                   	nop
  802bca:	c9                   	leave  
  802bcb:	c3                   	ret    

00802bcc <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802bcc:	55                   	push   %ebp
  802bcd:	89 e5                	mov    %esp,%ebp
  802bcf:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802bd2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bd6:	75 13                	jne    802beb <realloc_block+0x1f>
  802bd8:	83 ec 0c             	sub    $0xc,%esp
  802bdb:	ff 75 0c             	pushl  0xc(%ebp)
  802bde:	e8 14 f9 ff ff       	call   8024f7 <alloc_block>
  802be3:	83 c4 10             	add    $0x10,%esp
  802be6:	e9 a7 03 00 00       	jmp    802f92 <realloc_block+0x3c6>
	if(newSize==0){
  802beb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802bef:	75 18                	jne    802c09 <realloc_block+0x3d>
		free_block(va);
  802bf1:	83 ec 0c             	sub    $0xc,%esp
  802bf4:	ff 75 08             	pushl  0x8(%ebp)
  802bf7:	e8 b1 fd ff ff       	call   8029ad <free_block>
  802bfc:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802bff:	b8 00 00 00 00       	mov    $0x0,%eax
  802c04:	e9 89 03 00 00       	jmp    802f92 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802c09:	8b 45 08             	mov    0x8(%ebp),%eax
  802c0c:	83 e8 0a             	sub    $0xa,%eax
  802c0f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802c12:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c15:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802c18:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c1b:	83 c0 0a             	add    $0xa,%eax
  802c1e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802c21:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802c28:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802c2f:	eb 1e                	jmp    802c4f <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802c31:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c34:	ba 01 00 00 00       	mov    $0x1,%edx
  802c39:	88 c1                	mov    %al,%cl
  802c3b:	d3 e2                	shl    %cl,%edx
  802c3d:	89 d0                	mov    %edx,%eax
  802c3f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802c42:	72 08                	jb     802c4c <realloc_block+0x80>
			needed_level=i;
  802c44:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c47:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802c4a:	eb 09                	jmp    802c55 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802c4c:	ff 45 f0             	incl   -0x10(%ebp)
  802c4f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c53:	7e dc                	jle    802c31 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802c55:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802c59:	75 0a                	jne    802c65 <realloc_block+0x99>
  802c5b:	b8 00 00 00 00       	mov    $0x0,%eax
  802c60:	e9 2d 03 00 00       	jmp    802f92 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802c65:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c68:	8a 00                	mov    (%eax),%al
  802c6a:	0f b6 c0             	movzbl %al,%eax
  802c6d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c70:	0f 8c 0b 01 00 00    	jl     802d81 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802c76:	e9 ed 00 00 00       	jmp    802d68 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802c7b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c7e:	8a 00                	mov    (%eax),%al
  802c80:	0f b6 c0             	movzbl %al,%eax
  802c83:	48                   	dec    %eax
  802c84:	ba 01 00 00 00       	mov    $0x1,%edx
  802c89:	88 c1                	mov    %al,%cl
  802c8b:	d3 e2                	shl    %cl,%edx
  802c8d:	89 d0                	mov    %edx,%eax
  802c8f:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802c92:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802c95:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c98:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802c9b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c9e:	8a 00                	mov    (%eax),%al
  802ca0:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ca3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ca6:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802ca8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cab:	8a 10                	mov    (%eax),%dl
  802cad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cb0:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802cb2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cb5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802cb9:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802cbd:	75 17                	jne    802cd6 <realloc_block+0x10a>
  802cbf:	83 ec 04             	sub    $0x4,%esp
  802cc2:	68 68 3b 80 00       	push   $0x803b68
  802cc7:	68 b4 00 00 00       	push   $0xb4
  802ccc:	68 8b 3b 80 00       	push   $0x803b8b
  802cd1:	e8 64 d8 ff ff       	call   80053a <_panic>
  802cd6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cd9:	8a 00                	mov    (%eax),%al
  802cdb:	0f b6 c0             	movzbl %al,%eax
  802cde:	c1 e0 04             	shl    $0x4,%eax
  802ce1:	05 60 40 80 00       	add    $0x804060,%eax
  802ce6:	8b 10                	mov    (%eax),%edx
  802ce8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ceb:	89 50 02             	mov    %edx,0x2(%eax)
  802cee:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cf1:	8b 40 02             	mov    0x2(%eax),%eax
  802cf4:	85 c0                	test   %eax,%eax
  802cf6:	74 1a                	je     802d12 <realloc_block+0x146>
  802cf8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cfb:	8a 00                	mov    (%eax),%al
  802cfd:	0f b6 c0             	movzbl %al,%eax
  802d00:	c1 e0 04             	shl    $0x4,%eax
  802d03:	05 60 40 80 00       	add    $0x804060,%eax
  802d08:	8b 00                	mov    (%eax),%eax
  802d0a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d0d:	89 50 06             	mov    %edx,0x6(%eax)
  802d10:	eb 16                	jmp    802d28 <realloc_block+0x15c>
  802d12:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d15:	8a 00                	mov    (%eax),%al
  802d17:	0f b6 c0             	movzbl %al,%eax
  802d1a:	c1 e0 04             	shl    $0x4,%eax
  802d1d:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802d23:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d26:	89 02                	mov    %eax,(%edx)
  802d28:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d2b:	8a 00                	mov    (%eax),%al
  802d2d:	0f b6 c0             	movzbl %al,%eax
  802d30:	c1 e0 04             	shl    $0x4,%eax
  802d33:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802d39:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d3c:	89 02                	mov    %eax,(%edx)
  802d3e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d41:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d48:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d4b:	8a 00                	mov    (%eax),%al
  802d4d:	0f b6 c0             	movzbl %al,%eax
  802d50:	89 c2                	mov    %eax,%edx
  802d52:	c1 e2 04             	shl    $0x4,%edx
  802d55:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d5b:	8b 12                	mov    (%edx),%edx
  802d5d:	42                   	inc    %edx
  802d5e:	c1 e0 04             	shl    $0x4,%eax
  802d61:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d66:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802d68:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d6b:	8a 00                	mov    (%eax),%al
  802d6d:	0f b6 c0             	movzbl %al,%eax
  802d70:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d73:	0f 8f 02 ff ff ff    	jg     802c7b <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802d79:	8b 45 08             	mov    0x8(%ebp),%eax
  802d7c:	e9 11 02 00 00       	jmp    802f92 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802d81:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d84:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802d87:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d8a:	8a 00                	mov    (%eax),%al
  802d8c:	0f b6 c0             	movzbl %al,%eax
  802d8f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802d92:	eb 42                	jmp    802dd6 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d94:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d97:	ba 01 00 00 00       	mov    $0x1,%edx
  802d9c:	88 c1                	mov    %al,%cl
  802d9e:	d3 e2                	shl    %cl,%edx
  802da0:	89 d0                	mov    %edx,%eax
  802da2:	33 45 ec             	xor    -0x14(%ebp),%eax
  802da5:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802da8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802dab:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802dae:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802db1:	8a 40 01             	mov    0x1(%eax),%al
  802db4:	3c 01                	cmp    $0x1,%al
  802db6:	75 26                	jne    802dde <realloc_block+0x212>
  802db8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802dbb:	8a 00                	mov    (%eax),%al
  802dbd:	0f b6 c0             	movzbl %al,%eax
  802dc0:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802dc3:	75 19                	jne    802dde <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802dc5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802dc8:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802dcb:	73 06                	jae    802dd3 <realloc_block+0x207>
  802dcd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802dd0:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802dd3:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802dd6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802dd9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ddc:	7c b6                	jl     802d94 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802dde:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802de1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802de4:	0f 85 56 01 00 00    	jne    802f40 <realloc_block+0x374>
		check_address=address;
  802dea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ded:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802df0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802df3:	8a 00                	mov    (%eax),%al
  802df5:	0f b6 c0             	movzbl %al,%eax
  802df8:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802dfb:	e9 e4 00 00 00       	jmp    802ee4 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802e00:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e03:	ba 01 00 00 00       	mov    $0x1,%edx
  802e08:	88 c1                	mov    %al,%cl
  802e0a:	d3 e2                	shl    %cl,%edx
  802e0c:	89 d0                	mov    %edx,%eax
  802e0e:	33 45 ec             	xor    -0x14(%ebp),%eax
  802e11:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802e14:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e17:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802e1a:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802e1e:	75 17                	jne    802e37 <realloc_block+0x26b>
  802e20:	83 ec 04             	sub    $0x4,%esp
  802e23:	68 a3 3b 80 00       	push   $0x803ba3
  802e28:	68 ca 00 00 00       	push   $0xca
  802e2d:	68 8b 3b 80 00       	push   $0x803b8b
  802e32:	e8 03 d7 ff ff       	call   80053a <_panic>
  802e37:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e3a:	8b 40 02             	mov    0x2(%eax),%eax
  802e3d:	85 c0                	test   %eax,%eax
  802e3f:	74 11                	je     802e52 <realloc_block+0x286>
  802e41:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e44:	8b 40 02             	mov    0x2(%eax),%eax
  802e47:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e4a:	8b 52 06             	mov    0x6(%edx),%edx
  802e4d:	89 50 06             	mov    %edx,0x6(%eax)
  802e50:	eb 19                	jmp    802e6b <realloc_block+0x29f>
  802e52:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e55:	8a 00                	mov    (%eax),%al
  802e57:	0f b6 d0             	movzbl %al,%edx
  802e5a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e5d:	8b 40 06             	mov    0x6(%eax),%eax
  802e60:	c1 e2 04             	shl    $0x4,%edx
  802e63:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802e69:	89 02                	mov    %eax,(%edx)
  802e6b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e6e:	8b 40 06             	mov    0x6(%eax),%eax
  802e71:	85 c0                	test   %eax,%eax
  802e73:	74 11                	je     802e86 <realloc_block+0x2ba>
  802e75:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e78:	8b 40 06             	mov    0x6(%eax),%eax
  802e7b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e7e:	8b 52 02             	mov    0x2(%edx),%edx
  802e81:	89 50 02             	mov    %edx,0x2(%eax)
  802e84:	eb 19                	jmp    802e9f <realloc_block+0x2d3>
  802e86:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e89:	8a 00                	mov    (%eax),%al
  802e8b:	0f b6 d0             	movzbl %al,%edx
  802e8e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e91:	8b 40 02             	mov    0x2(%eax),%eax
  802e94:	c1 e2 04             	shl    $0x4,%edx
  802e97:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802e9d:	89 02                	mov    %eax,(%edx)
  802e9f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ea2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ea9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802eac:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eb3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802eb6:	8a 00                	mov    (%eax),%al
  802eb8:	0f b6 c0             	movzbl %al,%eax
  802ebb:	89 c2                	mov    %eax,%edx
  802ebd:	c1 e2 04             	shl    $0x4,%edx
  802ec0:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802ec6:	8b 12                	mov    (%edx),%edx
  802ec8:	4a                   	dec    %edx
  802ec9:	c1 e0 04             	shl    $0x4,%eax
  802ecc:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ed1:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802ed3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ed6:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802ed9:	73 06                	jae    802ee1 <realloc_block+0x315>
  802edb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ede:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802ee1:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802ee4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ee7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802eea:	0f 8c 10 ff ff ff    	jl     802e00 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802ef0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ef3:	83 c0 0a             	add    $0xa,%eax
  802ef6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802ef9:	8b 45 08             	mov    0x8(%ebp),%eax
  802efc:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802eff:	74 23                	je     802f24 <realloc_block+0x358>
  802f01:	83 ec 0c             	sub    $0xc,%esp
  802f04:	ff 75 08             	pushl  0x8(%ebp)
  802f07:	e8 bb f5 ff ff       	call   8024c7 <get_block_size>
  802f0c:	83 c4 10             	add    $0x10,%esp
  802f0f:	83 e8 0a             	sub    $0xa,%eax
  802f12:	83 ec 04             	sub    $0x4,%esp
  802f15:	50                   	push   %eax
  802f16:	ff 75 08             	pushl  0x8(%ebp)
  802f19:	ff 75 c0             	pushl  -0x40(%ebp)
  802f1c:	e8 c9 e2 ff ff       	call   8011ea <memmove>
  802f21:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802f24:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f27:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802f2a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f2d:	88 c2                	mov    %al,%dl
  802f2f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f32:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802f34:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f37:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802f3b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f3e:	eb 52                	jmp    802f92 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802f40:	83 ec 0c             	sub    $0xc,%esp
  802f43:	ff 75 0c             	pushl  0xc(%ebp)
  802f46:	e8 ac f5 ff ff       	call   8024f7 <alloc_block>
  802f4b:	83 c4 10             	add    $0x10,%esp
  802f4e:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802f51:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802f55:	74 36                	je     802f8d <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802f57:	83 ec 0c             	sub    $0xc,%esp
  802f5a:	ff 75 08             	pushl  0x8(%ebp)
  802f5d:	e8 65 f5 ff ff       	call   8024c7 <get_block_size>
  802f62:	83 c4 10             	add    $0x10,%esp
  802f65:	83 e8 0a             	sub    $0xa,%eax
  802f68:	83 ec 04             	sub    $0x4,%esp
  802f6b:	50                   	push   %eax
  802f6c:	ff 75 08             	pushl  0x8(%ebp)
  802f6f:	ff 75 b8             	pushl  -0x48(%ebp)
  802f72:	e8 fb e1 ff ff       	call   801172 <memcpy>
  802f77:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802f7a:	83 ec 0c             	sub    $0xc,%esp
  802f7d:	ff 75 08             	pushl  0x8(%ebp)
  802f80:	e8 28 fa ff ff       	call   8029ad <free_block>
  802f85:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802f88:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802f8b:	eb 05                	jmp    802f92 <realloc_block+0x3c6>
	}
	return NULL;
  802f8d:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802f92:	c9                   	leave  
  802f93:	c3                   	ret    

00802f94 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802f94:	55                   	push   %ebp
  802f95:	89 e5                	mov    %esp,%ebp
  802f97:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802f9a:	83 ec 04             	sub    $0x4,%esp
  802f9d:	68 c4 3b 80 00       	push   $0x803bc4
  802fa2:	6a 07                	push   $0x7
  802fa4:	68 f3 3b 80 00       	push   $0x803bf3
  802fa9:	e8 8c d5 ff ff       	call   80053a <_panic>

00802fae <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802fae:	55                   	push   %ebp
  802faf:	89 e5                	mov    %esp,%ebp
  802fb1:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802fb4:	83 ec 04             	sub    $0x4,%esp
  802fb7:	68 04 3c 80 00       	push   $0x803c04
  802fbc:	6a 0b                	push   $0xb
  802fbe:	68 f3 3b 80 00       	push   $0x803bf3
  802fc3:	e8 72 d5 ff ff       	call   80053a <_panic>

00802fc8 <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802fc8:	55                   	push   %ebp
  802fc9:	89 e5                	mov    %esp,%ebp
  802fcb:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802fce:	83 ec 04             	sub    $0x4,%esp
  802fd1:	68 30 3c 80 00       	push   $0x803c30
  802fd6:	6a 10                	push   $0x10
  802fd8:	68 f3 3b 80 00       	push   $0x803bf3
  802fdd:	e8 58 d5 ff ff       	call   80053a <_panic>

00802fe2 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802fe2:	55                   	push   %ebp
  802fe3:	89 e5                	mov    %esp,%ebp
  802fe5:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802fe8:	83 ec 04             	sub    $0x4,%esp
  802feb:	68 60 3c 80 00       	push   $0x803c60
  802ff0:	6a 15                	push   $0x15
  802ff2:	68 f3 3b 80 00       	push   $0x803bf3
  802ff7:	e8 3e d5 ff ff       	call   80053a <_panic>

00802ffc <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802ffc:	55                   	push   %ebp
  802ffd:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802fff:	8b 45 08             	mov    0x8(%ebp),%eax
  803002:	8b 40 10             	mov    0x10(%eax),%eax
}
  803005:	5d                   	pop    %ebp
  803006:	c3                   	ret    
  803007:	90                   	nop

00803008 <__udivdi3>:
  803008:	55                   	push   %ebp
  803009:	57                   	push   %edi
  80300a:	56                   	push   %esi
  80300b:	53                   	push   %ebx
  80300c:	83 ec 1c             	sub    $0x1c,%esp
  80300f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803013:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803017:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80301b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80301f:	89 ca                	mov    %ecx,%edx
  803021:	89 f8                	mov    %edi,%eax
  803023:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803027:	85 f6                	test   %esi,%esi
  803029:	75 2d                	jne    803058 <__udivdi3+0x50>
  80302b:	39 cf                	cmp    %ecx,%edi
  80302d:	77 65                	ja     803094 <__udivdi3+0x8c>
  80302f:	89 fd                	mov    %edi,%ebp
  803031:	85 ff                	test   %edi,%edi
  803033:	75 0b                	jne    803040 <__udivdi3+0x38>
  803035:	b8 01 00 00 00       	mov    $0x1,%eax
  80303a:	31 d2                	xor    %edx,%edx
  80303c:	f7 f7                	div    %edi
  80303e:	89 c5                	mov    %eax,%ebp
  803040:	31 d2                	xor    %edx,%edx
  803042:	89 c8                	mov    %ecx,%eax
  803044:	f7 f5                	div    %ebp
  803046:	89 c1                	mov    %eax,%ecx
  803048:	89 d8                	mov    %ebx,%eax
  80304a:	f7 f5                	div    %ebp
  80304c:	89 cf                	mov    %ecx,%edi
  80304e:	89 fa                	mov    %edi,%edx
  803050:	83 c4 1c             	add    $0x1c,%esp
  803053:	5b                   	pop    %ebx
  803054:	5e                   	pop    %esi
  803055:	5f                   	pop    %edi
  803056:	5d                   	pop    %ebp
  803057:	c3                   	ret    
  803058:	39 ce                	cmp    %ecx,%esi
  80305a:	77 28                	ja     803084 <__udivdi3+0x7c>
  80305c:	0f bd fe             	bsr    %esi,%edi
  80305f:	83 f7 1f             	xor    $0x1f,%edi
  803062:	75 40                	jne    8030a4 <__udivdi3+0x9c>
  803064:	39 ce                	cmp    %ecx,%esi
  803066:	72 0a                	jb     803072 <__udivdi3+0x6a>
  803068:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80306c:	0f 87 9e 00 00 00    	ja     803110 <__udivdi3+0x108>
  803072:	b8 01 00 00 00       	mov    $0x1,%eax
  803077:	89 fa                	mov    %edi,%edx
  803079:	83 c4 1c             	add    $0x1c,%esp
  80307c:	5b                   	pop    %ebx
  80307d:	5e                   	pop    %esi
  80307e:	5f                   	pop    %edi
  80307f:	5d                   	pop    %ebp
  803080:	c3                   	ret    
  803081:	8d 76 00             	lea    0x0(%esi),%esi
  803084:	31 ff                	xor    %edi,%edi
  803086:	31 c0                	xor    %eax,%eax
  803088:	89 fa                	mov    %edi,%edx
  80308a:	83 c4 1c             	add    $0x1c,%esp
  80308d:	5b                   	pop    %ebx
  80308e:	5e                   	pop    %esi
  80308f:	5f                   	pop    %edi
  803090:	5d                   	pop    %ebp
  803091:	c3                   	ret    
  803092:	66 90                	xchg   %ax,%ax
  803094:	89 d8                	mov    %ebx,%eax
  803096:	f7 f7                	div    %edi
  803098:	31 ff                	xor    %edi,%edi
  80309a:	89 fa                	mov    %edi,%edx
  80309c:	83 c4 1c             	add    $0x1c,%esp
  80309f:	5b                   	pop    %ebx
  8030a0:	5e                   	pop    %esi
  8030a1:	5f                   	pop    %edi
  8030a2:	5d                   	pop    %ebp
  8030a3:	c3                   	ret    
  8030a4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8030a9:	89 eb                	mov    %ebp,%ebx
  8030ab:	29 fb                	sub    %edi,%ebx
  8030ad:	89 f9                	mov    %edi,%ecx
  8030af:	d3 e6                	shl    %cl,%esi
  8030b1:	89 c5                	mov    %eax,%ebp
  8030b3:	88 d9                	mov    %bl,%cl
  8030b5:	d3 ed                	shr    %cl,%ebp
  8030b7:	89 e9                	mov    %ebp,%ecx
  8030b9:	09 f1                	or     %esi,%ecx
  8030bb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8030bf:	89 f9                	mov    %edi,%ecx
  8030c1:	d3 e0                	shl    %cl,%eax
  8030c3:	89 c5                	mov    %eax,%ebp
  8030c5:	89 d6                	mov    %edx,%esi
  8030c7:	88 d9                	mov    %bl,%cl
  8030c9:	d3 ee                	shr    %cl,%esi
  8030cb:	89 f9                	mov    %edi,%ecx
  8030cd:	d3 e2                	shl    %cl,%edx
  8030cf:	8b 44 24 08          	mov    0x8(%esp),%eax
  8030d3:	88 d9                	mov    %bl,%cl
  8030d5:	d3 e8                	shr    %cl,%eax
  8030d7:	09 c2                	or     %eax,%edx
  8030d9:	89 d0                	mov    %edx,%eax
  8030db:	89 f2                	mov    %esi,%edx
  8030dd:	f7 74 24 0c          	divl   0xc(%esp)
  8030e1:	89 d6                	mov    %edx,%esi
  8030e3:	89 c3                	mov    %eax,%ebx
  8030e5:	f7 e5                	mul    %ebp
  8030e7:	39 d6                	cmp    %edx,%esi
  8030e9:	72 19                	jb     803104 <__udivdi3+0xfc>
  8030eb:	74 0b                	je     8030f8 <__udivdi3+0xf0>
  8030ed:	89 d8                	mov    %ebx,%eax
  8030ef:	31 ff                	xor    %edi,%edi
  8030f1:	e9 58 ff ff ff       	jmp    80304e <__udivdi3+0x46>
  8030f6:	66 90                	xchg   %ax,%ax
  8030f8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8030fc:	89 f9                	mov    %edi,%ecx
  8030fe:	d3 e2                	shl    %cl,%edx
  803100:	39 c2                	cmp    %eax,%edx
  803102:	73 e9                	jae    8030ed <__udivdi3+0xe5>
  803104:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803107:	31 ff                	xor    %edi,%edi
  803109:	e9 40 ff ff ff       	jmp    80304e <__udivdi3+0x46>
  80310e:	66 90                	xchg   %ax,%ax
  803110:	31 c0                	xor    %eax,%eax
  803112:	e9 37 ff ff ff       	jmp    80304e <__udivdi3+0x46>
  803117:	90                   	nop

00803118 <__umoddi3>:
  803118:	55                   	push   %ebp
  803119:	57                   	push   %edi
  80311a:	56                   	push   %esi
  80311b:	53                   	push   %ebx
  80311c:	83 ec 1c             	sub    $0x1c,%esp
  80311f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803123:	8b 74 24 34          	mov    0x34(%esp),%esi
  803127:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80312b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80312f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803133:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803137:	89 f3                	mov    %esi,%ebx
  803139:	89 fa                	mov    %edi,%edx
  80313b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80313f:	89 34 24             	mov    %esi,(%esp)
  803142:	85 c0                	test   %eax,%eax
  803144:	75 1a                	jne    803160 <__umoddi3+0x48>
  803146:	39 f7                	cmp    %esi,%edi
  803148:	0f 86 a2 00 00 00    	jbe    8031f0 <__umoddi3+0xd8>
  80314e:	89 c8                	mov    %ecx,%eax
  803150:	89 f2                	mov    %esi,%edx
  803152:	f7 f7                	div    %edi
  803154:	89 d0                	mov    %edx,%eax
  803156:	31 d2                	xor    %edx,%edx
  803158:	83 c4 1c             	add    $0x1c,%esp
  80315b:	5b                   	pop    %ebx
  80315c:	5e                   	pop    %esi
  80315d:	5f                   	pop    %edi
  80315e:	5d                   	pop    %ebp
  80315f:	c3                   	ret    
  803160:	39 f0                	cmp    %esi,%eax
  803162:	0f 87 ac 00 00 00    	ja     803214 <__umoddi3+0xfc>
  803168:	0f bd e8             	bsr    %eax,%ebp
  80316b:	83 f5 1f             	xor    $0x1f,%ebp
  80316e:	0f 84 ac 00 00 00    	je     803220 <__umoddi3+0x108>
  803174:	bf 20 00 00 00       	mov    $0x20,%edi
  803179:	29 ef                	sub    %ebp,%edi
  80317b:	89 fe                	mov    %edi,%esi
  80317d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803181:	89 e9                	mov    %ebp,%ecx
  803183:	d3 e0                	shl    %cl,%eax
  803185:	89 d7                	mov    %edx,%edi
  803187:	89 f1                	mov    %esi,%ecx
  803189:	d3 ef                	shr    %cl,%edi
  80318b:	09 c7                	or     %eax,%edi
  80318d:	89 e9                	mov    %ebp,%ecx
  80318f:	d3 e2                	shl    %cl,%edx
  803191:	89 14 24             	mov    %edx,(%esp)
  803194:	89 d8                	mov    %ebx,%eax
  803196:	d3 e0                	shl    %cl,%eax
  803198:	89 c2                	mov    %eax,%edx
  80319a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80319e:	d3 e0                	shl    %cl,%eax
  8031a0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8031a4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031a8:	89 f1                	mov    %esi,%ecx
  8031aa:	d3 e8                	shr    %cl,%eax
  8031ac:	09 d0                	or     %edx,%eax
  8031ae:	d3 eb                	shr    %cl,%ebx
  8031b0:	89 da                	mov    %ebx,%edx
  8031b2:	f7 f7                	div    %edi
  8031b4:	89 d3                	mov    %edx,%ebx
  8031b6:	f7 24 24             	mull   (%esp)
  8031b9:	89 c6                	mov    %eax,%esi
  8031bb:	89 d1                	mov    %edx,%ecx
  8031bd:	39 d3                	cmp    %edx,%ebx
  8031bf:	0f 82 87 00 00 00    	jb     80324c <__umoddi3+0x134>
  8031c5:	0f 84 91 00 00 00    	je     80325c <__umoddi3+0x144>
  8031cb:	8b 54 24 04          	mov    0x4(%esp),%edx
  8031cf:	29 f2                	sub    %esi,%edx
  8031d1:	19 cb                	sbb    %ecx,%ebx
  8031d3:	89 d8                	mov    %ebx,%eax
  8031d5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8031d9:	d3 e0                	shl    %cl,%eax
  8031db:	89 e9                	mov    %ebp,%ecx
  8031dd:	d3 ea                	shr    %cl,%edx
  8031df:	09 d0                	or     %edx,%eax
  8031e1:	89 e9                	mov    %ebp,%ecx
  8031e3:	d3 eb                	shr    %cl,%ebx
  8031e5:	89 da                	mov    %ebx,%edx
  8031e7:	83 c4 1c             	add    $0x1c,%esp
  8031ea:	5b                   	pop    %ebx
  8031eb:	5e                   	pop    %esi
  8031ec:	5f                   	pop    %edi
  8031ed:	5d                   	pop    %ebp
  8031ee:	c3                   	ret    
  8031ef:	90                   	nop
  8031f0:	89 fd                	mov    %edi,%ebp
  8031f2:	85 ff                	test   %edi,%edi
  8031f4:	75 0b                	jne    803201 <__umoddi3+0xe9>
  8031f6:	b8 01 00 00 00       	mov    $0x1,%eax
  8031fb:	31 d2                	xor    %edx,%edx
  8031fd:	f7 f7                	div    %edi
  8031ff:	89 c5                	mov    %eax,%ebp
  803201:	89 f0                	mov    %esi,%eax
  803203:	31 d2                	xor    %edx,%edx
  803205:	f7 f5                	div    %ebp
  803207:	89 c8                	mov    %ecx,%eax
  803209:	f7 f5                	div    %ebp
  80320b:	89 d0                	mov    %edx,%eax
  80320d:	e9 44 ff ff ff       	jmp    803156 <__umoddi3+0x3e>
  803212:	66 90                	xchg   %ax,%ax
  803214:	89 c8                	mov    %ecx,%eax
  803216:	89 f2                	mov    %esi,%edx
  803218:	83 c4 1c             	add    $0x1c,%esp
  80321b:	5b                   	pop    %ebx
  80321c:	5e                   	pop    %esi
  80321d:	5f                   	pop    %edi
  80321e:	5d                   	pop    %ebp
  80321f:	c3                   	ret    
  803220:	3b 04 24             	cmp    (%esp),%eax
  803223:	72 06                	jb     80322b <__umoddi3+0x113>
  803225:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803229:	77 0f                	ja     80323a <__umoddi3+0x122>
  80322b:	89 f2                	mov    %esi,%edx
  80322d:	29 f9                	sub    %edi,%ecx
  80322f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803233:	89 14 24             	mov    %edx,(%esp)
  803236:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80323a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80323e:	8b 14 24             	mov    (%esp),%edx
  803241:	83 c4 1c             	add    $0x1c,%esp
  803244:	5b                   	pop    %ebx
  803245:	5e                   	pop    %esi
  803246:	5f                   	pop    %edi
  803247:	5d                   	pop    %ebp
  803248:	c3                   	ret    
  803249:	8d 76 00             	lea    0x0(%esi),%esi
  80324c:	2b 04 24             	sub    (%esp),%eax
  80324f:	19 fa                	sbb    %edi,%edx
  803251:	89 d1                	mov    %edx,%ecx
  803253:	89 c6                	mov    %eax,%esi
  803255:	e9 71 ff ff ff       	jmp    8031cb <__umoddi3+0xb3>
  80325a:	66 90                	xchg   %ax,%ax
  80325c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803260:	72 ea                	jb     80324c <__umoddi3+0x134>
  803262:	89 d9                	mov    %ebx,%ecx
  803264:	e9 62 ff ff ff       	jmp    8031cb <__umoddi3+0xb3>
