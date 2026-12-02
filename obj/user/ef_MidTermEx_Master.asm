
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
  800050:	e8 e9 1c 00 00       	call   801d3e <smalloc>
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
  800074:	e8 c5 1c 00 00       	call   801d3e <smalloc>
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
  8000a9:	e8 90 1c 00 00       	call   801d3e <smalloc>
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
  8000d5:	e8 ef 2a 00 00       	call   802bc9 <create_semaphore>
  8000da:	83 c4 0c             	add    $0xc,%esp
		finished = create_semaphore("finished", 0);
  8000dd:	8d 45 c0             	lea    -0x40(%ebp),%eax
  8000e0:	83 ec 04             	sub    $0x4,%esp
  8000e3:	6a 00                	push   $0x0
  8000e5:	68 b9 2e 80 00       	push   $0x802eb9
  8000ea:	50                   	push   %eax
  8000eb:	e8 d9 2a 00 00       	call   802bc9 <create_semaphore>
  8000f0:	83 c4 0c             	add    $0xc,%esp
		finishedCountMutex = create_semaphore("finishedCountMutex", 1);
  8000f3:	8d 45 bc             	lea    -0x44(%ebp),%eax
  8000f6:	83 ec 04             	sub    $0x4,%esp
  8000f9:	6a 01                	push   $0x1
  8000fb:	68 c2 2e 80 00       	push   $0x802ec2
  800100:	50                   	push   %eax
  800101:	e8 c3 2a 00 00       	call   802bc9 <create_semaphore>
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
  800123:	68 d5 2e 80 00       	push   $0x802ed5
  800128:	e8 f6 1f 00 00       	call   802123 <sys_create_env>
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
  80014d:	68 df 2e 80 00       	push   $0x802edf
  800152:	e8 cc 1f 00 00       	call   802123 <sys_create_env>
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
  800178:	e8 a1 03 00 00       	call   80051e <_panic>

	//Run the 2 processes
	sys_run_env(envIdProcessA);
  80017d:	83 ec 0c             	sub    $0xc,%esp
  800180:	ff 75 d4             	pushl  -0x2c(%ebp)
  800183:	e8 b9 1f 00 00       	call   802141 <sys_run_env>
  800188:	83 c4 10             	add    $0x10,%esp
	//env_sleep(10000);
	sys_run_env(envIdProcessB);
  80018b:	83 ec 0c             	sub    $0xc,%esp
  80018e:	ff 75 d0             	pushl  -0x30(%ebp)
  800191:	e8 ab 1f 00 00       	call   802141 <sys_run_env>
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
  8001a9:	e8 4f 2a 00 00       	call   802bfd <wait_semaphore>
  8001ae:	83 c4 10             	add    $0x10,%esp
		wait_semaphore(finished);
  8001b1:	83 ec 0c             	sub    $0xc,%esp
  8001b4:	ff 75 c0             	pushl  -0x40(%ebp)
  8001b7:	e8 41 2a 00 00       	call   802bfd <wait_semaphore>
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
  8001da:	e8 7f 06 00 00       	call   80085e <atomic_cprintf>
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
  8001fb:	e8 1e 03 00 00       	call   80051e <_panic>

	int32 parentenvID = sys_getparentenvid();
  800200:	e8 a5 1f 00 00       	call   8021aa <sys_getparentenvid>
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
  800224:	e8 bf 1b 00 00       	call   801de8 <sget>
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
  800264:	e8 28 21 00 00       	call   802391 <sys_utilities>
  800269:	83 c4 10             	add    $0x10,%esp
		{
			sys_destroy_env(envIdProcessA);
  80026c:	83 ec 0c             	sub    $0xc,%esp
  80026f:	ff 75 d4             	pushl  -0x2c(%ebp)
  800272:	e8 e6 1e 00 00       	call   80215d <sys_destroy_env>
  800277:	83 c4 10             	add    $0x10,%esp
			sys_destroy_env(envIdProcessB);
  80027a:	83 ec 0c             	sub    $0xc,%esp
  80027d:	ff 75 d0             	pushl  -0x30(%ebp)
  800280:	e8 d8 1e 00 00       	call   80215d <sys_destroy_env>
  800285:	83 c4 10             	add    $0x10,%esp
		}
		sys_utilities(changeIntCmd, 1);
  800288:	83 ec 08             	sub    $0x8,%esp
  80028b:	6a 01                	push   $0x1
  80028d:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  800293:	50                   	push   %eax
  800294:	e8 f8 20 00 00       	call   802391 <sys_utilities>
  800299:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80029c:	e8 78 1c 00 00       	call   801f19 <sys_lock_cons>
		{
			(*AllFinish)++ ;
  8002a1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8002a4:	8b 00                	mov    (%eax),%eax
  8002a6:	8d 50 01             	lea    0x1(%eax),%edx
  8002a9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8002ac:	89 10                	mov    %edx,(%eax)
		}
		sys_unlock_cons();
  8002ae:	e8 80 1c 00 00       	call   801f33 <sys_unlock_cons>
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
  8002c9:	e8 c3 1e 00 00       	call   802191 <sys_getenvindex>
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
  80032e:	0f 84 b8 01 00 00    	je     8004ec <libmain+0x22f>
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
  800372:	e8 1a 20 00 00       	call   802391 <sys_utilities>
  800377:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80037a:	e8 9a 1b 00 00       	call   801f19 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80037f:	83 ec 0c             	sub    $0xc,%esp
  800382:	68 0c 30 80 00       	push   $0x80300c
  800387:	e8 60 04 00 00       	call   8007ec <cprintf>
  80038c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80038f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800392:	85 c0                	test   %eax,%eax
  800394:	74 58                	je     8003ee <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800396:	e8 14 20 00 00       	call   8023af <sys_get_optimal_num_faults>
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
  8003d1:	e8 bb 1f 00 00       	call   802391 <sys_utilities>
  8003d6:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003d9:	83 ec 08             	sub    $0x8,%esp
  8003dc:	ff 75 dc             	pushl  -0x24(%ebp)
  8003df:	68 34 30 80 00       	push   $0x803034
  8003e4:	e8 03 04 00 00       	call   8007ec <cprintf>
  8003e9:	83 c4 10             	add    $0x10,%esp
  8003ec:	eb 59                	jmp    800447 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003ee:	a1 20 40 80 00       	mov    0x804020,%eax
  8003f3:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8003f9:	a1 20 40 80 00       	mov    0x804020,%eax
  8003fe:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800404:	83 ec 04             	sub    $0x4,%esp
  800407:	52                   	push   %edx
  800408:	50                   	push   %eax
  800409:	68 58 30 80 00       	push   $0x803058
  80040e:	e8 d9 03 00 00       	call   8007ec <cprintf>
  800413:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800416:	a1 20 40 80 00       	mov    0x804020,%eax
  80041b:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800421:	a1 20 40 80 00       	mov    0x804020,%eax
  800426:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80042c:	a1 20 40 80 00       	mov    0x804020,%eax
  800431:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800437:	51                   	push   %ecx
  800438:	52                   	push   %edx
  800439:	50                   	push   %eax
  80043a:	68 80 30 80 00       	push   $0x803080
  80043f:	e8 a8 03 00 00       	call   8007ec <cprintf>
  800444:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800447:	a1 20 40 80 00       	mov    0x804020,%eax
  80044c:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800452:	83 ec 08             	sub    $0x8,%esp
  800455:	50                   	push   %eax
  800456:	68 d8 30 80 00       	push   $0x8030d8
  80045b:	e8 8c 03 00 00       	call   8007ec <cprintf>
  800460:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800463:	83 ec 0c             	sub    $0xc,%esp
  800466:	68 ec 30 80 00       	push   $0x8030ec
  80046b:	e8 7c 03 00 00       	call   8007ec <cprintf>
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
  800495:	68 03 31 80 00       	push   $0x803103
  80049a:	e8 4d 03 00 00       	call   8007ec <cprintf>
  80049f:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8004a2:	ff 45 e4             	incl   -0x1c(%ebp)
  8004a5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004a9:	7e d1                	jle    80047c <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8004ab:	83 ec 0c             	sub    $0xc,%esp
  8004ae:	68 12 31 80 00       	push   $0x803112
  8004b3:	e8 34 03 00 00       	call   8007ec <cprintf>
  8004b8:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8004bb:	a1 20 40 80 00       	mov    0x804020,%eax
  8004c0:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8004c6:	83 ec 08             	sub    $0x8,%esp
  8004c9:	50                   	push   %eax
  8004ca:	68 16 31 80 00       	push   $0x803116
  8004cf:	e8 18 03 00 00       	call   8007ec <cprintf>
  8004d4:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004d7:	83 ec 0c             	sub    $0xc,%esp
  8004da:	68 0c 30 80 00       	push   $0x80300c
  8004df:	e8 08 03 00 00       	call   8007ec <cprintf>
  8004e4:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004e7:	e8 47 1a 00 00       	call   801f33 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004ec:	e8 1f 00 00 00       	call   800510 <exit>
}
  8004f1:	90                   	nop
  8004f2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004f5:	5b                   	pop    %ebx
  8004f6:	5e                   	pop    %esi
  8004f7:	5f                   	pop    %edi
  8004f8:	5d                   	pop    %ebp
  8004f9:	c3                   	ret    

008004fa <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004fa:	55                   	push   %ebp
  8004fb:	89 e5                	mov    %esp,%ebp
  8004fd:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800500:	83 ec 0c             	sub    $0xc,%esp
  800503:	6a 00                	push   $0x0
  800505:	e8 53 1c 00 00       	call   80215d <sys_destroy_env>
  80050a:	83 c4 10             	add    $0x10,%esp
}
  80050d:	90                   	nop
  80050e:	c9                   	leave  
  80050f:	c3                   	ret    

00800510 <exit>:

void
exit(void)
{
  800510:	55                   	push   %ebp
  800511:	89 e5                	mov    %esp,%ebp
  800513:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800516:	e8 a8 1c 00 00       	call   8021c3 <sys_exit_env>
}
  80051b:	90                   	nop
  80051c:	c9                   	leave  
  80051d:	c3                   	ret    

0080051e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80051e:	55                   	push   %ebp
  80051f:	89 e5                	mov    %esp,%ebp
  800521:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800524:	8d 45 10             	lea    0x10(%ebp),%eax
  800527:	83 c0 04             	add    $0x4,%eax
  80052a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80052d:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800532:	85 c0                	test   %eax,%eax
  800534:	74 16                	je     80054c <_panic+0x2e>
		cprintf("%s: ", argv0);
  800536:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  80053b:	83 ec 08             	sub    $0x8,%esp
  80053e:	50                   	push   %eax
  80053f:	68 f8 31 80 00       	push   $0x8031f8
  800544:	e8 a3 02 00 00       	call   8007ec <cprintf>
  800549:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80054c:	a1 04 40 80 00       	mov    0x804004,%eax
  800551:	83 ec 0c             	sub    $0xc,%esp
  800554:	ff 75 0c             	pushl  0xc(%ebp)
  800557:	ff 75 08             	pushl  0x8(%ebp)
  80055a:	50                   	push   %eax
  80055b:	68 00 32 80 00       	push   $0x803200
  800560:	6a 74                	push   $0x74
  800562:	e8 b2 02 00 00       	call   800819 <cprintf_colored>
  800567:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80056a:	8b 45 10             	mov    0x10(%ebp),%eax
  80056d:	83 ec 08             	sub    $0x8,%esp
  800570:	ff 75 f4             	pushl  -0xc(%ebp)
  800573:	50                   	push   %eax
  800574:	e8 04 02 00 00       	call   80077d <vcprintf>
  800579:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80057c:	83 ec 08             	sub    $0x8,%esp
  80057f:	6a 00                	push   $0x0
  800581:	68 28 32 80 00       	push   $0x803228
  800586:	e8 f2 01 00 00       	call   80077d <vcprintf>
  80058b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80058e:	e8 7d ff ff ff       	call   800510 <exit>

	// should not return here
	while (1) ;
  800593:	eb fe                	jmp    800593 <_panic+0x75>

00800595 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800595:	55                   	push   %ebp
  800596:	89 e5                	mov    %esp,%ebp
  800598:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80059b:	a1 20 40 80 00       	mov    0x804020,%eax
  8005a0:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a9:	39 c2                	cmp    %eax,%edx
  8005ab:	74 14                	je     8005c1 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8005ad:	83 ec 04             	sub    $0x4,%esp
  8005b0:	68 2c 32 80 00       	push   $0x80322c
  8005b5:	6a 26                	push   $0x26
  8005b7:	68 78 32 80 00       	push   $0x803278
  8005bc:	e8 5d ff ff ff       	call   80051e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005c1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005c8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005cf:	e9 c5 00 00 00       	jmp    800699 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005d7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005de:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e1:	01 d0                	add    %edx,%eax
  8005e3:	8b 00                	mov    (%eax),%eax
  8005e5:	85 c0                	test   %eax,%eax
  8005e7:	75 08                	jne    8005f1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005e9:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005ec:	e9 a5 00 00 00       	jmp    800696 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005f1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005f8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005ff:	eb 69                	jmp    80066a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800601:	a1 20 40 80 00       	mov    0x804020,%eax
  800606:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80060c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80060f:	89 d0                	mov    %edx,%eax
  800611:	01 c0                	add    %eax,%eax
  800613:	01 d0                	add    %edx,%eax
  800615:	c1 e0 03             	shl    $0x3,%eax
  800618:	01 c8                	add    %ecx,%eax
  80061a:	8a 40 04             	mov    0x4(%eax),%al
  80061d:	84 c0                	test   %al,%al
  80061f:	75 46                	jne    800667 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800621:	a1 20 40 80 00       	mov    0x804020,%eax
  800626:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80062c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80062f:	89 d0                	mov    %edx,%eax
  800631:	01 c0                	add    %eax,%eax
  800633:	01 d0                	add    %edx,%eax
  800635:	c1 e0 03             	shl    $0x3,%eax
  800638:	01 c8                	add    %ecx,%eax
  80063a:	8b 00                	mov    (%eax),%eax
  80063c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80063f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800642:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800647:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800649:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80064c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800653:	8b 45 08             	mov    0x8(%ebp),%eax
  800656:	01 c8                	add    %ecx,%eax
  800658:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80065a:	39 c2                	cmp    %eax,%edx
  80065c:	75 09                	jne    800667 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80065e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800665:	eb 15                	jmp    80067c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800667:	ff 45 e8             	incl   -0x18(%ebp)
  80066a:	a1 20 40 80 00       	mov    0x804020,%eax
  80066f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800675:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800678:	39 c2                	cmp    %eax,%edx
  80067a:	77 85                	ja     800601 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80067c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800680:	75 14                	jne    800696 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800682:	83 ec 04             	sub    $0x4,%esp
  800685:	68 84 32 80 00       	push   $0x803284
  80068a:	6a 3a                	push   $0x3a
  80068c:	68 78 32 80 00       	push   $0x803278
  800691:	e8 88 fe ff ff       	call   80051e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800696:	ff 45 f0             	incl   -0x10(%ebp)
  800699:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80069c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80069f:	0f 8c 2f ff ff ff    	jl     8005d4 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8006a5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006ac:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006b3:	eb 26                	jmp    8006db <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006b5:	a1 20 40 80 00       	mov    0x804020,%eax
  8006ba:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8006c0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006c3:	89 d0                	mov    %edx,%eax
  8006c5:	01 c0                	add    %eax,%eax
  8006c7:	01 d0                	add    %edx,%eax
  8006c9:	c1 e0 03             	shl    $0x3,%eax
  8006cc:	01 c8                	add    %ecx,%eax
  8006ce:	8a 40 04             	mov    0x4(%eax),%al
  8006d1:	3c 01                	cmp    $0x1,%al
  8006d3:	75 03                	jne    8006d8 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006d5:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006d8:	ff 45 e0             	incl   -0x20(%ebp)
  8006db:	a1 20 40 80 00       	mov    0x804020,%eax
  8006e0:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8006e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006e9:	39 c2                	cmp    %eax,%edx
  8006eb:	77 c8                	ja     8006b5 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006f0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006f3:	74 14                	je     800709 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006f5:	83 ec 04             	sub    $0x4,%esp
  8006f8:	68 d8 32 80 00       	push   $0x8032d8
  8006fd:	6a 44                	push   $0x44
  8006ff:	68 78 32 80 00       	push   $0x803278
  800704:	e8 15 fe ff ff       	call   80051e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800709:	90                   	nop
  80070a:	c9                   	leave  
  80070b:	c3                   	ret    

0080070c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80070c:	55                   	push   %ebp
  80070d:	89 e5                	mov    %esp,%ebp
  80070f:	53                   	push   %ebx
  800710:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800713:	8b 45 0c             	mov    0xc(%ebp),%eax
  800716:	8b 00                	mov    (%eax),%eax
  800718:	8d 48 01             	lea    0x1(%eax),%ecx
  80071b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80071e:	89 0a                	mov    %ecx,(%edx)
  800720:	8b 55 08             	mov    0x8(%ebp),%edx
  800723:	88 d1                	mov    %dl,%cl
  800725:	8b 55 0c             	mov    0xc(%ebp),%edx
  800728:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80072c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80072f:	8b 00                	mov    (%eax),%eax
  800731:	3d ff 00 00 00       	cmp    $0xff,%eax
  800736:	75 30                	jne    800768 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800738:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  80073e:	a0 40 40 80 00       	mov    0x804040,%al
  800743:	0f b6 c0             	movzbl %al,%eax
  800746:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800749:	8b 09                	mov    (%ecx),%ecx
  80074b:	89 cb                	mov    %ecx,%ebx
  80074d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800750:	83 c1 08             	add    $0x8,%ecx
  800753:	52                   	push   %edx
  800754:	50                   	push   %eax
  800755:	53                   	push   %ebx
  800756:	51                   	push   %ecx
  800757:	e8 79 17 00 00       	call   801ed5 <sys_cputs>
  80075c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80075f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800762:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800768:	8b 45 0c             	mov    0xc(%ebp),%eax
  80076b:	8b 40 04             	mov    0x4(%eax),%eax
  80076e:	8d 50 01             	lea    0x1(%eax),%edx
  800771:	8b 45 0c             	mov    0xc(%ebp),%eax
  800774:	89 50 04             	mov    %edx,0x4(%eax)
}
  800777:	90                   	nop
  800778:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80077b:	c9                   	leave  
  80077c:	c3                   	ret    

0080077d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80077d:	55                   	push   %ebp
  80077e:	89 e5                	mov    %esp,%ebp
  800780:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800786:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80078d:	00 00 00 
	b.cnt = 0;
  800790:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800797:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80079a:	ff 75 0c             	pushl  0xc(%ebp)
  80079d:	ff 75 08             	pushl  0x8(%ebp)
  8007a0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007a6:	50                   	push   %eax
  8007a7:	68 0c 07 80 00       	push   $0x80070c
  8007ac:	e8 5a 02 00 00       	call   800a0b <vprintfmt>
  8007b1:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007b4:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  8007ba:	a0 40 40 80 00       	mov    0x804040,%al
  8007bf:	0f b6 c0             	movzbl %al,%eax
  8007c2:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007c8:	52                   	push   %edx
  8007c9:	50                   	push   %eax
  8007ca:	51                   	push   %ecx
  8007cb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007d1:	83 c0 08             	add    $0x8,%eax
  8007d4:	50                   	push   %eax
  8007d5:	e8 fb 16 00 00       	call   801ed5 <sys_cputs>
  8007da:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007dd:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8007e4:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007ea:	c9                   	leave  
  8007eb:	c3                   	ret    

008007ec <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007ec:	55                   	push   %ebp
  8007ed:	89 e5                	mov    %esp,%ebp
  8007ef:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007f2:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8007f9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800802:	83 ec 08             	sub    $0x8,%esp
  800805:	ff 75 f4             	pushl  -0xc(%ebp)
  800808:	50                   	push   %eax
  800809:	e8 6f ff ff ff       	call   80077d <vcprintf>
  80080e:	83 c4 10             	add    $0x10,%esp
  800811:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800814:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800817:	c9                   	leave  
  800818:	c3                   	ret    

00800819 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800819:	55                   	push   %ebp
  80081a:	89 e5                	mov    %esp,%ebp
  80081c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80081f:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800826:	8b 45 08             	mov    0x8(%ebp),%eax
  800829:	c1 e0 08             	shl    $0x8,%eax
  80082c:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800831:	8d 45 0c             	lea    0xc(%ebp),%eax
  800834:	83 c0 04             	add    $0x4,%eax
  800837:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80083a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80083d:	83 ec 08             	sub    $0x8,%esp
  800840:	ff 75 f4             	pushl  -0xc(%ebp)
  800843:	50                   	push   %eax
  800844:	e8 34 ff ff ff       	call   80077d <vcprintf>
  800849:	83 c4 10             	add    $0x10,%esp
  80084c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80084f:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800856:	07 00 00 

	return cnt;
  800859:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80085c:	c9                   	leave  
  80085d:	c3                   	ret    

0080085e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80085e:	55                   	push   %ebp
  80085f:	89 e5                	mov    %esp,%ebp
  800861:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800864:	e8 b0 16 00 00       	call   801f19 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800869:	8d 45 0c             	lea    0xc(%ebp),%eax
  80086c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80086f:	8b 45 08             	mov    0x8(%ebp),%eax
  800872:	83 ec 08             	sub    $0x8,%esp
  800875:	ff 75 f4             	pushl  -0xc(%ebp)
  800878:	50                   	push   %eax
  800879:	e8 ff fe ff ff       	call   80077d <vcprintf>
  80087e:	83 c4 10             	add    $0x10,%esp
  800881:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800884:	e8 aa 16 00 00       	call   801f33 <sys_unlock_cons>
	return cnt;
  800889:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80088c:	c9                   	leave  
  80088d:	c3                   	ret    

0080088e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80088e:	55                   	push   %ebp
  80088f:	89 e5                	mov    %esp,%ebp
  800891:	53                   	push   %ebx
  800892:	83 ec 14             	sub    $0x14,%esp
  800895:	8b 45 10             	mov    0x10(%ebp),%eax
  800898:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80089b:	8b 45 14             	mov    0x14(%ebp),%eax
  80089e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8008a1:	8b 45 18             	mov    0x18(%ebp),%eax
  8008a4:	ba 00 00 00 00       	mov    $0x0,%edx
  8008a9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008ac:	77 55                	ja     800903 <printnum+0x75>
  8008ae:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8008b1:	72 05                	jb     8008b8 <printnum+0x2a>
  8008b3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008b6:	77 4b                	ja     800903 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008b8:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008bb:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008be:	8b 45 18             	mov    0x18(%ebp),%eax
  8008c1:	ba 00 00 00 00       	mov    $0x0,%edx
  8008c6:	52                   	push   %edx
  8008c7:	50                   	push   %eax
  8008c8:	ff 75 f4             	pushl  -0xc(%ebp)
  8008cb:	ff 75 f0             	pushl  -0x10(%ebp)
  8008ce:	e8 69 23 00 00       	call   802c3c <__udivdi3>
  8008d3:	83 c4 10             	add    $0x10,%esp
  8008d6:	83 ec 04             	sub    $0x4,%esp
  8008d9:	ff 75 20             	pushl  0x20(%ebp)
  8008dc:	53                   	push   %ebx
  8008dd:	ff 75 18             	pushl  0x18(%ebp)
  8008e0:	52                   	push   %edx
  8008e1:	50                   	push   %eax
  8008e2:	ff 75 0c             	pushl  0xc(%ebp)
  8008e5:	ff 75 08             	pushl  0x8(%ebp)
  8008e8:	e8 a1 ff ff ff       	call   80088e <printnum>
  8008ed:	83 c4 20             	add    $0x20,%esp
  8008f0:	eb 1a                	jmp    80090c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008f2:	83 ec 08             	sub    $0x8,%esp
  8008f5:	ff 75 0c             	pushl  0xc(%ebp)
  8008f8:	ff 75 20             	pushl  0x20(%ebp)
  8008fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fe:	ff d0                	call   *%eax
  800900:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800903:	ff 4d 1c             	decl   0x1c(%ebp)
  800906:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80090a:	7f e6                	jg     8008f2 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80090c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80090f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800914:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800917:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80091a:	53                   	push   %ebx
  80091b:	51                   	push   %ecx
  80091c:	52                   	push   %edx
  80091d:	50                   	push   %eax
  80091e:	e8 29 24 00 00       	call   802d4c <__umoddi3>
  800923:	83 c4 10             	add    $0x10,%esp
  800926:	05 54 35 80 00       	add    $0x803554,%eax
  80092b:	8a 00                	mov    (%eax),%al
  80092d:	0f be c0             	movsbl %al,%eax
  800930:	83 ec 08             	sub    $0x8,%esp
  800933:	ff 75 0c             	pushl  0xc(%ebp)
  800936:	50                   	push   %eax
  800937:	8b 45 08             	mov    0x8(%ebp),%eax
  80093a:	ff d0                	call   *%eax
  80093c:	83 c4 10             	add    $0x10,%esp
}
  80093f:	90                   	nop
  800940:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800943:	c9                   	leave  
  800944:	c3                   	ret    

00800945 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800945:	55                   	push   %ebp
  800946:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800948:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80094c:	7e 1c                	jle    80096a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80094e:	8b 45 08             	mov    0x8(%ebp),%eax
  800951:	8b 00                	mov    (%eax),%eax
  800953:	8d 50 08             	lea    0x8(%eax),%edx
  800956:	8b 45 08             	mov    0x8(%ebp),%eax
  800959:	89 10                	mov    %edx,(%eax)
  80095b:	8b 45 08             	mov    0x8(%ebp),%eax
  80095e:	8b 00                	mov    (%eax),%eax
  800960:	83 e8 08             	sub    $0x8,%eax
  800963:	8b 50 04             	mov    0x4(%eax),%edx
  800966:	8b 00                	mov    (%eax),%eax
  800968:	eb 40                	jmp    8009aa <getuint+0x65>
	else if (lflag)
  80096a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80096e:	74 1e                	je     80098e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800970:	8b 45 08             	mov    0x8(%ebp),%eax
  800973:	8b 00                	mov    (%eax),%eax
  800975:	8d 50 04             	lea    0x4(%eax),%edx
  800978:	8b 45 08             	mov    0x8(%ebp),%eax
  80097b:	89 10                	mov    %edx,(%eax)
  80097d:	8b 45 08             	mov    0x8(%ebp),%eax
  800980:	8b 00                	mov    (%eax),%eax
  800982:	83 e8 04             	sub    $0x4,%eax
  800985:	8b 00                	mov    (%eax),%eax
  800987:	ba 00 00 00 00       	mov    $0x0,%edx
  80098c:	eb 1c                	jmp    8009aa <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80098e:	8b 45 08             	mov    0x8(%ebp),%eax
  800991:	8b 00                	mov    (%eax),%eax
  800993:	8d 50 04             	lea    0x4(%eax),%edx
  800996:	8b 45 08             	mov    0x8(%ebp),%eax
  800999:	89 10                	mov    %edx,(%eax)
  80099b:	8b 45 08             	mov    0x8(%ebp),%eax
  80099e:	8b 00                	mov    (%eax),%eax
  8009a0:	83 e8 04             	sub    $0x4,%eax
  8009a3:	8b 00                	mov    (%eax),%eax
  8009a5:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8009aa:	5d                   	pop    %ebp
  8009ab:	c3                   	ret    

008009ac <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8009ac:	55                   	push   %ebp
  8009ad:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8009af:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8009b3:	7e 1c                	jle    8009d1 <getint+0x25>
		return va_arg(*ap, long long);
  8009b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b8:	8b 00                	mov    (%eax),%eax
  8009ba:	8d 50 08             	lea    0x8(%eax),%edx
  8009bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c0:	89 10                	mov    %edx,(%eax)
  8009c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c5:	8b 00                	mov    (%eax),%eax
  8009c7:	83 e8 08             	sub    $0x8,%eax
  8009ca:	8b 50 04             	mov    0x4(%eax),%edx
  8009cd:	8b 00                	mov    (%eax),%eax
  8009cf:	eb 38                	jmp    800a09 <getint+0x5d>
	else if (lflag)
  8009d1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009d5:	74 1a                	je     8009f1 <getint+0x45>
		return va_arg(*ap, long);
  8009d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009da:	8b 00                	mov    (%eax),%eax
  8009dc:	8d 50 04             	lea    0x4(%eax),%edx
  8009df:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e2:	89 10                	mov    %edx,(%eax)
  8009e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e7:	8b 00                	mov    (%eax),%eax
  8009e9:	83 e8 04             	sub    $0x4,%eax
  8009ec:	8b 00                	mov    (%eax),%eax
  8009ee:	99                   	cltd   
  8009ef:	eb 18                	jmp    800a09 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f4:	8b 00                	mov    (%eax),%eax
  8009f6:	8d 50 04             	lea    0x4(%eax),%edx
  8009f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fc:	89 10                	mov    %edx,(%eax)
  8009fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800a01:	8b 00                	mov    (%eax),%eax
  800a03:	83 e8 04             	sub    $0x4,%eax
  800a06:	8b 00                	mov    (%eax),%eax
  800a08:	99                   	cltd   
}
  800a09:	5d                   	pop    %ebp
  800a0a:	c3                   	ret    

00800a0b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800a0b:	55                   	push   %ebp
  800a0c:	89 e5                	mov    %esp,%ebp
  800a0e:	56                   	push   %esi
  800a0f:	53                   	push   %ebx
  800a10:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a13:	eb 17                	jmp    800a2c <vprintfmt+0x21>
			if (ch == '\0')
  800a15:	85 db                	test   %ebx,%ebx
  800a17:	0f 84 c1 03 00 00    	je     800dde <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a1d:	83 ec 08             	sub    $0x8,%esp
  800a20:	ff 75 0c             	pushl  0xc(%ebp)
  800a23:	53                   	push   %ebx
  800a24:	8b 45 08             	mov    0x8(%ebp),%eax
  800a27:	ff d0                	call   *%eax
  800a29:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a2c:	8b 45 10             	mov    0x10(%ebp),%eax
  800a2f:	8d 50 01             	lea    0x1(%eax),%edx
  800a32:	89 55 10             	mov    %edx,0x10(%ebp)
  800a35:	8a 00                	mov    (%eax),%al
  800a37:	0f b6 d8             	movzbl %al,%ebx
  800a3a:	83 fb 25             	cmp    $0x25,%ebx
  800a3d:	75 d6                	jne    800a15 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a3f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a43:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a4a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a51:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a58:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a5f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a62:	8d 50 01             	lea    0x1(%eax),%edx
  800a65:	89 55 10             	mov    %edx,0x10(%ebp)
  800a68:	8a 00                	mov    (%eax),%al
  800a6a:	0f b6 d8             	movzbl %al,%ebx
  800a6d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a70:	83 f8 5b             	cmp    $0x5b,%eax
  800a73:	0f 87 3d 03 00 00    	ja     800db6 <vprintfmt+0x3ab>
  800a79:	8b 04 85 78 35 80 00 	mov    0x803578(,%eax,4),%eax
  800a80:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a82:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a86:	eb d7                	jmp    800a5f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a88:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a8c:	eb d1                	jmp    800a5f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a8e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a95:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a98:	89 d0                	mov    %edx,%eax
  800a9a:	c1 e0 02             	shl    $0x2,%eax
  800a9d:	01 d0                	add    %edx,%eax
  800a9f:	01 c0                	add    %eax,%eax
  800aa1:	01 d8                	add    %ebx,%eax
  800aa3:	83 e8 30             	sub    $0x30,%eax
  800aa6:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800aa9:	8b 45 10             	mov    0x10(%ebp),%eax
  800aac:	8a 00                	mov    (%eax),%al
  800aae:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ab1:	83 fb 2f             	cmp    $0x2f,%ebx
  800ab4:	7e 3e                	jle    800af4 <vprintfmt+0xe9>
  800ab6:	83 fb 39             	cmp    $0x39,%ebx
  800ab9:	7f 39                	jg     800af4 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800abb:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800abe:	eb d5                	jmp    800a95 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800ac0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ac3:	83 c0 04             	add    $0x4,%eax
  800ac6:	89 45 14             	mov    %eax,0x14(%ebp)
  800ac9:	8b 45 14             	mov    0x14(%ebp),%eax
  800acc:	83 e8 04             	sub    $0x4,%eax
  800acf:	8b 00                	mov    (%eax),%eax
  800ad1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800ad4:	eb 1f                	jmp    800af5 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800ad6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ada:	79 83                	jns    800a5f <vprintfmt+0x54>
				width = 0;
  800adc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ae3:	e9 77 ff ff ff       	jmp    800a5f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800ae8:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800aef:	e9 6b ff ff ff       	jmp    800a5f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800af4:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800af5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800af9:	0f 89 60 ff ff ff    	jns    800a5f <vprintfmt+0x54>
				width = precision, precision = -1;
  800aff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b02:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800b05:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800b0c:	e9 4e ff ff ff       	jmp    800a5f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800b11:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b14:	e9 46 ff ff ff       	jmp    800a5f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b19:	8b 45 14             	mov    0x14(%ebp),%eax
  800b1c:	83 c0 04             	add    $0x4,%eax
  800b1f:	89 45 14             	mov    %eax,0x14(%ebp)
  800b22:	8b 45 14             	mov    0x14(%ebp),%eax
  800b25:	83 e8 04             	sub    $0x4,%eax
  800b28:	8b 00                	mov    (%eax),%eax
  800b2a:	83 ec 08             	sub    $0x8,%esp
  800b2d:	ff 75 0c             	pushl  0xc(%ebp)
  800b30:	50                   	push   %eax
  800b31:	8b 45 08             	mov    0x8(%ebp),%eax
  800b34:	ff d0                	call   *%eax
  800b36:	83 c4 10             	add    $0x10,%esp
			break;
  800b39:	e9 9b 02 00 00       	jmp    800dd9 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b41:	83 c0 04             	add    $0x4,%eax
  800b44:	89 45 14             	mov    %eax,0x14(%ebp)
  800b47:	8b 45 14             	mov    0x14(%ebp),%eax
  800b4a:	83 e8 04             	sub    $0x4,%eax
  800b4d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b4f:	85 db                	test   %ebx,%ebx
  800b51:	79 02                	jns    800b55 <vprintfmt+0x14a>
				err = -err;
  800b53:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b55:	83 fb 64             	cmp    $0x64,%ebx
  800b58:	7f 0b                	jg     800b65 <vprintfmt+0x15a>
  800b5a:	8b 34 9d c0 33 80 00 	mov    0x8033c0(,%ebx,4),%esi
  800b61:	85 f6                	test   %esi,%esi
  800b63:	75 19                	jne    800b7e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b65:	53                   	push   %ebx
  800b66:	68 65 35 80 00       	push   $0x803565
  800b6b:	ff 75 0c             	pushl  0xc(%ebp)
  800b6e:	ff 75 08             	pushl  0x8(%ebp)
  800b71:	e8 70 02 00 00       	call   800de6 <printfmt>
  800b76:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b79:	e9 5b 02 00 00       	jmp    800dd9 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b7e:	56                   	push   %esi
  800b7f:	68 6e 35 80 00       	push   $0x80356e
  800b84:	ff 75 0c             	pushl  0xc(%ebp)
  800b87:	ff 75 08             	pushl  0x8(%ebp)
  800b8a:	e8 57 02 00 00       	call   800de6 <printfmt>
  800b8f:	83 c4 10             	add    $0x10,%esp
			break;
  800b92:	e9 42 02 00 00       	jmp    800dd9 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b97:	8b 45 14             	mov    0x14(%ebp),%eax
  800b9a:	83 c0 04             	add    $0x4,%eax
  800b9d:	89 45 14             	mov    %eax,0x14(%ebp)
  800ba0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ba3:	83 e8 04             	sub    $0x4,%eax
  800ba6:	8b 30                	mov    (%eax),%esi
  800ba8:	85 f6                	test   %esi,%esi
  800baa:	75 05                	jne    800bb1 <vprintfmt+0x1a6>
				p = "(null)";
  800bac:	be 71 35 80 00       	mov    $0x803571,%esi
			if (width > 0 && padc != '-')
  800bb1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bb5:	7e 6d                	jle    800c24 <vprintfmt+0x219>
  800bb7:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800bbb:	74 67                	je     800c24 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800bbd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bc0:	83 ec 08             	sub    $0x8,%esp
  800bc3:	50                   	push   %eax
  800bc4:	56                   	push   %esi
  800bc5:	e8 1e 03 00 00       	call   800ee8 <strnlen>
  800bca:	83 c4 10             	add    $0x10,%esp
  800bcd:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bd0:	eb 16                	jmp    800be8 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bd2:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bd6:	83 ec 08             	sub    $0x8,%esp
  800bd9:	ff 75 0c             	pushl  0xc(%ebp)
  800bdc:	50                   	push   %eax
  800bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800be0:	ff d0                	call   *%eax
  800be2:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800be5:	ff 4d e4             	decl   -0x1c(%ebp)
  800be8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bec:	7f e4                	jg     800bd2 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bee:	eb 34                	jmp    800c24 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bf0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bf4:	74 1c                	je     800c12 <vprintfmt+0x207>
  800bf6:	83 fb 1f             	cmp    $0x1f,%ebx
  800bf9:	7e 05                	jle    800c00 <vprintfmt+0x1f5>
  800bfb:	83 fb 7e             	cmp    $0x7e,%ebx
  800bfe:	7e 12                	jle    800c12 <vprintfmt+0x207>
					putch('?', putdat);
  800c00:	83 ec 08             	sub    $0x8,%esp
  800c03:	ff 75 0c             	pushl  0xc(%ebp)
  800c06:	6a 3f                	push   $0x3f
  800c08:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0b:	ff d0                	call   *%eax
  800c0d:	83 c4 10             	add    $0x10,%esp
  800c10:	eb 0f                	jmp    800c21 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800c12:	83 ec 08             	sub    $0x8,%esp
  800c15:	ff 75 0c             	pushl  0xc(%ebp)
  800c18:	53                   	push   %ebx
  800c19:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1c:	ff d0                	call   *%eax
  800c1e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c21:	ff 4d e4             	decl   -0x1c(%ebp)
  800c24:	89 f0                	mov    %esi,%eax
  800c26:	8d 70 01             	lea    0x1(%eax),%esi
  800c29:	8a 00                	mov    (%eax),%al
  800c2b:	0f be d8             	movsbl %al,%ebx
  800c2e:	85 db                	test   %ebx,%ebx
  800c30:	74 24                	je     800c56 <vprintfmt+0x24b>
  800c32:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c36:	78 b8                	js     800bf0 <vprintfmt+0x1e5>
  800c38:	ff 4d e0             	decl   -0x20(%ebp)
  800c3b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c3f:	79 af                	jns    800bf0 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c41:	eb 13                	jmp    800c56 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c43:	83 ec 08             	sub    $0x8,%esp
  800c46:	ff 75 0c             	pushl  0xc(%ebp)
  800c49:	6a 20                	push   $0x20
  800c4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4e:	ff d0                	call   *%eax
  800c50:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c53:	ff 4d e4             	decl   -0x1c(%ebp)
  800c56:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c5a:	7f e7                	jg     800c43 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c5c:	e9 78 01 00 00       	jmp    800dd9 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c61:	83 ec 08             	sub    $0x8,%esp
  800c64:	ff 75 e8             	pushl  -0x18(%ebp)
  800c67:	8d 45 14             	lea    0x14(%ebp),%eax
  800c6a:	50                   	push   %eax
  800c6b:	e8 3c fd ff ff       	call   8009ac <getint>
  800c70:	83 c4 10             	add    $0x10,%esp
  800c73:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c76:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c7c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7f:	85 d2                	test   %edx,%edx
  800c81:	79 23                	jns    800ca6 <vprintfmt+0x29b>
				putch('-', putdat);
  800c83:	83 ec 08             	sub    $0x8,%esp
  800c86:	ff 75 0c             	pushl  0xc(%ebp)
  800c89:	6a 2d                	push   $0x2d
  800c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8e:	ff d0                	call   *%eax
  800c90:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c99:	f7 d8                	neg    %eax
  800c9b:	83 d2 00             	adc    $0x0,%edx
  800c9e:	f7 da                	neg    %edx
  800ca0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ca3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ca6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cad:	e9 bc 00 00 00       	jmp    800d6e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800cb2:	83 ec 08             	sub    $0x8,%esp
  800cb5:	ff 75 e8             	pushl  -0x18(%ebp)
  800cb8:	8d 45 14             	lea    0x14(%ebp),%eax
  800cbb:	50                   	push   %eax
  800cbc:	e8 84 fc ff ff       	call   800945 <getuint>
  800cc1:	83 c4 10             	add    $0x10,%esp
  800cc4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cc7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800cca:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cd1:	e9 98 00 00 00       	jmp    800d6e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cd6:	83 ec 08             	sub    $0x8,%esp
  800cd9:	ff 75 0c             	pushl  0xc(%ebp)
  800cdc:	6a 58                	push   $0x58
  800cde:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce1:	ff d0                	call   *%eax
  800ce3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ce6:	83 ec 08             	sub    $0x8,%esp
  800ce9:	ff 75 0c             	pushl  0xc(%ebp)
  800cec:	6a 58                	push   $0x58
  800cee:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf1:	ff d0                	call   *%eax
  800cf3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cf6:	83 ec 08             	sub    $0x8,%esp
  800cf9:	ff 75 0c             	pushl  0xc(%ebp)
  800cfc:	6a 58                	push   $0x58
  800cfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800d01:	ff d0                	call   *%eax
  800d03:	83 c4 10             	add    $0x10,%esp
			break;
  800d06:	e9 ce 00 00 00       	jmp    800dd9 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800d0b:	83 ec 08             	sub    $0x8,%esp
  800d0e:	ff 75 0c             	pushl  0xc(%ebp)
  800d11:	6a 30                	push   $0x30
  800d13:	8b 45 08             	mov    0x8(%ebp),%eax
  800d16:	ff d0                	call   *%eax
  800d18:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d1b:	83 ec 08             	sub    $0x8,%esp
  800d1e:	ff 75 0c             	pushl  0xc(%ebp)
  800d21:	6a 78                	push   $0x78
  800d23:	8b 45 08             	mov    0x8(%ebp),%eax
  800d26:	ff d0                	call   *%eax
  800d28:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d2b:	8b 45 14             	mov    0x14(%ebp),%eax
  800d2e:	83 c0 04             	add    $0x4,%eax
  800d31:	89 45 14             	mov    %eax,0x14(%ebp)
  800d34:	8b 45 14             	mov    0x14(%ebp),%eax
  800d37:	83 e8 04             	sub    $0x4,%eax
  800d3a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d3c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d3f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d46:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d4d:	eb 1f                	jmp    800d6e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d4f:	83 ec 08             	sub    $0x8,%esp
  800d52:	ff 75 e8             	pushl  -0x18(%ebp)
  800d55:	8d 45 14             	lea    0x14(%ebp),%eax
  800d58:	50                   	push   %eax
  800d59:	e8 e7 fb ff ff       	call   800945 <getuint>
  800d5e:	83 c4 10             	add    $0x10,%esp
  800d61:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d64:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d67:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d6e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d72:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d75:	83 ec 04             	sub    $0x4,%esp
  800d78:	52                   	push   %edx
  800d79:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d7c:	50                   	push   %eax
  800d7d:	ff 75 f4             	pushl  -0xc(%ebp)
  800d80:	ff 75 f0             	pushl  -0x10(%ebp)
  800d83:	ff 75 0c             	pushl  0xc(%ebp)
  800d86:	ff 75 08             	pushl  0x8(%ebp)
  800d89:	e8 00 fb ff ff       	call   80088e <printnum>
  800d8e:	83 c4 20             	add    $0x20,%esp
			break;
  800d91:	eb 46                	jmp    800dd9 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d93:	83 ec 08             	sub    $0x8,%esp
  800d96:	ff 75 0c             	pushl  0xc(%ebp)
  800d99:	53                   	push   %ebx
  800d9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9d:	ff d0                	call   *%eax
  800d9f:	83 c4 10             	add    $0x10,%esp
			break;
  800da2:	eb 35                	jmp    800dd9 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800da4:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800dab:	eb 2c                	jmp    800dd9 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800dad:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800db4:	eb 23                	jmp    800dd9 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800db6:	83 ec 08             	sub    $0x8,%esp
  800db9:	ff 75 0c             	pushl  0xc(%ebp)
  800dbc:	6a 25                	push   $0x25
  800dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc1:	ff d0                	call   *%eax
  800dc3:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800dc6:	ff 4d 10             	decl   0x10(%ebp)
  800dc9:	eb 03                	jmp    800dce <vprintfmt+0x3c3>
  800dcb:	ff 4d 10             	decl   0x10(%ebp)
  800dce:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd1:	48                   	dec    %eax
  800dd2:	8a 00                	mov    (%eax),%al
  800dd4:	3c 25                	cmp    $0x25,%al
  800dd6:	75 f3                	jne    800dcb <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800dd8:	90                   	nop
		}
	}
  800dd9:	e9 35 fc ff ff       	jmp    800a13 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800dde:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ddf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800de2:	5b                   	pop    %ebx
  800de3:	5e                   	pop    %esi
  800de4:	5d                   	pop    %ebp
  800de5:	c3                   	ret    

00800de6 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800de6:	55                   	push   %ebp
  800de7:	89 e5                	mov    %esp,%ebp
  800de9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800dec:	8d 45 10             	lea    0x10(%ebp),%eax
  800def:	83 c0 04             	add    $0x4,%eax
  800df2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800df5:	8b 45 10             	mov    0x10(%ebp),%eax
  800df8:	ff 75 f4             	pushl  -0xc(%ebp)
  800dfb:	50                   	push   %eax
  800dfc:	ff 75 0c             	pushl  0xc(%ebp)
  800dff:	ff 75 08             	pushl  0x8(%ebp)
  800e02:	e8 04 fc ff ff       	call   800a0b <vprintfmt>
  800e07:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800e0a:	90                   	nop
  800e0b:	c9                   	leave  
  800e0c:	c3                   	ret    

00800e0d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800e0d:	55                   	push   %ebp
  800e0e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800e10:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e13:	8b 40 08             	mov    0x8(%eax),%eax
  800e16:	8d 50 01             	lea    0x1(%eax),%edx
  800e19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e22:	8b 10                	mov    (%eax),%edx
  800e24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e27:	8b 40 04             	mov    0x4(%eax),%eax
  800e2a:	39 c2                	cmp    %eax,%edx
  800e2c:	73 12                	jae    800e40 <sprintputch+0x33>
		*b->buf++ = ch;
  800e2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e31:	8b 00                	mov    (%eax),%eax
  800e33:	8d 48 01             	lea    0x1(%eax),%ecx
  800e36:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e39:	89 0a                	mov    %ecx,(%edx)
  800e3b:	8b 55 08             	mov    0x8(%ebp),%edx
  800e3e:	88 10                	mov    %dl,(%eax)
}
  800e40:	90                   	nop
  800e41:	5d                   	pop    %ebp
  800e42:	c3                   	ret    

00800e43 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e43:	55                   	push   %ebp
  800e44:	89 e5                	mov    %esp,%ebp
  800e46:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e49:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e52:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e55:	8b 45 08             	mov    0x8(%ebp),%eax
  800e58:	01 d0                	add    %edx,%eax
  800e5a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e5d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e64:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e68:	74 06                	je     800e70 <vsnprintf+0x2d>
  800e6a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e6e:	7f 07                	jg     800e77 <vsnprintf+0x34>
		return -E_INVAL;
  800e70:	b8 03 00 00 00       	mov    $0x3,%eax
  800e75:	eb 20                	jmp    800e97 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e77:	ff 75 14             	pushl  0x14(%ebp)
  800e7a:	ff 75 10             	pushl  0x10(%ebp)
  800e7d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e80:	50                   	push   %eax
  800e81:	68 0d 0e 80 00       	push   $0x800e0d
  800e86:	e8 80 fb ff ff       	call   800a0b <vprintfmt>
  800e8b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e8e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e91:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e94:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e97:	c9                   	leave  
  800e98:	c3                   	ret    

00800e99 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e99:	55                   	push   %ebp
  800e9a:	89 e5                	mov    %esp,%ebp
  800e9c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e9f:	8d 45 10             	lea    0x10(%ebp),%eax
  800ea2:	83 c0 04             	add    $0x4,%eax
  800ea5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ea8:	8b 45 10             	mov    0x10(%ebp),%eax
  800eab:	ff 75 f4             	pushl  -0xc(%ebp)
  800eae:	50                   	push   %eax
  800eaf:	ff 75 0c             	pushl  0xc(%ebp)
  800eb2:	ff 75 08             	pushl  0x8(%ebp)
  800eb5:	e8 89 ff ff ff       	call   800e43 <vsnprintf>
  800eba:	83 c4 10             	add    $0x10,%esp
  800ebd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ec0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ec3:	c9                   	leave  
  800ec4:	c3                   	ret    

00800ec5 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ec5:	55                   	push   %ebp
  800ec6:	89 e5                	mov    %esp,%ebp
  800ec8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ecb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ed2:	eb 06                	jmp    800eda <strlen+0x15>
		n++;
  800ed4:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ed7:	ff 45 08             	incl   0x8(%ebp)
  800eda:	8b 45 08             	mov    0x8(%ebp),%eax
  800edd:	8a 00                	mov    (%eax),%al
  800edf:	84 c0                	test   %al,%al
  800ee1:	75 f1                	jne    800ed4 <strlen+0xf>
		n++;
	return n;
  800ee3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ee6:	c9                   	leave  
  800ee7:	c3                   	ret    

00800ee8 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ee8:	55                   	push   %ebp
  800ee9:	89 e5                	mov    %esp,%ebp
  800eeb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800eee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ef5:	eb 09                	jmp    800f00 <strnlen+0x18>
		n++;
  800ef7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800efa:	ff 45 08             	incl   0x8(%ebp)
  800efd:	ff 4d 0c             	decl   0xc(%ebp)
  800f00:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f04:	74 09                	je     800f0f <strnlen+0x27>
  800f06:	8b 45 08             	mov    0x8(%ebp),%eax
  800f09:	8a 00                	mov    (%eax),%al
  800f0b:	84 c0                	test   %al,%al
  800f0d:	75 e8                	jne    800ef7 <strnlen+0xf>
		n++;
	return n;
  800f0f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f12:	c9                   	leave  
  800f13:	c3                   	ret    

00800f14 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f14:	55                   	push   %ebp
  800f15:	89 e5                	mov    %esp,%ebp
  800f17:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f20:	90                   	nop
  800f21:	8b 45 08             	mov    0x8(%ebp),%eax
  800f24:	8d 50 01             	lea    0x1(%eax),%edx
  800f27:	89 55 08             	mov    %edx,0x8(%ebp)
  800f2a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f2d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f30:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f33:	8a 12                	mov    (%edx),%dl
  800f35:	88 10                	mov    %dl,(%eax)
  800f37:	8a 00                	mov    (%eax),%al
  800f39:	84 c0                	test   %al,%al
  800f3b:	75 e4                	jne    800f21 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f3d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f40:	c9                   	leave  
  800f41:	c3                   	ret    

00800f42 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f42:	55                   	push   %ebp
  800f43:	89 e5                	mov    %esp,%ebp
  800f45:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f48:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f4e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f55:	eb 1f                	jmp    800f76 <strncpy+0x34>
		*dst++ = *src;
  800f57:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5a:	8d 50 01             	lea    0x1(%eax),%edx
  800f5d:	89 55 08             	mov    %edx,0x8(%ebp)
  800f60:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f63:	8a 12                	mov    (%edx),%dl
  800f65:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f6a:	8a 00                	mov    (%eax),%al
  800f6c:	84 c0                	test   %al,%al
  800f6e:	74 03                	je     800f73 <strncpy+0x31>
			src++;
  800f70:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f73:	ff 45 fc             	incl   -0x4(%ebp)
  800f76:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f79:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f7c:	72 d9                	jb     800f57 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f7e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f81:	c9                   	leave  
  800f82:	c3                   	ret    

00800f83 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f83:	55                   	push   %ebp
  800f84:	89 e5                	mov    %esp,%ebp
  800f86:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f89:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f8f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f93:	74 30                	je     800fc5 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f95:	eb 16                	jmp    800fad <strlcpy+0x2a>
			*dst++ = *src++;
  800f97:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9a:	8d 50 01             	lea    0x1(%eax),%edx
  800f9d:	89 55 08             	mov    %edx,0x8(%ebp)
  800fa0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fa3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fa6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800fa9:	8a 12                	mov    (%edx),%dl
  800fab:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800fad:	ff 4d 10             	decl   0x10(%ebp)
  800fb0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb4:	74 09                	je     800fbf <strlcpy+0x3c>
  800fb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb9:	8a 00                	mov    (%eax),%al
  800fbb:	84 c0                	test   %al,%al
  800fbd:	75 d8                	jne    800f97 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc2:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fc5:	8b 55 08             	mov    0x8(%ebp),%edx
  800fc8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fcb:	29 c2                	sub    %eax,%edx
  800fcd:	89 d0                	mov    %edx,%eax
}
  800fcf:	c9                   	leave  
  800fd0:	c3                   	ret    

00800fd1 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fd1:	55                   	push   %ebp
  800fd2:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fd4:	eb 06                	jmp    800fdc <strcmp+0xb>
		p++, q++;
  800fd6:	ff 45 08             	incl   0x8(%ebp)
  800fd9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdf:	8a 00                	mov    (%eax),%al
  800fe1:	84 c0                	test   %al,%al
  800fe3:	74 0e                	je     800ff3 <strcmp+0x22>
  800fe5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe8:	8a 10                	mov    (%eax),%dl
  800fea:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fed:	8a 00                	mov    (%eax),%al
  800fef:	38 c2                	cmp    %al,%dl
  800ff1:	74 e3                	je     800fd6 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ff3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff6:	8a 00                	mov    (%eax),%al
  800ff8:	0f b6 d0             	movzbl %al,%edx
  800ffb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ffe:	8a 00                	mov    (%eax),%al
  801000:	0f b6 c0             	movzbl %al,%eax
  801003:	29 c2                	sub    %eax,%edx
  801005:	89 d0                	mov    %edx,%eax
}
  801007:	5d                   	pop    %ebp
  801008:	c3                   	ret    

00801009 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801009:	55                   	push   %ebp
  80100a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80100c:	eb 09                	jmp    801017 <strncmp+0xe>
		n--, p++, q++;
  80100e:	ff 4d 10             	decl   0x10(%ebp)
  801011:	ff 45 08             	incl   0x8(%ebp)
  801014:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801017:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101b:	74 17                	je     801034 <strncmp+0x2b>
  80101d:	8b 45 08             	mov    0x8(%ebp),%eax
  801020:	8a 00                	mov    (%eax),%al
  801022:	84 c0                	test   %al,%al
  801024:	74 0e                	je     801034 <strncmp+0x2b>
  801026:	8b 45 08             	mov    0x8(%ebp),%eax
  801029:	8a 10                	mov    (%eax),%dl
  80102b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102e:	8a 00                	mov    (%eax),%al
  801030:	38 c2                	cmp    %al,%dl
  801032:	74 da                	je     80100e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801034:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801038:	75 07                	jne    801041 <strncmp+0x38>
		return 0;
  80103a:	b8 00 00 00 00       	mov    $0x0,%eax
  80103f:	eb 14                	jmp    801055 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801041:	8b 45 08             	mov    0x8(%ebp),%eax
  801044:	8a 00                	mov    (%eax),%al
  801046:	0f b6 d0             	movzbl %al,%edx
  801049:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104c:	8a 00                	mov    (%eax),%al
  80104e:	0f b6 c0             	movzbl %al,%eax
  801051:	29 c2                	sub    %eax,%edx
  801053:	89 d0                	mov    %edx,%eax
}
  801055:	5d                   	pop    %ebp
  801056:	c3                   	ret    

00801057 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801057:	55                   	push   %ebp
  801058:	89 e5                	mov    %esp,%ebp
  80105a:	83 ec 04             	sub    $0x4,%esp
  80105d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801060:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801063:	eb 12                	jmp    801077 <strchr+0x20>
		if (*s == c)
  801065:	8b 45 08             	mov    0x8(%ebp),%eax
  801068:	8a 00                	mov    (%eax),%al
  80106a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80106d:	75 05                	jne    801074 <strchr+0x1d>
			return (char *) s;
  80106f:	8b 45 08             	mov    0x8(%ebp),%eax
  801072:	eb 11                	jmp    801085 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801074:	ff 45 08             	incl   0x8(%ebp)
  801077:	8b 45 08             	mov    0x8(%ebp),%eax
  80107a:	8a 00                	mov    (%eax),%al
  80107c:	84 c0                	test   %al,%al
  80107e:	75 e5                	jne    801065 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801080:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801085:	c9                   	leave  
  801086:	c3                   	ret    

00801087 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801087:	55                   	push   %ebp
  801088:	89 e5                	mov    %esp,%ebp
  80108a:	83 ec 04             	sub    $0x4,%esp
  80108d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801090:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801093:	eb 0d                	jmp    8010a2 <strfind+0x1b>
		if (*s == c)
  801095:	8b 45 08             	mov    0x8(%ebp),%eax
  801098:	8a 00                	mov    (%eax),%al
  80109a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80109d:	74 0e                	je     8010ad <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80109f:	ff 45 08             	incl   0x8(%ebp)
  8010a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a5:	8a 00                	mov    (%eax),%al
  8010a7:	84 c0                	test   %al,%al
  8010a9:	75 ea                	jne    801095 <strfind+0xe>
  8010ab:	eb 01                	jmp    8010ae <strfind+0x27>
		if (*s == c)
			break;
  8010ad:	90                   	nop
	return (char *) s;
  8010ae:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010b1:	c9                   	leave  
  8010b2:	c3                   	ret    

008010b3 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8010b3:	55                   	push   %ebp
  8010b4:	89 e5                	mov    %esp,%ebp
  8010b6:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010bf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010c3:	76 63                	jbe    801128 <memset+0x75>
		uint64 data_block = c;
  8010c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c8:	99                   	cltd   
  8010c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010cc:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010d2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010d5:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010d9:	c1 e0 08             	shl    $0x8,%eax
  8010dc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010df:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010e5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e8:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010ec:	c1 e0 10             	shl    $0x10,%eax
  8010ef:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010f2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fb:	89 c2                	mov    %eax,%edx
  8010fd:	b8 00 00 00 00       	mov    $0x0,%eax
  801102:	09 45 f0             	or     %eax,-0x10(%ebp)
  801105:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801108:	eb 18                	jmp    801122 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80110a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80110d:	8d 41 08             	lea    0x8(%ecx),%eax
  801110:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801113:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801116:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801119:	89 01                	mov    %eax,(%ecx)
  80111b:	89 51 04             	mov    %edx,0x4(%ecx)
  80111e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801122:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801126:	77 e2                	ja     80110a <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801128:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80112c:	74 23                	je     801151 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80112e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801131:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801134:	eb 0e                	jmp    801144 <memset+0x91>
			*p8++ = (uint8)c;
  801136:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801139:	8d 50 01             	lea    0x1(%eax),%edx
  80113c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80113f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801142:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801144:	8b 45 10             	mov    0x10(%ebp),%eax
  801147:	8d 50 ff             	lea    -0x1(%eax),%edx
  80114a:	89 55 10             	mov    %edx,0x10(%ebp)
  80114d:	85 c0                	test   %eax,%eax
  80114f:	75 e5                	jne    801136 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801151:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801154:	c9                   	leave  
  801155:	c3                   	ret    

00801156 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801156:	55                   	push   %ebp
  801157:	89 e5                	mov    %esp,%ebp
  801159:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80115c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801162:	8b 45 08             	mov    0x8(%ebp),%eax
  801165:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801168:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80116c:	76 24                	jbe    801192 <memcpy+0x3c>
		while(n >= 8){
  80116e:	eb 1c                	jmp    80118c <memcpy+0x36>
			*d64 = *s64;
  801170:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801173:	8b 50 04             	mov    0x4(%eax),%edx
  801176:	8b 00                	mov    (%eax),%eax
  801178:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80117b:	89 01                	mov    %eax,(%ecx)
  80117d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801180:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801184:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801188:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80118c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801190:	77 de                	ja     801170 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801192:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801196:	74 31                	je     8011c9 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801198:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80119b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80119e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8011a4:	eb 16                	jmp    8011bc <memcpy+0x66>
			*d8++ = *s8++;
  8011a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011a9:	8d 50 01             	lea    0x1(%eax),%edx
  8011ac:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8011af:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011b2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011b5:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011b8:	8a 12                	mov    (%edx),%dl
  8011ba:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8011bf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c2:	89 55 10             	mov    %edx,0x10(%ebp)
  8011c5:	85 c0                	test   %eax,%eax
  8011c7:	75 dd                	jne    8011a6 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011c9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011cc:	c9                   	leave  
  8011cd:	c3                   	ret    

008011ce <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011ce:	55                   	push   %ebp
  8011cf:	89 e5                	mov    %esp,%ebp
  8011d1:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011e3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011e6:	73 50                	jae    801238 <memmove+0x6a>
  8011e8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ee:	01 d0                	add    %edx,%eax
  8011f0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011f3:	76 43                	jbe    801238 <memmove+0x6a>
		s += n;
  8011f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011fb:	8b 45 10             	mov    0x10(%ebp),%eax
  8011fe:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801201:	eb 10                	jmp    801213 <memmove+0x45>
			*--d = *--s;
  801203:	ff 4d f8             	decl   -0x8(%ebp)
  801206:	ff 4d fc             	decl   -0x4(%ebp)
  801209:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80120c:	8a 10                	mov    (%eax),%dl
  80120e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801211:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801213:	8b 45 10             	mov    0x10(%ebp),%eax
  801216:	8d 50 ff             	lea    -0x1(%eax),%edx
  801219:	89 55 10             	mov    %edx,0x10(%ebp)
  80121c:	85 c0                	test   %eax,%eax
  80121e:	75 e3                	jne    801203 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801220:	eb 23                	jmp    801245 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801222:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801225:	8d 50 01             	lea    0x1(%eax),%edx
  801228:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80122b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80122e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801231:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801234:	8a 12                	mov    (%edx),%dl
  801236:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801238:	8b 45 10             	mov    0x10(%ebp),%eax
  80123b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80123e:	89 55 10             	mov    %edx,0x10(%ebp)
  801241:	85 c0                	test   %eax,%eax
  801243:	75 dd                	jne    801222 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801245:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801248:	c9                   	leave  
  801249:	c3                   	ret    

0080124a <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80124a:	55                   	push   %ebp
  80124b:	89 e5                	mov    %esp,%ebp
  80124d:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801250:	8b 45 08             	mov    0x8(%ebp),%eax
  801253:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801256:	8b 45 0c             	mov    0xc(%ebp),%eax
  801259:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80125c:	eb 2a                	jmp    801288 <memcmp+0x3e>
		if (*s1 != *s2)
  80125e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801261:	8a 10                	mov    (%eax),%dl
  801263:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801266:	8a 00                	mov    (%eax),%al
  801268:	38 c2                	cmp    %al,%dl
  80126a:	74 16                	je     801282 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80126c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80126f:	8a 00                	mov    (%eax),%al
  801271:	0f b6 d0             	movzbl %al,%edx
  801274:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801277:	8a 00                	mov    (%eax),%al
  801279:	0f b6 c0             	movzbl %al,%eax
  80127c:	29 c2                	sub    %eax,%edx
  80127e:	89 d0                	mov    %edx,%eax
  801280:	eb 18                	jmp    80129a <memcmp+0x50>
		s1++, s2++;
  801282:	ff 45 fc             	incl   -0x4(%ebp)
  801285:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801288:	8b 45 10             	mov    0x10(%ebp),%eax
  80128b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80128e:	89 55 10             	mov    %edx,0x10(%ebp)
  801291:	85 c0                	test   %eax,%eax
  801293:	75 c9                	jne    80125e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801295:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80129a:	c9                   	leave  
  80129b:	c3                   	ret    

0080129c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80129c:	55                   	push   %ebp
  80129d:	89 e5                	mov    %esp,%ebp
  80129f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8012a2:	8b 55 08             	mov    0x8(%ebp),%edx
  8012a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8012a8:	01 d0                	add    %edx,%eax
  8012aa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8012ad:	eb 15                	jmp    8012c4 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8012af:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b2:	8a 00                	mov    (%eax),%al
  8012b4:	0f b6 d0             	movzbl %al,%edx
  8012b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ba:	0f b6 c0             	movzbl %al,%eax
  8012bd:	39 c2                	cmp    %eax,%edx
  8012bf:	74 0d                	je     8012ce <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012c1:	ff 45 08             	incl   0x8(%ebp)
  8012c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012ca:	72 e3                	jb     8012af <memfind+0x13>
  8012cc:	eb 01                	jmp    8012cf <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012ce:	90                   	nop
	return (void *) s;
  8012cf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012d2:	c9                   	leave  
  8012d3:	c3                   	ret    

008012d4 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012d4:	55                   	push   %ebp
  8012d5:	89 e5                	mov    %esp,%ebp
  8012d7:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012da:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012e1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012e8:	eb 03                	jmp    8012ed <strtol+0x19>
		s++;
  8012ea:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f0:	8a 00                	mov    (%eax),%al
  8012f2:	3c 20                	cmp    $0x20,%al
  8012f4:	74 f4                	je     8012ea <strtol+0x16>
  8012f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f9:	8a 00                	mov    (%eax),%al
  8012fb:	3c 09                	cmp    $0x9,%al
  8012fd:	74 eb                	je     8012ea <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801302:	8a 00                	mov    (%eax),%al
  801304:	3c 2b                	cmp    $0x2b,%al
  801306:	75 05                	jne    80130d <strtol+0x39>
		s++;
  801308:	ff 45 08             	incl   0x8(%ebp)
  80130b:	eb 13                	jmp    801320 <strtol+0x4c>
	else if (*s == '-')
  80130d:	8b 45 08             	mov    0x8(%ebp),%eax
  801310:	8a 00                	mov    (%eax),%al
  801312:	3c 2d                	cmp    $0x2d,%al
  801314:	75 0a                	jne    801320 <strtol+0x4c>
		s++, neg = 1;
  801316:	ff 45 08             	incl   0x8(%ebp)
  801319:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801320:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801324:	74 06                	je     80132c <strtol+0x58>
  801326:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80132a:	75 20                	jne    80134c <strtol+0x78>
  80132c:	8b 45 08             	mov    0x8(%ebp),%eax
  80132f:	8a 00                	mov    (%eax),%al
  801331:	3c 30                	cmp    $0x30,%al
  801333:	75 17                	jne    80134c <strtol+0x78>
  801335:	8b 45 08             	mov    0x8(%ebp),%eax
  801338:	40                   	inc    %eax
  801339:	8a 00                	mov    (%eax),%al
  80133b:	3c 78                	cmp    $0x78,%al
  80133d:	75 0d                	jne    80134c <strtol+0x78>
		s += 2, base = 16;
  80133f:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801343:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80134a:	eb 28                	jmp    801374 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80134c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801350:	75 15                	jne    801367 <strtol+0x93>
  801352:	8b 45 08             	mov    0x8(%ebp),%eax
  801355:	8a 00                	mov    (%eax),%al
  801357:	3c 30                	cmp    $0x30,%al
  801359:	75 0c                	jne    801367 <strtol+0x93>
		s++, base = 8;
  80135b:	ff 45 08             	incl   0x8(%ebp)
  80135e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801365:	eb 0d                	jmp    801374 <strtol+0xa0>
	else if (base == 0)
  801367:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80136b:	75 07                	jne    801374 <strtol+0xa0>
		base = 10;
  80136d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801374:	8b 45 08             	mov    0x8(%ebp),%eax
  801377:	8a 00                	mov    (%eax),%al
  801379:	3c 2f                	cmp    $0x2f,%al
  80137b:	7e 19                	jle    801396 <strtol+0xc2>
  80137d:	8b 45 08             	mov    0x8(%ebp),%eax
  801380:	8a 00                	mov    (%eax),%al
  801382:	3c 39                	cmp    $0x39,%al
  801384:	7f 10                	jg     801396 <strtol+0xc2>
			dig = *s - '0';
  801386:	8b 45 08             	mov    0x8(%ebp),%eax
  801389:	8a 00                	mov    (%eax),%al
  80138b:	0f be c0             	movsbl %al,%eax
  80138e:	83 e8 30             	sub    $0x30,%eax
  801391:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801394:	eb 42                	jmp    8013d8 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801396:	8b 45 08             	mov    0x8(%ebp),%eax
  801399:	8a 00                	mov    (%eax),%al
  80139b:	3c 60                	cmp    $0x60,%al
  80139d:	7e 19                	jle    8013b8 <strtol+0xe4>
  80139f:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a2:	8a 00                	mov    (%eax),%al
  8013a4:	3c 7a                	cmp    $0x7a,%al
  8013a6:	7f 10                	jg     8013b8 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8013a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ab:	8a 00                	mov    (%eax),%al
  8013ad:	0f be c0             	movsbl %al,%eax
  8013b0:	83 e8 57             	sub    $0x57,%eax
  8013b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013b6:	eb 20                	jmp    8013d8 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bb:	8a 00                	mov    (%eax),%al
  8013bd:	3c 40                	cmp    $0x40,%al
  8013bf:	7e 39                	jle    8013fa <strtol+0x126>
  8013c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c4:	8a 00                	mov    (%eax),%al
  8013c6:	3c 5a                	cmp    $0x5a,%al
  8013c8:	7f 30                	jg     8013fa <strtol+0x126>
			dig = *s - 'A' + 10;
  8013ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cd:	8a 00                	mov    (%eax),%al
  8013cf:	0f be c0             	movsbl %al,%eax
  8013d2:	83 e8 37             	sub    $0x37,%eax
  8013d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013db:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013de:	7d 19                	jge    8013f9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013e0:	ff 45 08             	incl   0x8(%ebp)
  8013e3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e6:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013ea:	89 c2                	mov    %eax,%edx
  8013ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ef:	01 d0                	add    %edx,%eax
  8013f1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013f4:	e9 7b ff ff ff       	jmp    801374 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013f9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013fa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013fe:	74 08                	je     801408 <strtol+0x134>
		*endptr = (char *) s;
  801400:	8b 45 0c             	mov    0xc(%ebp),%eax
  801403:	8b 55 08             	mov    0x8(%ebp),%edx
  801406:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801408:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80140c:	74 07                	je     801415 <strtol+0x141>
  80140e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801411:	f7 d8                	neg    %eax
  801413:	eb 03                	jmp    801418 <strtol+0x144>
  801415:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801418:	c9                   	leave  
  801419:	c3                   	ret    

0080141a <ltostr>:

void
ltostr(long value, char *str)
{
  80141a:	55                   	push   %ebp
  80141b:	89 e5                	mov    %esp,%ebp
  80141d:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801420:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801427:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80142e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801432:	79 13                	jns    801447 <ltostr+0x2d>
	{
		neg = 1;
  801434:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80143b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143e:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801441:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801444:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801447:	8b 45 08             	mov    0x8(%ebp),%eax
  80144a:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80144f:	99                   	cltd   
  801450:	f7 f9                	idiv   %ecx
  801452:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801455:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801458:	8d 50 01             	lea    0x1(%eax),%edx
  80145b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80145e:	89 c2                	mov    %eax,%edx
  801460:	8b 45 0c             	mov    0xc(%ebp),%eax
  801463:	01 d0                	add    %edx,%eax
  801465:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801468:	83 c2 30             	add    $0x30,%edx
  80146b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80146d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801470:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801475:	f7 e9                	imul   %ecx
  801477:	c1 fa 02             	sar    $0x2,%edx
  80147a:	89 c8                	mov    %ecx,%eax
  80147c:	c1 f8 1f             	sar    $0x1f,%eax
  80147f:	29 c2                	sub    %eax,%edx
  801481:	89 d0                	mov    %edx,%eax
  801483:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801486:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80148a:	75 bb                	jne    801447 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80148c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801493:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801496:	48                   	dec    %eax
  801497:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80149a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80149e:	74 3d                	je     8014dd <ltostr+0xc3>
		start = 1 ;
  8014a0:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8014a7:	eb 34                	jmp    8014dd <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8014a9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014af:	01 d0                	add    %edx,%eax
  8014b1:	8a 00                	mov    (%eax),%al
  8014b3:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014b6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bc:	01 c2                	add    %eax,%edx
  8014be:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c4:	01 c8                	add    %ecx,%eax
  8014c6:	8a 00                	mov    (%eax),%al
  8014c8:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014ca:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d0:	01 c2                	add    %eax,%edx
  8014d2:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014d5:	88 02                	mov    %al,(%edx)
		start++ ;
  8014d7:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014da:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014e0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014e3:	7c c4                	jl     8014a9 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014e5:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014eb:	01 d0                	add    %edx,%eax
  8014ed:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014f0:	90                   	nop
  8014f1:	c9                   	leave  
  8014f2:	c3                   	ret    

008014f3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014f3:	55                   	push   %ebp
  8014f4:	89 e5                	mov    %esp,%ebp
  8014f6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014f9:	ff 75 08             	pushl  0x8(%ebp)
  8014fc:	e8 c4 f9 ff ff       	call   800ec5 <strlen>
  801501:	83 c4 04             	add    $0x4,%esp
  801504:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801507:	ff 75 0c             	pushl  0xc(%ebp)
  80150a:	e8 b6 f9 ff ff       	call   800ec5 <strlen>
  80150f:	83 c4 04             	add    $0x4,%esp
  801512:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801515:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80151c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801523:	eb 17                	jmp    80153c <strcconcat+0x49>
		final[s] = str1[s] ;
  801525:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801528:	8b 45 10             	mov    0x10(%ebp),%eax
  80152b:	01 c2                	add    %eax,%edx
  80152d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801530:	8b 45 08             	mov    0x8(%ebp),%eax
  801533:	01 c8                	add    %ecx,%eax
  801535:	8a 00                	mov    (%eax),%al
  801537:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801539:	ff 45 fc             	incl   -0x4(%ebp)
  80153c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80153f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801542:	7c e1                	jl     801525 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801544:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80154b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801552:	eb 1f                	jmp    801573 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801554:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801557:	8d 50 01             	lea    0x1(%eax),%edx
  80155a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80155d:	89 c2                	mov    %eax,%edx
  80155f:	8b 45 10             	mov    0x10(%ebp),%eax
  801562:	01 c2                	add    %eax,%edx
  801564:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801567:	8b 45 0c             	mov    0xc(%ebp),%eax
  80156a:	01 c8                	add    %ecx,%eax
  80156c:	8a 00                	mov    (%eax),%al
  80156e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801570:	ff 45 f8             	incl   -0x8(%ebp)
  801573:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801576:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801579:	7c d9                	jl     801554 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80157b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80157e:	8b 45 10             	mov    0x10(%ebp),%eax
  801581:	01 d0                	add    %edx,%eax
  801583:	c6 00 00             	movb   $0x0,(%eax)
}
  801586:	90                   	nop
  801587:	c9                   	leave  
  801588:	c3                   	ret    

00801589 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801589:	55                   	push   %ebp
  80158a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80158c:	8b 45 14             	mov    0x14(%ebp),%eax
  80158f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801595:	8b 45 14             	mov    0x14(%ebp),%eax
  801598:	8b 00                	mov    (%eax),%eax
  80159a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a4:	01 d0                	add    %edx,%eax
  8015a6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015ac:	eb 0c                	jmp    8015ba <strsplit+0x31>
			*string++ = 0;
  8015ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b1:	8d 50 01             	lea    0x1(%eax),%edx
  8015b4:	89 55 08             	mov    %edx,0x8(%ebp)
  8015b7:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8015bd:	8a 00                	mov    (%eax),%al
  8015bf:	84 c0                	test   %al,%al
  8015c1:	74 18                	je     8015db <strsplit+0x52>
  8015c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c6:	8a 00                	mov    (%eax),%al
  8015c8:	0f be c0             	movsbl %al,%eax
  8015cb:	50                   	push   %eax
  8015cc:	ff 75 0c             	pushl  0xc(%ebp)
  8015cf:	e8 83 fa ff ff       	call   801057 <strchr>
  8015d4:	83 c4 08             	add    $0x8,%esp
  8015d7:	85 c0                	test   %eax,%eax
  8015d9:	75 d3                	jne    8015ae <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015db:	8b 45 08             	mov    0x8(%ebp),%eax
  8015de:	8a 00                	mov    (%eax),%al
  8015e0:	84 c0                	test   %al,%al
  8015e2:	74 5a                	je     80163e <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e7:	8b 00                	mov    (%eax),%eax
  8015e9:	83 f8 0f             	cmp    $0xf,%eax
  8015ec:	75 07                	jne    8015f5 <strsplit+0x6c>
		{
			return 0;
  8015ee:	b8 00 00 00 00       	mov    $0x0,%eax
  8015f3:	eb 66                	jmp    80165b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8015f8:	8b 00                	mov    (%eax),%eax
  8015fa:	8d 48 01             	lea    0x1(%eax),%ecx
  8015fd:	8b 55 14             	mov    0x14(%ebp),%edx
  801600:	89 0a                	mov    %ecx,(%edx)
  801602:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801609:	8b 45 10             	mov    0x10(%ebp),%eax
  80160c:	01 c2                	add    %eax,%edx
  80160e:	8b 45 08             	mov    0x8(%ebp),%eax
  801611:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801613:	eb 03                	jmp    801618 <strsplit+0x8f>
			string++;
  801615:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801618:	8b 45 08             	mov    0x8(%ebp),%eax
  80161b:	8a 00                	mov    (%eax),%al
  80161d:	84 c0                	test   %al,%al
  80161f:	74 8b                	je     8015ac <strsplit+0x23>
  801621:	8b 45 08             	mov    0x8(%ebp),%eax
  801624:	8a 00                	mov    (%eax),%al
  801626:	0f be c0             	movsbl %al,%eax
  801629:	50                   	push   %eax
  80162a:	ff 75 0c             	pushl  0xc(%ebp)
  80162d:	e8 25 fa ff ff       	call   801057 <strchr>
  801632:	83 c4 08             	add    $0x8,%esp
  801635:	85 c0                	test   %eax,%eax
  801637:	74 dc                	je     801615 <strsplit+0x8c>
			string++;
	}
  801639:	e9 6e ff ff ff       	jmp    8015ac <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80163e:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80163f:	8b 45 14             	mov    0x14(%ebp),%eax
  801642:	8b 00                	mov    (%eax),%eax
  801644:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80164b:	8b 45 10             	mov    0x10(%ebp),%eax
  80164e:	01 d0                	add    %edx,%eax
  801650:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801656:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80165b:	c9                   	leave  
  80165c:	c3                   	ret    

0080165d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80165d:	55                   	push   %ebp
  80165e:	89 e5                	mov    %esp,%ebp
  801660:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801663:	8b 45 08             	mov    0x8(%ebp),%eax
  801666:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801669:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801670:	eb 4a                	jmp    8016bc <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801672:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801675:	8b 45 08             	mov    0x8(%ebp),%eax
  801678:	01 c2                	add    %eax,%edx
  80167a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80167d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801680:	01 c8                	add    %ecx,%eax
  801682:	8a 00                	mov    (%eax),%al
  801684:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801686:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801689:	8b 45 0c             	mov    0xc(%ebp),%eax
  80168c:	01 d0                	add    %edx,%eax
  80168e:	8a 00                	mov    (%eax),%al
  801690:	3c 40                	cmp    $0x40,%al
  801692:	7e 25                	jle    8016b9 <str2lower+0x5c>
  801694:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801697:	8b 45 0c             	mov    0xc(%ebp),%eax
  80169a:	01 d0                	add    %edx,%eax
  80169c:	8a 00                	mov    (%eax),%al
  80169e:	3c 5a                	cmp    $0x5a,%al
  8016a0:	7f 17                	jg     8016b9 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8016a2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a8:	01 d0                	add    %edx,%eax
  8016aa:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8016ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8016b0:	01 ca                	add    %ecx,%edx
  8016b2:	8a 12                	mov    (%edx),%dl
  8016b4:	83 c2 20             	add    $0x20,%edx
  8016b7:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016b9:	ff 45 fc             	incl   -0x4(%ebp)
  8016bc:	ff 75 0c             	pushl  0xc(%ebp)
  8016bf:	e8 01 f8 ff ff       	call   800ec5 <strlen>
  8016c4:	83 c4 04             	add    $0x4,%esp
  8016c7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016ca:	7f a6                	jg     801672 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016cf:	c9                   	leave  
  8016d0:	c3                   	ret    

008016d1 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8016d1:	55                   	push   %ebp
  8016d2:	89 e5                	mov    %esp,%ebp
  8016d4:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8016d7:	a1 10 40 80 00       	mov    0x804010,%eax
  8016dc:	85 c0                	test   %eax,%eax
  8016de:	74 2d                	je     80170d <uheap_init+0x3c>
	{
		buddy_init();
  8016e0:	e8 38 0d 00 00       	call   80241d <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8016e5:	e8 e2 0b 00 00       	call   8022cc <sys_get_uheap_strategy>
  8016ea:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  8016ef:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  8016f6:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8016f9:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801700:	00 00 80 
		__firstTimeFlag = 0;
  801703:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  80170a:	00 00 00 
	}
}
  80170d:	90                   	nop
  80170e:	c9                   	leave  
  80170f:	c3                   	ret    

00801710 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801710:	55                   	push   %ebp
  801711:	89 e5                	mov    %esp,%ebp
  801713:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801716:	8b 45 08             	mov    0x8(%ebp),%eax
  801719:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80171c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80171f:	05 00 00 00 80       	add    $0x80000000,%eax
  801724:	c1 e8 0c             	shr    $0xc,%eax
  801727:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  80172a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80172d:	c9                   	leave  
  80172e:	c3                   	ret    

0080172f <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80172f:	55                   	push   %ebp
  801730:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801732:	8b 45 08             	mov    0x8(%ebp),%eax
  801735:	05 00 00 08 00       	add    $0x80000,%eax
  80173a:	c1 e0 0c             	shl    $0xc,%eax
}
  80173d:	5d                   	pop    %ebp
  80173e:	c3                   	ret    

0080173f <uremgap>:

void uremgap(uint32 curgap)
{
  80173f:	55                   	push   %ebp
  801740:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801742:	8b 45 08             	mov    0x8(%ebp),%eax
  801745:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80174c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801751:	74 1d                	je     801770 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801753:	8b 45 08             	mov    0x8(%ebp),%eax
  801756:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80175d:	8b 55 08             	mov    0x8(%ebp),%edx
  801760:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801767:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  80176e:	eb 0f                	jmp    80177f <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801770:	8b 45 08             	mov    0x8(%ebp),%eax
  801773:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80177a:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80177f:	8b 45 08             	mov    0x8(%ebp),%eax
  801782:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801789:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80178e:	74 1d                	je     8017ad <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801790:	8b 45 08             	mov    0x8(%ebp),%eax
  801793:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80179a:	8b 55 08             	mov    0x8(%ebp),%edx
  80179d:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  8017a4:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  8017ab:	eb 0f                	jmp    8017bc <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8017ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8017b7:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8017bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bf:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  8017c6:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8017ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cd:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  8017d4:	00 00 00 a0 
}
  8017d8:	90                   	nop
  8017d9:	5d                   	pop    %ebp
  8017da:	c3                   	ret    

008017db <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8017db:	55                   	push   %ebp
  8017dc:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8017de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e1:	8b 55 08             	mov    0x8(%ebp),%edx
  8017e4:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  8017eb:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8017f2:	75 1a                	jne    80180e <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8017f4:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8017fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017fd:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801804:	8b 45 0c             	mov    0xc(%ebp),%eax
  801807:	a3 08 40 80 00       	mov    %eax,0x804008
  80180c:	eb 21                	jmp    80182f <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80180e:	8b 45 08             	mov    0x8(%ebp),%eax
  801811:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801818:	8b 45 0c             	mov    0xc(%ebp),%eax
  80181b:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801822:	8b 45 08             	mov    0x8(%ebp),%eax
  801825:	8b 55 0c             	mov    0xc(%ebp),%edx
  801828:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80182f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801832:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801839:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80183e:	74 16                	je     801856 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801840:	8b 45 0c             	mov    0xc(%ebp),%eax
  801843:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80184a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80184d:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801854:	eb 08                	jmp    80185e <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801856:	8b 45 0c             	mov    0xc(%ebp),%eax
  801859:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  80185e:	90                   	nop
  80185f:	5d                   	pop    %ebp
  801860:	c3                   	ret    

00801861 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801861:	55                   	push   %ebp
  801862:	89 e5                	mov    %esp,%ebp
  801864:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801867:	83 ec 0c             	sub    $0xc,%esp
  80186a:	68 00 10 00 00       	push   $0x1000
  80186f:	e8 6a 00 00 00       	call   8018de <malloc>
  801874:	83 c4 10             	add    $0x10,%esp
  801877:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80187a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80187e:	75 07                	jne    801887 <create_buddy_space+0x26>
  801880:	b8 00 00 00 00       	mov    $0x0,%eax
  801885:	eb 22                	jmp    8018a9 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801887:	83 ec 0c             	sub    $0xc,%esp
  80188a:	ff 75 f4             	pushl  -0xc(%ebp)
  80188d:	e8 7e fe ff ff       	call   801710 <ugetindex>
  801892:	83 c4 10             	add    $0x10,%esp
  801895:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801898:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80189b:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  8018a2:	01 00 00 00 
	return va;
  8018a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8018a9:	c9                   	leave  
  8018aa:	c3                   	ret    

008018ab <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8018ab:	55                   	push   %ebp
  8018ac:	89 e5                	mov    %esp,%ebp
  8018ae:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8018b1:	ff 75 08             	pushl  0x8(%ebp)
  8018b4:	e8 57 fe ff ff       	call   801710 <ugetindex>
  8018b9:	83 c4 04             	add    $0x4,%esp
  8018bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8018bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018c2:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  8018c9:	00 00 00 00 
	free(va);
  8018cd:	83 ec 0c             	sub    $0xc,%esp
  8018d0:	ff 75 08             	pushl  0x8(%ebp)
  8018d3:	e8 4c 02 00 00       	call   801b24 <free>
  8018d8:	83 c4 10             	add    $0x10,%esp
}
  8018db:	90                   	nop
  8018dc:	c9                   	leave  
  8018dd:	c3                   	ret    

008018de <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8018de:	55                   	push   %ebp
  8018df:	89 e5                	mov    %esp,%ebp
  8018e1:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8018e4:	e8 e8 fd ff ff       	call   8016d1 <uheap_init>
	if (size == 0) return NULL ;
  8018e9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018ed:	75 0a                	jne    8018f9 <malloc+0x1b>
  8018ef:	b8 00 00 00 00       	mov    $0x0,%eax
  8018f4:	e9 29 02 00 00       	jmp    801b22 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8018f9:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801900:	77 13                	ja     801915 <malloc+0x37>
  801902:	83 ec 0c             	sub    $0xc,%esp
  801905:	ff 75 08             	pushl  0x8(%ebp)
  801908:	e8 ca 0b 00 00       	call   8024d7 <alloc_block>
  80190d:	83 c4 10             	add    $0x10,%esp
  801910:	e9 0d 02 00 00       	jmp    801b22 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801915:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80191c:	76 0a                	jbe    801928 <malloc+0x4a>
  80191e:	b8 00 00 00 00       	mov    $0x0,%eax
  801923:	e9 fa 01 00 00       	jmp    801b22 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801928:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80192f:	8b 55 08             	mov    0x8(%ebp),%edx
  801932:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801935:	01 d0                	add    %edx,%eax
  801937:	48                   	dec    %eax
  801938:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80193b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80193e:	ba 00 00 00 00       	mov    $0x0,%edx
  801943:	f7 75 ec             	divl   -0x14(%ebp)
  801946:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801949:	29 d0                	sub    %edx,%eax
  80194b:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80194e:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801955:	a1 08 40 80 00       	mov    0x804008,%eax
  80195a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80195d:	eb 4b                	jmp    8019aa <malloc+0xcc>
	{
		if(usz[cur] == size){
  80195f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801962:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801969:	3b 45 08             	cmp    0x8(%ebp),%eax
  80196c:	75 08                	jne    801976 <malloc+0x98>
			mx = cur;
  80196e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801971:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801974:	eb 3d                	jmp    8019b3 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801976:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80197d:	74 18                	je     801997 <malloc+0xb9>
  80197f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801982:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801989:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80198c:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801993:	39 c2                	cmp    %eax,%edx
  801995:	73 06                	jae    80199d <malloc+0xbf>
  801997:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80199a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80199d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8019a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8019aa:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8019b1:	75 ac                	jne    80195f <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8019b3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8019ba:	0f 84 a3 00 00 00    	je     801a63 <malloc+0x185>
  8019c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019c3:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8019ca:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019cd:	0f 86 90 00 00 00    	jbe    801a63 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8019d3:	83 ec 0c             	sub    $0xc,%esp
  8019d6:	ff 75 f0             	pushl  -0x10(%ebp)
  8019d9:	e8 51 fd ff ff       	call   80172f <ugetaddr>
  8019de:	83 c4 10             	add    $0x10,%esp
  8019e1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8019e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019e7:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8019ee:	2b 45 08             	sub    0x8(%ebp),%eax
  8019f1:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8019f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f7:	c1 e8 0c             	shr    $0xc,%eax
  8019fa:	89 c2                	mov    %eax,%edx
  8019fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019ff:	01 d0                	add    %edx,%eax
  801a01:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801a04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a07:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801a0e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801a11:	83 ec 0c             	sub    $0xc,%esp
  801a14:	ff 75 f0             	pushl  -0x10(%ebp)
  801a17:	e8 23 fd ff ff       	call   80173f <uremgap>
  801a1c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801a1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a22:	8b 55 08             	mov    0x8(%ebp),%edx
  801a25:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801a2c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801a2f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a32:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801a39:	83 ec 08             	sub    $0x8,%esp
  801a3c:	ff 75 dc             	pushl  -0x24(%ebp)
  801a3f:	ff 75 d8             	pushl  -0x28(%ebp)
  801a42:	e8 94 fd ff ff       	call   8017db <uaddgap>
  801a47:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801a4a:	83 ec 08             	sub    $0x8,%esp
  801a4d:	ff 75 08             	pushl  0x8(%ebp)
  801a50:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a53:	e8 a9 09 00 00       	call   802401 <sys_allocate_user_mem>
  801a58:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a5b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801a5e:	e9 bf 00 00 00       	jmp    801b22 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801a63:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801a6a:	74 51                	je     801abd <malloc+0x1df>
  801a6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a6f:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a76:	3b 45 08             	cmp    0x8(%ebp),%eax
  801a79:	75 42                	jne    801abd <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801a7b:	83 ec 0c             	sub    $0xc,%esp
  801a7e:	ff 75 f0             	pushl  -0x10(%ebp)
  801a81:	e8 a9 fc ff ff       	call   80172f <ugetaddr>
  801a86:	83 c4 10             	add    $0x10,%esp
  801a89:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801a8c:	83 ec 0c             	sub    $0xc,%esp
  801a8f:	ff 75 f0             	pushl  -0x10(%ebp)
  801a92:	e8 a8 fc ff ff       	call   80173f <uremgap>
  801a97:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801a9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a9d:	8b 55 08             	mov    0x8(%ebp),%edx
  801aa0:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801aa7:	83 ec 08             	sub    $0x8,%esp
  801aaa:	ff 75 08             	pushl  0x8(%ebp)
  801aad:	ff 75 d4             	pushl  -0x2c(%ebp)
  801ab0:	e8 4c 09 00 00       	call   802401 <sys_allocate_user_mem>
  801ab5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801ab8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801abb:	eb 65                	jmp    801b22 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801abd:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801ac2:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801ac7:	29 c2                	sub    %eax,%edx
  801ac9:	89 d0                	mov    %edx,%eax
  801acb:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ace:	73 07                	jae    801ad7 <malloc+0x1f9>
  801ad0:	b8 00 00 00 00       	mov    $0x0,%eax
  801ad5:	eb 4b                	jmp    801b22 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801ad7:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801adc:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801adf:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ae2:	83 ec 0c             	sub    $0xc,%esp
  801ae5:	50                   	push   %eax
  801ae6:	e8 25 fc ff ff       	call   801710 <ugetindex>
  801aeb:	83 c4 10             	add    $0x10,%esp
  801aee:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801af1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801af4:	8b 55 08             	mov    0x8(%ebp),%edx
  801af7:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801afe:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801b04:	8b 45 08             	mov    0x8(%ebp),%eax
  801b07:	01 d0                	add    %edx,%eax
  801b09:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801b0e:	83 ec 08             	sub    $0x8,%esp
  801b11:	ff 75 08             	pushl  0x8(%ebp)
  801b14:	ff 75 d0             	pushl  -0x30(%ebp)
  801b17:	e8 e5 08 00 00       	call   802401 <sys_allocate_user_mem>
  801b1c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801b1f:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801b22:	c9                   	leave  
  801b23:	c3                   	ret    

00801b24 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801b24:	55                   	push   %ebp
  801b25:	89 e5                	mov    %esp,%ebp
  801b27:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801b2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801b30:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b33:	85 c0                	test   %eax,%eax
  801b35:	0f 89 fd 01 00 00    	jns    801d38 <free+0x214>
  801b3b:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801b40:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801b43:	0f 83 ef 01 00 00    	jae    801d38 <free+0x214>
  801b49:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801b4d:	0f 84 e5 01 00 00    	je     801d38 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801b53:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801b56:	50                   	push   %eax
  801b57:	e8 b4 fb ff ff       	call   801710 <ugetindex>
  801b5c:	83 c4 04             	add    $0x4,%esp
  801b5f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801b62:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b65:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801b6c:	85 c0                	test   %eax,%eax
  801b6e:	74 13                	je     801b83 <free+0x5f>
		free_block(virtual_address);
  801b70:	83 ec 0c             	sub    $0xc,%esp
  801b73:	ff 75 08             	pushl  0x8(%ebp)
  801b76:	e8 12 0e 00 00       	call   80298d <free_block>
  801b7b:	83 c4 10             	add    $0x10,%esp
		return;
  801b7e:	e9 b9 01 00 00       	jmp    801d3c <free+0x218>
	}
	uint32 size = usz[index];
  801b83:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b86:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b8d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801b90:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801b93:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801b96:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801b9d:	a1 08 40 80 00       	mov    0x804008,%eax
  801ba2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ba5:	eb 1b                	jmp    801bc2 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ba7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801baa:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801bad:	73 1e                	jae    801bcd <free+0xa9>
  801baf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bb2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801bb5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bb8:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bbf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801bc2:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801bc9:	75 dc                	jne    801ba7 <free+0x83>
  801bcb:	eb 01                	jmp    801bce <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801bcd:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801bce:	83 ec 08             	sub    $0x8,%esp
  801bd1:	ff 75 e0             	pushl  -0x20(%ebp)
  801bd4:	ff 75 f0             	pushl  -0x10(%ebp)
  801bd7:	e8 ff fb ff ff       	call   8017db <uaddgap>
  801bdc:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801bdf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801be2:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801be9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801bec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bef:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801bf6:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801bf9:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801c00:	74 55                	je     801c57 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801c02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c05:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c0c:	c1 e8 0c             	shr    $0xc,%eax
  801c0f:	89 c2                	mov    %eax,%edx
  801c11:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c14:	01 d0                	add    %edx,%eax
  801c16:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801c19:	75 3c                	jne    801c57 <free+0x133>
			usz[cur] += usz[nxt];
  801c1b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c1e:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801c25:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c28:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c2f:	01 c2                	add    %eax,%edx
  801c31:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c34:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801c3b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c3e:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801c45:	00 00 00 00 
			uremgap(nxt);
  801c49:	83 ec 0c             	sub    $0xc,%esp
  801c4c:	ff 75 dc             	pushl  -0x24(%ebp)
  801c4f:	e8 eb fa ff ff       	call   80173f <uremgap>
  801c54:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801c57:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801c5e:	74 5b                	je     801cbb <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801c60:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c63:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c6a:	c1 e8 0c             	shr    $0xc,%eax
  801c6d:	89 c2                	mov    %eax,%edx
  801c6f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c72:	01 d0                	add    %edx,%eax
  801c74:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801c77:	75 42                	jne    801cbb <free+0x197>
			usz[prv] += usz[cur];
  801c79:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c7c:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801c83:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c86:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c8d:	01 c2                	add    %eax,%edx
  801c8f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c92:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801c99:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c9c:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801ca3:	00 00 00 00 
			uremgap(cur);
  801ca7:	83 ec 0c             	sub    $0xc,%esp
  801caa:	ff 75 e0             	pushl  -0x20(%ebp)
  801cad:	e8 8d fa ff ff       	call   80173f <uremgap>
  801cb2:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801cb5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cb8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801cbb:	83 ec 08             	sub    $0x8,%esp
  801cbe:	ff 75 e4             	pushl  -0x1c(%ebp)
  801cc1:	ff 75 ec             	pushl  -0x14(%ebp)
  801cc4:	e8 1c 07 00 00       	call   8023e5 <sys_free_user_mem>
  801cc9:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801ccc:	eb 5c                	jmp    801d2a <free+0x206>
		uint32 tmp = ULastGap;
  801cce:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801cd3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801cd6:	83 ec 0c             	sub    $0xc,%esp
  801cd9:	ff 75 d4             	pushl  -0x2c(%ebp)
  801cdc:	e8 4e fa ff ff       	call   80172f <ugetaddr>
  801ce1:	83 c4 10             	add    $0x10,%esp
  801ce4:	89 c2                	mov    %eax,%edx
  801ce6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ce9:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801cf0:	01 c2                	add    %eax,%edx
  801cf2:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801cf7:	39 c2                	cmp    %eax,%edx
  801cf9:	75 40                	jne    801d3b <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801cfb:	83 ec 0c             	sub    $0xc,%esp
  801cfe:	ff 75 d4             	pushl  -0x2c(%ebp)
  801d01:	e8 29 fa ff ff       	call   80172f <ugetaddr>
  801d06:	83 c4 10             	add    $0x10,%esp
  801d09:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801d0e:	83 ec 0c             	sub    $0xc,%esp
  801d11:	ff 75 d4             	pushl  -0x2c(%ebp)
  801d14:	e8 26 fa ff ff       	call   80173f <uremgap>
  801d19:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801d1c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d1f:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801d26:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801d2a:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801d2f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d34:	75 98                	jne    801cce <free+0x1aa>
  801d36:	eb 04                	jmp    801d3c <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801d38:	90                   	nop
  801d39:	eb 01                	jmp    801d3c <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801d3b:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801d3c:	c9                   	leave  
  801d3d:	c3                   	ret    

00801d3e <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801d3e:	55                   	push   %ebp
  801d3f:	89 e5                	mov    %esp,%ebp
  801d41:	83 ec 38             	sub    $0x38,%esp
  801d44:	8b 45 10             	mov    0x10(%ebp),%eax
  801d47:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d4a:	e8 82 f9 ff ff       	call   8016d1 <uheap_init>
	if (size == 0) return NULL ;
  801d4f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801d53:	75 0a                	jne    801d5f <smalloc+0x21>
  801d55:	b8 00 00 00 00       	mov    $0x0,%eax
  801d5a:	e9 87 00 00 00       	jmp    801de6 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801d5f:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801d66:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d6c:	01 d0                	add    %edx,%eax
  801d6e:	48                   	dec    %eax
  801d6f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801d72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d75:	ba 00 00 00 00       	mov    $0x0,%edx
  801d7a:	f7 75 f4             	divl   -0xc(%ebp)
  801d7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d80:	29 d0                	sub    %edx,%eax
  801d82:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801d85:	83 ec 0c             	sub    $0xc,%esp
  801d88:	ff 75 ec             	pushl  -0x14(%ebp)
  801d8b:	e8 4e fb ff ff       	call   8018de <malloc>
  801d90:	83 c4 10             	add    $0x10,%esp
  801d93:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d96:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d9a:	75 07                	jne    801da3 <smalloc+0x65>
  801d9c:	b8 00 00 00 00       	mov    $0x0,%eax
  801da1:	eb 43                	jmp    801de6 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801da3:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801da7:	ff 75 e8             	pushl  -0x18(%ebp)
  801daa:	50                   	push   %eax
  801dab:	ff 75 0c             	pushl  0xc(%ebp)
  801dae:	ff 75 08             	pushl  0x8(%ebp)
  801db1:	e8 eb 02 00 00       	call   8020a1 <sys_create_shared_object>
  801db6:	83 c4 10             	add    $0x10,%esp
  801db9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801dbc:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801dc0:	74 0c                	je     801dce <smalloc+0x90>
  801dc2:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801dc6:	74 06                	je     801dce <smalloc+0x90>
  801dc8:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801dcc:	75 15                	jne    801de3 <smalloc+0xa5>
		free(va);
  801dce:	83 ec 0c             	sub    $0xc,%esp
  801dd1:	ff 75 e8             	pushl  -0x18(%ebp)
  801dd4:	e8 4b fd ff ff       	call   801b24 <free>
  801dd9:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801ddc:	b8 00 00 00 00       	mov    $0x0,%eax
  801de1:	eb 03                	jmp    801de6 <smalloc+0xa8>
	}
	return va;
  801de3:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801de6:	c9                   	leave  
  801de7:	c3                   	ret    

00801de8 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801de8:	55                   	push   %ebp
  801de9:	89 e5                	mov    %esp,%ebp
  801deb:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801dee:	e8 de f8 ff ff       	call   8016d1 <uheap_init>
	//==============================================================
	int size = 0;
  801df3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801dfa:	8b 45 08             	mov    0x8(%ebp),%eax
  801dfd:	83 ec 04             	sub    $0x4,%esp
  801e00:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801e03:	52                   	push   %edx
  801e04:	ff 75 0c             	pushl  0xc(%ebp)
  801e07:	50                   	push   %eax
  801e08:	e8 be 02 00 00       	call   8020cb <sys_get_share_info>
  801e0d:	83 c4 10             	add    $0x10,%esp
  801e10:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801e13:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801e17:	75 07                	jne    801e20 <sget+0x38>
  801e19:	b8 00 00 00 00       	mov    $0x0,%eax
  801e1e:	eb 6b                	jmp    801e8b <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801e20:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801e27:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e2a:	89 c2                	mov    %eax,%edx
  801e2c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e2f:	01 d0                	add    %edx,%eax
  801e31:	48                   	dec    %eax
  801e32:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801e35:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e38:	ba 00 00 00 00       	mov    $0x0,%edx
  801e3d:	f7 75 f0             	divl   -0x10(%ebp)
  801e40:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e43:	29 d0                	sub    %edx,%eax
  801e45:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801e48:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e4b:	83 ec 0c             	sub    $0xc,%esp
  801e4e:	50                   	push   %eax
  801e4f:	e8 8a fa ff ff       	call   8018de <malloc>
  801e54:	83 c4 10             	add    $0x10,%esp
  801e57:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801e5a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801e5e:	75 07                	jne    801e67 <sget+0x7f>
  801e60:	b8 00 00 00 00       	mov    $0x0,%eax
  801e65:	eb 24                	jmp    801e8b <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801e67:	83 ec 08             	sub    $0x8,%esp
  801e6a:	ff 75 e8             	pushl  -0x18(%ebp)
  801e6d:	ff 75 f4             	pushl  -0xc(%ebp)
  801e70:	e8 74 02 00 00       	call   8020e9 <sys_get_shared_object>
  801e75:	83 c4 10             	add    $0x10,%esp
  801e78:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801e7b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801e7f:	75 05                	jne    801e86 <sget+0x9e>
  801e81:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e84:	eb 05                	jmp    801e8b <sget+0xa3>
	else return NULL;
  801e86:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801e8b:	c9                   	leave  
  801e8c:	c3                   	ret    

00801e8d <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801e8d:	55                   	push   %ebp
  801e8e:	89 e5                	mov    %esp,%ebp
  801e90:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801e93:	83 ec 04             	sub    $0x4,%esp
  801e96:	68 e8 36 80 00       	push   $0x8036e8
  801e9b:	68 0b 01 00 00       	push   $0x10b
  801ea0:	68 0c 37 80 00       	push   $0x80370c
  801ea5:	e8 74 e6 ff ff       	call   80051e <_panic>

00801eaa <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801eaa:	55                   	push   %ebp
  801eab:	89 e5                	mov    %esp,%ebp
  801ead:	57                   	push   %edi
  801eae:	56                   	push   %esi
  801eaf:	53                   	push   %ebx
  801eb0:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801eb3:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eb9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ebc:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ebf:	8b 7d 18             	mov    0x18(%ebp),%edi
  801ec2:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801ec5:	cd 30                	int    $0x30
  801ec7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801eca:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ecd:	83 c4 10             	add    $0x10,%esp
  801ed0:	5b                   	pop    %ebx
  801ed1:	5e                   	pop    %esi
  801ed2:	5f                   	pop    %edi
  801ed3:	5d                   	pop    %ebp
  801ed4:	c3                   	ret    

00801ed5 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801ed5:	55                   	push   %ebp
  801ed6:	89 e5                	mov    %esp,%ebp
  801ed8:	83 ec 04             	sub    $0x4,%esp
  801edb:	8b 45 10             	mov    0x10(%ebp),%eax
  801ede:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801ee1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ee4:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801ee8:	8b 45 08             	mov    0x8(%ebp),%eax
  801eeb:	6a 00                	push   $0x0
  801eed:	51                   	push   %ecx
  801eee:	52                   	push   %edx
  801eef:	ff 75 0c             	pushl  0xc(%ebp)
  801ef2:	50                   	push   %eax
  801ef3:	6a 00                	push   $0x0
  801ef5:	e8 b0 ff ff ff       	call   801eaa <syscall>
  801efa:	83 c4 18             	add    $0x18,%esp
}
  801efd:	90                   	nop
  801efe:	c9                   	leave  
  801eff:	c3                   	ret    

00801f00 <sys_cgetc>:

int
sys_cgetc(void)
{
  801f00:	55                   	push   %ebp
  801f01:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801f03:	6a 00                	push   $0x0
  801f05:	6a 00                	push   $0x0
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	6a 00                	push   $0x0
  801f0d:	6a 02                	push   $0x2
  801f0f:	e8 96 ff ff ff       	call   801eaa <syscall>
  801f14:	83 c4 18             	add    $0x18,%esp
}
  801f17:	c9                   	leave  
  801f18:	c3                   	ret    

00801f19 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801f19:	55                   	push   %ebp
  801f1a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801f1c:	6a 00                	push   $0x0
  801f1e:	6a 00                	push   $0x0
  801f20:	6a 00                	push   $0x0
  801f22:	6a 00                	push   $0x0
  801f24:	6a 00                	push   $0x0
  801f26:	6a 03                	push   $0x3
  801f28:	e8 7d ff ff ff       	call   801eaa <syscall>
  801f2d:	83 c4 18             	add    $0x18,%esp
}
  801f30:	90                   	nop
  801f31:	c9                   	leave  
  801f32:	c3                   	ret    

00801f33 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801f33:	55                   	push   %ebp
  801f34:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801f36:	6a 00                	push   $0x0
  801f38:	6a 00                	push   $0x0
  801f3a:	6a 00                	push   $0x0
  801f3c:	6a 00                	push   $0x0
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 04                	push   $0x4
  801f42:	e8 63 ff ff ff       	call   801eaa <syscall>
  801f47:	83 c4 18             	add    $0x18,%esp
}
  801f4a:	90                   	nop
  801f4b:	c9                   	leave  
  801f4c:	c3                   	ret    

00801f4d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801f4d:	55                   	push   %ebp
  801f4e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801f50:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f53:	8b 45 08             	mov    0x8(%ebp),%eax
  801f56:	6a 00                	push   $0x0
  801f58:	6a 00                	push   $0x0
  801f5a:	6a 00                	push   $0x0
  801f5c:	52                   	push   %edx
  801f5d:	50                   	push   %eax
  801f5e:	6a 08                	push   $0x8
  801f60:	e8 45 ff ff ff       	call   801eaa <syscall>
  801f65:	83 c4 18             	add    $0x18,%esp
}
  801f68:	c9                   	leave  
  801f69:	c3                   	ret    

00801f6a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801f6a:	55                   	push   %ebp
  801f6b:	89 e5                	mov    %esp,%ebp
  801f6d:	56                   	push   %esi
  801f6e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801f6f:	8b 75 18             	mov    0x18(%ebp),%esi
  801f72:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f75:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f78:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f7b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7e:	56                   	push   %esi
  801f7f:	53                   	push   %ebx
  801f80:	51                   	push   %ecx
  801f81:	52                   	push   %edx
  801f82:	50                   	push   %eax
  801f83:	6a 09                	push   $0x9
  801f85:	e8 20 ff ff ff       	call   801eaa <syscall>
  801f8a:	83 c4 18             	add    $0x18,%esp
}
  801f8d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801f90:	5b                   	pop    %ebx
  801f91:	5e                   	pop    %esi
  801f92:	5d                   	pop    %ebp
  801f93:	c3                   	ret    

00801f94 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801f94:	55                   	push   %ebp
  801f95:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801f97:	6a 00                	push   $0x0
  801f99:	6a 00                	push   $0x0
  801f9b:	6a 00                	push   $0x0
  801f9d:	6a 00                	push   $0x0
  801f9f:	ff 75 08             	pushl  0x8(%ebp)
  801fa2:	6a 0a                	push   $0xa
  801fa4:	e8 01 ff ff ff       	call   801eaa <syscall>
  801fa9:	83 c4 18             	add    $0x18,%esp
}
  801fac:	c9                   	leave  
  801fad:	c3                   	ret    

00801fae <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801fae:	55                   	push   %ebp
  801faf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801fb1:	6a 00                	push   $0x0
  801fb3:	6a 00                	push   $0x0
  801fb5:	6a 00                	push   $0x0
  801fb7:	ff 75 0c             	pushl  0xc(%ebp)
  801fba:	ff 75 08             	pushl  0x8(%ebp)
  801fbd:	6a 0b                	push   $0xb
  801fbf:	e8 e6 fe ff ff       	call   801eaa <syscall>
  801fc4:	83 c4 18             	add    $0x18,%esp
}
  801fc7:	c9                   	leave  
  801fc8:	c3                   	ret    

00801fc9 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801fc9:	55                   	push   %ebp
  801fca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801fcc:	6a 00                	push   $0x0
  801fce:	6a 00                	push   $0x0
  801fd0:	6a 00                	push   $0x0
  801fd2:	6a 00                	push   $0x0
  801fd4:	6a 00                	push   $0x0
  801fd6:	6a 0c                	push   $0xc
  801fd8:	e8 cd fe ff ff       	call   801eaa <syscall>
  801fdd:	83 c4 18             	add    $0x18,%esp
}
  801fe0:	c9                   	leave  
  801fe1:	c3                   	ret    

00801fe2 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801fe2:	55                   	push   %ebp
  801fe3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801fe5:	6a 00                	push   $0x0
  801fe7:	6a 00                	push   $0x0
  801fe9:	6a 00                	push   $0x0
  801feb:	6a 00                	push   $0x0
  801fed:	6a 00                	push   $0x0
  801fef:	6a 0d                	push   $0xd
  801ff1:	e8 b4 fe ff ff       	call   801eaa <syscall>
  801ff6:	83 c4 18             	add    $0x18,%esp
}
  801ff9:	c9                   	leave  
  801ffa:	c3                   	ret    

00801ffb <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801ffb:	55                   	push   %ebp
  801ffc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801ffe:	6a 00                	push   $0x0
  802000:	6a 00                	push   $0x0
  802002:	6a 00                	push   $0x0
  802004:	6a 00                	push   $0x0
  802006:	6a 00                	push   $0x0
  802008:	6a 0e                	push   $0xe
  80200a:	e8 9b fe ff ff       	call   801eaa <syscall>
  80200f:	83 c4 18             	add    $0x18,%esp
}
  802012:	c9                   	leave  
  802013:	c3                   	ret    

00802014 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802014:	55                   	push   %ebp
  802015:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802017:	6a 00                	push   $0x0
  802019:	6a 00                	push   $0x0
  80201b:	6a 00                	push   $0x0
  80201d:	6a 00                	push   $0x0
  80201f:	6a 00                	push   $0x0
  802021:	6a 0f                	push   $0xf
  802023:	e8 82 fe ff ff       	call   801eaa <syscall>
  802028:	83 c4 18             	add    $0x18,%esp
}
  80202b:	c9                   	leave  
  80202c:	c3                   	ret    

0080202d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80202d:	55                   	push   %ebp
  80202e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802030:	6a 00                	push   $0x0
  802032:	6a 00                	push   $0x0
  802034:	6a 00                	push   $0x0
  802036:	6a 00                	push   $0x0
  802038:	ff 75 08             	pushl  0x8(%ebp)
  80203b:	6a 10                	push   $0x10
  80203d:	e8 68 fe ff ff       	call   801eaa <syscall>
  802042:	83 c4 18             	add    $0x18,%esp
}
  802045:	c9                   	leave  
  802046:	c3                   	ret    

00802047 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802047:	55                   	push   %ebp
  802048:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80204a:	6a 00                	push   $0x0
  80204c:	6a 00                	push   $0x0
  80204e:	6a 00                	push   $0x0
  802050:	6a 00                	push   $0x0
  802052:	6a 00                	push   $0x0
  802054:	6a 11                	push   $0x11
  802056:	e8 4f fe ff ff       	call   801eaa <syscall>
  80205b:	83 c4 18             	add    $0x18,%esp
}
  80205e:	90                   	nop
  80205f:	c9                   	leave  
  802060:	c3                   	ret    

00802061 <sys_cputc>:

void
sys_cputc(const char c)
{
  802061:	55                   	push   %ebp
  802062:	89 e5                	mov    %esp,%ebp
  802064:	83 ec 04             	sub    $0x4,%esp
  802067:	8b 45 08             	mov    0x8(%ebp),%eax
  80206a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80206d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802071:	6a 00                	push   $0x0
  802073:	6a 00                	push   $0x0
  802075:	6a 00                	push   $0x0
  802077:	6a 00                	push   $0x0
  802079:	50                   	push   %eax
  80207a:	6a 01                	push   $0x1
  80207c:	e8 29 fe ff ff       	call   801eaa <syscall>
  802081:	83 c4 18             	add    $0x18,%esp
}
  802084:	90                   	nop
  802085:	c9                   	leave  
  802086:	c3                   	ret    

00802087 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802087:	55                   	push   %ebp
  802088:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80208a:	6a 00                	push   $0x0
  80208c:	6a 00                	push   $0x0
  80208e:	6a 00                	push   $0x0
  802090:	6a 00                	push   $0x0
  802092:	6a 00                	push   $0x0
  802094:	6a 14                	push   $0x14
  802096:	e8 0f fe ff ff       	call   801eaa <syscall>
  80209b:	83 c4 18             	add    $0x18,%esp
}
  80209e:	90                   	nop
  80209f:	c9                   	leave  
  8020a0:	c3                   	ret    

008020a1 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8020a1:	55                   	push   %ebp
  8020a2:	89 e5                	mov    %esp,%ebp
  8020a4:	83 ec 04             	sub    $0x4,%esp
  8020a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8020aa:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8020ad:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8020b0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8020b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b7:	6a 00                	push   $0x0
  8020b9:	51                   	push   %ecx
  8020ba:	52                   	push   %edx
  8020bb:	ff 75 0c             	pushl  0xc(%ebp)
  8020be:	50                   	push   %eax
  8020bf:	6a 15                	push   $0x15
  8020c1:	e8 e4 fd ff ff       	call   801eaa <syscall>
  8020c6:	83 c4 18             	add    $0x18,%esp
}
  8020c9:	c9                   	leave  
  8020ca:	c3                   	ret    

008020cb <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8020cb:	55                   	push   %ebp
  8020cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8020ce:	8b 55 10             	mov    0x10(%ebp),%edx
  8020d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020d4:	6a 00                	push   $0x0
  8020d6:	6a 00                	push   $0x0
  8020d8:	52                   	push   %edx
  8020d9:	50                   	push   %eax
  8020da:	ff 75 08             	pushl  0x8(%ebp)
  8020dd:	6a 16                	push   $0x16
  8020df:	e8 c6 fd ff ff       	call   801eaa <syscall>
  8020e4:	83 c4 18             	add    $0x18,%esp
}
  8020e7:	c9                   	leave  
  8020e8:	c3                   	ret    

008020e9 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8020e9:	55                   	push   %ebp
  8020ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8020ec:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 00                	push   $0x0
  8020f6:	6a 00                	push   $0x0
  8020f8:	52                   	push   %edx
  8020f9:	50                   	push   %eax
  8020fa:	6a 17                	push   $0x17
  8020fc:	e8 a9 fd ff ff       	call   801eaa <syscall>
  802101:	83 c4 18             	add    $0x18,%esp
}
  802104:	c9                   	leave  
  802105:	c3                   	ret    

00802106 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802106:	55                   	push   %ebp
  802107:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802109:	8b 55 0c             	mov    0xc(%ebp),%edx
  80210c:	8b 45 08             	mov    0x8(%ebp),%eax
  80210f:	6a 00                	push   $0x0
  802111:	6a 00                	push   $0x0
  802113:	6a 00                	push   $0x0
  802115:	52                   	push   %edx
  802116:	50                   	push   %eax
  802117:	6a 18                	push   $0x18
  802119:	e8 8c fd ff ff       	call   801eaa <syscall>
  80211e:	83 c4 18             	add    $0x18,%esp
}
  802121:	c9                   	leave  
  802122:	c3                   	ret    

00802123 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802123:	55                   	push   %ebp
  802124:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802126:	8b 45 08             	mov    0x8(%ebp),%eax
  802129:	6a 00                	push   $0x0
  80212b:	ff 75 14             	pushl  0x14(%ebp)
  80212e:	ff 75 10             	pushl  0x10(%ebp)
  802131:	ff 75 0c             	pushl  0xc(%ebp)
  802134:	50                   	push   %eax
  802135:	6a 19                	push   $0x19
  802137:	e8 6e fd ff ff       	call   801eaa <syscall>
  80213c:	83 c4 18             	add    $0x18,%esp
}
  80213f:	c9                   	leave  
  802140:	c3                   	ret    

00802141 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802141:	55                   	push   %ebp
  802142:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802144:	8b 45 08             	mov    0x8(%ebp),%eax
  802147:	6a 00                	push   $0x0
  802149:	6a 00                	push   $0x0
  80214b:	6a 00                	push   $0x0
  80214d:	6a 00                	push   $0x0
  80214f:	50                   	push   %eax
  802150:	6a 1a                	push   $0x1a
  802152:	e8 53 fd ff ff       	call   801eaa <syscall>
  802157:	83 c4 18             	add    $0x18,%esp
}
  80215a:	90                   	nop
  80215b:	c9                   	leave  
  80215c:	c3                   	ret    

0080215d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80215d:	55                   	push   %ebp
  80215e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802160:	8b 45 08             	mov    0x8(%ebp),%eax
  802163:	6a 00                	push   $0x0
  802165:	6a 00                	push   $0x0
  802167:	6a 00                	push   $0x0
  802169:	6a 00                	push   $0x0
  80216b:	50                   	push   %eax
  80216c:	6a 1b                	push   $0x1b
  80216e:	e8 37 fd ff ff       	call   801eaa <syscall>
  802173:	83 c4 18             	add    $0x18,%esp
}
  802176:	c9                   	leave  
  802177:	c3                   	ret    

00802178 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802178:	55                   	push   %ebp
  802179:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80217b:	6a 00                	push   $0x0
  80217d:	6a 00                	push   $0x0
  80217f:	6a 00                	push   $0x0
  802181:	6a 00                	push   $0x0
  802183:	6a 00                	push   $0x0
  802185:	6a 05                	push   $0x5
  802187:	e8 1e fd ff ff       	call   801eaa <syscall>
  80218c:	83 c4 18             	add    $0x18,%esp
}
  80218f:	c9                   	leave  
  802190:	c3                   	ret    

00802191 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802191:	55                   	push   %ebp
  802192:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802194:	6a 00                	push   $0x0
  802196:	6a 00                	push   $0x0
  802198:	6a 00                	push   $0x0
  80219a:	6a 00                	push   $0x0
  80219c:	6a 00                	push   $0x0
  80219e:	6a 06                	push   $0x6
  8021a0:	e8 05 fd ff ff       	call   801eaa <syscall>
  8021a5:	83 c4 18             	add    $0x18,%esp
}
  8021a8:	c9                   	leave  
  8021a9:	c3                   	ret    

008021aa <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8021aa:	55                   	push   %ebp
  8021ab:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8021ad:	6a 00                	push   $0x0
  8021af:	6a 00                	push   $0x0
  8021b1:	6a 00                	push   $0x0
  8021b3:	6a 00                	push   $0x0
  8021b5:	6a 00                	push   $0x0
  8021b7:	6a 07                	push   $0x7
  8021b9:	e8 ec fc ff ff       	call   801eaa <syscall>
  8021be:	83 c4 18             	add    $0x18,%esp
}
  8021c1:	c9                   	leave  
  8021c2:	c3                   	ret    

008021c3 <sys_exit_env>:


void sys_exit_env(void)
{
  8021c3:	55                   	push   %ebp
  8021c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8021c6:	6a 00                	push   $0x0
  8021c8:	6a 00                	push   $0x0
  8021ca:	6a 00                	push   $0x0
  8021cc:	6a 00                	push   $0x0
  8021ce:	6a 00                	push   $0x0
  8021d0:	6a 1c                	push   $0x1c
  8021d2:	e8 d3 fc ff ff       	call   801eaa <syscall>
  8021d7:	83 c4 18             	add    $0x18,%esp
}
  8021da:	90                   	nop
  8021db:	c9                   	leave  
  8021dc:	c3                   	ret    

008021dd <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8021dd:	55                   	push   %ebp
  8021de:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8021e0:	6a 00                	push   $0x0
  8021e2:	6a 00                	push   $0x0
  8021e4:	ff 75 10             	pushl  0x10(%ebp)
  8021e7:	ff 75 0c             	pushl  0xc(%ebp)
  8021ea:	ff 75 08             	pushl  0x8(%ebp)
  8021ed:	6a 13                	push   $0x13
  8021ef:	e8 b6 fc ff ff       	call   801eaa <syscall>
  8021f4:	83 c4 18             	add    $0x18,%esp
	return ;
  8021f7:	90                   	nop
}
  8021f8:	c9                   	leave  
  8021f9:	c3                   	ret    

008021fa <sys_rcr2>:
uint32 sys_rcr2()
{
  8021fa:	55                   	push   %ebp
  8021fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8021fd:	6a 00                	push   $0x0
  8021ff:	6a 00                	push   $0x0
  802201:	6a 00                	push   $0x0
  802203:	6a 00                	push   $0x0
  802205:	6a 00                	push   $0x0
  802207:	6a 1e                	push   $0x1e
  802209:	e8 9c fc ff ff       	call   801eaa <syscall>
  80220e:	83 c4 18             	add    $0x18,%esp
}
  802211:	c9                   	leave  
  802212:	c3                   	ret    

00802213 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802213:	55                   	push   %ebp
  802214:	89 e5                	mov    %esp,%ebp
  802216:	83 ec 04             	sub    $0x4,%esp
  802219:	8b 45 08             	mov    0x8(%ebp),%eax
  80221c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80221f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802223:	6a 00                	push   $0x0
  802225:	6a 00                	push   $0x0
  802227:	6a 00                	push   $0x0
  802229:	6a 00                	push   $0x0
  80222b:	50                   	push   %eax
  80222c:	6a 1f                	push   $0x1f
  80222e:	e8 77 fc ff ff       	call   801eaa <syscall>
  802233:	83 c4 18             	add    $0x18,%esp
	return ;
  802236:	90                   	nop
}
  802237:	c9                   	leave  
  802238:	c3                   	ret    

00802239 <rsttst>:
void rsttst()
{
  802239:	55                   	push   %ebp
  80223a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80223c:	6a 00                	push   $0x0
  80223e:	6a 00                	push   $0x0
  802240:	6a 00                	push   $0x0
  802242:	6a 00                	push   $0x0
  802244:	6a 00                	push   $0x0
  802246:	6a 21                	push   $0x21
  802248:	e8 5d fc ff ff       	call   801eaa <syscall>
  80224d:	83 c4 18             	add    $0x18,%esp
	return ;
  802250:	90                   	nop
}
  802251:	c9                   	leave  
  802252:	c3                   	ret    

00802253 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802253:	55                   	push   %ebp
  802254:	89 e5                	mov    %esp,%ebp
  802256:	83 ec 04             	sub    $0x4,%esp
  802259:	8b 45 14             	mov    0x14(%ebp),%eax
  80225c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80225f:	8b 55 18             	mov    0x18(%ebp),%edx
  802262:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802266:	52                   	push   %edx
  802267:	50                   	push   %eax
  802268:	ff 75 10             	pushl  0x10(%ebp)
  80226b:	ff 75 0c             	pushl  0xc(%ebp)
  80226e:	ff 75 08             	pushl  0x8(%ebp)
  802271:	6a 20                	push   $0x20
  802273:	e8 32 fc ff ff       	call   801eaa <syscall>
  802278:	83 c4 18             	add    $0x18,%esp
	return ;
  80227b:	90                   	nop
}
  80227c:	c9                   	leave  
  80227d:	c3                   	ret    

0080227e <chktst>:
void chktst(uint32 n)
{
  80227e:	55                   	push   %ebp
  80227f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802281:	6a 00                	push   $0x0
  802283:	6a 00                	push   $0x0
  802285:	6a 00                	push   $0x0
  802287:	6a 00                	push   $0x0
  802289:	ff 75 08             	pushl  0x8(%ebp)
  80228c:	6a 22                	push   $0x22
  80228e:	e8 17 fc ff ff       	call   801eaa <syscall>
  802293:	83 c4 18             	add    $0x18,%esp
	return ;
  802296:	90                   	nop
}
  802297:	c9                   	leave  
  802298:	c3                   	ret    

00802299 <inctst>:

void inctst()
{
  802299:	55                   	push   %ebp
  80229a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80229c:	6a 00                	push   $0x0
  80229e:	6a 00                	push   $0x0
  8022a0:	6a 00                	push   $0x0
  8022a2:	6a 00                	push   $0x0
  8022a4:	6a 00                	push   $0x0
  8022a6:	6a 23                	push   $0x23
  8022a8:	e8 fd fb ff ff       	call   801eaa <syscall>
  8022ad:	83 c4 18             	add    $0x18,%esp
	return ;
  8022b0:	90                   	nop
}
  8022b1:	c9                   	leave  
  8022b2:	c3                   	ret    

008022b3 <gettst>:
uint32 gettst()
{
  8022b3:	55                   	push   %ebp
  8022b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8022b6:	6a 00                	push   $0x0
  8022b8:	6a 00                	push   $0x0
  8022ba:	6a 00                	push   $0x0
  8022bc:	6a 00                	push   $0x0
  8022be:	6a 00                	push   $0x0
  8022c0:	6a 24                	push   $0x24
  8022c2:	e8 e3 fb ff ff       	call   801eaa <syscall>
  8022c7:	83 c4 18             	add    $0x18,%esp
}
  8022ca:	c9                   	leave  
  8022cb:	c3                   	ret    

008022cc <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8022cc:	55                   	push   %ebp
  8022cd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8022cf:	6a 00                	push   $0x0
  8022d1:	6a 00                	push   $0x0
  8022d3:	6a 00                	push   $0x0
  8022d5:	6a 00                	push   $0x0
  8022d7:	6a 00                	push   $0x0
  8022d9:	6a 25                	push   $0x25
  8022db:	e8 ca fb ff ff       	call   801eaa <syscall>
  8022e0:	83 c4 18             	add    $0x18,%esp
  8022e3:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  8022e8:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  8022ed:	c9                   	leave  
  8022ee:	c3                   	ret    

008022ef <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8022ef:	55                   	push   %ebp
  8022f0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8022f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f5:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8022fa:	6a 00                	push   $0x0
  8022fc:	6a 00                	push   $0x0
  8022fe:	6a 00                	push   $0x0
  802300:	6a 00                	push   $0x0
  802302:	ff 75 08             	pushl  0x8(%ebp)
  802305:	6a 26                	push   $0x26
  802307:	e8 9e fb ff ff       	call   801eaa <syscall>
  80230c:	83 c4 18             	add    $0x18,%esp
	return ;
  80230f:	90                   	nop
}
  802310:	c9                   	leave  
  802311:	c3                   	ret    

00802312 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802312:	55                   	push   %ebp
  802313:	89 e5                	mov    %esp,%ebp
  802315:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802316:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802319:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80231c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80231f:	8b 45 08             	mov    0x8(%ebp),%eax
  802322:	6a 00                	push   $0x0
  802324:	53                   	push   %ebx
  802325:	51                   	push   %ecx
  802326:	52                   	push   %edx
  802327:	50                   	push   %eax
  802328:	6a 27                	push   $0x27
  80232a:	e8 7b fb ff ff       	call   801eaa <syscall>
  80232f:	83 c4 18             	add    $0x18,%esp
}
  802332:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802335:	c9                   	leave  
  802336:	c3                   	ret    

00802337 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802337:	55                   	push   %ebp
  802338:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80233a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80233d:	8b 45 08             	mov    0x8(%ebp),%eax
  802340:	6a 00                	push   $0x0
  802342:	6a 00                	push   $0x0
  802344:	6a 00                	push   $0x0
  802346:	52                   	push   %edx
  802347:	50                   	push   %eax
  802348:	6a 28                	push   $0x28
  80234a:	e8 5b fb ff ff       	call   801eaa <syscall>
  80234f:	83 c4 18             	add    $0x18,%esp
}
  802352:	c9                   	leave  
  802353:	c3                   	ret    

00802354 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802354:	55                   	push   %ebp
  802355:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802357:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80235a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80235d:	8b 45 08             	mov    0x8(%ebp),%eax
  802360:	6a 00                	push   $0x0
  802362:	51                   	push   %ecx
  802363:	ff 75 10             	pushl  0x10(%ebp)
  802366:	52                   	push   %edx
  802367:	50                   	push   %eax
  802368:	6a 29                	push   $0x29
  80236a:	e8 3b fb ff ff       	call   801eaa <syscall>
  80236f:	83 c4 18             	add    $0x18,%esp
}
  802372:	c9                   	leave  
  802373:	c3                   	ret    

00802374 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802374:	55                   	push   %ebp
  802375:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802377:	6a 00                	push   $0x0
  802379:	6a 00                	push   $0x0
  80237b:	ff 75 10             	pushl  0x10(%ebp)
  80237e:	ff 75 0c             	pushl  0xc(%ebp)
  802381:	ff 75 08             	pushl  0x8(%ebp)
  802384:	6a 12                	push   $0x12
  802386:	e8 1f fb ff ff       	call   801eaa <syscall>
  80238b:	83 c4 18             	add    $0x18,%esp
	return ;
  80238e:	90                   	nop
}
  80238f:	c9                   	leave  
  802390:	c3                   	ret    

00802391 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802391:	55                   	push   %ebp
  802392:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802394:	8b 55 0c             	mov    0xc(%ebp),%edx
  802397:	8b 45 08             	mov    0x8(%ebp),%eax
  80239a:	6a 00                	push   $0x0
  80239c:	6a 00                	push   $0x0
  80239e:	6a 00                	push   $0x0
  8023a0:	52                   	push   %edx
  8023a1:	50                   	push   %eax
  8023a2:	6a 2a                	push   $0x2a
  8023a4:	e8 01 fb ff ff       	call   801eaa <syscall>
  8023a9:	83 c4 18             	add    $0x18,%esp
	return;
  8023ac:	90                   	nop
}
  8023ad:	c9                   	leave  
  8023ae:	c3                   	ret    

008023af <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8023af:	55                   	push   %ebp
  8023b0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8023b2:	6a 00                	push   $0x0
  8023b4:	6a 00                	push   $0x0
  8023b6:	6a 00                	push   $0x0
  8023b8:	6a 00                	push   $0x0
  8023ba:	6a 00                	push   $0x0
  8023bc:	6a 2b                	push   $0x2b
  8023be:	e8 e7 fa ff ff       	call   801eaa <syscall>
  8023c3:	83 c4 18             	add    $0x18,%esp
}
  8023c6:	c9                   	leave  
  8023c7:	c3                   	ret    

008023c8 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8023c8:	55                   	push   %ebp
  8023c9:	89 e5                	mov    %esp,%ebp
  8023cb:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8023ce:	83 ec 04             	sub    $0x4,%esp
  8023d1:	68 18 37 80 00       	push   $0x803718
  8023d6:	68 0a 01 00 00       	push   $0x10a
  8023db:	68 28 37 80 00       	push   $0x803728
  8023e0:	e8 39 e1 ff ff       	call   80051e <_panic>

008023e5 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8023e5:	55                   	push   %ebp
  8023e6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8023e8:	6a 00                	push   $0x0
  8023ea:	6a 00                	push   $0x0
  8023ec:	6a 00                	push   $0x0
  8023ee:	ff 75 0c             	pushl  0xc(%ebp)
  8023f1:	ff 75 08             	pushl  0x8(%ebp)
  8023f4:	6a 33                	push   $0x33
  8023f6:	e8 af fa ff ff       	call   801eaa <syscall>
  8023fb:	83 c4 18             	add    $0x18,%esp
	return;
  8023fe:	90                   	nop
}
  8023ff:	c9                   	leave  
  802400:	c3                   	ret    

00802401 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802401:	55                   	push   %ebp
  802402:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802404:	6a 00                	push   $0x0
  802406:	6a 00                	push   $0x0
  802408:	6a 00                	push   $0x0
  80240a:	ff 75 0c             	pushl  0xc(%ebp)
  80240d:	ff 75 08             	pushl  0x8(%ebp)
  802410:	6a 34                	push   $0x34
  802412:	e8 93 fa ff ff       	call   801eaa <syscall>
  802417:	83 c4 18             	add    $0x18,%esp
	return ;
  80241a:	90                   	nop
}
  80241b:	c9                   	leave  
  80241c:	c3                   	ret    

0080241d <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80241d:	55                   	push   %ebp
  80241e:	89 e5                	mov    %esp,%ebp
  802420:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802423:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80242a:	eb 36                	jmp    802462 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80242c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80242f:	c1 e0 04             	shl    $0x4,%eax
  802432:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802437:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80243d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802440:	c1 e0 04             	shl    $0x4,%eax
  802443:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802448:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80244e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802451:	c1 e0 04             	shl    $0x4,%eax
  802454:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802459:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80245f:	ff 45 fc             	incl   -0x4(%ebp)
  802462:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802466:	7e c4                	jle    80242c <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802468:	90                   	nop
  802469:	c9                   	leave  
  80246a:	c3                   	ret    

0080246b <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80246b:	55                   	push   %ebp
  80246c:	89 e5                	mov    %esp,%ebp
  80246e:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802471:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802478:	eb 24                	jmp    80249e <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80247a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80247d:	c1 e0 04             	shl    $0x4,%eax
  802480:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802485:	8b 00                	mov    (%eax),%eax
  802487:	83 ec 04             	sub    $0x4,%esp
  80248a:	50                   	push   %eax
  80248b:	ff 75 f4             	pushl  -0xc(%ebp)
  80248e:	68 38 37 80 00       	push   $0x803738
  802493:	e8 54 e3 ff ff       	call   8007ec <cprintf>
  802498:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80249b:	ff 45 f4             	incl   -0xc(%ebp)
  80249e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8024a2:	7e d6                	jle    80247a <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8024a4:	90                   	nop
  8024a5:	c9                   	leave  
  8024a6:	c3                   	ret    

008024a7 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8024a7:	55                   	push   %ebp
  8024a8:	89 e5                	mov    %esp,%ebp
  8024aa:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8024ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b0:	83 e8 0a             	sub    $0xa,%eax
  8024b3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8024b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8024b9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8024bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8024bf:	8a 00                	mov    (%eax),%al
  8024c1:	0f b6 c0             	movzbl %al,%eax
  8024c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8024c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024ca:	ba 01 00 00 00       	mov    $0x1,%edx
  8024cf:	88 c1                	mov    %al,%cl
  8024d1:	d3 e2                	shl    %cl,%edx
  8024d3:	89 d0                	mov    %edx,%eax

}
  8024d5:	c9                   	leave  
  8024d6:	c3                   	ret    

008024d7 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8024d7:	55                   	push   %ebp
  8024d8:	89 e5                	mov    %esp,%ebp
  8024da:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8024dd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8024e1:	75 0a                	jne    8024ed <alloc_block+0x16>
  8024e3:	b8 00 00 00 00       	mov    $0x0,%eax
  8024e8:	e9 9e 04 00 00       	jmp    80298b <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8024ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8024f0:	83 c0 0a             	add    $0xa,%eax
  8024f3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8024f6:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8024fd:	eb 1e                	jmp    80251d <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8024ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802502:	ba 01 00 00 00       	mov    $0x1,%edx
  802507:	88 c1                	mov    %al,%cl
  802509:	d3 e2                	shl    %cl,%edx
  80250b:	89 d0                	mov    %edx,%eax
  80250d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802510:	72 08                	jb     80251a <alloc_block+0x43>
			level=i;
  802512:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802515:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802518:	eb 09                	jmp    802523 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80251a:	ff 45 f0             	incl   -0x10(%ebp)
  80251d:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802521:	7e dc                	jle    8024ff <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802523:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80252a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80252d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802530:	eb 23                	jmp    802555 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802532:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802535:	c1 e0 04             	shl    $0x4,%eax
  802538:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80253d:	8b 00                	mov    (%eax),%eax
  80253f:	85 c0                	test   %eax,%eax
  802541:	74 0f                	je     802552 <alloc_block+0x7b>
			found = 1;
  802543:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80254a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80254d:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802550:	eb 09                	jmp    80255b <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802552:	ff 45 e4             	incl   -0x1c(%ebp)
  802555:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802559:	7e d7                	jle    802532 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80255b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80255f:	0f 85 4e 03 00 00    	jne    8028b3 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802565:	e8 f7 f2 ff ff       	call   801861 <create_buddy_space>
  80256a:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80256d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802571:	75 0a                	jne    80257d <alloc_block+0xa6>
  802573:	b8 00 00 00 00       	mov    $0x0,%eax
  802578:	e9 0e 04 00 00       	jmp    80298b <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80257d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802580:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802583:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802586:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802589:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80258c:	05 00 08 00 00       	add    $0x800,%eax
  802591:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802594:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802597:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80259a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80259d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8025a1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025a4:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8025a7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025aa:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8025ae:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025b1:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8025b4:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8025b8:	75 14                	jne    8025ce <alloc_block+0xf7>
  8025ba:	83 ec 04             	sub    $0x4,%esp
  8025bd:	68 48 37 80 00       	push   $0x803748
  8025c2:	6a 5a                	push   $0x5a
  8025c4:	68 6b 37 80 00       	push   $0x80376b
  8025c9:	e8 50 df ff ff       	call   80051e <_panic>
  8025ce:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8025d4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025d7:	89 50 02             	mov    %edx,0x2(%eax)
  8025da:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025dd:	8b 40 02             	mov    0x2(%eax),%eax
  8025e0:	85 c0                	test   %eax,%eax
  8025e2:	74 0d                	je     8025f1 <alloc_block+0x11a>
  8025e4:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8025e9:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8025ec:	89 50 06             	mov    %edx,0x6(%eax)
  8025ef:	eb 08                	jmp    8025f9 <alloc_block+0x122>
  8025f1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025f4:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8025f9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025fc:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802601:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802604:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80260b:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802610:	40                   	inc    %eax
  802611:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802616:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80261a:	75 14                	jne    802630 <alloc_block+0x159>
  80261c:	83 ec 04             	sub    $0x4,%esp
  80261f:	68 48 37 80 00       	push   $0x803748
  802624:	6a 5b                	push   $0x5b
  802626:	68 6b 37 80 00       	push   $0x80376b
  80262b:	e8 ee de ff ff       	call   80051e <_panic>
  802630:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802636:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802639:	89 50 02             	mov    %edx,0x2(%eax)
  80263c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80263f:	8b 40 02             	mov    0x2(%eax),%eax
  802642:	85 c0                	test   %eax,%eax
  802644:	74 0d                	je     802653 <alloc_block+0x17c>
  802646:	a1 90 41 a0 00       	mov    0xa04190,%eax
  80264b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80264e:	89 50 06             	mov    %edx,0x6(%eax)
  802651:	eb 08                	jmp    80265b <alloc_block+0x184>
  802653:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802656:	a3 94 41 a0 00       	mov    %eax,0xa04194
  80265b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80265e:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802663:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802666:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80266d:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802672:	40                   	inc    %eax
  802673:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802678:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80267f:	e9 2f 02 00 00       	jmp    8028b3 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802684:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802687:	c1 e0 04             	shl    $0x4,%eax
  80268a:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80268f:	8b 00                	mov    (%eax),%eax
  802691:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802694:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802698:	75 14                	jne    8026ae <alloc_block+0x1d7>
  80269a:	83 ec 04             	sub    $0x4,%esp
  80269d:	68 83 37 80 00       	push   $0x803783
  8026a2:	6a 62                	push   $0x62
  8026a4:	68 6b 37 80 00       	push   $0x80376b
  8026a9:	e8 70 de ff ff       	call   80051e <_panic>
  8026ae:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026b1:	8b 40 02             	mov    0x2(%eax),%eax
  8026b4:	85 c0                	test   %eax,%eax
  8026b6:	74 11                	je     8026c9 <alloc_block+0x1f2>
  8026b8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026bb:	8b 40 02             	mov    0x2(%eax),%eax
  8026be:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8026c1:	8b 52 06             	mov    0x6(%edx),%edx
  8026c4:	89 50 06             	mov    %edx,0x6(%eax)
  8026c7:	eb 14                	jmp    8026dd <alloc_block+0x206>
  8026c9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026cc:	8b 40 06             	mov    0x6(%eax),%eax
  8026cf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8026d2:	c1 e2 04             	shl    $0x4,%edx
  8026d5:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8026db:	89 02                	mov    %eax,(%edx)
  8026dd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026e0:	8b 40 06             	mov    0x6(%eax),%eax
  8026e3:	85 c0                	test   %eax,%eax
  8026e5:	74 11                	je     8026f8 <alloc_block+0x221>
  8026e7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026ea:	8b 40 06             	mov    0x6(%eax),%eax
  8026ed:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8026f0:	8b 52 02             	mov    0x2(%edx),%edx
  8026f3:	89 50 02             	mov    %edx,0x2(%eax)
  8026f6:	eb 14                	jmp    80270c <alloc_block+0x235>
  8026f8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026fb:	8b 40 02             	mov    0x2(%eax),%eax
  8026fe:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802701:	c1 e2 04             	shl    $0x4,%edx
  802704:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  80270a:	89 02                	mov    %eax,(%edx)
  80270c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80270f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802716:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802719:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802720:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802723:	c1 e0 04             	shl    $0x4,%eax
  802726:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80272b:	8b 00                	mov    (%eax),%eax
  80272d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802730:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802733:	c1 e0 04             	shl    $0x4,%eax
  802736:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80273b:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80273d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802740:	48                   	dec    %eax
  802741:	ba 01 00 00 00       	mov    $0x1,%edx
  802746:	88 c1                	mov    %al,%cl
  802748:	d3 e2                	shl    %cl,%edx
  80274a:	89 d0                	mov    %edx,%eax
  80274c:	89 c2                	mov    %eax,%edx
  80274e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802751:	31 d0                	xor    %edx,%eax
  802753:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802756:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802759:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80275c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80275f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802762:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802765:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802767:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80276a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80276e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802771:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802775:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802778:	8d 50 ff             	lea    -0x1(%eax),%edx
  80277b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80277e:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802780:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802784:	75 14                	jne    80279a <alloc_block+0x2c3>
  802786:	83 ec 04             	sub    $0x4,%esp
  802789:	68 48 37 80 00       	push   $0x803748
  80278e:	6a 69                	push   $0x69
  802790:	68 6b 37 80 00       	push   $0x80376b
  802795:	e8 84 dd ff ff       	call   80051e <_panic>
  80279a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80279d:	48                   	dec    %eax
  80279e:	c1 e0 04             	shl    $0x4,%eax
  8027a1:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027a6:	8b 10                	mov    (%eax),%edx
  8027a8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027ab:	89 50 02             	mov    %edx,0x2(%eax)
  8027ae:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027b1:	8b 40 02             	mov    0x2(%eax),%eax
  8027b4:	85 c0                	test   %eax,%eax
  8027b6:	74 16                	je     8027ce <alloc_block+0x2f7>
  8027b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027bb:	48                   	dec    %eax
  8027bc:	c1 e0 04             	shl    $0x4,%eax
  8027bf:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027c4:	8b 00                	mov    (%eax),%eax
  8027c6:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8027c9:	89 50 06             	mov    %edx,0x6(%eax)
  8027cc:	eb 12                	jmp    8027e0 <alloc_block+0x309>
  8027ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027d1:	48                   	dec    %eax
  8027d2:	c1 e0 04             	shl    $0x4,%eax
  8027d5:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8027db:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027de:	89 02                	mov    %eax,(%edx)
  8027e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027e3:	48                   	dec    %eax
  8027e4:	c1 e0 04             	shl    $0x4,%eax
  8027e7:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8027ed:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027f0:	89 02                	mov    %eax,(%edx)
  8027f2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027f5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027ff:	48                   	dec    %eax
  802800:	89 c2                	mov    %eax,%edx
  802802:	c1 e2 04             	shl    $0x4,%edx
  802805:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80280b:	8b 12                	mov    (%edx),%edx
  80280d:	42                   	inc    %edx
  80280e:	c1 e0 04             	shl    $0x4,%eax
  802811:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802816:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802818:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80281c:	75 14                	jne    802832 <alloc_block+0x35b>
  80281e:	83 ec 04             	sub    $0x4,%esp
  802821:	68 48 37 80 00       	push   $0x803748
  802826:	6a 6a                	push   $0x6a
  802828:	68 6b 37 80 00       	push   $0x80376b
  80282d:	e8 ec dc ff ff       	call   80051e <_panic>
  802832:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802835:	48                   	dec    %eax
  802836:	c1 e0 04             	shl    $0x4,%eax
  802839:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80283e:	8b 10                	mov    (%eax),%edx
  802840:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802843:	89 50 02             	mov    %edx,0x2(%eax)
  802846:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802849:	8b 40 02             	mov    0x2(%eax),%eax
  80284c:	85 c0                	test   %eax,%eax
  80284e:	74 16                	je     802866 <alloc_block+0x38f>
  802850:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802853:	48                   	dec    %eax
  802854:	c1 e0 04             	shl    $0x4,%eax
  802857:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80285c:	8b 00                	mov    (%eax),%eax
  80285e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802861:	89 50 06             	mov    %edx,0x6(%eax)
  802864:	eb 12                	jmp    802878 <alloc_block+0x3a1>
  802866:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802869:	48                   	dec    %eax
  80286a:	c1 e0 04             	shl    $0x4,%eax
  80286d:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802873:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802876:	89 02                	mov    %eax,(%edx)
  802878:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80287b:	48                   	dec    %eax
  80287c:	c1 e0 04             	shl    $0x4,%eax
  80287f:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802885:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802888:	89 02                	mov    %eax,(%edx)
  80288a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80288d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802894:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802897:	48                   	dec    %eax
  802898:	89 c2                	mov    %eax,%edx
  80289a:	c1 e2 04             	shl    $0x4,%edx
  80289d:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8028a3:	8b 12                	mov    (%edx),%edx
  8028a5:	42                   	inc    %edx
  8028a6:	c1 e0 04             	shl    $0x4,%eax
  8028a9:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028ae:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8028b0:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8028b3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8028b6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028b9:	0f 87 c5 fd ff ff    	ja     802684 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8028bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c2:	c1 e0 04             	shl    $0x4,%eax
  8028c5:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8028ca:	8b 00                	mov    (%eax),%eax
  8028cc:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8028cf:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8028d3:	75 14                	jne    8028e9 <alloc_block+0x412>
  8028d5:	83 ec 04             	sub    $0x4,%esp
  8028d8:	68 83 37 80 00       	push   $0x803783
  8028dd:	6a 6e                	push   $0x6e
  8028df:	68 6b 37 80 00       	push   $0x80376b
  8028e4:	e8 35 dc ff ff       	call   80051e <_panic>
  8028e9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028ec:	8b 40 02             	mov    0x2(%eax),%eax
  8028ef:	85 c0                	test   %eax,%eax
  8028f1:	74 11                	je     802904 <alloc_block+0x42d>
  8028f3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028f6:	8b 40 02             	mov    0x2(%eax),%eax
  8028f9:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8028fc:	8b 52 06             	mov    0x6(%edx),%edx
  8028ff:	89 50 06             	mov    %edx,0x6(%eax)
  802902:	eb 14                	jmp    802918 <alloc_block+0x441>
  802904:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802907:	8b 40 06             	mov    0x6(%eax),%eax
  80290a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80290d:	c1 e2 04             	shl    $0x4,%edx
  802910:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802916:	89 02                	mov    %eax,(%edx)
  802918:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80291b:	8b 40 06             	mov    0x6(%eax),%eax
  80291e:	85 c0                	test   %eax,%eax
  802920:	74 11                	je     802933 <alloc_block+0x45c>
  802922:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802925:	8b 40 06             	mov    0x6(%eax),%eax
  802928:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80292b:	8b 52 02             	mov    0x2(%edx),%edx
  80292e:	89 50 02             	mov    %edx,0x2(%eax)
  802931:	eb 14                	jmp    802947 <alloc_block+0x470>
  802933:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802936:	8b 40 02             	mov    0x2(%eax),%eax
  802939:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80293c:	c1 e2 04             	shl    $0x4,%edx
  80293f:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802945:	89 02                	mov    %eax,(%edx)
  802947:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80294a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802951:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802954:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80295b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80295e:	c1 e0 04             	shl    $0x4,%eax
  802961:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802966:	8b 00                	mov    (%eax),%eax
  802968:	8d 50 ff             	lea    -0x1(%eax),%edx
  80296b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80296e:	c1 e0 04             	shl    $0x4,%eax
  802971:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802976:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802978:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80297b:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80297f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802982:	83 c0 0a             	add    $0xa,%eax
  802985:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802988:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80298b:	c9                   	leave  
  80298c:	c3                   	ret    

0080298d <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80298d:	55                   	push   %ebp
  80298e:	89 e5                	mov    %esp,%ebp
  802990:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802993:	8b 45 08             	mov    0x8(%ebp),%eax
  802996:	83 e8 0a             	sub    $0xa,%eax
  802999:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80299c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80299f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8029a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a5:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8029a9:	e9 1a 01 00 00       	jmp    802ac8 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b1:	83 c0 0a             	add    $0xa,%eax
  8029b4:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8029b7:	ff 75 ec             	pushl  -0x14(%ebp)
  8029ba:	e8 e8 fa ff ff       	call   8024a7 <get_block_size>
  8029bf:	83 c4 04             	add    $0x4,%esp
  8029c2:	33 45 f4             	xor    -0xc(%ebp),%eax
  8029c5:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8029c8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029cb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8029ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029d1:	8a 40 01             	mov    0x1(%eax),%al
  8029d4:	3c 01                	cmp    $0x1,%al
  8029d6:	0f 85 f9 00 00 00    	jne    802ad5 <free_block+0x148>
  8029dc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029df:	8a 10                	mov    (%eax),%dl
  8029e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e4:	8a 00                	mov    (%eax),%al
  8029e6:	38 c2                	cmp    %al,%dl
  8029e8:	0f 85 e7 00 00 00    	jne    802ad5 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8029ee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029f1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8029f4:	73 06                	jae    8029fc <free_block+0x6f>
  8029f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8029fc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802a00:	75 17                	jne    802a19 <free_block+0x8c>
  802a02:	83 ec 04             	sub    $0x4,%esp
  802a05:	68 83 37 80 00       	push   $0x803783
  802a0a:	68 83 00 00 00       	push   $0x83
  802a0f:	68 6b 37 80 00       	push   $0x80376b
  802a14:	e8 05 db ff ff       	call   80051e <_panic>
  802a19:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a1c:	8b 40 02             	mov    0x2(%eax),%eax
  802a1f:	85 c0                	test   %eax,%eax
  802a21:	74 11                	je     802a34 <free_block+0xa7>
  802a23:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a26:	8b 40 02             	mov    0x2(%eax),%eax
  802a29:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a2c:	8b 52 06             	mov    0x6(%edx),%edx
  802a2f:	89 50 06             	mov    %edx,0x6(%eax)
  802a32:	eb 19                	jmp    802a4d <free_block+0xc0>
  802a34:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a37:	8a 00                	mov    (%eax),%al
  802a39:	0f b6 d0             	movzbl %al,%edx
  802a3c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a3f:	8b 40 06             	mov    0x6(%eax),%eax
  802a42:	c1 e2 04             	shl    $0x4,%edx
  802a45:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802a4b:	89 02                	mov    %eax,(%edx)
  802a4d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a50:	8b 40 06             	mov    0x6(%eax),%eax
  802a53:	85 c0                	test   %eax,%eax
  802a55:	74 11                	je     802a68 <free_block+0xdb>
  802a57:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a5a:	8b 40 06             	mov    0x6(%eax),%eax
  802a5d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a60:	8b 52 02             	mov    0x2(%edx),%edx
  802a63:	89 50 02             	mov    %edx,0x2(%eax)
  802a66:	eb 19                	jmp    802a81 <free_block+0xf4>
  802a68:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a6b:	8a 00                	mov    (%eax),%al
  802a6d:	0f b6 d0             	movzbl %al,%edx
  802a70:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a73:	8b 40 02             	mov    0x2(%eax),%eax
  802a76:	c1 e2 04             	shl    $0x4,%edx
  802a79:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802a7f:	89 02                	mov    %eax,(%edx)
  802a81:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a84:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a8b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a8e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a95:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a98:	8a 00                	mov    (%eax),%al
  802a9a:	0f b6 c0             	movzbl %al,%eax
  802a9d:	89 c2                	mov    %eax,%edx
  802a9f:	c1 e2 04             	shl    $0x4,%edx
  802aa2:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802aa8:	8b 12                	mov    (%edx),%edx
  802aaa:	4a                   	dec    %edx
  802aab:	c1 e0 04             	shl    $0x4,%eax
  802aae:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ab3:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802ab5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ab8:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802abb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802abe:	8a 00                	mov    (%eax),%al
  802ac0:	8d 50 01             	lea    0x1(%eax),%edx
  802ac3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac6:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802ac8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802acb:	8a 00                	mov    (%eax),%al
  802acd:	3c 0b                	cmp    $0xb,%al
  802acf:	0f 86 d9 fe ff ff    	jbe    8029ae <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802ad5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad8:	8a 00                	mov    (%eax),%al
  802ada:	3c 0b                	cmp    $0xb,%al
  802adc:	76 1c                	jbe    802afa <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802ade:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ae1:	83 c0 0a             	add    $0xa,%eax
  802ae4:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802ae7:	83 ec 0c             	sub    $0xc,%esp
  802aea:	ff 75 e0             	pushl  -0x20(%ebp)
  802aed:	e8 b9 ed ff ff       	call   8018ab <delete_buddy_space>
  802af2:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802af5:	e9 af 00 00 00       	jmp    802ba9 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802afa:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802afe:	75 17                	jne    802b17 <free_block+0x18a>
  802b00:	83 ec 04             	sub    $0x4,%esp
  802b03:	68 48 37 80 00       	push   $0x803748
  802b08:	68 8d 00 00 00       	push   $0x8d
  802b0d:	68 6b 37 80 00       	push   $0x80376b
  802b12:	e8 07 da ff ff       	call   80051e <_panic>
  802b17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b1a:	8a 00                	mov    (%eax),%al
  802b1c:	0f b6 c0             	movzbl %al,%eax
  802b1f:	c1 e0 04             	shl    $0x4,%eax
  802b22:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b27:	8b 10                	mov    (%eax),%edx
  802b29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b2c:	89 50 02             	mov    %edx,0x2(%eax)
  802b2f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b32:	8b 40 02             	mov    0x2(%eax),%eax
  802b35:	85 c0                	test   %eax,%eax
  802b37:	74 1a                	je     802b53 <free_block+0x1c6>
  802b39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b3c:	8a 00                	mov    (%eax),%al
  802b3e:	0f b6 c0             	movzbl %al,%eax
  802b41:	c1 e0 04             	shl    $0x4,%eax
  802b44:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b49:	8b 00                	mov    (%eax),%eax
  802b4b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b4e:	89 50 06             	mov    %edx,0x6(%eax)
  802b51:	eb 16                	jmp    802b69 <free_block+0x1dc>
  802b53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b56:	8a 00                	mov    (%eax),%al
  802b58:	0f b6 c0             	movzbl %al,%eax
  802b5b:	c1 e0 04             	shl    $0x4,%eax
  802b5e:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802b64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b67:	89 02                	mov    %eax,(%edx)
  802b69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b6c:	8a 00                	mov    (%eax),%al
  802b6e:	0f b6 c0             	movzbl %al,%eax
  802b71:	c1 e0 04             	shl    $0x4,%eax
  802b74:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802b7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b7d:	89 02                	mov    %eax,(%edx)
  802b7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b82:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b8c:	8a 00                	mov    (%eax),%al
  802b8e:	0f b6 c0             	movzbl %al,%eax
  802b91:	89 c2                	mov    %eax,%edx
  802b93:	c1 e2 04             	shl    $0x4,%edx
  802b96:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802b9c:	8b 12                	mov    (%edx),%edx
  802b9e:	42                   	inc    %edx
  802b9f:	c1 e0 04             	shl    $0x4,%eax
  802ba2:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ba7:	89 10                	mov    %edx,(%eax)
}
  802ba9:	90                   	nop
  802baa:	c9                   	leave  
  802bab:	c3                   	ret    

00802bac <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802bac:	55                   	push   %ebp
  802bad:	89 e5                	mov    %esp,%ebp
  802baf:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802bb2:	83 ec 04             	sub    $0x4,%esp
  802bb5:	68 a4 37 80 00       	push   $0x8037a4
  802bba:	68 9c 00 00 00       	push   $0x9c
  802bbf:	68 6b 37 80 00       	push   $0x80376b
  802bc4:	e8 55 d9 ff ff       	call   80051e <_panic>

00802bc9 <create_semaphore>:
// User-level Semaphore

#include "inc/lib.h"

struct semaphore create_semaphore(char *semaphoreName, uint32 value)
{
  802bc9:	55                   	push   %ebp
  802bca:	89 e5                	mov    %esp,%ebp
  802bcc:	83 ec 08             	sub    $0x8,%esp
	panic("create_semaphore() is not implemented yet...!!");
  802bcf:	83 ec 04             	sub    $0x4,%esp
  802bd2:	68 c8 37 80 00       	push   $0x8037c8
  802bd7:	6a 07                	push   $0x7
  802bd9:	68 f7 37 80 00       	push   $0x8037f7
  802bde:	e8 3b d9 ff ff       	call   80051e <_panic>

00802be3 <get_semaphore>:
}
struct semaphore get_semaphore(int32 ownerEnvID, char* semaphoreName)
{
  802be3:	55                   	push   %ebp
  802be4:	89 e5                	mov    %esp,%ebp
  802be6:	83 ec 08             	sub    $0x8,%esp
	panic("get_semaphore() is not implemented yet...!!");
  802be9:	83 ec 04             	sub    $0x4,%esp
  802bec:	68 08 38 80 00       	push   $0x803808
  802bf1:	6a 0b                	push   $0xb
  802bf3:	68 f7 37 80 00       	push   $0x8037f7
  802bf8:	e8 21 d9 ff ff       	call   80051e <_panic>

00802bfd <wait_semaphore>:
}

void wait_semaphore(struct semaphore sem)
{
  802bfd:	55                   	push   %ebp
  802bfe:	89 e5                	mov    %esp,%ebp
  802c00:	83 ec 08             	sub    $0x8,%esp
	panic("wait_semaphore() is not implemented yet...!!");
  802c03:	83 ec 04             	sub    $0x4,%esp
  802c06:	68 34 38 80 00       	push   $0x803834
  802c0b:	6a 10                	push   $0x10
  802c0d:	68 f7 37 80 00       	push   $0x8037f7
  802c12:	e8 07 d9 ff ff       	call   80051e <_panic>

00802c17 <signal_semaphore>:
}

void signal_semaphore(struct semaphore sem)
{
  802c17:	55                   	push   %ebp
  802c18:	89 e5                	mov    %esp,%ebp
  802c1a:	83 ec 08             	sub    $0x8,%esp
	panic("signal_semaphore() is not implemented yet...!!");
  802c1d:	83 ec 04             	sub    $0x4,%esp
  802c20:	68 64 38 80 00       	push   $0x803864
  802c25:	6a 15                	push   $0x15
  802c27:	68 f7 37 80 00       	push   $0x8037f7
  802c2c:	e8 ed d8 ff ff       	call   80051e <_panic>

00802c31 <semaphore_count>:
}

int semaphore_count(struct semaphore sem)
{
  802c31:	55                   	push   %ebp
  802c32:	89 e5                	mov    %esp,%ebp
	return sem.semdata->count;
  802c34:	8b 45 08             	mov    0x8(%ebp),%eax
  802c37:	8b 40 10             	mov    0x10(%eax),%eax
}
  802c3a:	5d                   	pop    %ebp
  802c3b:	c3                   	ret    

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
