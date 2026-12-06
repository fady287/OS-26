
obj/user/fib_memomize:     file format elf32-i386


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
  800031:	e8 7f 01 00 00       	call   8001b5 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int64 fibonacci(int n, int64 *memo);

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 28 01 00 00    	sub    $0x128,%esp
	int index=0;
  800041:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	char buff1[256];
	atomic_readline("Please enter Fibonacci index:", buff1);
  800048:	83 ec 08             	sub    $0x8,%esp
  80004b:	8d 85 e0 fe ff ff    	lea    -0x120(%ebp),%eax
  800051:	50                   	push   %eax
  800052:	68 40 33 80 00       	push   $0x803340
  800057:	e8 8e 0c 00 00       	call   800cea <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp
	index = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e0 fe ff ff    	lea    -0x120(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 90 11 00 00       	call   801202 <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f0             	mov    %eax,-0x10(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  800078:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80007b:	40                   	inc    %eax
  80007c:	c1 e0 03             	shl    $0x3,%eax
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	50                   	push   %eax
  800083:	e8 84 17 00 00       	call   80180c <malloc>
  800088:	83 c4 10             	add    $0x10,%esp
  80008b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	for (int i = 0; i <= index; ++i)
  80008e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800095:	eb 1f                	jmp    8000b6 <_main+0x7e>
	{
		memo[i] = 0;
  800097:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80009a:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  8000a1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000a4:	01 d0                	add    %edx,%eax
  8000a6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8000ac:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
	char buff1[256];
	atomic_readline("Please enter Fibonacci index:", buff1);
	index = strtol(buff1, NULL, 10);

	int64 *memo = malloc((index+1) * sizeof(int64));
	for (int i = 0; i <= index; ++i)
  8000b3:	ff 45 f4             	incl   -0xc(%ebp)
  8000b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000b9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8000bc:	7e d9                	jle    800097 <_main+0x5f>
	{
		memo[i] = 0;
	}
	int64 res = fibonacci(index, memo) ;
  8000be:	83 ec 08             	sub    $0x8,%esp
  8000c1:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c4:	ff 75 f0             	pushl  -0x10(%ebp)
  8000c7:	e8 35 00 00 00       	call   800101 <fibonacci>
  8000cc:	83 c4 10             	add    $0x10,%esp
  8000cf:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000d2:	89 55 e4             	mov    %edx,-0x1c(%ebp)

	free(memo);
  8000d5:	83 ec 0c             	sub    $0xc,%esp
  8000d8:	ff 75 ec             	pushl  -0x14(%ebp)
  8000db:	e8 76 19 00 00       	call   801a56 <free>
  8000e0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000e3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000e6:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e9:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ec:	68 5e 33 80 00       	push   $0x80335e
  8000f1:	e8 8e 04 00 00       	call   800584 <atomic_cprintf>
  8000f6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000f9:	e8 cd 20 00 00       	call   8021cb <inctst>
	return;
  8000fe:	90                   	nop
}
  8000ff:	c9                   	leave  
  800100:	c3                   	ret    

00800101 <fibonacci>:


int64 fibonacci(int n, int64 *memo)
{
  800101:	55                   	push   %ebp
  800102:	89 e5                	mov    %esp,%ebp
  800104:	57                   	push   %edi
  800105:	56                   	push   %esi
  800106:	53                   	push   %ebx
  800107:	83 ec 0c             	sub    $0xc,%esp
	if (memo[n]!=0)	return memo[n];
  80010a:	8b 45 08             	mov    0x8(%ebp),%eax
  80010d:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800114:	8b 45 0c             	mov    0xc(%ebp),%eax
  800117:	01 d0                	add    %edx,%eax
  800119:	8b 50 04             	mov    0x4(%eax),%edx
  80011c:	8b 00                	mov    (%eax),%eax
  80011e:	09 d0                	or     %edx,%eax
  800120:	85 c0                	test   %eax,%eax
  800122:	74 16                	je     80013a <fibonacci+0x39>
  800124:	8b 45 08             	mov    0x8(%ebp),%eax
  800127:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80012e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800131:	01 d0                	add    %edx,%eax
  800133:	8b 50 04             	mov    0x4(%eax),%edx
  800136:	8b 00                	mov    (%eax),%eax
  800138:	eb 73                	jmp    8001ad <fibonacci+0xac>
	if (n <= 1)
  80013a:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  80013e:	7f 23                	jg     800163 <fibonacci+0x62>
		return memo[n] = 1 ;
  800140:	8b 45 08             	mov    0x8(%ebp),%eax
  800143:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80014a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80014d:	01 d0                	add    %edx,%eax
  80014f:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  800155:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
  80015c:	8b 50 04             	mov    0x4(%eax),%edx
  80015f:	8b 00                	mov    (%eax),%eax
  800161:	eb 4a                	jmp    8001ad <fibonacci+0xac>
	return (memo[n] = fibonacci(n-1, memo) + fibonacci(n-2, memo)) ;
  800163:	8b 45 08             	mov    0x8(%ebp),%eax
  800166:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80016d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800170:	8d 3c 02             	lea    (%edx,%eax,1),%edi
  800173:	8b 45 08             	mov    0x8(%ebp),%eax
  800176:	48                   	dec    %eax
  800177:	83 ec 08             	sub    $0x8,%esp
  80017a:	ff 75 0c             	pushl  0xc(%ebp)
  80017d:	50                   	push   %eax
  80017e:	e8 7e ff ff ff       	call   800101 <fibonacci>
  800183:	83 c4 10             	add    $0x10,%esp
  800186:	89 c3                	mov    %eax,%ebx
  800188:	89 d6                	mov    %edx,%esi
  80018a:	8b 45 08             	mov    0x8(%ebp),%eax
  80018d:	83 e8 02             	sub    $0x2,%eax
  800190:	83 ec 08             	sub    $0x8,%esp
  800193:	ff 75 0c             	pushl  0xc(%ebp)
  800196:	50                   	push   %eax
  800197:	e8 65 ff ff ff       	call   800101 <fibonacci>
  80019c:	83 c4 10             	add    $0x10,%esp
  80019f:	01 d8                	add    %ebx,%eax
  8001a1:	11 f2                	adc    %esi,%edx
  8001a3:	89 07                	mov    %eax,(%edi)
  8001a5:	89 57 04             	mov    %edx,0x4(%edi)
  8001a8:	8b 07                	mov    (%edi),%eax
  8001aa:	8b 57 04             	mov    0x4(%edi),%edx
}
  8001ad:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8001b0:	5b                   	pop    %ebx
  8001b1:	5e                   	pop    %esi
  8001b2:	5f                   	pop    %edi
  8001b3:	5d                   	pop    %ebp
  8001b4:	c3                   	ret    

008001b5 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8001b5:	55                   	push   %ebp
  8001b6:	89 e5                	mov    %esp,%ebp
  8001b8:	57                   	push   %edi
  8001b9:	56                   	push   %esi
  8001ba:	53                   	push   %ebx
  8001bb:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8001c1:	e8 fd 1e 00 00       	call   8020c3 <sys_getenvindex>
  8001c6:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8001c9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8001cc:	89 d0                	mov    %edx,%eax
  8001ce:	c1 e0 03             	shl    $0x3,%eax
  8001d1:	01 d0                	add    %edx,%eax
  8001d3:	c1 e0 07             	shl    $0x7,%eax
  8001d6:	01 d0                	add    %edx,%eax
  8001d8:	c1 e0 02             	shl    $0x2,%eax
  8001db:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001e0:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001e5:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ea:	8a 40 18             	mov    0x18(%eax),%al
  8001ed:	84 c0                	test   %al,%al
  8001ef:	74 0d                	je     8001fe <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001f1:	a1 20 40 80 00       	mov    0x804020,%eax
  8001f6:	83 c0 18             	add    $0x18,%eax
  8001f9:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001fe:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800202:	7e 0a                	jle    80020e <libmain+0x59>
		binaryname = argv[0];
  800204:	8b 45 0c             	mov    0xc(%ebp),%eax
  800207:	8b 00                	mov    (%eax),%eax
  800209:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80020e:	83 ec 08             	sub    $0x8,%esp
  800211:	ff 75 0c             	pushl  0xc(%ebp)
  800214:	ff 75 08             	pushl  0x8(%ebp)
  800217:	e8 1c fe ff ff       	call   800038 <_main>
  80021c:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80021f:	a1 00 40 80 00       	mov    0x804000,%eax
  800224:	85 c0                	test   %eax,%eax
  800226:	0f 84 d4 01 00 00    	je     800400 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80022c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800232:	bb ef 34 80 00       	mov    $0x8034ef,%ebx
  800237:	ba 0e 00 00 00       	mov    $0xe,%edx
  80023c:	89 c7                	mov    %eax,%edi
  80023e:	89 de                	mov    %ebx,%esi
  800240:	89 d1                	mov    %edx,%ecx
  800242:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800244:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80024a:	b9 56 00 00 00       	mov    $0x56,%ecx
  80024f:	b0 00                	mov    $0x0,%al
  800251:	89 d7                	mov    %edx,%edi
  800253:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800255:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80025c:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80025f:	83 ec 08             	sub    $0x8,%esp
  800262:	50                   	push   %eax
  800263:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800269:	50                   	push   %eax
  80026a:	e8 54 20 00 00       	call   8022c3 <sys_utilities>
  80026f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800272:	e8 d4 1b 00 00       	call   801e4b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800277:	83 ec 0c             	sub    $0xc,%esp
  80027a:	68 8c 33 80 00       	push   $0x80338c
  80027f:	e8 8e 02 00 00       	call   800512 <cprintf>
  800284:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800287:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80028a:	85 c0                	test   %eax,%eax
  80028c:	74 58                	je     8002e6 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80028e:	e8 4e 20 00 00       	call   8022e1 <sys_get_optimal_num_faults>
  800293:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800296:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80029c:	bb 53 35 80 00       	mov    $0x803553,%ebx
  8002a1:	ba 11 00 00 00       	mov    $0x11,%edx
  8002a6:	89 c7                	mov    %eax,%edi
  8002a8:	89 de                	mov    %ebx,%esi
  8002aa:	89 d1                	mov    %edx,%ecx
  8002ac:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002ae:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8002b1:	b9 53 00 00 00       	mov    $0x53,%ecx
  8002b6:	b0 00                	mov    $0x0,%al
  8002b8:	89 d7                	mov    %edx,%edi
  8002ba:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8002bc:	83 ec 08             	sub    $0x8,%esp
  8002bf:	ff 75 dc             	pushl  -0x24(%ebp)
  8002c2:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8002c8:	50                   	push   %eax
  8002c9:	e8 f5 1f 00 00       	call   8022c3 <sys_utilities>
  8002ce:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002d1:	83 ec 08             	sub    $0x8,%esp
  8002d4:	ff 75 dc             	pushl  -0x24(%ebp)
  8002d7:	68 b4 33 80 00       	push   $0x8033b4
  8002dc:	e8 31 02 00 00       	call   800512 <cprintf>
  8002e1:	83 c4 10             	add    $0x10,%esp
  8002e4:	eb 59                	jmp    80033f <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002e6:	a1 20 40 80 00       	mov    0x804020,%eax
  8002eb:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8002f1:	a1 20 40 80 00       	mov    0x804020,%eax
  8002f6:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002fc:	83 ec 04             	sub    $0x4,%esp
  8002ff:	52                   	push   %edx
  800300:	50                   	push   %eax
  800301:	68 d8 33 80 00       	push   $0x8033d8
  800306:	e8 07 02 00 00       	call   800512 <cprintf>
  80030b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80030e:	a1 20 40 80 00       	mov    0x804020,%eax
  800313:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800319:	a1 20 40 80 00       	mov    0x804020,%eax
  80031e:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800324:	a1 20 40 80 00       	mov    0x804020,%eax
  800329:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80032f:	51                   	push   %ecx
  800330:	52                   	push   %edx
  800331:	50                   	push   %eax
  800332:	68 04 34 80 00       	push   $0x803404
  800337:	e8 d6 01 00 00       	call   800512 <cprintf>
  80033c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80033f:	a1 20 40 80 00       	mov    0x804020,%eax
  800344:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80034a:	83 ec 08             	sub    $0x8,%esp
  80034d:	50                   	push   %eax
  80034e:	68 61 34 80 00       	push   $0x803461
  800353:	e8 ba 01 00 00       	call   800512 <cprintf>
  800358:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80035b:	83 ec 0c             	sub    $0xc,%esp
  80035e:	68 7a 34 80 00       	push   $0x80347a
  800363:	e8 aa 01 00 00       	call   800512 <cprintf>
  800368:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80036b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800372:	eb 29                	jmp    80039d <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800374:	a1 20 40 80 00       	mov    0x804020,%eax
  800379:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80037c:	81 c2 74 04 00 00    	add    $0x474,%edx
  800382:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800386:	83 ec 04             	sub    $0x4,%esp
  800389:	50                   	push   %eax
  80038a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80038d:	68 96 34 80 00       	push   $0x803496
  800392:	e8 7b 01 00 00       	call   800512 <cprintf>
  800397:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80039a:	ff 45 e4             	incl   -0x1c(%ebp)
  80039d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8003a1:	7e d1                	jle    800374 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8003a3:	83 ec 0c             	sub    $0xc,%esp
  8003a6:	68 a5 34 80 00       	push   $0x8034a5
  8003ab:	e8 62 01 00 00       	call   800512 <cprintf>
  8003b0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b8:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	50                   	push   %eax
  8003c2:	68 ac 34 80 00       	push   $0x8034ac
  8003c7:	e8 46 01 00 00       	call   800512 <cprintf>
  8003cc:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8003cf:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d4:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8003da:	83 ec 08             	sub    $0x8,%esp
  8003dd:	50                   	push   %eax
  8003de:	68 cc 34 80 00       	push   $0x8034cc
  8003e3:	e8 2a 01 00 00       	call   800512 <cprintf>
  8003e8:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003eb:	83 ec 0c             	sub    $0xc,%esp
  8003ee:	68 8c 33 80 00       	push   $0x80338c
  8003f3:	e8 1a 01 00 00       	call   800512 <cprintf>
  8003f8:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003fb:	e8 65 1a 00 00       	call   801e65 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800400:	e8 1f 00 00 00       	call   800424 <exit>
}
  800405:	90                   	nop
  800406:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800409:	5b                   	pop    %ebx
  80040a:	5e                   	pop    %esi
  80040b:	5f                   	pop    %edi
  80040c:	5d                   	pop    %ebp
  80040d:	c3                   	ret    

0080040e <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80040e:	55                   	push   %ebp
  80040f:	89 e5                	mov    %esp,%ebp
  800411:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800414:	83 ec 0c             	sub    $0xc,%esp
  800417:	6a 00                	push   $0x0
  800419:	e8 71 1c 00 00       	call   80208f <sys_destroy_env>
  80041e:	83 c4 10             	add    $0x10,%esp
}
  800421:	90                   	nop
  800422:	c9                   	leave  
  800423:	c3                   	ret    

00800424 <exit>:

void
exit(void)
{
  800424:	55                   	push   %ebp
  800425:	89 e5                	mov    %esp,%ebp
  800427:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80042a:	e8 c6 1c 00 00       	call   8020f5 <sys_exit_env>
}
  80042f:	90                   	nop
  800430:	c9                   	leave  
  800431:	c3                   	ret    

00800432 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800432:	55                   	push   %ebp
  800433:	89 e5                	mov    %esp,%ebp
  800435:	53                   	push   %ebx
  800436:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800439:	8b 45 0c             	mov    0xc(%ebp),%eax
  80043c:	8b 00                	mov    (%eax),%eax
  80043e:	8d 48 01             	lea    0x1(%eax),%ecx
  800441:	8b 55 0c             	mov    0xc(%ebp),%edx
  800444:	89 0a                	mov    %ecx,(%edx)
  800446:	8b 55 08             	mov    0x8(%ebp),%edx
  800449:	88 d1                	mov    %dl,%cl
  80044b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80044e:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800452:	8b 45 0c             	mov    0xc(%ebp),%eax
  800455:	8b 00                	mov    (%eax),%eax
  800457:	3d ff 00 00 00       	cmp    $0xff,%eax
  80045c:	75 30                	jne    80048e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80045e:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800464:	a0 40 40 80 00       	mov    0x804040,%al
  800469:	0f b6 c0             	movzbl %al,%eax
  80046c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80046f:	8b 09                	mov    (%ecx),%ecx
  800471:	89 cb                	mov    %ecx,%ebx
  800473:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800476:	83 c1 08             	add    $0x8,%ecx
  800479:	52                   	push   %edx
  80047a:	50                   	push   %eax
  80047b:	53                   	push   %ebx
  80047c:	51                   	push   %ecx
  80047d:	e8 85 19 00 00       	call   801e07 <sys_cputs>
  800482:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800485:	8b 45 0c             	mov    0xc(%ebp),%eax
  800488:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80048e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800491:	8b 40 04             	mov    0x4(%eax),%eax
  800494:	8d 50 01             	lea    0x1(%eax),%edx
  800497:	8b 45 0c             	mov    0xc(%ebp),%eax
  80049a:	89 50 04             	mov    %edx,0x4(%eax)
}
  80049d:	90                   	nop
  80049e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004a1:	c9                   	leave  
  8004a2:	c3                   	ret    

008004a3 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8004a3:	55                   	push   %ebp
  8004a4:	89 e5                	mov    %esp,%ebp
  8004a6:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8004ac:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8004b3:	00 00 00 
	b.cnt = 0;
  8004b6:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8004bd:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8004c0:	ff 75 0c             	pushl  0xc(%ebp)
  8004c3:	ff 75 08             	pushl  0x8(%ebp)
  8004c6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004cc:	50                   	push   %eax
  8004cd:	68 32 04 80 00       	push   $0x800432
  8004d2:	e8 5a 02 00 00       	call   800731 <vprintfmt>
  8004d7:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8004da:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8004e0:	a0 40 40 80 00       	mov    0x804040,%al
  8004e5:	0f b6 c0             	movzbl %al,%eax
  8004e8:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8004ee:	52                   	push   %edx
  8004ef:	50                   	push   %eax
  8004f0:	51                   	push   %ecx
  8004f1:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004f7:	83 c0 08             	add    $0x8,%eax
  8004fa:	50                   	push   %eax
  8004fb:	e8 07 19 00 00       	call   801e07 <sys_cputs>
  800500:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800503:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  80050a:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800510:	c9                   	leave  
  800511:	c3                   	ret    

00800512 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800512:	55                   	push   %ebp
  800513:	89 e5                	mov    %esp,%ebp
  800515:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800518:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  80051f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800522:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800525:	8b 45 08             	mov    0x8(%ebp),%eax
  800528:	83 ec 08             	sub    $0x8,%esp
  80052b:	ff 75 f4             	pushl  -0xc(%ebp)
  80052e:	50                   	push   %eax
  80052f:	e8 6f ff ff ff       	call   8004a3 <vcprintf>
  800534:	83 c4 10             	add    $0x10,%esp
  800537:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80053a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80053d:	c9                   	leave  
  80053e:	c3                   	ret    

0080053f <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80053f:	55                   	push   %ebp
  800540:	89 e5                	mov    %esp,%ebp
  800542:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800545:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80054c:	8b 45 08             	mov    0x8(%ebp),%eax
  80054f:	c1 e0 08             	shl    $0x8,%eax
  800552:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  800557:	8d 45 0c             	lea    0xc(%ebp),%eax
  80055a:	83 c0 04             	add    $0x4,%eax
  80055d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800560:	8b 45 0c             	mov    0xc(%ebp),%eax
  800563:	83 ec 08             	sub    $0x8,%esp
  800566:	ff 75 f4             	pushl  -0xc(%ebp)
  800569:	50                   	push   %eax
  80056a:	e8 34 ff ff ff       	call   8004a3 <vcprintf>
  80056f:	83 c4 10             	add    $0x10,%esp
  800572:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800575:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  80057c:	07 00 00 

	return cnt;
  80057f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800582:	c9                   	leave  
  800583:	c3                   	ret    

00800584 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800584:	55                   	push   %ebp
  800585:	89 e5                	mov    %esp,%ebp
  800587:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80058a:	e8 bc 18 00 00       	call   801e4b <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80058f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800592:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800595:	8b 45 08             	mov    0x8(%ebp),%eax
  800598:	83 ec 08             	sub    $0x8,%esp
  80059b:	ff 75 f4             	pushl  -0xc(%ebp)
  80059e:	50                   	push   %eax
  80059f:	e8 ff fe ff ff       	call   8004a3 <vcprintf>
  8005a4:	83 c4 10             	add    $0x10,%esp
  8005a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8005aa:	e8 b6 18 00 00       	call   801e65 <sys_unlock_cons>
	return cnt;
  8005af:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8005b2:	c9                   	leave  
  8005b3:	c3                   	ret    

008005b4 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8005b4:	55                   	push   %ebp
  8005b5:	89 e5                	mov    %esp,%ebp
  8005b7:	53                   	push   %ebx
  8005b8:	83 ec 14             	sub    $0x14,%esp
  8005bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8005be:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8005c1:	8b 45 14             	mov    0x14(%ebp),%eax
  8005c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8005c7:	8b 45 18             	mov    0x18(%ebp),%eax
  8005ca:	ba 00 00 00 00       	mov    $0x0,%edx
  8005cf:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8005d2:	77 55                	ja     800629 <printnum+0x75>
  8005d4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8005d7:	72 05                	jb     8005de <printnum+0x2a>
  8005d9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8005dc:	77 4b                	ja     800629 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8005de:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8005e1:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8005e4:	8b 45 18             	mov    0x18(%ebp),%eax
  8005e7:	ba 00 00 00 00       	mov    $0x0,%edx
  8005ec:	52                   	push   %edx
  8005ed:	50                   	push   %eax
  8005ee:	ff 75 f4             	pushl  -0xc(%ebp)
  8005f1:	ff 75 f0             	pushl  -0x10(%ebp)
  8005f4:	e8 df 2a 00 00       	call   8030d8 <__udivdi3>
  8005f9:	83 c4 10             	add    $0x10,%esp
  8005fc:	83 ec 04             	sub    $0x4,%esp
  8005ff:	ff 75 20             	pushl  0x20(%ebp)
  800602:	53                   	push   %ebx
  800603:	ff 75 18             	pushl  0x18(%ebp)
  800606:	52                   	push   %edx
  800607:	50                   	push   %eax
  800608:	ff 75 0c             	pushl  0xc(%ebp)
  80060b:	ff 75 08             	pushl  0x8(%ebp)
  80060e:	e8 a1 ff ff ff       	call   8005b4 <printnum>
  800613:	83 c4 20             	add    $0x20,%esp
  800616:	eb 1a                	jmp    800632 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800618:	83 ec 08             	sub    $0x8,%esp
  80061b:	ff 75 0c             	pushl  0xc(%ebp)
  80061e:	ff 75 20             	pushl  0x20(%ebp)
  800621:	8b 45 08             	mov    0x8(%ebp),%eax
  800624:	ff d0                	call   *%eax
  800626:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800629:	ff 4d 1c             	decl   0x1c(%ebp)
  80062c:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800630:	7f e6                	jg     800618 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800632:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800635:	bb 00 00 00 00       	mov    $0x0,%ebx
  80063a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80063d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800640:	53                   	push   %ebx
  800641:	51                   	push   %ecx
  800642:	52                   	push   %edx
  800643:	50                   	push   %eax
  800644:	e8 9f 2b 00 00       	call   8031e8 <__umoddi3>
  800649:	83 c4 10             	add    $0x10,%esp
  80064c:	05 d4 37 80 00       	add    $0x8037d4,%eax
  800651:	8a 00                	mov    (%eax),%al
  800653:	0f be c0             	movsbl %al,%eax
  800656:	83 ec 08             	sub    $0x8,%esp
  800659:	ff 75 0c             	pushl  0xc(%ebp)
  80065c:	50                   	push   %eax
  80065d:	8b 45 08             	mov    0x8(%ebp),%eax
  800660:	ff d0                	call   *%eax
  800662:	83 c4 10             	add    $0x10,%esp
}
  800665:	90                   	nop
  800666:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800669:	c9                   	leave  
  80066a:	c3                   	ret    

0080066b <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80066b:	55                   	push   %ebp
  80066c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80066e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800672:	7e 1c                	jle    800690 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800674:	8b 45 08             	mov    0x8(%ebp),%eax
  800677:	8b 00                	mov    (%eax),%eax
  800679:	8d 50 08             	lea    0x8(%eax),%edx
  80067c:	8b 45 08             	mov    0x8(%ebp),%eax
  80067f:	89 10                	mov    %edx,(%eax)
  800681:	8b 45 08             	mov    0x8(%ebp),%eax
  800684:	8b 00                	mov    (%eax),%eax
  800686:	83 e8 08             	sub    $0x8,%eax
  800689:	8b 50 04             	mov    0x4(%eax),%edx
  80068c:	8b 00                	mov    (%eax),%eax
  80068e:	eb 40                	jmp    8006d0 <getuint+0x65>
	else if (lflag)
  800690:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800694:	74 1e                	je     8006b4 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800696:	8b 45 08             	mov    0x8(%ebp),%eax
  800699:	8b 00                	mov    (%eax),%eax
  80069b:	8d 50 04             	lea    0x4(%eax),%edx
  80069e:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a1:	89 10                	mov    %edx,(%eax)
  8006a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a6:	8b 00                	mov    (%eax),%eax
  8006a8:	83 e8 04             	sub    $0x4,%eax
  8006ab:	8b 00                	mov    (%eax),%eax
  8006ad:	ba 00 00 00 00       	mov    $0x0,%edx
  8006b2:	eb 1c                	jmp    8006d0 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8006b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b7:	8b 00                	mov    (%eax),%eax
  8006b9:	8d 50 04             	lea    0x4(%eax),%edx
  8006bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006bf:	89 10                	mov    %edx,(%eax)
  8006c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c4:	8b 00                	mov    (%eax),%eax
  8006c6:	83 e8 04             	sub    $0x4,%eax
  8006c9:	8b 00                	mov    (%eax),%eax
  8006cb:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8006d0:	5d                   	pop    %ebp
  8006d1:	c3                   	ret    

008006d2 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8006d2:	55                   	push   %ebp
  8006d3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8006d5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8006d9:	7e 1c                	jle    8006f7 <getint+0x25>
		return va_arg(*ap, long long);
  8006db:	8b 45 08             	mov    0x8(%ebp),%eax
  8006de:	8b 00                	mov    (%eax),%eax
  8006e0:	8d 50 08             	lea    0x8(%eax),%edx
  8006e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e6:	89 10                	mov    %edx,(%eax)
  8006e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006eb:	8b 00                	mov    (%eax),%eax
  8006ed:	83 e8 08             	sub    $0x8,%eax
  8006f0:	8b 50 04             	mov    0x4(%eax),%edx
  8006f3:	8b 00                	mov    (%eax),%eax
  8006f5:	eb 38                	jmp    80072f <getint+0x5d>
	else if (lflag)
  8006f7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8006fb:	74 1a                	je     800717 <getint+0x45>
		return va_arg(*ap, long);
  8006fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800700:	8b 00                	mov    (%eax),%eax
  800702:	8d 50 04             	lea    0x4(%eax),%edx
  800705:	8b 45 08             	mov    0x8(%ebp),%eax
  800708:	89 10                	mov    %edx,(%eax)
  80070a:	8b 45 08             	mov    0x8(%ebp),%eax
  80070d:	8b 00                	mov    (%eax),%eax
  80070f:	83 e8 04             	sub    $0x4,%eax
  800712:	8b 00                	mov    (%eax),%eax
  800714:	99                   	cltd   
  800715:	eb 18                	jmp    80072f <getint+0x5d>
	else
		return va_arg(*ap, int);
  800717:	8b 45 08             	mov    0x8(%ebp),%eax
  80071a:	8b 00                	mov    (%eax),%eax
  80071c:	8d 50 04             	lea    0x4(%eax),%edx
  80071f:	8b 45 08             	mov    0x8(%ebp),%eax
  800722:	89 10                	mov    %edx,(%eax)
  800724:	8b 45 08             	mov    0x8(%ebp),%eax
  800727:	8b 00                	mov    (%eax),%eax
  800729:	83 e8 04             	sub    $0x4,%eax
  80072c:	8b 00                	mov    (%eax),%eax
  80072e:	99                   	cltd   
}
  80072f:	5d                   	pop    %ebp
  800730:	c3                   	ret    

00800731 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800731:	55                   	push   %ebp
  800732:	89 e5                	mov    %esp,%ebp
  800734:	56                   	push   %esi
  800735:	53                   	push   %ebx
  800736:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800739:	eb 17                	jmp    800752 <vprintfmt+0x21>
			if (ch == '\0')
  80073b:	85 db                	test   %ebx,%ebx
  80073d:	0f 84 c1 03 00 00    	je     800b04 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800743:	83 ec 08             	sub    $0x8,%esp
  800746:	ff 75 0c             	pushl  0xc(%ebp)
  800749:	53                   	push   %ebx
  80074a:	8b 45 08             	mov    0x8(%ebp),%eax
  80074d:	ff d0                	call   *%eax
  80074f:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800752:	8b 45 10             	mov    0x10(%ebp),%eax
  800755:	8d 50 01             	lea    0x1(%eax),%edx
  800758:	89 55 10             	mov    %edx,0x10(%ebp)
  80075b:	8a 00                	mov    (%eax),%al
  80075d:	0f b6 d8             	movzbl %al,%ebx
  800760:	83 fb 25             	cmp    $0x25,%ebx
  800763:	75 d6                	jne    80073b <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800765:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800769:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800770:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800777:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80077e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800785:	8b 45 10             	mov    0x10(%ebp),%eax
  800788:	8d 50 01             	lea    0x1(%eax),%edx
  80078b:	89 55 10             	mov    %edx,0x10(%ebp)
  80078e:	8a 00                	mov    (%eax),%al
  800790:	0f b6 d8             	movzbl %al,%ebx
  800793:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800796:	83 f8 5b             	cmp    $0x5b,%eax
  800799:	0f 87 3d 03 00 00    	ja     800adc <vprintfmt+0x3ab>
  80079f:	8b 04 85 f8 37 80 00 	mov    0x8037f8(,%eax,4),%eax
  8007a6:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8007a8:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8007ac:	eb d7                	jmp    800785 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8007ae:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8007b2:	eb d1                	jmp    800785 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8007b4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8007bb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007be:	89 d0                	mov    %edx,%eax
  8007c0:	c1 e0 02             	shl    $0x2,%eax
  8007c3:	01 d0                	add    %edx,%eax
  8007c5:	01 c0                	add    %eax,%eax
  8007c7:	01 d8                	add    %ebx,%eax
  8007c9:	83 e8 30             	sub    $0x30,%eax
  8007cc:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8007cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8007d2:	8a 00                	mov    (%eax),%al
  8007d4:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8007d7:	83 fb 2f             	cmp    $0x2f,%ebx
  8007da:	7e 3e                	jle    80081a <vprintfmt+0xe9>
  8007dc:	83 fb 39             	cmp    $0x39,%ebx
  8007df:	7f 39                	jg     80081a <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8007e1:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8007e4:	eb d5                	jmp    8007bb <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8007e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e9:	83 c0 04             	add    $0x4,%eax
  8007ec:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f2:	83 e8 04             	sub    $0x4,%eax
  8007f5:	8b 00                	mov    (%eax),%eax
  8007f7:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8007fa:	eb 1f                	jmp    80081b <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8007fc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800800:	79 83                	jns    800785 <vprintfmt+0x54>
				width = 0;
  800802:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800809:	e9 77 ff ff ff       	jmp    800785 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80080e:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800815:	e9 6b ff ff ff       	jmp    800785 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80081a:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80081b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80081f:	0f 89 60 ff ff ff    	jns    800785 <vprintfmt+0x54>
				width = precision, precision = -1;
  800825:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800828:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80082b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800832:	e9 4e ff ff ff       	jmp    800785 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800837:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80083a:	e9 46 ff ff ff       	jmp    800785 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80083f:	8b 45 14             	mov    0x14(%ebp),%eax
  800842:	83 c0 04             	add    $0x4,%eax
  800845:	89 45 14             	mov    %eax,0x14(%ebp)
  800848:	8b 45 14             	mov    0x14(%ebp),%eax
  80084b:	83 e8 04             	sub    $0x4,%eax
  80084e:	8b 00                	mov    (%eax),%eax
  800850:	83 ec 08             	sub    $0x8,%esp
  800853:	ff 75 0c             	pushl  0xc(%ebp)
  800856:	50                   	push   %eax
  800857:	8b 45 08             	mov    0x8(%ebp),%eax
  80085a:	ff d0                	call   *%eax
  80085c:	83 c4 10             	add    $0x10,%esp
			break;
  80085f:	e9 9b 02 00 00       	jmp    800aff <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800864:	8b 45 14             	mov    0x14(%ebp),%eax
  800867:	83 c0 04             	add    $0x4,%eax
  80086a:	89 45 14             	mov    %eax,0x14(%ebp)
  80086d:	8b 45 14             	mov    0x14(%ebp),%eax
  800870:	83 e8 04             	sub    $0x4,%eax
  800873:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800875:	85 db                	test   %ebx,%ebx
  800877:	79 02                	jns    80087b <vprintfmt+0x14a>
				err = -err;
  800879:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80087b:	83 fb 64             	cmp    $0x64,%ebx
  80087e:	7f 0b                	jg     80088b <vprintfmt+0x15a>
  800880:	8b 34 9d 40 36 80 00 	mov    0x803640(,%ebx,4),%esi
  800887:	85 f6                	test   %esi,%esi
  800889:	75 19                	jne    8008a4 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80088b:	53                   	push   %ebx
  80088c:	68 e5 37 80 00       	push   $0x8037e5
  800891:	ff 75 0c             	pushl  0xc(%ebp)
  800894:	ff 75 08             	pushl  0x8(%ebp)
  800897:	e8 70 02 00 00       	call   800b0c <printfmt>
  80089c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80089f:	e9 5b 02 00 00       	jmp    800aff <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8008a4:	56                   	push   %esi
  8008a5:	68 ee 37 80 00       	push   $0x8037ee
  8008aa:	ff 75 0c             	pushl  0xc(%ebp)
  8008ad:	ff 75 08             	pushl  0x8(%ebp)
  8008b0:	e8 57 02 00 00       	call   800b0c <printfmt>
  8008b5:	83 c4 10             	add    $0x10,%esp
			break;
  8008b8:	e9 42 02 00 00       	jmp    800aff <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8008bd:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c0:	83 c0 04             	add    $0x4,%eax
  8008c3:	89 45 14             	mov    %eax,0x14(%ebp)
  8008c6:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c9:	83 e8 04             	sub    $0x4,%eax
  8008cc:	8b 30                	mov    (%eax),%esi
  8008ce:	85 f6                	test   %esi,%esi
  8008d0:	75 05                	jne    8008d7 <vprintfmt+0x1a6>
				p = "(null)";
  8008d2:	be f1 37 80 00       	mov    $0x8037f1,%esi
			if (width > 0 && padc != '-')
  8008d7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008db:	7e 6d                	jle    80094a <vprintfmt+0x219>
  8008dd:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8008e1:	74 67                	je     80094a <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8008e3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008e6:	83 ec 08             	sub    $0x8,%esp
  8008e9:	50                   	push   %eax
  8008ea:	56                   	push   %esi
  8008eb:	e8 26 05 00 00       	call   800e16 <strnlen>
  8008f0:	83 c4 10             	add    $0x10,%esp
  8008f3:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8008f6:	eb 16                	jmp    80090e <vprintfmt+0x1dd>
					putch(padc, putdat);
  8008f8:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8008fc:	83 ec 08             	sub    $0x8,%esp
  8008ff:	ff 75 0c             	pushl  0xc(%ebp)
  800902:	50                   	push   %eax
  800903:	8b 45 08             	mov    0x8(%ebp),%eax
  800906:	ff d0                	call   *%eax
  800908:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80090b:	ff 4d e4             	decl   -0x1c(%ebp)
  80090e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800912:	7f e4                	jg     8008f8 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800914:	eb 34                	jmp    80094a <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800916:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80091a:	74 1c                	je     800938 <vprintfmt+0x207>
  80091c:	83 fb 1f             	cmp    $0x1f,%ebx
  80091f:	7e 05                	jle    800926 <vprintfmt+0x1f5>
  800921:	83 fb 7e             	cmp    $0x7e,%ebx
  800924:	7e 12                	jle    800938 <vprintfmt+0x207>
					putch('?', putdat);
  800926:	83 ec 08             	sub    $0x8,%esp
  800929:	ff 75 0c             	pushl  0xc(%ebp)
  80092c:	6a 3f                	push   $0x3f
  80092e:	8b 45 08             	mov    0x8(%ebp),%eax
  800931:	ff d0                	call   *%eax
  800933:	83 c4 10             	add    $0x10,%esp
  800936:	eb 0f                	jmp    800947 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800938:	83 ec 08             	sub    $0x8,%esp
  80093b:	ff 75 0c             	pushl  0xc(%ebp)
  80093e:	53                   	push   %ebx
  80093f:	8b 45 08             	mov    0x8(%ebp),%eax
  800942:	ff d0                	call   *%eax
  800944:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800947:	ff 4d e4             	decl   -0x1c(%ebp)
  80094a:	89 f0                	mov    %esi,%eax
  80094c:	8d 70 01             	lea    0x1(%eax),%esi
  80094f:	8a 00                	mov    (%eax),%al
  800951:	0f be d8             	movsbl %al,%ebx
  800954:	85 db                	test   %ebx,%ebx
  800956:	74 24                	je     80097c <vprintfmt+0x24b>
  800958:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80095c:	78 b8                	js     800916 <vprintfmt+0x1e5>
  80095e:	ff 4d e0             	decl   -0x20(%ebp)
  800961:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800965:	79 af                	jns    800916 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800967:	eb 13                	jmp    80097c <vprintfmt+0x24b>
				putch(' ', putdat);
  800969:	83 ec 08             	sub    $0x8,%esp
  80096c:	ff 75 0c             	pushl  0xc(%ebp)
  80096f:	6a 20                	push   $0x20
  800971:	8b 45 08             	mov    0x8(%ebp),%eax
  800974:	ff d0                	call   *%eax
  800976:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800979:	ff 4d e4             	decl   -0x1c(%ebp)
  80097c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800980:	7f e7                	jg     800969 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800982:	e9 78 01 00 00       	jmp    800aff <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800987:	83 ec 08             	sub    $0x8,%esp
  80098a:	ff 75 e8             	pushl  -0x18(%ebp)
  80098d:	8d 45 14             	lea    0x14(%ebp),%eax
  800990:	50                   	push   %eax
  800991:	e8 3c fd ff ff       	call   8006d2 <getint>
  800996:	83 c4 10             	add    $0x10,%esp
  800999:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80099c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80099f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8009a5:	85 d2                	test   %edx,%edx
  8009a7:	79 23                	jns    8009cc <vprintfmt+0x29b>
				putch('-', putdat);
  8009a9:	83 ec 08             	sub    $0x8,%esp
  8009ac:	ff 75 0c             	pushl  0xc(%ebp)
  8009af:	6a 2d                	push   $0x2d
  8009b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b4:	ff d0                	call   *%eax
  8009b6:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8009b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8009bf:	f7 d8                	neg    %eax
  8009c1:	83 d2 00             	adc    $0x0,%edx
  8009c4:	f7 da                	neg    %edx
  8009c6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009c9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8009cc:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009d3:	e9 bc 00 00 00       	jmp    800a94 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8009d8:	83 ec 08             	sub    $0x8,%esp
  8009db:	ff 75 e8             	pushl  -0x18(%ebp)
  8009de:	8d 45 14             	lea    0x14(%ebp),%eax
  8009e1:	50                   	push   %eax
  8009e2:	e8 84 fc ff ff       	call   80066b <getuint>
  8009e7:	83 c4 10             	add    $0x10,%esp
  8009ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009ed:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8009f0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009f7:	e9 98 00 00 00       	jmp    800a94 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8009fc:	83 ec 08             	sub    $0x8,%esp
  8009ff:	ff 75 0c             	pushl  0xc(%ebp)
  800a02:	6a 58                	push   $0x58
  800a04:	8b 45 08             	mov    0x8(%ebp),%eax
  800a07:	ff d0                	call   *%eax
  800a09:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a0c:	83 ec 08             	sub    $0x8,%esp
  800a0f:	ff 75 0c             	pushl  0xc(%ebp)
  800a12:	6a 58                	push   $0x58
  800a14:	8b 45 08             	mov    0x8(%ebp),%eax
  800a17:	ff d0                	call   *%eax
  800a19:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a1c:	83 ec 08             	sub    $0x8,%esp
  800a1f:	ff 75 0c             	pushl  0xc(%ebp)
  800a22:	6a 58                	push   $0x58
  800a24:	8b 45 08             	mov    0x8(%ebp),%eax
  800a27:	ff d0                	call   *%eax
  800a29:	83 c4 10             	add    $0x10,%esp
			break;
  800a2c:	e9 ce 00 00 00       	jmp    800aff <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800a31:	83 ec 08             	sub    $0x8,%esp
  800a34:	ff 75 0c             	pushl  0xc(%ebp)
  800a37:	6a 30                	push   $0x30
  800a39:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3c:	ff d0                	call   *%eax
  800a3e:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800a41:	83 ec 08             	sub    $0x8,%esp
  800a44:	ff 75 0c             	pushl  0xc(%ebp)
  800a47:	6a 78                	push   $0x78
  800a49:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4c:	ff d0                	call   *%eax
  800a4e:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800a51:	8b 45 14             	mov    0x14(%ebp),%eax
  800a54:	83 c0 04             	add    $0x4,%eax
  800a57:	89 45 14             	mov    %eax,0x14(%ebp)
  800a5a:	8b 45 14             	mov    0x14(%ebp),%eax
  800a5d:	83 e8 04             	sub    $0x4,%eax
  800a60:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800a62:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a65:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800a6c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800a73:	eb 1f                	jmp    800a94 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800a75:	83 ec 08             	sub    $0x8,%esp
  800a78:	ff 75 e8             	pushl  -0x18(%ebp)
  800a7b:	8d 45 14             	lea    0x14(%ebp),%eax
  800a7e:	50                   	push   %eax
  800a7f:	e8 e7 fb ff ff       	call   80066b <getuint>
  800a84:	83 c4 10             	add    $0x10,%esp
  800a87:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a8a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a8d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a94:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a98:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a9b:	83 ec 04             	sub    $0x4,%esp
  800a9e:	52                   	push   %edx
  800a9f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800aa2:	50                   	push   %eax
  800aa3:	ff 75 f4             	pushl  -0xc(%ebp)
  800aa6:	ff 75 f0             	pushl  -0x10(%ebp)
  800aa9:	ff 75 0c             	pushl  0xc(%ebp)
  800aac:	ff 75 08             	pushl  0x8(%ebp)
  800aaf:	e8 00 fb ff ff       	call   8005b4 <printnum>
  800ab4:	83 c4 20             	add    $0x20,%esp
			break;
  800ab7:	eb 46                	jmp    800aff <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800ab9:	83 ec 08             	sub    $0x8,%esp
  800abc:	ff 75 0c             	pushl  0xc(%ebp)
  800abf:	53                   	push   %ebx
  800ac0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac3:	ff d0                	call   *%eax
  800ac5:	83 c4 10             	add    $0x10,%esp
			break;
  800ac8:	eb 35                	jmp    800aff <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800aca:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800ad1:	eb 2c                	jmp    800aff <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800ad3:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800ada:	eb 23                	jmp    800aff <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800adc:	83 ec 08             	sub    $0x8,%esp
  800adf:	ff 75 0c             	pushl  0xc(%ebp)
  800ae2:	6a 25                	push   $0x25
  800ae4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae7:	ff d0                	call   *%eax
  800ae9:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800aec:	ff 4d 10             	decl   0x10(%ebp)
  800aef:	eb 03                	jmp    800af4 <vprintfmt+0x3c3>
  800af1:	ff 4d 10             	decl   0x10(%ebp)
  800af4:	8b 45 10             	mov    0x10(%ebp),%eax
  800af7:	48                   	dec    %eax
  800af8:	8a 00                	mov    (%eax),%al
  800afa:	3c 25                	cmp    $0x25,%al
  800afc:	75 f3                	jne    800af1 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800afe:	90                   	nop
		}
	}
  800aff:	e9 35 fc ff ff       	jmp    800739 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800b04:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800b05:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800b08:	5b                   	pop    %ebx
  800b09:	5e                   	pop    %esi
  800b0a:	5d                   	pop    %ebp
  800b0b:	c3                   	ret    

00800b0c <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800b0c:	55                   	push   %ebp
  800b0d:	89 e5                	mov    %esp,%ebp
  800b0f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800b12:	8d 45 10             	lea    0x10(%ebp),%eax
  800b15:	83 c0 04             	add    $0x4,%eax
  800b18:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800b1b:	8b 45 10             	mov    0x10(%ebp),%eax
  800b1e:	ff 75 f4             	pushl  -0xc(%ebp)
  800b21:	50                   	push   %eax
  800b22:	ff 75 0c             	pushl  0xc(%ebp)
  800b25:	ff 75 08             	pushl  0x8(%ebp)
  800b28:	e8 04 fc ff ff       	call   800731 <vprintfmt>
  800b2d:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800b30:	90                   	nop
  800b31:	c9                   	leave  
  800b32:	c3                   	ret    

00800b33 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800b33:	55                   	push   %ebp
  800b34:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800b36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b39:	8b 40 08             	mov    0x8(%eax),%eax
  800b3c:	8d 50 01             	lea    0x1(%eax),%edx
  800b3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b42:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800b45:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b48:	8b 10                	mov    (%eax),%edx
  800b4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b4d:	8b 40 04             	mov    0x4(%eax),%eax
  800b50:	39 c2                	cmp    %eax,%edx
  800b52:	73 12                	jae    800b66 <sprintputch+0x33>
		*b->buf++ = ch;
  800b54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b57:	8b 00                	mov    (%eax),%eax
  800b59:	8d 48 01             	lea    0x1(%eax),%ecx
  800b5c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b5f:	89 0a                	mov    %ecx,(%edx)
  800b61:	8b 55 08             	mov    0x8(%ebp),%edx
  800b64:	88 10                	mov    %dl,(%eax)
}
  800b66:	90                   	nop
  800b67:	5d                   	pop    %ebp
  800b68:	c3                   	ret    

00800b69 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800b69:	55                   	push   %ebp
  800b6a:	89 e5                	mov    %esp,%ebp
  800b6c:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800b6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b72:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800b75:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b78:	8d 50 ff             	lea    -0x1(%eax),%edx
  800b7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7e:	01 d0                	add    %edx,%eax
  800b80:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b83:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b8a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b8e:	74 06                	je     800b96 <vsnprintf+0x2d>
  800b90:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b94:	7f 07                	jg     800b9d <vsnprintf+0x34>
		return -E_INVAL;
  800b96:	b8 03 00 00 00       	mov    $0x3,%eax
  800b9b:	eb 20                	jmp    800bbd <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b9d:	ff 75 14             	pushl  0x14(%ebp)
  800ba0:	ff 75 10             	pushl  0x10(%ebp)
  800ba3:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ba6:	50                   	push   %eax
  800ba7:	68 33 0b 80 00       	push   $0x800b33
  800bac:	e8 80 fb ff ff       	call   800731 <vprintfmt>
  800bb1:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800bb4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bb7:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800bba:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800bbd:	c9                   	leave  
  800bbe:	c3                   	ret    

00800bbf <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800bbf:	55                   	push   %ebp
  800bc0:	89 e5                	mov    %esp,%ebp
  800bc2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800bc5:	8d 45 10             	lea    0x10(%ebp),%eax
  800bc8:	83 c0 04             	add    $0x4,%eax
  800bcb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800bce:	8b 45 10             	mov    0x10(%ebp),%eax
  800bd1:	ff 75 f4             	pushl  -0xc(%ebp)
  800bd4:	50                   	push   %eax
  800bd5:	ff 75 0c             	pushl  0xc(%ebp)
  800bd8:	ff 75 08             	pushl  0x8(%ebp)
  800bdb:	e8 89 ff ff ff       	call   800b69 <vsnprintf>
  800be0:	83 c4 10             	add    $0x10,%esp
  800be3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800be6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800be9:	c9                   	leave  
  800bea:	c3                   	ret    

00800beb <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800beb:	55                   	push   %ebp
  800bec:	89 e5                	mov    %esp,%ebp
  800bee:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800bf1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800bf5:	74 13                	je     800c0a <readline+0x1f>
		cprintf("%s", prompt);
  800bf7:	83 ec 08             	sub    $0x8,%esp
  800bfa:	ff 75 08             	pushl  0x8(%ebp)
  800bfd:	68 68 39 80 00       	push   $0x803968
  800c02:	e8 0b f9 ff ff       	call   800512 <cprintf>
  800c07:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800c0a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800c11:	83 ec 0c             	sub    $0xc,%esp
  800c14:	6a 00                	push   $0x0
  800c16:	e8 c3 22 00 00       	call   802ede <iscons>
  800c1b:	83 c4 10             	add    $0x10,%esp
  800c1e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800c21:	e8 9f 22 00 00       	call   802ec5 <getchar>
  800c26:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800c29:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c2d:	79 22                	jns    800c51 <readline+0x66>
			if (c != -E_EOF)
  800c2f:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800c33:	0f 84 ad 00 00 00    	je     800ce6 <readline+0xfb>
				cprintf("read error: %e\n", c);
  800c39:	83 ec 08             	sub    $0x8,%esp
  800c3c:	ff 75 ec             	pushl  -0x14(%ebp)
  800c3f:	68 6b 39 80 00       	push   $0x80396b
  800c44:	e8 c9 f8 ff ff       	call   800512 <cprintf>
  800c49:	83 c4 10             	add    $0x10,%esp
			break;
  800c4c:	e9 95 00 00 00       	jmp    800ce6 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800c51:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c55:	7e 34                	jle    800c8b <readline+0xa0>
  800c57:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c5e:	7f 2b                	jg     800c8b <readline+0xa0>
			if (echoing)
  800c60:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c64:	74 0e                	je     800c74 <readline+0x89>
				cputchar(c);
  800c66:	83 ec 0c             	sub    $0xc,%esp
  800c69:	ff 75 ec             	pushl  -0x14(%ebp)
  800c6c:	e8 35 22 00 00       	call   802ea6 <cputchar>
  800c71:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800c74:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c77:	8d 50 01             	lea    0x1(%eax),%edx
  800c7a:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800c7d:	89 c2                	mov    %eax,%edx
  800c7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c82:	01 d0                	add    %edx,%eax
  800c84:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800c87:	88 10                	mov    %dl,(%eax)
  800c89:	eb 56                	jmp    800ce1 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800c8b:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800c8f:	75 1f                	jne    800cb0 <readline+0xc5>
  800c91:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800c95:	7e 19                	jle    800cb0 <readline+0xc5>
			if (echoing)
  800c97:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c9b:	74 0e                	je     800cab <readline+0xc0>
				cputchar(c);
  800c9d:	83 ec 0c             	sub    $0xc,%esp
  800ca0:	ff 75 ec             	pushl  -0x14(%ebp)
  800ca3:	e8 fe 21 00 00       	call   802ea6 <cputchar>
  800ca8:	83 c4 10             	add    $0x10,%esp

			i--;
  800cab:	ff 4d f4             	decl   -0xc(%ebp)
  800cae:	eb 31                	jmp    800ce1 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800cb0:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800cb4:	74 0a                	je     800cc0 <readline+0xd5>
  800cb6:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800cba:	0f 85 61 ff ff ff    	jne    800c21 <readline+0x36>
			if (echoing)
  800cc0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800cc4:	74 0e                	je     800cd4 <readline+0xe9>
				cputchar(c);
  800cc6:	83 ec 0c             	sub    $0xc,%esp
  800cc9:	ff 75 ec             	pushl  -0x14(%ebp)
  800ccc:	e8 d5 21 00 00       	call   802ea6 <cputchar>
  800cd1:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800cd4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cda:	01 d0                	add    %edx,%eax
  800cdc:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800cdf:	eb 06                	jmp    800ce7 <readline+0xfc>
		}
	}
  800ce1:	e9 3b ff ff ff       	jmp    800c21 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800ce6:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800ce7:	90                   	nop
  800ce8:	c9                   	leave  
  800ce9:	c3                   	ret    

00800cea <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800cea:	55                   	push   %ebp
  800ceb:	89 e5                	mov    %esp,%ebp
  800ced:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800cf0:	e8 56 11 00 00       	call   801e4b <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cf5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cf9:	74 13                	je     800d0e <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cfb:	83 ec 08             	sub    $0x8,%esp
  800cfe:	ff 75 08             	pushl  0x8(%ebp)
  800d01:	68 68 39 80 00       	push   $0x803968
  800d06:	e8 07 f8 ff ff       	call   800512 <cprintf>
  800d0b:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800d0e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800d15:	83 ec 0c             	sub    $0xc,%esp
  800d18:	6a 00                	push   $0x0
  800d1a:	e8 bf 21 00 00       	call   802ede <iscons>
  800d1f:	83 c4 10             	add    $0x10,%esp
  800d22:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800d25:	e8 9b 21 00 00       	call   802ec5 <getchar>
  800d2a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800d2d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800d31:	79 22                	jns    800d55 <atomic_readline+0x6b>
				if (c != -E_EOF)
  800d33:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800d37:	0f 84 ad 00 00 00    	je     800dea <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800d3d:	83 ec 08             	sub    $0x8,%esp
  800d40:	ff 75 ec             	pushl  -0x14(%ebp)
  800d43:	68 6b 39 80 00       	push   $0x80396b
  800d48:	e8 c5 f7 ff ff       	call   800512 <cprintf>
  800d4d:	83 c4 10             	add    $0x10,%esp
				break;
  800d50:	e9 95 00 00 00       	jmp    800dea <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800d55:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800d59:	7e 34                	jle    800d8f <atomic_readline+0xa5>
  800d5b:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800d62:	7f 2b                	jg     800d8f <atomic_readline+0xa5>
				if (echoing)
  800d64:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d68:	74 0e                	je     800d78 <atomic_readline+0x8e>
					cputchar(c);
  800d6a:	83 ec 0c             	sub    $0xc,%esp
  800d6d:	ff 75 ec             	pushl  -0x14(%ebp)
  800d70:	e8 31 21 00 00       	call   802ea6 <cputchar>
  800d75:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800d78:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800d7b:	8d 50 01             	lea    0x1(%eax),%edx
  800d7e:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800d81:	89 c2                	mov    %eax,%edx
  800d83:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d86:	01 d0                	add    %edx,%eax
  800d88:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800d8b:	88 10                	mov    %dl,(%eax)
  800d8d:	eb 56                	jmp    800de5 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800d8f:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800d93:	75 1f                	jne    800db4 <atomic_readline+0xca>
  800d95:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800d99:	7e 19                	jle    800db4 <atomic_readline+0xca>
				if (echoing)
  800d9b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d9f:	74 0e                	je     800daf <atomic_readline+0xc5>
					cputchar(c);
  800da1:	83 ec 0c             	sub    $0xc,%esp
  800da4:	ff 75 ec             	pushl  -0x14(%ebp)
  800da7:	e8 fa 20 00 00       	call   802ea6 <cputchar>
  800dac:	83 c4 10             	add    $0x10,%esp
				i--;
  800daf:	ff 4d f4             	decl   -0xc(%ebp)
  800db2:	eb 31                	jmp    800de5 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800db4:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800db8:	74 0a                	je     800dc4 <atomic_readline+0xda>
  800dba:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800dbe:	0f 85 61 ff ff ff    	jne    800d25 <atomic_readline+0x3b>
				if (echoing)
  800dc4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800dc8:	74 0e                	je     800dd8 <atomic_readline+0xee>
					cputchar(c);
  800dca:	83 ec 0c             	sub    $0xc,%esp
  800dcd:	ff 75 ec             	pushl  -0x14(%ebp)
  800dd0:	e8 d1 20 00 00       	call   802ea6 <cputchar>
  800dd5:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800dd8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ddb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dde:	01 d0                	add    %edx,%eax
  800de0:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800de3:	eb 06                	jmp    800deb <atomic_readline+0x101>
			}
		}
  800de5:	e9 3b ff ff ff       	jmp    800d25 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800dea:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800deb:	e8 75 10 00 00       	call   801e65 <sys_unlock_cons>
}
  800df0:	90                   	nop
  800df1:	c9                   	leave  
  800df2:	c3                   	ret    

00800df3 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800df3:	55                   	push   %ebp
  800df4:	89 e5                	mov    %esp,%ebp
  800df6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800df9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e00:	eb 06                	jmp    800e08 <strlen+0x15>
		n++;
  800e02:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e05:	ff 45 08             	incl   0x8(%ebp)
  800e08:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0b:	8a 00                	mov    (%eax),%al
  800e0d:	84 c0                	test   %al,%al
  800e0f:	75 f1                	jne    800e02 <strlen+0xf>
		n++;
	return n;
  800e11:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e14:	c9                   	leave  
  800e15:	c3                   	ret    

00800e16 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e16:	55                   	push   %ebp
  800e17:	89 e5                	mov    %esp,%ebp
  800e19:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e1c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e23:	eb 09                	jmp    800e2e <strnlen+0x18>
		n++;
  800e25:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e28:	ff 45 08             	incl   0x8(%ebp)
  800e2b:	ff 4d 0c             	decl   0xc(%ebp)
  800e2e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e32:	74 09                	je     800e3d <strnlen+0x27>
  800e34:	8b 45 08             	mov    0x8(%ebp),%eax
  800e37:	8a 00                	mov    (%eax),%al
  800e39:	84 c0                	test   %al,%al
  800e3b:	75 e8                	jne    800e25 <strnlen+0xf>
		n++;
	return n;
  800e3d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e40:	c9                   	leave  
  800e41:	c3                   	ret    

00800e42 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e42:	55                   	push   %ebp
  800e43:	89 e5                	mov    %esp,%ebp
  800e45:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e48:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e4e:	90                   	nop
  800e4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e52:	8d 50 01             	lea    0x1(%eax),%edx
  800e55:	89 55 08             	mov    %edx,0x8(%ebp)
  800e58:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e5b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e5e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e61:	8a 12                	mov    (%edx),%dl
  800e63:	88 10                	mov    %dl,(%eax)
  800e65:	8a 00                	mov    (%eax),%al
  800e67:	84 c0                	test   %al,%al
  800e69:	75 e4                	jne    800e4f <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e6b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e6e:	c9                   	leave  
  800e6f:	c3                   	ret    

00800e70 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e70:	55                   	push   %ebp
  800e71:	89 e5                	mov    %esp,%ebp
  800e73:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e76:	8b 45 08             	mov    0x8(%ebp),%eax
  800e79:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e7c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e83:	eb 1f                	jmp    800ea4 <strncpy+0x34>
		*dst++ = *src;
  800e85:	8b 45 08             	mov    0x8(%ebp),%eax
  800e88:	8d 50 01             	lea    0x1(%eax),%edx
  800e8b:	89 55 08             	mov    %edx,0x8(%ebp)
  800e8e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e91:	8a 12                	mov    (%edx),%dl
  800e93:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e95:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e98:	8a 00                	mov    (%eax),%al
  800e9a:	84 c0                	test   %al,%al
  800e9c:	74 03                	je     800ea1 <strncpy+0x31>
			src++;
  800e9e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800ea1:	ff 45 fc             	incl   -0x4(%ebp)
  800ea4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ea7:	3b 45 10             	cmp    0x10(%ebp),%eax
  800eaa:	72 d9                	jb     800e85 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800eac:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800eaf:	c9                   	leave  
  800eb0:	c3                   	ret    

00800eb1 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800eb1:	55                   	push   %ebp
  800eb2:	89 e5                	mov    %esp,%ebp
  800eb4:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eba:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800ebd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ec1:	74 30                	je     800ef3 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ec3:	eb 16                	jmp    800edb <strlcpy+0x2a>
			*dst++ = *src++;
  800ec5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec8:	8d 50 01             	lea    0x1(%eax),%edx
  800ecb:	89 55 08             	mov    %edx,0x8(%ebp)
  800ece:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ed1:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ed4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ed7:	8a 12                	mov    (%edx),%dl
  800ed9:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800edb:	ff 4d 10             	decl   0x10(%ebp)
  800ede:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee2:	74 09                	je     800eed <strlcpy+0x3c>
  800ee4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee7:	8a 00                	mov    (%eax),%al
  800ee9:	84 c0                	test   %al,%al
  800eeb:	75 d8                	jne    800ec5 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800eed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef0:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ef3:	8b 55 08             	mov    0x8(%ebp),%edx
  800ef6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ef9:	29 c2                	sub    %eax,%edx
  800efb:	89 d0                	mov    %edx,%eax
}
  800efd:	c9                   	leave  
  800efe:	c3                   	ret    

00800eff <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800eff:	55                   	push   %ebp
  800f00:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f02:	eb 06                	jmp    800f0a <strcmp+0xb>
		p++, q++;
  800f04:	ff 45 08             	incl   0x8(%ebp)
  800f07:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0d:	8a 00                	mov    (%eax),%al
  800f0f:	84 c0                	test   %al,%al
  800f11:	74 0e                	je     800f21 <strcmp+0x22>
  800f13:	8b 45 08             	mov    0x8(%ebp),%eax
  800f16:	8a 10                	mov    (%eax),%dl
  800f18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1b:	8a 00                	mov    (%eax),%al
  800f1d:	38 c2                	cmp    %al,%dl
  800f1f:	74 e3                	je     800f04 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f21:	8b 45 08             	mov    0x8(%ebp),%eax
  800f24:	8a 00                	mov    (%eax),%al
  800f26:	0f b6 d0             	movzbl %al,%edx
  800f29:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2c:	8a 00                	mov    (%eax),%al
  800f2e:	0f b6 c0             	movzbl %al,%eax
  800f31:	29 c2                	sub    %eax,%edx
  800f33:	89 d0                	mov    %edx,%eax
}
  800f35:	5d                   	pop    %ebp
  800f36:	c3                   	ret    

00800f37 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f37:	55                   	push   %ebp
  800f38:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f3a:	eb 09                	jmp    800f45 <strncmp+0xe>
		n--, p++, q++;
  800f3c:	ff 4d 10             	decl   0x10(%ebp)
  800f3f:	ff 45 08             	incl   0x8(%ebp)
  800f42:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f45:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f49:	74 17                	je     800f62 <strncmp+0x2b>
  800f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4e:	8a 00                	mov    (%eax),%al
  800f50:	84 c0                	test   %al,%al
  800f52:	74 0e                	je     800f62 <strncmp+0x2b>
  800f54:	8b 45 08             	mov    0x8(%ebp),%eax
  800f57:	8a 10                	mov    (%eax),%dl
  800f59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5c:	8a 00                	mov    (%eax),%al
  800f5e:	38 c2                	cmp    %al,%dl
  800f60:	74 da                	je     800f3c <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f62:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f66:	75 07                	jne    800f6f <strncmp+0x38>
		return 0;
  800f68:	b8 00 00 00 00       	mov    $0x0,%eax
  800f6d:	eb 14                	jmp    800f83 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	8a 00                	mov    (%eax),%al
  800f74:	0f b6 d0             	movzbl %al,%edx
  800f77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7a:	8a 00                	mov    (%eax),%al
  800f7c:	0f b6 c0             	movzbl %al,%eax
  800f7f:	29 c2                	sub    %eax,%edx
  800f81:	89 d0                	mov    %edx,%eax
}
  800f83:	5d                   	pop    %ebp
  800f84:	c3                   	ret    

00800f85 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f85:	55                   	push   %ebp
  800f86:	89 e5                	mov    %esp,%ebp
  800f88:	83 ec 04             	sub    $0x4,%esp
  800f8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f8e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f91:	eb 12                	jmp    800fa5 <strchr+0x20>
		if (*s == c)
  800f93:	8b 45 08             	mov    0x8(%ebp),%eax
  800f96:	8a 00                	mov    (%eax),%al
  800f98:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f9b:	75 05                	jne    800fa2 <strchr+0x1d>
			return (char *) s;
  800f9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa0:	eb 11                	jmp    800fb3 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800fa2:	ff 45 08             	incl   0x8(%ebp)
  800fa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa8:	8a 00                	mov    (%eax),%al
  800faa:	84 c0                	test   %al,%al
  800fac:	75 e5                	jne    800f93 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800fae:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800fb3:	c9                   	leave  
  800fb4:	c3                   	ret    

00800fb5 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800fb5:	55                   	push   %ebp
  800fb6:	89 e5                	mov    %esp,%ebp
  800fb8:	83 ec 04             	sub    $0x4,%esp
  800fbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fbe:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fc1:	eb 0d                	jmp    800fd0 <strfind+0x1b>
		if (*s == c)
  800fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc6:	8a 00                	mov    (%eax),%al
  800fc8:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fcb:	74 0e                	je     800fdb <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800fcd:	ff 45 08             	incl   0x8(%ebp)
  800fd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd3:	8a 00                	mov    (%eax),%al
  800fd5:	84 c0                	test   %al,%al
  800fd7:	75 ea                	jne    800fc3 <strfind+0xe>
  800fd9:	eb 01                	jmp    800fdc <strfind+0x27>
		if (*s == c)
			break;
  800fdb:	90                   	nop
	return (char *) s;
  800fdc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fdf:	c9                   	leave  
  800fe0:	c3                   	ret    

00800fe1 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fe1:	55                   	push   %ebp
  800fe2:	89 e5                	mov    %esp,%ebp
  800fe4:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fe7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fea:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fed:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff1:	76 63                	jbe    801056 <memset+0x75>
		uint64 data_block = c;
  800ff3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff6:	99                   	cltd   
  800ff7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ffa:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ffd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801000:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801003:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801007:	c1 e0 08             	shl    $0x8,%eax
  80100a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80100d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801010:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801013:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801016:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80101a:	c1 e0 10             	shl    $0x10,%eax
  80101d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801020:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801023:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801026:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801029:	89 c2                	mov    %eax,%edx
  80102b:	b8 00 00 00 00       	mov    $0x0,%eax
  801030:	09 45 f0             	or     %eax,-0x10(%ebp)
  801033:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801036:	eb 18                	jmp    801050 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801038:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80103b:	8d 41 08             	lea    0x8(%ecx),%eax
  80103e:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801041:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801044:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801047:	89 01                	mov    %eax,(%ecx)
  801049:	89 51 04             	mov    %edx,0x4(%ecx)
  80104c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801050:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801054:	77 e2                	ja     801038 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801056:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80105a:	74 23                	je     80107f <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80105c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80105f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801062:	eb 0e                	jmp    801072 <memset+0x91>
			*p8++ = (uint8)c;
  801064:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801067:	8d 50 01             	lea    0x1(%eax),%edx
  80106a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80106d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801070:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801072:	8b 45 10             	mov    0x10(%ebp),%eax
  801075:	8d 50 ff             	lea    -0x1(%eax),%edx
  801078:	89 55 10             	mov    %edx,0x10(%ebp)
  80107b:	85 c0                	test   %eax,%eax
  80107d:	75 e5                	jne    801064 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80107f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801082:	c9                   	leave  
  801083:	c3                   	ret    

00801084 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801084:	55                   	push   %ebp
  801085:	89 e5                	mov    %esp,%ebp
  801087:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80108a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801090:	8b 45 08             	mov    0x8(%ebp),%eax
  801093:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801096:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80109a:	76 24                	jbe    8010c0 <memcpy+0x3c>
		while(n >= 8){
  80109c:	eb 1c                	jmp    8010ba <memcpy+0x36>
			*d64 = *s64;
  80109e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a1:	8b 50 04             	mov    0x4(%eax),%edx
  8010a4:	8b 00                	mov    (%eax),%eax
  8010a6:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8010a9:	89 01                	mov    %eax,(%ecx)
  8010ab:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8010ae:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8010b2:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8010b6:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8010ba:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010be:	77 de                	ja     80109e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8010c0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010c4:	74 31                	je     8010f7 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8010cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8010d2:	eb 16                	jmp    8010ea <memcpy+0x66>
			*d8++ = *s8++;
  8010d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010d7:	8d 50 01             	lea    0x1(%eax),%edx
  8010da:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8010dd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010e3:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010e6:	8a 12                	mov    (%edx),%dl
  8010e8:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ed:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f0:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f3:	85 c0                	test   %eax,%eax
  8010f5:	75 dd                	jne    8010d4 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010f7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010fa:	c9                   	leave  
  8010fb:	c3                   	ret    

008010fc <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010fc:	55                   	push   %ebp
  8010fd:	89 e5                	mov    %esp,%ebp
  8010ff:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801102:	8b 45 0c             	mov    0xc(%ebp),%eax
  801105:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801108:	8b 45 08             	mov    0x8(%ebp),%eax
  80110b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80110e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801111:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801114:	73 50                	jae    801166 <memmove+0x6a>
  801116:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801119:	8b 45 10             	mov    0x10(%ebp),%eax
  80111c:	01 d0                	add    %edx,%eax
  80111e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801121:	76 43                	jbe    801166 <memmove+0x6a>
		s += n;
  801123:	8b 45 10             	mov    0x10(%ebp),%eax
  801126:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801129:	8b 45 10             	mov    0x10(%ebp),%eax
  80112c:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80112f:	eb 10                	jmp    801141 <memmove+0x45>
			*--d = *--s;
  801131:	ff 4d f8             	decl   -0x8(%ebp)
  801134:	ff 4d fc             	decl   -0x4(%ebp)
  801137:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80113a:	8a 10                	mov    (%eax),%dl
  80113c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113f:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801141:	8b 45 10             	mov    0x10(%ebp),%eax
  801144:	8d 50 ff             	lea    -0x1(%eax),%edx
  801147:	89 55 10             	mov    %edx,0x10(%ebp)
  80114a:	85 c0                	test   %eax,%eax
  80114c:	75 e3                	jne    801131 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80114e:	eb 23                	jmp    801173 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801150:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801153:	8d 50 01             	lea    0x1(%eax),%edx
  801156:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801159:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80115c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80115f:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801162:	8a 12                	mov    (%edx),%dl
  801164:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801166:	8b 45 10             	mov    0x10(%ebp),%eax
  801169:	8d 50 ff             	lea    -0x1(%eax),%edx
  80116c:	89 55 10             	mov    %edx,0x10(%ebp)
  80116f:	85 c0                	test   %eax,%eax
  801171:	75 dd                	jne    801150 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801173:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801176:	c9                   	leave  
  801177:	c3                   	ret    

00801178 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801178:	55                   	push   %ebp
  801179:	89 e5                	mov    %esp,%ebp
  80117b:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
  801181:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801184:	8b 45 0c             	mov    0xc(%ebp),%eax
  801187:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80118a:	eb 2a                	jmp    8011b6 <memcmp+0x3e>
		if (*s1 != *s2)
  80118c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80118f:	8a 10                	mov    (%eax),%dl
  801191:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801194:	8a 00                	mov    (%eax),%al
  801196:	38 c2                	cmp    %al,%dl
  801198:	74 16                	je     8011b0 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80119a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80119d:	8a 00                	mov    (%eax),%al
  80119f:	0f b6 d0             	movzbl %al,%edx
  8011a2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011a5:	8a 00                	mov    (%eax),%al
  8011a7:	0f b6 c0             	movzbl %al,%eax
  8011aa:	29 c2                	sub    %eax,%edx
  8011ac:	89 d0                	mov    %edx,%eax
  8011ae:	eb 18                	jmp    8011c8 <memcmp+0x50>
		s1++, s2++;
  8011b0:	ff 45 fc             	incl   -0x4(%ebp)
  8011b3:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8011b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011bc:	89 55 10             	mov    %edx,0x10(%ebp)
  8011bf:	85 c0                	test   %eax,%eax
  8011c1:	75 c9                	jne    80118c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8011c3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011c8:	c9                   	leave  
  8011c9:	c3                   	ret    

008011ca <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8011ca:	55                   	push   %ebp
  8011cb:	89 e5                	mov    %esp,%ebp
  8011cd:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011d0:	8b 55 08             	mov    0x8(%ebp),%edx
  8011d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d6:	01 d0                	add    %edx,%eax
  8011d8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011db:	eb 15                	jmp    8011f2 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	8a 00                	mov    (%eax),%al
  8011e2:	0f b6 d0             	movzbl %al,%edx
  8011e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011e8:	0f b6 c0             	movzbl %al,%eax
  8011eb:	39 c2                	cmp    %eax,%edx
  8011ed:	74 0d                	je     8011fc <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011ef:	ff 45 08             	incl   0x8(%ebp)
  8011f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011f8:	72 e3                	jb     8011dd <memfind+0x13>
  8011fa:	eb 01                	jmp    8011fd <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011fc:	90                   	nop
	return (void *) s;
  8011fd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801200:	c9                   	leave  
  801201:	c3                   	ret    

00801202 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801202:	55                   	push   %ebp
  801203:	89 e5                	mov    %esp,%ebp
  801205:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801208:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80120f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801216:	eb 03                	jmp    80121b <strtol+0x19>
		s++;
  801218:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80121b:	8b 45 08             	mov    0x8(%ebp),%eax
  80121e:	8a 00                	mov    (%eax),%al
  801220:	3c 20                	cmp    $0x20,%al
  801222:	74 f4                	je     801218 <strtol+0x16>
  801224:	8b 45 08             	mov    0x8(%ebp),%eax
  801227:	8a 00                	mov    (%eax),%al
  801229:	3c 09                	cmp    $0x9,%al
  80122b:	74 eb                	je     801218 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80122d:	8b 45 08             	mov    0x8(%ebp),%eax
  801230:	8a 00                	mov    (%eax),%al
  801232:	3c 2b                	cmp    $0x2b,%al
  801234:	75 05                	jne    80123b <strtol+0x39>
		s++;
  801236:	ff 45 08             	incl   0x8(%ebp)
  801239:	eb 13                	jmp    80124e <strtol+0x4c>
	else if (*s == '-')
  80123b:	8b 45 08             	mov    0x8(%ebp),%eax
  80123e:	8a 00                	mov    (%eax),%al
  801240:	3c 2d                	cmp    $0x2d,%al
  801242:	75 0a                	jne    80124e <strtol+0x4c>
		s++, neg = 1;
  801244:	ff 45 08             	incl   0x8(%ebp)
  801247:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80124e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801252:	74 06                	je     80125a <strtol+0x58>
  801254:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801258:	75 20                	jne    80127a <strtol+0x78>
  80125a:	8b 45 08             	mov    0x8(%ebp),%eax
  80125d:	8a 00                	mov    (%eax),%al
  80125f:	3c 30                	cmp    $0x30,%al
  801261:	75 17                	jne    80127a <strtol+0x78>
  801263:	8b 45 08             	mov    0x8(%ebp),%eax
  801266:	40                   	inc    %eax
  801267:	8a 00                	mov    (%eax),%al
  801269:	3c 78                	cmp    $0x78,%al
  80126b:	75 0d                	jne    80127a <strtol+0x78>
		s += 2, base = 16;
  80126d:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801271:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801278:	eb 28                	jmp    8012a2 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80127a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80127e:	75 15                	jne    801295 <strtol+0x93>
  801280:	8b 45 08             	mov    0x8(%ebp),%eax
  801283:	8a 00                	mov    (%eax),%al
  801285:	3c 30                	cmp    $0x30,%al
  801287:	75 0c                	jne    801295 <strtol+0x93>
		s++, base = 8;
  801289:	ff 45 08             	incl   0x8(%ebp)
  80128c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801293:	eb 0d                	jmp    8012a2 <strtol+0xa0>
	else if (base == 0)
  801295:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801299:	75 07                	jne    8012a2 <strtol+0xa0>
		base = 10;
  80129b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8012a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a5:	8a 00                	mov    (%eax),%al
  8012a7:	3c 2f                	cmp    $0x2f,%al
  8012a9:	7e 19                	jle    8012c4 <strtol+0xc2>
  8012ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ae:	8a 00                	mov    (%eax),%al
  8012b0:	3c 39                	cmp    $0x39,%al
  8012b2:	7f 10                	jg     8012c4 <strtol+0xc2>
			dig = *s - '0';
  8012b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b7:	8a 00                	mov    (%eax),%al
  8012b9:	0f be c0             	movsbl %al,%eax
  8012bc:	83 e8 30             	sub    $0x30,%eax
  8012bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012c2:	eb 42                	jmp    801306 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c7:	8a 00                	mov    (%eax),%al
  8012c9:	3c 60                	cmp    $0x60,%al
  8012cb:	7e 19                	jle    8012e6 <strtol+0xe4>
  8012cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d0:	8a 00                	mov    (%eax),%al
  8012d2:	3c 7a                	cmp    $0x7a,%al
  8012d4:	7f 10                	jg     8012e6 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d9:	8a 00                	mov    (%eax),%al
  8012db:	0f be c0             	movsbl %al,%eax
  8012de:	83 e8 57             	sub    $0x57,%eax
  8012e1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012e4:	eb 20                	jmp    801306 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e9:	8a 00                	mov    (%eax),%al
  8012eb:	3c 40                	cmp    $0x40,%al
  8012ed:	7e 39                	jle    801328 <strtol+0x126>
  8012ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f2:	8a 00                	mov    (%eax),%al
  8012f4:	3c 5a                	cmp    $0x5a,%al
  8012f6:	7f 30                	jg     801328 <strtol+0x126>
			dig = *s - 'A' + 10;
  8012f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fb:	8a 00                	mov    (%eax),%al
  8012fd:	0f be c0             	movsbl %al,%eax
  801300:	83 e8 37             	sub    $0x37,%eax
  801303:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801306:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801309:	3b 45 10             	cmp    0x10(%ebp),%eax
  80130c:	7d 19                	jge    801327 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80130e:	ff 45 08             	incl   0x8(%ebp)
  801311:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801314:	0f af 45 10          	imul   0x10(%ebp),%eax
  801318:	89 c2                	mov    %eax,%edx
  80131a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80131d:	01 d0                	add    %edx,%eax
  80131f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801322:	e9 7b ff ff ff       	jmp    8012a2 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801327:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801328:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80132c:	74 08                	je     801336 <strtol+0x134>
		*endptr = (char *) s;
  80132e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801331:	8b 55 08             	mov    0x8(%ebp),%edx
  801334:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801336:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80133a:	74 07                	je     801343 <strtol+0x141>
  80133c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80133f:	f7 d8                	neg    %eax
  801341:	eb 03                	jmp    801346 <strtol+0x144>
  801343:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801346:	c9                   	leave  
  801347:	c3                   	ret    

00801348 <ltostr>:

void
ltostr(long value, char *str)
{
  801348:	55                   	push   %ebp
  801349:	89 e5                	mov    %esp,%ebp
  80134b:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80134e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801355:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80135c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801360:	79 13                	jns    801375 <ltostr+0x2d>
	{
		neg = 1;
  801362:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801369:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136c:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80136f:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801372:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801375:	8b 45 08             	mov    0x8(%ebp),%eax
  801378:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80137d:	99                   	cltd   
  80137e:	f7 f9                	idiv   %ecx
  801380:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801383:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801386:	8d 50 01             	lea    0x1(%eax),%edx
  801389:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80138c:	89 c2                	mov    %eax,%edx
  80138e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801391:	01 d0                	add    %edx,%eax
  801393:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801396:	83 c2 30             	add    $0x30,%edx
  801399:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80139b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80139e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8013a3:	f7 e9                	imul   %ecx
  8013a5:	c1 fa 02             	sar    $0x2,%edx
  8013a8:	89 c8                	mov    %ecx,%eax
  8013aa:	c1 f8 1f             	sar    $0x1f,%eax
  8013ad:	29 c2                	sub    %eax,%edx
  8013af:	89 d0                	mov    %edx,%eax
  8013b1:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8013b4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013b8:	75 bb                	jne    801375 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8013ba:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8013c1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c4:	48                   	dec    %eax
  8013c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8013c8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013cc:	74 3d                	je     80140b <ltostr+0xc3>
		start = 1 ;
  8013ce:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013d5:	eb 34                	jmp    80140b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013d7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013dd:	01 d0                	add    %edx,%eax
  8013df:	8a 00                	mov    (%eax),%al
  8013e1:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ea:	01 c2                	add    %eax,%edx
  8013ec:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f2:	01 c8                	add    %ecx,%eax
  8013f4:	8a 00                	mov    (%eax),%al
  8013f6:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013f8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013fe:	01 c2                	add    %eax,%edx
  801400:	8a 45 eb             	mov    -0x15(%ebp),%al
  801403:	88 02                	mov    %al,(%edx)
		start++ ;
  801405:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801408:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80140b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80140e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801411:	7c c4                	jl     8013d7 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801413:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801416:	8b 45 0c             	mov    0xc(%ebp),%eax
  801419:	01 d0                	add    %edx,%eax
  80141b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80141e:	90                   	nop
  80141f:	c9                   	leave  
  801420:	c3                   	ret    

00801421 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801421:	55                   	push   %ebp
  801422:	89 e5                	mov    %esp,%ebp
  801424:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801427:	ff 75 08             	pushl  0x8(%ebp)
  80142a:	e8 c4 f9 ff ff       	call   800df3 <strlen>
  80142f:	83 c4 04             	add    $0x4,%esp
  801432:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801435:	ff 75 0c             	pushl  0xc(%ebp)
  801438:	e8 b6 f9 ff ff       	call   800df3 <strlen>
  80143d:	83 c4 04             	add    $0x4,%esp
  801440:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801443:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80144a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801451:	eb 17                	jmp    80146a <strcconcat+0x49>
		final[s] = str1[s] ;
  801453:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801456:	8b 45 10             	mov    0x10(%ebp),%eax
  801459:	01 c2                	add    %eax,%edx
  80145b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80145e:	8b 45 08             	mov    0x8(%ebp),%eax
  801461:	01 c8                	add    %ecx,%eax
  801463:	8a 00                	mov    (%eax),%al
  801465:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801467:	ff 45 fc             	incl   -0x4(%ebp)
  80146a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80146d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801470:	7c e1                	jl     801453 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801472:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801479:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801480:	eb 1f                	jmp    8014a1 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801482:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801485:	8d 50 01             	lea    0x1(%eax),%edx
  801488:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80148b:	89 c2                	mov    %eax,%edx
  80148d:	8b 45 10             	mov    0x10(%ebp),%eax
  801490:	01 c2                	add    %eax,%edx
  801492:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801495:	8b 45 0c             	mov    0xc(%ebp),%eax
  801498:	01 c8                	add    %ecx,%eax
  80149a:	8a 00                	mov    (%eax),%al
  80149c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80149e:	ff 45 f8             	incl   -0x8(%ebp)
  8014a1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014a4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014a7:	7c d9                	jl     801482 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8014a9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8014af:	01 d0                	add    %edx,%eax
  8014b1:	c6 00 00             	movb   $0x0,(%eax)
}
  8014b4:	90                   	nop
  8014b5:	c9                   	leave  
  8014b6:	c3                   	ret    

008014b7 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8014b7:	55                   	push   %ebp
  8014b8:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8014ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8014bd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8014c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c6:	8b 00                	mov    (%eax),%eax
  8014c8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d2:	01 d0                	add    %edx,%eax
  8014d4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014da:	eb 0c                	jmp    8014e8 <strsplit+0x31>
			*string++ = 0;
  8014dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014df:	8d 50 01             	lea    0x1(%eax),%edx
  8014e2:	89 55 08             	mov    %edx,0x8(%ebp)
  8014e5:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014eb:	8a 00                	mov    (%eax),%al
  8014ed:	84 c0                	test   %al,%al
  8014ef:	74 18                	je     801509 <strsplit+0x52>
  8014f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f4:	8a 00                	mov    (%eax),%al
  8014f6:	0f be c0             	movsbl %al,%eax
  8014f9:	50                   	push   %eax
  8014fa:	ff 75 0c             	pushl  0xc(%ebp)
  8014fd:	e8 83 fa ff ff       	call   800f85 <strchr>
  801502:	83 c4 08             	add    $0x8,%esp
  801505:	85 c0                	test   %eax,%eax
  801507:	75 d3                	jne    8014dc <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801509:	8b 45 08             	mov    0x8(%ebp),%eax
  80150c:	8a 00                	mov    (%eax),%al
  80150e:	84 c0                	test   %al,%al
  801510:	74 5a                	je     80156c <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801512:	8b 45 14             	mov    0x14(%ebp),%eax
  801515:	8b 00                	mov    (%eax),%eax
  801517:	83 f8 0f             	cmp    $0xf,%eax
  80151a:	75 07                	jne    801523 <strsplit+0x6c>
		{
			return 0;
  80151c:	b8 00 00 00 00       	mov    $0x0,%eax
  801521:	eb 66                	jmp    801589 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801523:	8b 45 14             	mov    0x14(%ebp),%eax
  801526:	8b 00                	mov    (%eax),%eax
  801528:	8d 48 01             	lea    0x1(%eax),%ecx
  80152b:	8b 55 14             	mov    0x14(%ebp),%edx
  80152e:	89 0a                	mov    %ecx,(%edx)
  801530:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801537:	8b 45 10             	mov    0x10(%ebp),%eax
  80153a:	01 c2                	add    %eax,%edx
  80153c:	8b 45 08             	mov    0x8(%ebp),%eax
  80153f:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801541:	eb 03                	jmp    801546 <strsplit+0x8f>
			string++;
  801543:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801546:	8b 45 08             	mov    0x8(%ebp),%eax
  801549:	8a 00                	mov    (%eax),%al
  80154b:	84 c0                	test   %al,%al
  80154d:	74 8b                	je     8014da <strsplit+0x23>
  80154f:	8b 45 08             	mov    0x8(%ebp),%eax
  801552:	8a 00                	mov    (%eax),%al
  801554:	0f be c0             	movsbl %al,%eax
  801557:	50                   	push   %eax
  801558:	ff 75 0c             	pushl  0xc(%ebp)
  80155b:	e8 25 fa ff ff       	call   800f85 <strchr>
  801560:	83 c4 08             	add    $0x8,%esp
  801563:	85 c0                	test   %eax,%eax
  801565:	74 dc                	je     801543 <strsplit+0x8c>
			string++;
	}
  801567:	e9 6e ff ff ff       	jmp    8014da <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80156c:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80156d:	8b 45 14             	mov    0x14(%ebp),%eax
  801570:	8b 00                	mov    (%eax),%eax
  801572:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801579:	8b 45 10             	mov    0x10(%ebp),%eax
  80157c:	01 d0                	add    %edx,%eax
  80157e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801584:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801589:	c9                   	leave  
  80158a:	c3                   	ret    

0080158b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80158b:	55                   	push   %ebp
  80158c:	89 e5                	mov    %esp,%ebp
  80158e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801591:	8b 45 08             	mov    0x8(%ebp),%eax
  801594:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801597:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80159e:	eb 4a                	jmp    8015ea <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8015a0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a6:	01 c2                	add    %eax,%edx
  8015a8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ae:	01 c8                	add    %ecx,%eax
  8015b0:	8a 00                	mov    (%eax),%al
  8015b2:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8015b4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ba:	01 d0                	add    %edx,%eax
  8015bc:	8a 00                	mov    (%eax),%al
  8015be:	3c 40                	cmp    $0x40,%al
  8015c0:	7e 25                	jle    8015e7 <str2lower+0x5c>
  8015c2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c8:	01 d0                	add    %edx,%eax
  8015ca:	8a 00                	mov    (%eax),%al
  8015cc:	3c 5a                	cmp    $0x5a,%al
  8015ce:	7f 17                	jg     8015e7 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8015d0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d6:	01 d0                	add    %edx,%eax
  8015d8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015db:	8b 55 08             	mov    0x8(%ebp),%edx
  8015de:	01 ca                	add    %ecx,%edx
  8015e0:	8a 12                	mov    (%edx),%dl
  8015e2:	83 c2 20             	add    $0x20,%edx
  8015e5:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015e7:	ff 45 fc             	incl   -0x4(%ebp)
  8015ea:	ff 75 0c             	pushl  0xc(%ebp)
  8015ed:	e8 01 f8 ff ff       	call   800df3 <strlen>
  8015f2:	83 c4 04             	add    $0x4,%esp
  8015f5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015f8:	7f a6                	jg     8015a0 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015fa:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015fd:	c9                   	leave  
  8015fe:	c3                   	ret    

008015ff <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015ff:	55                   	push   %ebp
  801600:	89 e5                	mov    %esp,%ebp
  801602:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801605:	a1 10 40 80 00       	mov    0x804010,%eax
  80160a:	85 c0                	test   %eax,%eax
  80160c:	74 2d                	je     80163b <uheap_init+0x3c>
	{
		buddy_init();
  80160e:	e8 3c 0d 00 00       	call   80234f <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801613:	e8 e6 0b 00 00       	call   8021fe <sys_get_uheap_strategy>
  801618:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  80161d:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801624:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801627:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  80162e:	00 00 80 
		__firstTimeFlag = 0;
  801631:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801638:	00 00 00 
	}
}
  80163b:	90                   	nop
  80163c:	c9                   	leave  
  80163d:	c3                   	ret    

0080163e <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  80163e:	55                   	push   %ebp
  80163f:	89 e5                	mov    %esp,%ebp
  801641:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801644:	8b 45 08             	mov    0x8(%ebp),%eax
  801647:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80164a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80164d:	05 00 00 00 80       	add    $0x80000000,%eax
  801652:	c1 e8 0c             	shr    $0xc,%eax
  801655:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801658:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80165b:	c9                   	leave  
  80165c:	c3                   	ret    

0080165d <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80165d:	55                   	push   %ebp
  80165e:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801660:	8b 45 08             	mov    0x8(%ebp),%eax
  801663:	05 00 00 08 00       	add    $0x80000,%eax
  801668:	c1 e0 0c             	shl    $0xc,%eax
}
  80166b:	5d                   	pop    %ebp
  80166c:	c3                   	ret    

0080166d <uremgap>:

void uremgap(uint32 curgap)
{
  80166d:	55                   	push   %ebp
  80166e:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801670:	8b 45 08             	mov    0x8(%ebp),%eax
  801673:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80167a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80167f:	74 1d                	je     80169e <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801681:	8b 45 08             	mov    0x8(%ebp),%eax
  801684:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80168b:	8b 55 08             	mov    0x8(%ebp),%edx
  80168e:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801695:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  80169c:	eb 0f                	jmp    8016ad <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80169e:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a1:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8016a8:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  8016ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b0:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8016b7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8016bc:	74 1d                	je     8016db <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  8016be:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c1:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8016c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8016cb:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  8016d2:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  8016d9:	eb 0f                	jmp    8016ea <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8016db:	8b 45 08             	mov    0x8(%ebp),%eax
  8016de:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8016e5:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8016ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ed:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  8016f4:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8016f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fb:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  801702:	00 00 00 a0 
}
  801706:	90                   	nop
  801707:	5d                   	pop    %ebp
  801708:	c3                   	ret    

00801709 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801709:	55                   	push   %ebp
  80170a:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  80170c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80170f:	8b 55 08             	mov    0x8(%ebp),%edx
  801712:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  801719:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801720:	75 1a                	jne    80173c <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801722:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801728:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172b:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  801732:	8b 45 0c             	mov    0xc(%ebp),%eax
  801735:	a3 08 40 80 00       	mov    %eax,0x804008
  80173a:	eb 21                	jmp    80175d <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80173c:	8b 45 08             	mov    0x8(%ebp),%eax
  80173f:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801746:	8b 45 0c             	mov    0xc(%ebp),%eax
  801749:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  801750:	8b 45 08             	mov    0x8(%ebp),%eax
  801753:	8b 55 0c             	mov    0xc(%ebp),%edx
  801756:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80175d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801760:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801767:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80176c:	74 16                	je     801784 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80176e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801771:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801778:	8b 55 0c             	mov    0xc(%ebp),%edx
  80177b:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  801782:	eb 08                	jmp    80178c <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801784:	8b 45 0c             	mov    0xc(%ebp),%eax
  801787:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  80178c:	90                   	nop
  80178d:	5d                   	pop    %ebp
  80178e:	c3                   	ret    

0080178f <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80178f:	55                   	push   %ebp
  801790:	89 e5                	mov    %esp,%ebp
  801792:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801795:	83 ec 0c             	sub    $0xc,%esp
  801798:	68 00 10 00 00       	push   $0x1000
  80179d:	e8 6a 00 00 00       	call   80180c <malloc>
  8017a2:	83 c4 10             	add    $0x10,%esp
  8017a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  8017a8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8017ac:	75 07                	jne    8017b5 <create_buddy_space+0x26>
  8017ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8017b3:	eb 22                	jmp    8017d7 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  8017b5:	83 ec 0c             	sub    $0xc,%esp
  8017b8:	ff 75 f4             	pushl  -0xc(%ebp)
  8017bb:	e8 7e fe ff ff       	call   80163e <ugetindex>
  8017c0:	83 c4 10             	add    $0x10,%esp
  8017c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  8017c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017c9:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  8017d0:	01 00 00 00 
	return va;
  8017d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8017d7:	c9                   	leave  
  8017d8:	c3                   	ret    

008017d9 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8017d9:	55                   	push   %ebp
  8017da:	89 e5                	mov    %esp,%ebp
  8017dc:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8017df:	ff 75 08             	pushl  0x8(%ebp)
  8017e2:	e8 57 fe ff ff       	call   80163e <ugetindex>
  8017e7:	83 c4 04             	add    $0x4,%esp
  8017ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8017ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017f0:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  8017f7:	00 00 00 00 
	free(va);
  8017fb:	83 ec 0c             	sub    $0xc,%esp
  8017fe:	ff 75 08             	pushl  0x8(%ebp)
  801801:	e8 50 02 00 00       	call   801a56 <free>
  801806:	83 c4 10             	add    $0x10,%esp
}
  801809:	90                   	nop
  80180a:	c9                   	leave  
  80180b:	c3                   	ret    

0080180c <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80180c:	55                   	push   %ebp
  80180d:	89 e5                	mov    %esp,%ebp
  80180f:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801812:	e8 e8 fd ff ff       	call   8015ff <uheap_init>
	if (size == 0) return NULL ;
  801817:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80181b:	75 0a                	jne    801827 <malloc+0x1b>
  80181d:	b8 00 00 00 00       	mov    $0x0,%eax
  801822:	e9 2d 02 00 00       	jmp    801a54 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801827:	8b 45 08             	mov    0x8(%ebp),%eax
  80182a:	83 c0 0a             	add    $0xa,%eax
  80182d:	3d 00 08 00 00       	cmp    $0x800,%eax
  801832:	77 13                	ja     801847 <malloc+0x3b>
  801834:	83 ec 0c             	sub    $0xc,%esp
  801837:	ff 75 08             	pushl  0x8(%ebp)
  80183a:	e8 ca 0b 00 00       	call   802409 <alloc_block>
  80183f:	83 c4 10             	add    $0x10,%esp
  801842:	e9 0d 02 00 00       	jmp    801a54 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801847:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80184e:	8b 55 08             	mov    0x8(%ebp),%edx
  801851:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801854:	01 d0                	add    %edx,%eax
  801856:	48                   	dec    %eax
  801857:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80185a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80185d:	ba 00 00 00 00       	mov    $0x0,%edx
  801862:	f7 75 ec             	divl   -0x14(%ebp)
  801865:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801868:	29 d0                	sub    %edx,%eax
  80186a:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80186d:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801874:	76 0a                	jbe    801880 <malloc+0x74>
  801876:	b8 00 00 00 00       	mov    $0x0,%eax
  80187b:	e9 d4 01 00 00       	jmp    801a54 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801880:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801887:	a1 08 40 80 00       	mov    0x804008,%eax
  80188c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80188f:	eb 4b                	jmp    8018dc <malloc+0xd0>
	{
		if(usz[cur] == size){
  801891:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801894:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80189b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80189e:	75 08                	jne    8018a8 <malloc+0x9c>
			mx = cur;
  8018a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8018a6:	eb 3d                	jmp    8018e5 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8018a8:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018af:	74 18                	je     8018c9 <malloc+0xbd>
  8018b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b4:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8018bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018be:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018c5:	39 c2                	cmp    %eax,%edx
  8018c7:	73 06                	jae    8018cf <malloc+0xc3>
  8018c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8018cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018d2:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018d9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018dc:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8018e3:	75 ac                	jne    801891 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018e5:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018ec:	0f 84 a3 00 00 00    	je     801995 <malloc+0x189>
  8018f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018fc:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018ff:	0f 86 90 00 00 00    	jbe    801995 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801905:	83 ec 0c             	sub    $0xc,%esp
  801908:	ff 75 f0             	pushl  -0x10(%ebp)
  80190b:	e8 4d fd ff ff       	call   80165d <ugetaddr>
  801910:	83 c4 10             	add    $0x10,%esp
  801913:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801916:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801919:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801920:	2b 45 08             	sub    0x8(%ebp),%eax
  801923:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801926:	8b 45 08             	mov    0x8(%ebp),%eax
  801929:	c1 e8 0c             	shr    $0xc,%eax
  80192c:	89 c2                	mov    %eax,%edx
  80192e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801931:	01 d0                	add    %edx,%eax
  801933:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801936:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801939:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801940:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801943:	83 ec 0c             	sub    $0xc,%esp
  801946:	ff 75 f0             	pushl  -0x10(%ebp)
  801949:	e8 1f fd ff ff       	call   80166d <uremgap>
  80194e:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801951:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801954:	8b 55 08             	mov    0x8(%ebp),%edx
  801957:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  80195e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801961:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801964:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  80196b:	83 ec 08             	sub    $0x8,%esp
  80196e:	ff 75 dc             	pushl  -0x24(%ebp)
  801971:	ff 75 d8             	pushl  -0x28(%ebp)
  801974:	e8 90 fd ff ff       	call   801709 <uaddgap>
  801979:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80197c:	83 ec 08             	sub    $0x8,%esp
  80197f:	ff 75 08             	pushl  0x8(%ebp)
  801982:	ff 75 e4             	pushl  -0x1c(%ebp)
  801985:	e8 a9 09 00 00       	call   802333 <sys_allocate_user_mem>
  80198a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80198d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801990:	e9 bf 00 00 00       	jmp    801a54 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801995:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80199c:	74 51                	je     8019ef <malloc+0x1e3>
  80199e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019a1:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019a8:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019ab:	75 42                	jne    8019ef <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  8019ad:	83 ec 0c             	sub    $0xc,%esp
  8019b0:	ff 75 f0             	pushl  -0x10(%ebp)
  8019b3:	e8 a5 fc ff ff       	call   80165d <ugetaddr>
  8019b8:	83 c4 10             	add    $0x10,%esp
  8019bb:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8019be:	83 ec 0c             	sub    $0xc,%esp
  8019c1:	ff 75 f0             	pushl  -0x10(%ebp)
  8019c4:	e8 a4 fc ff ff       	call   80166d <uremgap>
  8019c9:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8019cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8019d2:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8019d9:	83 ec 08             	sub    $0x8,%esp
  8019dc:	ff 75 08             	pushl  0x8(%ebp)
  8019df:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019e2:	e8 4c 09 00 00       	call   802333 <sys_allocate_user_mem>
  8019e7:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019ed:	eb 65                	jmp    801a54 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8019ef:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019f4:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019f9:	29 c2                	sub    %eax,%edx
  8019fb:	89 d0                	mov    %edx,%eax
  8019fd:	3b 45 08             	cmp    0x8(%ebp),%eax
  801a00:	73 07                	jae    801a09 <malloc+0x1fd>
  801a02:	b8 00 00 00 00       	mov    $0x0,%eax
  801a07:	eb 4b                	jmp    801a54 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801a09:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a0e:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801a11:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a14:	83 ec 0c             	sub    $0xc,%esp
  801a17:	50                   	push   %eax
  801a18:	e8 21 fc ff ff       	call   80163e <ugetindex>
  801a1d:	83 c4 10             	add    $0x10,%esp
  801a20:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801a23:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a26:	8b 55 08             	mov    0x8(%ebp),%edx
  801a29:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801a30:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801a36:	8b 45 08             	mov    0x8(%ebp),%eax
  801a39:	01 d0                	add    %edx,%eax
  801a3b:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801a40:	83 ec 08             	sub    $0x8,%esp
  801a43:	ff 75 08             	pushl  0x8(%ebp)
  801a46:	ff 75 d0             	pushl  -0x30(%ebp)
  801a49:	e8 e5 08 00 00       	call   802333 <sys_allocate_user_mem>
  801a4e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a51:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a54:	c9                   	leave  
  801a55:	c3                   	ret    

00801a56 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a56:	55                   	push   %ebp
  801a57:	89 e5                	mov    %esp,%ebp
  801a59:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a62:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a65:	85 c0                	test   %eax,%eax
  801a67:	0f 89 fd 01 00 00    	jns    801c6a <free+0x214>
  801a6d:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a72:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a75:	0f 83 ef 01 00 00    	jae    801c6a <free+0x214>
  801a7b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a7f:	0f 84 e5 01 00 00    	je     801c6a <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a85:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a88:	50                   	push   %eax
  801a89:	e8 b0 fb ff ff       	call   80163e <ugetindex>
  801a8e:	83 c4 04             	add    $0x4,%esp
  801a91:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a94:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a97:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801a9e:	85 c0                	test   %eax,%eax
  801aa0:	74 13                	je     801ab5 <free+0x5f>
		free_block(virtual_address);
  801aa2:	83 ec 0c             	sub    $0xc,%esp
  801aa5:	ff 75 08             	pushl  0x8(%ebp)
  801aa8:	e8 12 0e 00 00       	call   8028bf <free_block>
  801aad:	83 c4 10             	add    $0x10,%esp
		return;
  801ab0:	e9 b9 01 00 00       	jmp    801c6e <free+0x218>
	}
	uint32 size = usz[index];
  801ab5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ab8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801abf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801ac2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ac5:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801ac8:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801acf:	a1 08 40 80 00       	mov    0x804008,%eax
  801ad4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ad7:	eb 1b                	jmp    801af4 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ad9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801adc:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801adf:	73 1e                	jae    801aff <free+0xa9>
  801ae1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ae4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ae7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aea:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801af1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801af4:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801afb:	75 dc                	jne    801ad9 <free+0x83>
  801afd:	eb 01                	jmp    801b00 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801aff:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801b00:	83 ec 08             	sub    $0x8,%esp
  801b03:	ff 75 e0             	pushl  -0x20(%ebp)
  801b06:	ff 75 f0             	pushl  -0x10(%ebp)
  801b09:	e8 fb fb ff ff       	call   801709 <uaddgap>
  801b0e:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801b11:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b14:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b1b:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801b1e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b21:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801b28:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801b2b:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801b32:	74 55                	je     801b89 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801b34:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b37:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b3e:	c1 e8 0c             	shr    $0xc,%eax
  801b41:	89 c2                	mov    %eax,%edx
  801b43:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b46:	01 d0                	add    %edx,%eax
  801b48:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b4b:	75 3c                	jne    801b89 <free+0x133>
			usz[cur] += usz[nxt];
  801b4d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b50:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b57:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b5a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b61:	01 c2                	add    %eax,%edx
  801b63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b66:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801b6d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b70:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b77:	00 00 00 00 
			uremgap(nxt);
  801b7b:	83 ec 0c             	sub    $0xc,%esp
  801b7e:	ff 75 dc             	pushl  -0x24(%ebp)
  801b81:	e8 e7 fa ff ff       	call   80166d <uremgap>
  801b86:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b89:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b90:	74 5b                	je     801bed <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b92:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b95:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b9c:	c1 e8 0c             	shr    $0xc,%eax
  801b9f:	89 c2                	mov    %eax,%edx
  801ba1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ba4:	01 d0                	add    %edx,%eax
  801ba6:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801ba9:	75 42                	jne    801bed <free+0x197>
			usz[prv] += usz[cur];
  801bab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bae:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801bb5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bb8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bbf:	01 c2                	add    %eax,%edx
  801bc1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bc4:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801bcb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bce:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bd5:	00 00 00 00 
			uremgap(cur);
  801bd9:	83 ec 0c             	sub    $0xc,%esp
  801bdc:	ff 75 e0             	pushl  -0x20(%ebp)
  801bdf:	e8 89 fa ff ff       	call   80166d <uremgap>
  801be4:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801be7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bea:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801bed:	83 ec 08             	sub    $0x8,%esp
  801bf0:	ff 75 e4             	pushl  -0x1c(%ebp)
  801bf3:	ff 75 ec             	pushl  -0x14(%ebp)
  801bf6:	e8 1c 07 00 00       	call   802317 <sys_free_user_mem>
  801bfb:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bfe:	eb 5c                	jmp    801c5c <free+0x206>
		uint32 tmp = ULastGap;
  801c00:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c05:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c08:	83 ec 0c             	sub    $0xc,%esp
  801c0b:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c0e:	e8 4a fa ff ff       	call   80165d <ugetaddr>
  801c13:	83 c4 10             	add    $0x10,%esp
  801c16:	89 c2                	mov    %eax,%edx
  801c18:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c1b:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c22:	01 c2                	add    %eax,%edx
  801c24:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801c29:	39 c2                	cmp    %eax,%edx
  801c2b:	75 40                	jne    801c6d <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801c2d:	83 ec 0c             	sub    $0xc,%esp
  801c30:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c33:	e8 25 fa ff ff       	call   80165d <ugetaddr>
  801c38:	83 c4 10             	add    $0x10,%esp
  801c3b:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801c40:	83 ec 0c             	sub    $0xc,%esp
  801c43:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c46:	e8 22 fa ff ff       	call   80166d <uremgap>
  801c4b:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c4e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c51:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c58:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c5c:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c61:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c66:	75 98                	jne    801c00 <free+0x1aa>
  801c68:	eb 04                	jmp    801c6e <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c6a:	90                   	nop
  801c6b:	eb 01                	jmp    801c6e <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c6d:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c6e:	c9                   	leave  
  801c6f:	c3                   	ret    

00801c70 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c70:	55                   	push   %ebp
  801c71:	89 e5                	mov    %esp,%ebp
  801c73:	83 ec 38             	sub    $0x38,%esp
  801c76:	8b 45 10             	mov    0x10(%ebp),%eax
  801c79:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c7c:	e8 7e f9 ff ff       	call   8015ff <uheap_init>
	if (size == 0) return NULL ;
  801c81:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c85:	75 0a                	jne    801c91 <smalloc+0x21>
  801c87:	b8 00 00 00 00       	mov    $0x0,%eax
  801c8c:	e9 87 00 00 00       	jmp    801d18 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c91:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c98:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c9e:	01 d0                	add    %edx,%eax
  801ca0:	48                   	dec    %eax
  801ca1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801ca4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ca7:	ba 00 00 00 00       	mov    $0x0,%edx
  801cac:	f7 75 f4             	divl   -0xc(%ebp)
  801caf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cb2:	29 d0                	sub    %edx,%eax
  801cb4:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801cb7:	83 ec 0c             	sub    $0xc,%esp
  801cba:	ff 75 ec             	pushl  -0x14(%ebp)
  801cbd:	e8 4a fb ff ff       	call   80180c <malloc>
  801cc2:	83 c4 10             	add    $0x10,%esp
  801cc5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801cc8:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801ccc:	75 07                	jne    801cd5 <smalloc+0x65>
  801cce:	b8 00 00 00 00       	mov    $0x0,%eax
  801cd3:	eb 43                	jmp    801d18 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801cd5:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801cd9:	ff 75 e8             	pushl  -0x18(%ebp)
  801cdc:	50                   	push   %eax
  801cdd:	ff 75 0c             	pushl  0xc(%ebp)
  801ce0:	ff 75 08             	pushl  0x8(%ebp)
  801ce3:	e8 eb 02 00 00       	call   801fd3 <sys_create_shared_object>
  801ce8:	83 c4 10             	add    $0x10,%esp
  801ceb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801cee:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801cf2:	74 0c                	je     801d00 <smalloc+0x90>
  801cf4:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801cf8:	74 06                	je     801d00 <smalloc+0x90>
  801cfa:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801cfe:	75 15                	jne    801d15 <smalloc+0xa5>
		free(va);
  801d00:	83 ec 0c             	sub    $0xc,%esp
  801d03:	ff 75 e8             	pushl  -0x18(%ebp)
  801d06:	e8 4b fd ff ff       	call   801a56 <free>
  801d0b:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801d0e:	b8 00 00 00 00       	mov    $0x0,%eax
  801d13:	eb 03                	jmp    801d18 <smalloc+0xa8>
	}
	return va;
  801d15:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801d18:	c9                   	leave  
  801d19:	c3                   	ret    

00801d1a <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801d1a:	55                   	push   %ebp
  801d1b:	89 e5                	mov    %esp,%ebp
  801d1d:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d20:	e8 da f8 ff ff       	call   8015ff <uheap_init>
	//==============================================================
	int size = 0;
  801d25:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d2f:	83 ec 04             	sub    $0x4,%esp
  801d32:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801d35:	52                   	push   %edx
  801d36:	ff 75 0c             	pushl  0xc(%ebp)
  801d39:	50                   	push   %eax
  801d3a:	e8 be 02 00 00       	call   801ffd <sys_get_share_info>
  801d3f:	83 c4 10             	add    $0x10,%esp
  801d42:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801d45:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801d49:	75 07                	jne    801d52 <sget+0x38>
  801d4b:	b8 00 00 00 00       	mov    $0x0,%eax
  801d50:	eb 6b                	jmp    801dbd <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801d52:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d59:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d5c:	89 c2                	mov    %eax,%edx
  801d5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d61:	01 d0                	add    %edx,%eax
  801d63:	48                   	dec    %eax
  801d64:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d67:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d6a:	ba 00 00 00 00       	mov    $0x0,%edx
  801d6f:	f7 75 f0             	divl   -0x10(%ebp)
  801d72:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d75:	29 d0                	sub    %edx,%eax
  801d77:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d7a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d7d:	83 ec 0c             	sub    $0xc,%esp
  801d80:	50                   	push   %eax
  801d81:	e8 86 fa ff ff       	call   80180c <malloc>
  801d86:	83 c4 10             	add    $0x10,%esp
  801d89:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d8c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d90:	75 07                	jne    801d99 <sget+0x7f>
  801d92:	b8 00 00 00 00       	mov    $0x0,%eax
  801d97:	eb 24                	jmp    801dbd <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d99:	83 ec 08             	sub    $0x8,%esp
  801d9c:	ff 75 e8             	pushl  -0x18(%ebp)
  801d9f:	ff 75 f4             	pushl  -0xc(%ebp)
  801da2:	e8 74 02 00 00       	call   80201b <sys_get_shared_object>
  801da7:	83 c4 10             	add    $0x10,%esp
  801daa:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801dad:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801db1:	75 05                	jne    801db8 <sget+0x9e>
  801db3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801db6:	eb 05                	jmp    801dbd <sget+0xa3>
	else return NULL;
  801db8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801dbd:	c9                   	leave  
  801dbe:	c3                   	ret    

00801dbf <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801dbf:	55                   	push   %ebp
  801dc0:	89 e5                	mov    %esp,%ebp
  801dc2:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801dc5:	83 ec 04             	sub    $0x4,%esp
  801dc8:	68 7c 39 80 00       	push   $0x80397c
  801dcd:	68 0f 01 00 00       	push   $0x10f
  801dd2:	68 a0 39 80 00       	push   $0x8039a0
  801dd7:	e8 0c 11 00 00       	call   802ee8 <_panic>

00801ddc <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801ddc:	55                   	push   %ebp
  801ddd:	89 e5                	mov    %esp,%ebp
  801ddf:	57                   	push   %edi
  801de0:	56                   	push   %esi
  801de1:	53                   	push   %ebx
  801de2:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801de5:	8b 45 08             	mov    0x8(%ebp),%eax
  801de8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801deb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801dee:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801df1:	8b 7d 18             	mov    0x18(%ebp),%edi
  801df4:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801df7:	cd 30                	int    $0x30
  801df9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801dfc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801dff:	83 c4 10             	add    $0x10,%esp
  801e02:	5b                   	pop    %ebx
  801e03:	5e                   	pop    %esi
  801e04:	5f                   	pop    %edi
  801e05:	5d                   	pop    %ebp
  801e06:	c3                   	ret    

00801e07 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e07:	55                   	push   %ebp
  801e08:	89 e5                	mov    %esp,%ebp
  801e0a:	83 ec 04             	sub    $0x4,%esp
  801e0d:	8b 45 10             	mov    0x10(%ebp),%eax
  801e10:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e13:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e16:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801e1d:	6a 00                	push   $0x0
  801e1f:	51                   	push   %ecx
  801e20:	52                   	push   %edx
  801e21:	ff 75 0c             	pushl  0xc(%ebp)
  801e24:	50                   	push   %eax
  801e25:	6a 00                	push   $0x0
  801e27:	e8 b0 ff ff ff       	call   801ddc <syscall>
  801e2c:	83 c4 18             	add    $0x18,%esp
}
  801e2f:	90                   	nop
  801e30:	c9                   	leave  
  801e31:	c3                   	ret    

00801e32 <sys_cgetc>:

int
sys_cgetc(void)
{
  801e32:	55                   	push   %ebp
  801e33:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e35:	6a 00                	push   $0x0
  801e37:	6a 00                	push   $0x0
  801e39:	6a 00                	push   $0x0
  801e3b:	6a 00                	push   $0x0
  801e3d:	6a 00                	push   $0x0
  801e3f:	6a 02                	push   $0x2
  801e41:	e8 96 ff ff ff       	call   801ddc <syscall>
  801e46:	83 c4 18             	add    $0x18,%esp
}
  801e49:	c9                   	leave  
  801e4a:	c3                   	ret    

00801e4b <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e4b:	55                   	push   %ebp
  801e4c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e4e:	6a 00                	push   $0x0
  801e50:	6a 00                	push   $0x0
  801e52:	6a 00                	push   $0x0
  801e54:	6a 00                	push   $0x0
  801e56:	6a 00                	push   $0x0
  801e58:	6a 03                	push   $0x3
  801e5a:	e8 7d ff ff ff       	call   801ddc <syscall>
  801e5f:	83 c4 18             	add    $0x18,%esp
}
  801e62:	90                   	nop
  801e63:	c9                   	leave  
  801e64:	c3                   	ret    

00801e65 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e65:	55                   	push   %ebp
  801e66:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e68:	6a 00                	push   $0x0
  801e6a:	6a 00                	push   $0x0
  801e6c:	6a 00                	push   $0x0
  801e6e:	6a 00                	push   $0x0
  801e70:	6a 00                	push   $0x0
  801e72:	6a 04                	push   $0x4
  801e74:	e8 63 ff ff ff       	call   801ddc <syscall>
  801e79:	83 c4 18             	add    $0x18,%esp
}
  801e7c:	90                   	nop
  801e7d:	c9                   	leave  
  801e7e:	c3                   	ret    

00801e7f <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e7f:	55                   	push   %ebp
  801e80:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e82:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e85:	8b 45 08             	mov    0x8(%ebp),%eax
  801e88:	6a 00                	push   $0x0
  801e8a:	6a 00                	push   $0x0
  801e8c:	6a 00                	push   $0x0
  801e8e:	52                   	push   %edx
  801e8f:	50                   	push   %eax
  801e90:	6a 08                	push   $0x8
  801e92:	e8 45 ff ff ff       	call   801ddc <syscall>
  801e97:	83 c4 18             	add    $0x18,%esp
}
  801e9a:	c9                   	leave  
  801e9b:	c3                   	ret    

00801e9c <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e9c:	55                   	push   %ebp
  801e9d:	89 e5                	mov    %esp,%ebp
  801e9f:	56                   	push   %esi
  801ea0:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801ea1:	8b 75 18             	mov    0x18(%ebp),%esi
  801ea4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ea7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801eaa:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ead:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb0:	56                   	push   %esi
  801eb1:	53                   	push   %ebx
  801eb2:	51                   	push   %ecx
  801eb3:	52                   	push   %edx
  801eb4:	50                   	push   %eax
  801eb5:	6a 09                	push   $0x9
  801eb7:	e8 20 ff ff ff       	call   801ddc <syscall>
  801ebc:	83 c4 18             	add    $0x18,%esp
}
  801ebf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ec2:	5b                   	pop    %ebx
  801ec3:	5e                   	pop    %esi
  801ec4:	5d                   	pop    %ebp
  801ec5:	c3                   	ret    

00801ec6 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801ec6:	55                   	push   %ebp
  801ec7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801ec9:	6a 00                	push   $0x0
  801ecb:	6a 00                	push   $0x0
  801ecd:	6a 00                	push   $0x0
  801ecf:	6a 00                	push   $0x0
  801ed1:	ff 75 08             	pushl  0x8(%ebp)
  801ed4:	6a 0a                	push   $0xa
  801ed6:	e8 01 ff ff ff       	call   801ddc <syscall>
  801edb:	83 c4 18             	add    $0x18,%esp
}
  801ede:	c9                   	leave  
  801edf:	c3                   	ret    

00801ee0 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801ee0:	55                   	push   %ebp
  801ee1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801ee3:	6a 00                	push   $0x0
  801ee5:	6a 00                	push   $0x0
  801ee7:	6a 00                	push   $0x0
  801ee9:	ff 75 0c             	pushl  0xc(%ebp)
  801eec:	ff 75 08             	pushl  0x8(%ebp)
  801eef:	6a 0b                	push   $0xb
  801ef1:	e8 e6 fe ff ff       	call   801ddc <syscall>
  801ef6:	83 c4 18             	add    $0x18,%esp
}
  801ef9:	c9                   	leave  
  801efa:	c3                   	ret    

00801efb <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801efb:	55                   	push   %ebp
  801efc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801efe:	6a 00                	push   $0x0
  801f00:	6a 00                	push   $0x0
  801f02:	6a 00                	push   $0x0
  801f04:	6a 00                	push   $0x0
  801f06:	6a 00                	push   $0x0
  801f08:	6a 0c                	push   $0xc
  801f0a:	e8 cd fe ff ff       	call   801ddc <syscall>
  801f0f:	83 c4 18             	add    $0x18,%esp
}
  801f12:	c9                   	leave  
  801f13:	c3                   	ret    

00801f14 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f14:	55                   	push   %ebp
  801f15:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f17:	6a 00                	push   $0x0
  801f19:	6a 00                	push   $0x0
  801f1b:	6a 00                	push   $0x0
  801f1d:	6a 00                	push   $0x0
  801f1f:	6a 00                	push   $0x0
  801f21:	6a 0d                	push   $0xd
  801f23:	e8 b4 fe ff ff       	call   801ddc <syscall>
  801f28:	83 c4 18             	add    $0x18,%esp
}
  801f2b:	c9                   	leave  
  801f2c:	c3                   	ret    

00801f2d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f2d:	55                   	push   %ebp
  801f2e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f30:	6a 00                	push   $0x0
  801f32:	6a 00                	push   $0x0
  801f34:	6a 00                	push   $0x0
  801f36:	6a 00                	push   $0x0
  801f38:	6a 00                	push   $0x0
  801f3a:	6a 0e                	push   $0xe
  801f3c:	e8 9b fe ff ff       	call   801ddc <syscall>
  801f41:	83 c4 18             	add    $0x18,%esp
}
  801f44:	c9                   	leave  
  801f45:	c3                   	ret    

00801f46 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f46:	55                   	push   %ebp
  801f47:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f49:	6a 00                	push   $0x0
  801f4b:	6a 00                	push   $0x0
  801f4d:	6a 00                	push   $0x0
  801f4f:	6a 00                	push   $0x0
  801f51:	6a 00                	push   $0x0
  801f53:	6a 0f                	push   $0xf
  801f55:	e8 82 fe ff ff       	call   801ddc <syscall>
  801f5a:	83 c4 18             	add    $0x18,%esp
}
  801f5d:	c9                   	leave  
  801f5e:	c3                   	ret    

00801f5f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f5f:	55                   	push   %ebp
  801f60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f62:	6a 00                	push   $0x0
  801f64:	6a 00                	push   $0x0
  801f66:	6a 00                	push   $0x0
  801f68:	6a 00                	push   $0x0
  801f6a:	ff 75 08             	pushl  0x8(%ebp)
  801f6d:	6a 10                	push   $0x10
  801f6f:	e8 68 fe ff ff       	call   801ddc <syscall>
  801f74:	83 c4 18             	add    $0x18,%esp
}
  801f77:	c9                   	leave  
  801f78:	c3                   	ret    

00801f79 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f79:	55                   	push   %ebp
  801f7a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f7c:	6a 00                	push   $0x0
  801f7e:	6a 00                	push   $0x0
  801f80:	6a 00                	push   $0x0
  801f82:	6a 00                	push   $0x0
  801f84:	6a 00                	push   $0x0
  801f86:	6a 11                	push   $0x11
  801f88:	e8 4f fe ff ff       	call   801ddc <syscall>
  801f8d:	83 c4 18             	add    $0x18,%esp
}
  801f90:	90                   	nop
  801f91:	c9                   	leave  
  801f92:	c3                   	ret    

00801f93 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f93:	55                   	push   %ebp
  801f94:	89 e5                	mov    %esp,%ebp
  801f96:	83 ec 04             	sub    $0x4,%esp
  801f99:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f9f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801fa3:	6a 00                	push   $0x0
  801fa5:	6a 00                	push   $0x0
  801fa7:	6a 00                	push   $0x0
  801fa9:	6a 00                	push   $0x0
  801fab:	50                   	push   %eax
  801fac:	6a 01                	push   $0x1
  801fae:	e8 29 fe ff ff       	call   801ddc <syscall>
  801fb3:	83 c4 18             	add    $0x18,%esp
}
  801fb6:	90                   	nop
  801fb7:	c9                   	leave  
  801fb8:	c3                   	ret    

00801fb9 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801fb9:	55                   	push   %ebp
  801fba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801fbc:	6a 00                	push   $0x0
  801fbe:	6a 00                	push   $0x0
  801fc0:	6a 00                	push   $0x0
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 00                	push   $0x0
  801fc6:	6a 14                	push   $0x14
  801fc8:	e8 0f fe ff ff       	call   801ddc <syscall>
  801fcd:	83 c4 18             	add    $0x18,%esp
}
  801fd0:	90                   	nop
  801fd1:	c9                   	leave  
  801fd2:	c3                   	ret    

00801fd3 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801fd3:	55                   	push   %ebp
  801fd4:	89 e5                	mov    %esp,%ebp
  801fd6:	83 ec 04             	sub    $0x4,%esp
  801fd9:	8b 45 10             	mov    0x10(%ebp),%eax
  801fdc:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801fdf:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fe2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801fe6:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe9:	6a 00                	push   $0x0
  801feb:	51                   	push   %ecx
  801fec:	52                   	push   %edx
  801fed:	ff 75 0c             	pushl  0xc(%ebp)
  801ff0:	50                   	push   %eax
  801ff1:	6a 15                	push   $0x15
  801ff3:	e8 e4 fd ff ff       	call   801ddc <syscall>
  801ff8:	83 c4 18             	add    $0x18,%esp
}
  801ffb:	c9                   	leave  
  801ffc:	c3                   	ret    

00801ffd <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801ffd:	55                   	push   %ebp
  801ffe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802000:	8b 55 10             	mov    0x10(%ebp),%edx
  802003:	8b 45 0c             	mov    0xc(%ebp),%eax
  802006:	6a 00                	push   $0x0
  802008:	6a 00                	push   $0x0
  80200a:	52                   	push   %edx
  80200b:	50                   	push   %eax
  80200c:	ff 75 08             	pushl  0x8(%ebp)
  80200f:	6a 16                	push   $0x16
  802011:	e8 c6 fd ff ff       	call   801ddc <syscall>
  802016:	83 c4 18             	add    $0x18,%esp
}
  802019:	c9                   	leave  
  80201a:	c3                   	ret    

0080201b <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80201b:	55                   	push   %ebp
  80201c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80201e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802021:	8b 45 08             	mov    0x8(%ebp),%eax
  802024:	6a 00                	push   $0x0
  802026:	6a 00                	push   $0x0
  802028:	6a 00                	push   $0x0
  80202a:	52                   	push   %edx
  80202b:	50                   	push   %eax
  80202c:	6a 17                	push   $0x17
  80202e:	e8 a9 fd ff ff       	call   801ddc <syscall>
  802033:	83 c4 18             	add    $0x18,%esp
}
  802036:	c9                   	leave  
  802037:	c3                   	ret    

00802038 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802038:	55                   	push   %ebp
  802039:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80203b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80203e:	8b 45 08             	mov    0x8(%ebp),%eax
  802041:	6a 00                	push   $0x0
  802043:	6a 00                	push   $0x0
  802045:	6a 00                	push   $0x0
  802047:	52                   	push   %edx
  802048:	50                   	push   %eax
  802049:	6a 18                	push   $0x18
  80204b:	e8 8c fd ff ff       	call   801ddc <syscall>
  802050:	83 c4 18             	add    $0x18,%esp
}
  802053:	c9                   	leave  
  802054:	c3                   	ret    

00802055 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802055:	55                   	push   %ebp
  802056:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802058:	8b 45 08             	mov    0x8(%ebp),%eax
  80205b:	6a 00                	push   $0x0
  80205d:	ff 75 14             	pushl  0x14(%ebp)
  802060:	ff 75 10             	pushl  0x10(%ebp)
  802063:	ff 75 0c             	pushl  0xc(%ebp)
  802066:	50                   	push   %eax
  802067:	6a 19                	push   $0x19
  802069:	e8 6e fd ff ff       	call   801ddc <syscall>
  80206e:	83 c4 18             	add    $0x18,%esp
}
  802071:	c9                   	leave  
  802072:	c3                   	ret    

00802073 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802073:	55                   	push   %ebp
  802074:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802076:	8b 45 08             	mov    0x8(%ebp),%eax
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	6a 00                	push   $0x0
  80207f:	6a 00                	push   $0x0
  802081:	50                   	push   %eax
  802082:	6a 1a                	push   $0x1a
  802084:	e8 53 fd ff ff       	call   801ddc <syscall>
  802089:	83 c4 18             	add    $0x18,%esp
}
  80208c:	90                   	nop
  80208d:	c9                   	leave  
  80208e:	c3                   	ret    

0080208f <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80208f:	55                   	push   %ebp
  802090:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802092:	8b 45 08             	mov    0x8(%ebp),%eax
  802095:	6a 00                	push   $0x0
  802097:	6a 00                	push   $0x0
  802099:	6a 00                	push   $0x0
  80209b:	6a 00                	push   $0x0
  80209d:	50                   	push   %eax
  80209e:	6a 1b                	push   $0x1b
  8020a0:	e8 37 fd ff ff       	call   801ddc <syscall>
  8020a5:	83 c4 18             	add    $0x18,%esp
}
  8020a8:	c9                   	leave  
  8020a9:	c3                   	ret    

008020aa <sys_getenvid>:

int32 sys_getenvid(void)
{
  8020aa:	55                   	push   %ebp
  8020ab:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8020ad:	6a 00                	push   $0x0
  8020af:	6a 00                	push   $0x0
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 05                	push   $0x5
  8020b9:	e8 1e fd ff ff       	call   801ddc <syscall>
  8020be:	83 c4 18             	add    $0x18,%esp
}
  8020c1:	c9                   	leave  
  8020c2:	c3                   	ret    

008020c3 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8020c3:	55                   	push   %ebp
  8020c4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8020c6:	6a 00                	push   $0x0
  8020c8:	6a 00                	push   $0x0
  8020ca:	6a 00                	push   $0x0
  8020cc:	6a 00                	push   $0x0
  8020ce:	6a 00                	push   $0x0
  8020d0:	6a 06                	push   $0x6
  8020d2:	e8 05 fd ff ff       	call   801ddc <syscall>
  8020d7:	83 c4 18             	add    $0x18,%esp
}
  8020da:	c9                   	leave  
  8020db:	c3                   	ret    

008020dc <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8020dc:	55                   	push   %ebp
  8020dd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8020df:	6a 00                	push   $0x0
  8020e1:	6a 00                	push   $0x0
  8020e3:	6a 00                	push   $0x0
  8020e5:	6a 00                	push   $0x0
  8020e7:	6a 00                	push   $0x0
  8020e9:	6a 07                	push   $0x7
  8020eb:	e8 ec fc ff ff       	call   801ddc <syscall>
  8020f0:	83 c4 18             	add    $0x18,%esp
}
  8020f3:	c9                   	leave  
  8020f4:	c3                   	ret    

008020f5 <sys_exit_env>:


void sys_exit_env(void)
{
  8020f5:	55                   	push   %ebp
  8020f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8020f8:	6a 00                	push   $0x0
  8020fa:	6a 00                	push   $0x0
  8020fc:	6a 00                	push   $0x0
  8020fe:	6a 00                	push   $0x0
  802100:	6a 00                	push   $0x0
  802102:	6a 1c                	push   $0x1c
  802104:	e8 d3 fc ff ff       	call   801ddc <syscall>
  802109:	83 c4 18             	add    $0x18,%esp
}
  80210c:	90                   	nop
  80210d:	c9                   	leave  
  80210e:	c3                   	ret    

0080210f <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80210f:	55                   	push   %ebp
  802110:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802112:	6a 00                	push   $0x0
  802114:	6a 00                	push   $0x0
  802116:	ff 75 10             	pushl  0x10(%ebp)
  802119:	ff 75 0c             	pushl  0xc(%ebp)
  80211c:	ff 75 08             	pushl  0x8(%ebp)
  80211f:	6a 13                	push   $0x13
  802121:	e8 b6 fc ff ff       	call   801ddc <syscall>
  802126:	83 c4 18             	add    $0x18,%esp
	return ;
  802129:	90                   	nop
}
  80212a:	c9                   	leave  
  80212b:	c3                   	ret    

0080212c <sys_rcr2>:
uint32 sys_rcr2()
{
  80212c:	55                   	push   %ebp
  80212d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80212f:	6a 00                	push   $0x0
  802131:	6a 00                	push   $0x0
  802133:	6a 00                	push   $0x0
  802135:	6a 00                	push   $0x0
  802137:	6a 00                	push   $0x0
  802139:	6a 1e                	push   $0x1e
  80213b:	e8 9c fc ff ff       	call   801ddc <syscall>
  802140:	83 c4 18             	add    $0x18,%esp
}
  802143:	c9                   	leave  
  802144:	c3                   	ret    

00802145 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802145:	55                   	push   %ebp
  802146:	89 e5                	mov    %esp,%ebp
  802148:	83 ec 04             	sub    $0x4,%esp
  80214b:	8b 45 08             	mov    0x8(%ebp),%eax
  80214e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802151:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802155:	6a 00                	push   $0x0
  802157:	6a 00                	push   $0x0
  802159:	6a 00                	push   $0x0
  80215b:	6a 00                	push   $0x0
  80215d:	50                   	push   %eax
  80215e:	6a 1f                	push   $0x1f
  802160:	e8 77 fc ff ff       	call   801ddc <syscall>
  802165:	83 c4 18             	add    $0x18,%esp
	return ;
  802168:	90                   	nop
}
  802169:	c9                   	leave  
  80216a:	c3                   	ret    

0080216b <rsttst>:
void rsttst()
{
  80216b:	55                   	push   %ebp
  80216c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80216e:	6a 00                	push   $0x0
  802170:	6a 00                	push   $0x0
  802172:	6a 00                	push   $0x0
  802174:	6a 00                	push   $0x0
  802176:	6a 00                	push   $0x0
  802178:	6a 21                	push   $0x21
  80217a:	e8 5d fc ff ff       	call   801ddc <syscall>
  80217f:	83 c4 18             	add    $0x18,%esp
	return ;
  802182:	90                   	nop
}
  802183:	c9                   	leave  
  802184:	c3                   	ret    

00802185 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802185:	55                   	push   %ebp
  802186:	89 e5                	mov    %esp,%ebp
  802188:	83 ec 04             	sub    $0x4,%esp
  80218b:	8b 45 14             	mov    0x14(%ebp),%eax
  80218e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802191:	8b 55 18             	mov    0x18(%ebp),%edx
  802194:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802198:	52                   	push   %edx
  802199:	50                   	push   %eax
  80219a:	ff 75 10             	pushl  0x10(%ebp)
  80219d:	ff 75 0c             	pushl  0xc(%ebp)
  8021a0:	ff 75 08             	pushl  0x8(%ebp)
  8021a3:	6a 20                	push   $0x20
  8021a5:	e8 32 fc ff ff       	call   801ddc <syscall>
  8021aa:	83 c4 18             	add    $0x18,%esp
	return ;
  8021ad:	90                   	nop
}
  8021ae:	c9                   	leave  
  8021af:	c3                   	ret    

008021b0 <chktst>:
void chktst(uint32 n)
{
  8021b0:	55                   	push   %ebp
  8021b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8021b3:	6a 00                	push   $0x0
  8021b5:	6a 00                	push   $0x0
  8021b7:	6a 00                	push   $0x0
  8021b9:	6a 00                	push   $0x0
  8021bb:	ff 75 08             	pushl  0x8(%ebp)
  8021be:	6a 22                	push   $0x22
  8021c0:	e8 17 fc ff ff       	call   801ddc <syscall>
  8021c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c8:	90                   	nop
}
  8021c9:	c9                   	leave  
  8021ca:	c3                   	ret    

008021cb <inctst>:

void inctst()
{
  8021cb:	55                   	push   %ebp
  8021cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8021ce:	6a 00                	push   $0x0
  8021d0:	6a 00                	push   $0x0
  8021d2:	6a 00                	push   $0x0
  8021d4:	6a 00                	push   $0x0
  8021d6:	6a 00                	push   $0x0
  8021d8:	6a 23                	push   $0x23
  8021da:	e8 fd fb ff ff       	call   801ddc <syscall>
  8021df:	83 c4 18             	add    $0x18,%esp
	return ;
  8021e2:	90                   	nop
}
  8021e3:	c9                   	leave  
  8021e4:	c3                   	ret    

008021e5 <gettst>:
uint32 gettst()
{
  8021e5:	55                   	push   %ebp
  8021e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8021e8:	6a 00                	push   $0x0
  8021ea:	6a 00                	push   $0x0
  8021ec:	6a 00                	push   $0x0
  8021ee:	6a 00                	push   $0x0
  8021f0:	6a 00                	push   $0x0
  8021f2:	6a 24                	push   $0x24
  8021f4:	e8 e3 fb ff ff       	call   801ddc <syscall>
  8021f9:	83 c4 18             	add    $0x18,%esp
}
  8021fc:	c9                   	leave  
  8021fd:	c3                   	ret    

008021fe <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8021fe:	55                   	push   %ebp
  8021ff:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802201:	6a 00                	push   $0x0
  802203:	6a 00                	push   $0x0
  802205:	6a 00                	push   $0x0
  802207:	6a 00                	push   $0x0
  802209:	6a 00                	push   $0x0
  80220b:	6a 25                	push   $0x25
  80220d:	e8 ca fb ff ff       	call   801ddc <syscall>
  802212:	83 c4 18             	add    $0x18,%esp
  802215:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  80221a:	a1 48 40 80 00       	mov    0x804048,%eax
}
  80221f:	c9                   	leave  
  802220:	c3                   	ret    

00802221 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802221:	55                   	push   %ebp
  802222:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802224:	8b 45 08             	mov    0x8(%ebp),%eax
  802227:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80222c:	6a 00                	push   $0x0
  80222e:	6a 00                	push   $0x0
  802230:	6a 00                	push   $0x0
  802232:	6a 00                	push   $0x0
  802234:	ff 75 08             	pushl  0x8(%ebp)
  802237:	6a 26                	push   $0x26
  802239:	e8 9e fb ff ff       	call   801ddc <syscall>
  80223e:	83 c4 18             	add    $0x18,%esp
	return ;
  802241:	90                   	nop
}
  802242:	c9                   	leave  
  802243:	c3                   	ret    

00802244 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802244:	55                   	push   %ebp
  802245:	89 e5                	mov    %esp,%ebp
  802247:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802248:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80224b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80224e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802251:	8b 45 08             	mov    0x8(%ebp),%eax
  802254:	6a 00                	push   $0x0
  802256:	53                   	push   %ebx
  802257:	51                   	push   %ecx
  802258:	52                   	push   %edx
  802259:	50                   	push   %eax
  80225a:	6a 27                	push   $0x27
  80225c:	e8 7b fb ff ff       	call   801ddc <syscall>
  802261:	83 c4 18             	add    $0x18,%esp
}
  802264:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802267:	c9                   	leave  
  802268:	c3                   	ret    

00802269 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802269:	55                   	push   %ebp
  80226a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80226c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80226f:	8b 45 08             	mov    0x8(%ebp),%eax
  802272:	6a 00                	push   $0x0
  802274:	6a 00                	push   $0x0
  802276:	6a 00                	push   $0x0
  802278:	52                   	push   %edx
  802279:	50                   	push   %eax
  80227a:	6a 28                	push   $0x28
  80227c:	e8 5b fb ff ff       	call   801ddc <syscall>
  802281:	83 c4 18             	add    $0x18,%esp
}
  802284:	c9                   	leave  
  802285:	c3                   	ret    

00802286 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802286:	55                   	push   %ebp
  802287:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802289:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80228c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80228f:	8b 45 08             	mov    0x8(%ebp),%eax
  802292:	6a 00                	push   $0x0
  802294:	51                   	push   %ecx
  802295:	ff 75 10             	pushl  0x10(%ebp)
  802298:	52                   	push   %edx
  802299:	50                   	push   %eax
  80229a:	6a 29                	push   $0x29
  80229c:	e8 3b fb ff ff       	call   801ddc <syscall>
  8022a1:	83 c4 18             	add    $0x18,%esp
}
  8022a4:	c9                   	leave  
  8022a5:	c3                   	ret    

008022a6 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8022a6:	55                   	push   %ebp
  8022a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8022a9:	6a 00                	push   $0x0
  8022ab:	6a 00                	push   $0x0
  8022ad:	ff 75 10             	pushl  0x10(%ebp)
  8022b0:	ff 75 0c             	pushl  0xc(%ebp)
  8022b3:	ff 75 08             	pushl  0x8(%ebp)
  8022b6:	6a 12                	push   $0x12
  8022b8:	e8 1f fb ff ff       	call   801ddc <syscall>
  8022bd:	83 c4 18             	add    $0x18,%esp
	return ;
  8022c0:	90                   	nop
}
  8022c1:	c9                   	leave  
  8022c2:	c3                   	ret    

008022c3 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8022c3:	55                   	push   %ebp
  8022c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8022c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022cc:	6a 00                	push   $0x0
  8022ce:	6a 00                	push   $0x0
  8022d0:	6a 00                	push   $0x0
  8022d2:	52                   	push   %edx
  8022d3:	50                   	push   %eax
  8022d4:	6a 2a                	push   $0x2a
  8022d6:	e8 01 fb ff ff       	call   801ddc <syscall>
  8022db:	83 c4 18             	add    $0x18,%esp
	return;
  8022de:	90                   	nop
}
  8022df:	c9                   	leave  
  8022e0:	c3                   	ret    

008022e1 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8022e1:	55                   	push   %ebp
  8022e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8022e4:	6a 00                	push   $0x0
  8022e6:	6a 00                	push   $0x0
  8022e8:	6a 00                	push   $0x0
  8022ea:	6a 00                	push   $0x0
  8022ec:	6a 00                	push   $0x0
  8022ee:	6a 2b                	push   $0x2b
  8022f0:	e8 e7 fa ff ff       	call   801ddc <syscall>
  8022f5:	83 c4 18             	add    $0x18,%esp
}
  8022f8:	c9                   	leave  
  8022f9:	c3                   	ret    

008022fa <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8022fa:	55                   	push   %ebp
  8022fb:	89 e5                	mov    %esp,%ebp
  8022fd:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802300:	83 ec 04             	sub    $0x4,%esp
  802303:	68 ac 39 80 00       	push   $0x8039ac
  802308:	68 0a 01 00 00       	push   $0x10a
  80230d:	68 bc 39 80 00       	push   $0x8039bc
  802312:	e8 d1 0b 00 00       	call   802ee8 <_panic>

00802317 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802317:	55                   	push   %ebp
  802318:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80231a:	6a 00                	push   $0x0
  80231c:	6a 00                	push   $0x0
  80231e:	6a 00                	push   $0x0
  802320:	ff 75 0c             	pushl  0xc(%ebp)
  802323:	ff 75 08             	pushl  0x8(%ebp)
  802326:	6a 33                	push   $0x33
  802328:	e8 af fa ff ff       	call   801ddc <syscall>
  80232d:	83 c4 18             	add    $0x18,%esp
	return;
  802330:	90                   	nop
}
  802331:	c9                   	leave  
  802332:	c3                   	ret    

00802333 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802333:	55                   	push   %ebp
  802334:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802336:	6a 00                	push   $0x0
  802338:	6a 00                	push   $0x0
  80233a:	6a 00                	push   $0x0
  80233c:	ff 75 0c             	pushl  0xc(%ebp)
  80233f:	ff 75 08             	pushl  0x8(%ebp)
  802342:	6a 34                	push   $0x34
  802344:	e8 93 fa ff ff       	call   801ddc <syscall>
  802349:	83 c4 18             	add    $0x18,%esp
	return ;
  80234c:	90                   	nop
}
  80234d:	c9                   	leave  
  80234e:	c3                   	ret    

0080234f <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80234f:	55                   	push   %ebp
  802350:	89 e5                	mov    %esp,%ebp
  802352:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802355:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80235c:	eb 36                	jmp    802394 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80235e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802361:	c1 e0 04             	shl    $0x4,%eax
  802364:	05 60 40 80 00       	add    $0x804060,%eax
  802369:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80236f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802372:	c1 e0 04             	shl    $0x4,%eax
  802375:	05 64 40 80 00       	add    $0x804064,%eax
  80237a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802380:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802383:	c1 e0 04             	shl    $0x4,%eax
  802386:	05 6c 40 80 00       	add    $0x80406c,%eax
  80238b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802391:	ff 45 fc             	incl   -0x4(%ebp)
  802394:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802398:	7e c4                	jle    80235e <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80239a:	90                   	nop
  80239b:	c9                   	leave  
  80239c:	c3                   	ret    

0080239d <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80239d:	55                   	push   %ebp
  80239e:	89 e5                	mov    %esp,%ebp
  8023a0:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023a3:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8023aa:	eb 24                	jmp    8023d0 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8023ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023af:	c1 e0 04             	shl    $0x4,%eax
  8023b2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023b7:	8b 00                	mov    (%eax),%eax
  8023b9:	83 ec 04             	sub    $0x4,%esp
  8023bc:	50                   	push   %eax
  8023bd:	ff 75 f4             	pushl  -0xc(%ebp)
  8023c0:	68 cc 39 80 00       	push   $0x8039cc
  8023c5:	e8 48 e1 ff ff       	call   800512 <cprintf>
  8023ca:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023cd:	ff 45 f4             	incl   -0xc(%ebp)
  8023d0:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8023d4:	7e d6                	jle    8023ac <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8023d6:	90                   	nop
  8023d7:	c9                   	leave  
  8023d8:	c3                   	ret    

008023d9 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8023d9:	55                   	push   %ebp
  8023da:	89 e5                	mov    %esp,%ebp
  8023dc:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8023df:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e2:	83 e8 0a             	sub    $0xa,%eax
  8023e5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8023e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023eb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8023ee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8023f1:	8a 00                	mov    (%eax),%al
  8023f3:	0f b6 c0             	movzbl %al,%eax
  8023f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8023f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023fc:	ba 01 00 00 00       	mov    $0x1,%edx
  802401:	88 c1                	mov    %al,%cl
  802403:	d3 e2                	shl    %cl,%edx
  802405:	89 d0                	mov    %edx,%eax

}
  802407:	c9                   	leave  
  802408:	c3                   	ret    

00802409 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802409:	55                   	push   %ebp
  80240a:	89 e5                	mov    %esp,%ebp
  80240c:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80240f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802413:	75 0a                	jne    80241f <alloc_block+0x16>
  802415:	b8 00 00 00 00       	mov    $0x0,%eax
  80241a:	e9 9e 04 00 00       	jmp    8028bd <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80241f:	8b 45 08             	mov    0x8(%ebp),%eax
  802422:	83 c0 0a             	add    $0xa,%eax
  802425:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802428:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80242f:	eb 1e                	jmp    80244f <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802431:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802434:	ba 01 00 00 00       	mov    $0x1,%edx
  802439:	88 c1                	mov    %al,%cl
  80243b:	d3 e2                	shl    %cl,%edx
  80243d:	89 d0                	mov    %edx,%eax
  80243f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802442:	72 08                	jb     80244c <alloc_block+0x43>
			level=i;
  802444:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802447:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80244a:	eb 09                	jmp    802455 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80244c:	ff 45 f0             	incl   -0x10(%ebp)
  80244f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802453:	7e dc                	jle    802431 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802455:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80245c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80245f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802462:	eb 23                	jmp    802487 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802464:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802467:	c1 e0 04             	shl    $0x4,%eax
  80246a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80246f:	8b 00                	mov    (%eax),%eax
  802471:	85 c0                	test   %eax,%eax
  802473:	74 0f                	je     802484 <alloc_block+0x7b>
			found = 1;
  802475:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80247c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80247f:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802482:	eb 09                	jmp    80248d <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802484:	ff 45 e4             	incl   -0x1c(%ebp)
  802487:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80248b:	7e d7                	jle    802464 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80248d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802491:	0f 85 4e 03 00 00    	jne    8027e5 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802497:	e8 f3 f2 ff ff       	call   80178f <create_buddy_space>
  80249c:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80249f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8024a3:	75 0a                	jne    8024af <alloc_block+0xa6>
  8024a5:	b8 00 00 00 00       	mov    $0x0,%eax
  8024aa:	e9 0e 04 00 00       	jmp    8028bd <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8024af:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024b2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8024b5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024b8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8024bb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8024be:	05 00 08 00 00       	add    $0x800,%eax
  8024c3:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8024c6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8024c9:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8024cc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024cf:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8024d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024d6:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8024d9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024dc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8024e0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024e3:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8024e6:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8024ea:	75 14                	jne    802500 <alloc_block+0xf7>
  8024ec:	83 ec 04             	sub    $0x4,%esp
  8024ef:	68 dc 39 80 00       	push   $0x8039dc
  8024f4:	6a 5a                	push   $0x5a
  8024f6:	68 ff 39 80 00       	push   $0x8039ff
  8024fb:	e8 e8 09 00 00       	call   802ee8 <_panic>
  802500:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802506:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802509:	89 50 02             	mov    %edx,0x2(%eax)
  80250c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80250f:	8b 40 02             	mov    0x2(%eax),%eax
  802512:	85 c0                	test   %eax,%eax
  802514:	74 0d                	je     802523 <alloc_block+0x11a>
  802516:	a1 10 41 80 00       	mov    0x804110,%eax
  80251b:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80251e:	89 50 06             	mov    %edx,0x6(%eax)
  802521:	eb 08                	jmp    80252b <alloc_block+0x122>
  802523:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802526:	a3 14 41 80 00       	mov    %eax,0x804114
  80252b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80252e:	a3 10 41 80 00       	mov    %eax,0x804110
  802533:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802536:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80253d:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802542:	40                   	inc    %eax
  802543:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802548:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80254c:	75 14                	jne    802562 <alloc_block+0x159>
  80254e:	83 ec 04             	sub    $0x4,%esp
  802551:	68 dc 39 80 00       	push   $0x8039dc
  802556:	6a 5b                	push   $0x5b
  802558:	68 ff 39 80 00       	push   $0x8039ff
  80255d:	e8 86 09 00 00       	call   802ee8 <_panic>
  802562:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802568:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80256b:	89 50 02             	mov    %edx,0x2(%eax)
  80256e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802571:	8b 40 02             	mov    0x2(%eax),%eax
  802574:	85 c0                	test   %eax,%eax
  802576:	74 0d                	je     802585 <alloc_block+0x17c>
  802578:	a1 10 41 80 00       	mov    0x804110,%eax
  80257d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802580:	89 50 06             	mov    %edx,0x6(%eax)
  802583:	eb 08                	jmp    80258d <alloc_block+0x184>
  802585:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802588:	a3 14 41 80 00       	mov    %eax,0x804114
  80258d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802590:	a3 10 41 80 00       	mov    %eax,0x804110
  802595:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802598:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80259f:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8025a4:	40                   	inc    %eax
  8025a5:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  8025aa:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8025b1:	e9 2f 02 00 00       	jmp    8027e5 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8025b6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b9:	c1 e0 04             	shl    $0x4,%eax
  8025bc:	05 60 40 80 00       	add    $0x804060,%eax
  8025c1:	8b 00                	mov    (%eax),%eax
  8025c3:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8025c6:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8025ca:	75 14                	jne    8025e0 <alloc_block+0x1d7>
  8025cc:	83 ec 04             	sub    $0x4,%esp
  8025cf:	68 17 3a 80 00       	push   $0x803a17
  8025d4:	6a 62                	push   $0x62
  8025d6:	68 ff 39 80 00       	push   $0x8039ff
  8025db:	e8 08 09 00 00       	call   802ee8 <_panic>
  8025e0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025e3:	8b 40 02             	mov    0x2(%eax),%eax
  8025e6:	85 c0                	test   %eax,%eax
  8025e8:	74 11                	je     8025fb <alloc_block+0x1f2>
  8025ea:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ed:	8b 40 02             	mov    0x2(%eax),%eax
  8025f0:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025f3:	8b 52 06             	mov    0x6(%edx),%edx
  8025f6:	89 50 06             	mov    %edx,0x6(%eax)
  8025f9:	eb 14                	jmp    80260f <alloc_block+0x206>
  8025fb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025fe:	8b 40 06             	mov    0x6(%eax),%eax
  802601:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802604:	c1 e2 04             	shl    $0x4,%edx
  802607:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80260d:	89 02                	mov    %eax,(%edx)
  80260f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802612:	8b 40 06             	mov    0x6(%eax),%eax
  802615:	85 c0                	test   %eax,%eax
  802617:	74 11                	je     80262a <alloc_block+0x221>
  802619:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80261c:	8b 40 06             	mov    0x6(%eax),%eax
  80261f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802622:	8b 52 02             	mov    0x2(%edx),%edx
  802625:	89 50 02             	mov    %edx,0x2(%eax)
  802628:	eb 14                	jmp    80263e <alloc_block+0x235>
  80262a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80262d:	8b 40 02             	mov    0x2(%eax),%eax
  802630:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802633:	c1 e2 04             	shl    $0x4,%edx
  802636:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80263c:	89 02                	mov    %eax,(%edx)
  80263e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802641:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802648:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80264b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802652:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802655:	c1 e0 04             	shl    $0x4,%eax
  802658:	05 6c 40 80 00       	add    $0x80406c,%eax
  80265d:	8b 00                	mov    (%eax),%eax
  80265f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802662:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802665:	c1 e0 04             	shl    $0x4,%eax
  802668:	05 6c 40 80 00       	add    $0x80406c,%eax
  80266d:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80266f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802672:	48                   	dec    %eax
  802673:	ba 01 00 00 00       	mov    $0x1,%edx
  802678:	88 c1                	mov    %al,%cl
  80267a:	d3 e2                	shl    %cl,%edx
  80267c:	89 d0                	mov    %edx,%eax
  80267e:	89 c2                	mov    %eax,%edx
  802680:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802683:	31 d0                	xor    %edx,%eax
  802685:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802688:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80268b:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80268e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802691:	8d 50 ff             	lea    -0x1(%eax),%edx
  802694:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802697:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802699:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80269c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8026a0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026a3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8026a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026aa:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026ad:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026b0:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8026b2:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8026b6:	75 14                	jne    8026cc <alloc_block+0x2c3>
  8026b8:	83 ec 04             	sub    $0x4,%esp
  8026bb:	68 dc 39 80 00       	push   $0x8039dc
  8026c0:	6a 69                	push   $0x69
  8026c2:	68 ff 39 80 00       	push   $0x8039ff
  8026c7:	e8 1c 08 00 00       	call   802ee8 <_panic>
  8026cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026cf:	48                   	dec    %eax
  8026d0:	c1 e0 04             	shl    $0x4,%eax
  8026d3:	05 60 40 80 00       	add    $0x804060,%eax
  8026d8:	8b 10                	mov    (%eax),%edx
  8026da:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026dd:	89 50 02             	mov    %edx,0x2(%eax)
  8026e0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026e3:	8b 40 02             	mov    0x2(%eax),%eax
  8026e6:	85 c0                	test   %eax,%eax
  8026e8:	74 16                	je     802700 <alloc_block+0x2f7>
  8026ea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ed:	48                   	dec    %eax
  8026ee:	c1 e0 04             	shl    $0x4,%eax
  8026f1:	05 60 40 80 00       	add    $0x804060,%eax
  8026f6:	8b 00                	mov    (%eax),%eax
  8026f8:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8026fb:	89 50 06             	mov    %edx,0x6(%eax)
  8026fe:	eb 12                	jmp    802712 <alloc_block+0x309>
  802700:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802703:	48                   	dec    %eax
  802704:	c1 e0 04             	shl    $0x4,%eax
  802707:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80270d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802710:	89 02                	mov    %eax,(%edx)
  802712:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802715:	48                   	dec    %eax
  802716:	c1 e0 04             	shl    $0x4,%eax
  802719:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80271f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802722:	89 02                	mov    %eax,(%edx)
  802724:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802727:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80272e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802731:	48                   	dec    %eax
  802732:	89 c2                	mov    %eax,%edx
  802734:	c1 e2 04             	shl    $0x4,%edx
  802737:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80273d:	8b 12                	mov    (%edx),%edx
  80273f:	42                   	inc    %edx
  802740:	c1 e0 04             	shl    $0x4,%eax
  802743:	05 6c 40 80 00       	add    $0x80406c,%eax
  802748:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  80274a:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80274e:	75 14                	jne    802764 <alloc_block+0x35b>
  802750:	83 ec 04             	sub    $0x4,%esp
  802753:	68 dc 39 80 00       	push   $0x8039dc
  802758:	6a 6a                	push   $0x6a
  80275a:	68 ff 39 80 00       	push   $0x8039ff
  80275f:	e8 84 07 00 00       	call   802ee8 <_panic>
  802764:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802767:	48                   	dec    %eax
  802768:	c1 e0 04             	shl    $0x4,%eax
  80276b:	05 60 40 80 00       	add    $0x804060,%eax
  802770:	8b 10                	mov    (%eax),%edx
  802772:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802775:	89 50 02             	mov    %edx,0x2(%eax)
  802778:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80277b:	8b 40 02             	mov    0x2(%eax),%eax
  80277e:	85 c0                	test   %eax,%eax
  802780:	74 16                	je     802798 <alloc_block+0x38f>
  802782:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802785:	48                   	dec    %eax
  802786:	c1 e0 04             	shl    $0x4,%eax
  802789:	05 60 40 80 00       	add    $0x804060,%eax
  80278e:	8b 00                	mov    (%eax),%eax
  802790:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802793:	89 50 06             	mov    %edx,0x6(%eax)
  802796:	eb 12                	jmp    8027aa <alloc_block+0x3a1>
  802798:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80279b:	48                   	dec    %eax
  80279c:	c1 e0 04             	shl    $0x4,%eax
  80279f:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8027a5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027a8:	89 02                	mov    %eax,(%edx)
  8027aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027ad:	48                   	dec    %eax
  8027ae:	c1 e0 04             	shl    $0x4,%eax
  8027b1:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8027b7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027ba:	89 02                	mov    %eax,(%edx)
  8027bc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027bf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027c9:	48                   	dec    %eax
  8027ca:	89 c2                	mov    %eax,%edx
  8027cc:	c1 e2 04             	shl    $0x4,%edx
  8027cf:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8027d5:	8b 12                	mov    (%edx),%edx
  8027d7:	42                   	inc    %edx
  8027d8:	c1 e0 04             	shl    $0x4,%eax
  8027db:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027e0:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8027e2:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8027e5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027e8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027eb:	0f 87 c5 fd ff ff    	ja     8025b6 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8027f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027f4:	c1 e0 04             	shl    $0x4,%eax
  8027f7:	05 60 40 80 00       	add    $0x804060,%eax
  8027fc:	8b 00                	mov    (%eax),%eax
  8027fe:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802801:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802805:	75 14                	jne    80281b <alloc_block+0x412>
  802807:	83 ec 04             	sub    $0x4,%esp
  80280a:	68 17 3a 80 00       	push   $0x803a17
  80280f:	6a 6e                	push   $0x6e
  802811:	68 ff 39 80 00       	push   $0x8039ff
  802816:	e8 cd 06 00 00       	call   802ee8 <_panic>
  80281b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80281e:	8b 40 02             	mov    0x2(%eax),%eax
  802821:	85 c0                	test   %eax,%eax
  802823:	74 11                	je     802836 <alloc_block+0x42d>
  802825:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802828:	8b 40 02             	mov    0x2(%eax),%eax
  80282b:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80282e:	8b 52 06             	mov    0x6(%edx),%edx
  802831:	89 50 06             	mov    %edx,0x6(%eax)
  802834:	eb 14                	jmp    80284a <alloc_block+0x441>
  802836:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802839:	8b 40 06             	mov    0x6(%eax),%eax
  80283c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80283f:	c1 e2 04             	shl    $0x4,%edx
  802842:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802848:	89 02                	mov    %eax,(%edx)
  80284a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80284d:	8b 40 06             	mov    0x6(%eax),%eax
  802850:	85 c0                	test   %eax,%eax
  802852:	74 11                	je     802865 <alloc_block+0x45c>
  802854:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802857:	8b 40 06             	mov    0x6(%eax),%eax
  80285a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80285d:	8b 52 02             	mov    0x2(%edx),%edx
  802860:	89 50 02             	mov    %edx,0x2(%eax)
  802863:	eb 14                	jmp    802879 <alloc_block+0x470>
  802865:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802868:	8b 40 02             	mov    0x2(%eax),%eax
  80286b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80286e:	c1 e2 04             	shl    $0x4,%edx
  802871:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802877:	89 02                	mov    %eax,(%edx)
  802879:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80287c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802883:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802886:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80288d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802890:	c1 e0 04             	shl    $0x4,%eax
  802893:	05 6c 40 80 00       	add    $0x80406c,%eax
  802898:	8b 00                	mov    (%eax),%eax
  80289a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80289d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a0:	c1 e0 04             	shl    $0x4,%eax
  8028a3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028a8:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8028aa:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028ad:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8028b1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028b4:	83 c0 0a             	add    $0xa,%eax
  8028b7:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8028ba:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8028bd:	c9                   	leave  
  8028be:	c3                   	ret    

008028bf <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8028bf:	55                   	push   %ebp
  8028c0:	89 e5                	mov    %esp,%ebp
  8028c2:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8028c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c8:	83 e8 0a             	sub    $0xa,%eax
  8028cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8028ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8028d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d7:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8028db:	e9 1a 01 00 00       	jmp    8029fa <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e3:	83 c0 0a             	add    $0xa,%eax
  8028e6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8028e9:	ff 75 ec             	pushl  -0x14(%ebp)
  8028ec:	e8 e8 fa ff ff       	call   8023d9 <get_block_size>
  8028f1:	83 c4 04             	add    $0x4,%esp
  8028f4:	33 45 f4             	xor    -0xc(%ebp),%eax
  8028f7:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8028fa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028fd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802900:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802903:	8a 40 01             	mov    0x1(%eax),%al
  802906:	3c 01                	cmp    $0x1,%al
  802908:	0f 85 f9 00 00 00    	jne    802a07 <free_block+0x148>
  80290e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802911:	8a 10                	mov    (%eax),%dl
  802913:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802916:	8a 00                	mov    (%eax),%al
  802918:	38 c2                	cmp    %al,%dl
  80291a:	0f 85 e7 00 00 00    	jne    802a07 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802920:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802923:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802926:	73 06                	jae    80292e <free_block+0x6f>
  802928:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80292b:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80292e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802932:	75 17                	jne    80294b <free_block+0x8c>
  802934:	83 ec 04             	sub    $0x4,%esp
  802937:	68 17 3a 80 00       	push   $0x803a17
  80293c:	68 83 00 00 00       	push   $0x83
  802941:	68 ff 39 80 00       	push   $0x8039ff
  802946:	e8 9d 05 00 00       	call   802ee8 <_panic>
  80294b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294e:	8b 40 02             	mov    0x2(%eax),%eax
  802951:	85 c0                	test   %eax,%eax
  802953:	74 11                	je     802966 <free_block+0xa7>
  802955:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802958:	8b 40 02             	mov    0x2(%eax),%eax
  80295b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80295e:	8b 52 06             	mov    0x6(%edx),%edx
  802961:	89 50 06             	mov    %edx,0x6(%eax)
  802964:	eb 19                	jmp    80297f <free_block+0xc0>
  802966:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802969:	8a 00                	mov    (%eax),%al
  80296b:	0f b6 d0             	movzbl %al,%edx
  80296e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802971:	8b 40 06             	mov    0x6(%eax),%eax
  802974:	c1 e2 04             	shl    $0x4,%edx
  802977:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80297d:	89 02                	mov    %eax,(%edx)
  80297f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802982:	8b 40 06             	mov    0x6(%eax),%eax
  802985:	85 c0                	test   %eax,%eax
  802987:	74 11                	je     80299a <free_block+0xdb>
  802989:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80298c:	8b 40 06             	mov    0x6(%eax),%eax
  80298f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802992:	8b 52 02             	mov    0x2(%edx),%edx
  802995:	89 50 02             	mov    %edx,0x2(%eax)
  802998:	eb 19                	jmp    8029b3 <free_block+0xf4>
  80299a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80299d:	8a 00                	mov    (%eax),%al
  80299f:	0f b6 d0             	movzbl %al,%edx
  8029a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a5:	8b 40 02             	mov    0x2(%eax),%eax
  8029a8:	c1 e2 04             	shl    $0x4,%edx
  8029ab:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8029b1:	89 02                	mov    %eax,(%edx)
  8029b3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029b6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029c7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ca:	8a 00                	mov    (%eax),%al
  8029cc:	0f b6 c0             	movzbl %al,%eax
  8029cf:	89 c2                	mov    %eax,%edx
  8029d1:	c1 e2 04             	shl    $0x4,%edx
  8029d4:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8029da:	8b 12                	mov    (%edx),%edx
  8029dc:	4a                   	dec    %edx
  8029dd:	c1 e0 04             	shl    $0x4,%eax
  8029e0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029e5:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8029e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8029ed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029f0:	8a 00                	mov    (%eax),%al
  8029f2:	8d 50 01             	lea    0x1(%eax),%edx
  8029f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f8:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8029fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fd:	8a 00                	mov    (%eax),%al
  8029ff:	3c 0b                	cmp    $0xb,%al
  802a01:	0f 86 d9 fe ff ff    	jbe    8028e0 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802a07:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a0a:	8a 00                	mov    (%eax),%al
  802a0c:	3c 0b                	cmp    $0xb,%al
  802a0e:	76 1c                	jbe    802a2c <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802a10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a13:	83 c0 0a             	add    $0xa,%eax
  802a16:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802a19:	83 ec 0c             	sub    $0xc,%esp
  802a1c:	ff 75 e0             	pushl  -0x20(%ebp)
  802a1f:	e8 b5 ed ff ff       	call   8017d9 <delete_buddy_space>
  802a24:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802a27:	e9 af 00 00 00       	jmp    802adb <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802a2c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a30:	75 17                	jne    802a49 <free_block+0x18a>
  802a32:	83 ec 04             	sub    $0x4,%esp
  802a35:	68 dc 39 80 00       	push   $0x8039dc
  802a3a:	68 8d 00 00 00       	push   $0x8d
  802a3f:	68 ff 39 80 00       	push   $0x8039ff
  802a44:	e8 9f 04 00 00       	call   802ee8 <_panic>
  802a49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a4c:	8a 00                	mov    (%eax),%al
  802a4e:	0f b6 c0             	movzbl %al,%eax
  802a51:	c1 e0 04             	shl    $0x4,%eax
  802a54:	05 60 40 80 00       	add    $0x804060,%eax
  802a59:	8b 10                	mov    (%eax),%edx
  802a5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5e:	89 50 02             	mov    %edx,0x2(%eax)
  802a61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a64:	8b 40 02             	mov    0x2(%eax),%eax
  802a67:	85 c0                	test   %eax,%eax
  802a69:	74 1a                	je     802a85 <free_block+0x1c6>
  802a6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a6e:	8a 00                	mov    (%eax),%al
  802a70:	0f b6 c0             	movzbl %al,%eax
  802a73:	c1 e0 04             	shl    $0x4,%eax
  802a76:	05 60 40 80 00       	add    $0x804060,%eax
  802a7b:	8b 00                	mov    (%eax),%eax
  802a7d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a80:	89 50 06             	mov    %edx,0x6(%eax)
  802a83:	eb 16                	jmp    802a9b <free_block+0x1dc>
  802a85:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a88:	8a 00                	mov    (%eax),%al
  802a8a:	0f b6 c0             	movzbl %al,%eax
  802a8d:	c1 e0 04             	shl    $0x4,%eax
  802a90:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a96:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a99:	89 02                	mov    %eax,(%edx)
  802a9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a9e:	8a 00                	mov    (%eax),%al
  802aa0:	0f b6 c0             	movzbl %al,%eax
  802aa3:	c1 e0 04             	shl    $0x4,%eax
  802aa6:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802aac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aaf:	89 02                	mov    %eax,(%edx)
  802ab1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802abb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802abe:	8a 00                	mov    (%eax),%al
  802ac0:	0f b6 c0             	movzbl %al,%eax
  802ac3:	89 c2                	mov    %eax,%edx
  802ac5:	c1 e2 04             	shl    $0x4,%edx
  802ac8:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802ace:	8b 12                	mov    (%edx),%edx
  802ad0:	42                   	inc    %edx
  802ad1:	c1 e0 04             	shl    $0x4,%eax
  802ad4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ad9:	89 10                	mov    %edx,(%eax)
}
  802adb:	90                   	nop
  802adc:	c9                   	leave  
  802add:	c3                   	ret    

00802ade <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802ade:	55                   	push   %ebp
  802adf:	89 e5                	mov    %esp,%ebp
  802ae1:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802ae4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ae8:	75 13                	jne    802afd <realloc_block+0x1f>
  802aea:	83 ec 0c             	sub    $0xc,%esp
  802aed:	ff 75 0c             	pushl  0xc(%ebp)
  802af0:	e8 14 f9 ff ff       	call   802409 <alloc_block>
  802af5:	83 c4 10             	add    $0x10,%esp
  802af8:	e9 a7 03 00 00       	jmp    802ea4 <realloc_block+0x3c6>
	if(newSize==0){
  802afd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802b01:	75 18                	jne    802b1b <realloc_block+0x3d>
		free_block(va);
  802b03:	83 ec 0c             	sub    $0xc,%esp
  802b06:	ff 75 08             	pushl  0x8(%ebp)
  802b09:	e8 b1 fd ff ff       	call   8028bf <free_block>
  802b0e:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802b11:	b8 00 00 00 00       	mov    $0x0,%eax
  802b16:	e9 89 03 00 00       	jmp    802ea4 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802b1b:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1e:	83 e8 0a             	sub    $0xa,%eax
  802b21:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802b24:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b27:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802b2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b2d:	83 c0 0a             	add    $0xa,%eax
  802b30:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802b33:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802b3a:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b41:	eb 1e                	jmp    802b61 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802b43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b46:	ba 01 00 00 00       	mov    $0x1,%edx
  802b4b:	88 c1                	mov    %al,%cl
  802b4d:	d3 e2                	shl    %cl,%edx
  802b4f:	89 d0                	mov    %edx,%eax
  802b51:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802b54:	72 08                	jb     802b5e <realloc_block+0x80>
			needed_level=i;
  802b56:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b59:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802b5c:	eb 09                	jmp    802b67 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802b5e:	ff 45 f0             	incl   -0x10(%ebp)
  802b61:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b65:	7e dc                	jle    802b43 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802b67:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802b6b:	75 0a                	jne    802b77 <realloc_block+0x99>
  802b6d:	b8 00 00 00 00       	mov    $0x0,%eax
  802b72:	e9 2d 03 00 00       	jmp    802ea4 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802b77:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b7a:	8a 00                	mov    (%eax),%al
  802b7c:	0f b6 c0             	movzbl %al,%eax
  802b7f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b82:	0f 8c 0b 01 00 00    	jl     802c93 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802b88:	e9 ed 00 00 00       	jmp    802c7a <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802b8d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b90:	8a 00                	mov    (%eax),%al
  802b92:	0f b6 c0             	movzbl %al,%eax
  802b95:	48                   	dec    %eax
  802b96:	ba 01 00 00 00       	mov    $0x1,%edx
  802b9b:	88 c1                	mov    %al,%cl
  802b9d:	d3 e2                	shl    %cl,%edx
  802b9f:	89 d0                	mov    %edx,%eax
  802ba1:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802ba4:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802ba7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802baa:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802bad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bb0:	8a 00                	mov    (%eax),%al
  802bb2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bb5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bb8:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802bba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bbd:	8a 10                	mov    (%eax),%dl
  802bbf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc2:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802bc4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802bcb:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802bcf:	75 17                	jne    802be8 <realloc_block+0x10a>
  802bd1:	83 ec 04             	sub    $0x4,%esp
  802bd4:	68 dc 39 80 00       	push   $0x8039dc
  802bd9:	68 b4 00 00 00       	push   $0xb4
  802bde:	68 ff 39 80 00       	push   $0x8039ff
  802be3:	e8 00 03 00 00       	call   802ee8 <_panic>
  802be8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802beb:	8a 00                	mov    (%eax),%al
  802bed:	0f b6 c0             	movzbl %al,%eax
  802bf0:	c1 e0 04             	shl    $0x4,%eax
  802bf3:	05 60 40 80 00       	add    $0x804060,%eax
  802bf8:	8b 10                	mov    (%eax),%edx
  802bfa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bfd:	89 50 02             	mov    %edx,0x2(%eax)
  802c00:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c03:	8b 40 02             	mov    0x2(%eax),%eax
  802c06:	85 c0                	test   %eax,%eax
  802c08:	74 1a                	je     802c24 <realloc_block+0x146>
  802c0a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c0d:	8a 00                	mov    (%eax),%al
  802c0f:	0f b6 c0             	movzbl %al,%eax
  802c12:	c1 e0 04             	shl    $0x4,%eax
  802c15:	05 60 40 80 00       	add    $0x804060,%eax
  802c1a:	8b 00                	mov    (%eax),%eax
  802c1c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c1f:	89 50 06             	mov    %edx,0x6(%eax)
  802c22:	eb 16                	jmp    802c3a <realloc_block+0x15c>
  802c24:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c27:	8a 00                	mov    (%eax),%al
  802c29:	0f b6 c0             	movzbl %al,%eax
  802c2c:	c1 e0 04             	shl    $0x4,%eax
  802c2f:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802c35:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c38:	89 02                	mov    %eax,(%edx)
  802c3a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c3d:	8a 00                	mov    (%eax),%al
  802c3f:	0f b6 c0             	movzbl %al,%eax
  802c42:	c1 e0 04             	shl    $0x4,%eax
  802c45:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802c4b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c4e:	89 02                	mov    %eax,(%edx)
  802c50:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c53:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c5a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c5d:	8a 00                	mov    (%eax),%al
  802c5f:	0f b6 c0             	movzbl %al,%eax
  802c62:	89 c2                	mov    %eax,%edx
  802c64:	c1 e2 04             	shl    $0x4,%edx
  802c67:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802c6d:	8b 12                	mov    (%edx),%edx
  802c6f:	42                   	inc    %edx
  802c70:	c1 e0 04             	shl    $0x4,%eax
  802c73:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c78:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802c7a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c7d:	8a 00                	mov    (%eax),%al
  802c7f:	0f b6 c0             	movzbl %al,%eax
  802c82:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c85:	0f 8f 02 ff ff ff    	jg     802b8d <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c8e:	e9 11 02 00 00       	jmp    802ea4 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802c93:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c96:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802c99:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c9c:	8a 00                	mov    (%eax),%al
  802c9e:	0f b6 c0             	movzbl %al,%eax
  802ca1:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802ca4:	eb 42                	jmp    802ce8 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802ca6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ca9:	ba 01 00 00 00       	mov    $0x1,%edx
  802cae:	88 c1                	mov    %al,%cl
  802cb0:	d3 e2                	shl    %cl,%edx
  802cb2:	89 d0                	mov    %edx,%eax
  802cb4:	33 45 ec             	xor    -0x14(%ebp),%eax
  802cb7:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802cba:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802cbd:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802cc0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802cc3:	8a 40 01             	mov    0x1(%eax),%al
  802cc6:	3c 01                	cmp    $0x1,%al
  802cc8:	75 26                	jne    802cf0 <realloc_block+0x212>
  802cca:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ccd:	8a 00                	mov    (%eax),%al
  802ccf:	0f b6 c0             	movzbl %al,%eax
  802cd2:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802cd5:	75 19                	jne    802cf0 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802cd7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802cda:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802cdd:	73 06                	jae    802ce5 <realloc_block+0x207>
  802cdf:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ce2:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802ce5:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802ce8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ceb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802cee:	7c b6                	jl     802ca6 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802cf0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cf3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802cf6:	0f 85 56 01 00 00    	jne    802e52 <realloc_block+0x374>
		check_address=address;
  802cfc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cff:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802d02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d05:	8a 00                	mov    (%eax),%al
  802d07:	0f b6 c0             	movzbl %al,%eax
  802d0a:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802d0d:	e9 e4 00 00 00       	jmp    802df6 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d12:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d15:	ba 01 00 00 00       	mov    $0x1,%edx
  802d1a:	88 c1                	mov    %al,%cl
  802d1c:	d3 e2                	shl    %cl,%edx
  802d1e:	89 d0                	mov    %edx,%eax
  802d20:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d23:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d26:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d29:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d2c:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802d30:	75 17                	jne    802d49 <realloc_block+0x26b>
  802d32:	83 ec 04             	sub    $0x4,%esp
  802d35:	68 17 3a 80 00       	push   $0x803a17
  802d3a:	68 ca 00 00 00       	push   $0xca
  802d3f:	68 ff 39 80 00       	push   $0x8039ff
  802d44:	e8 9f 01 00 00       	call   802ee8 <_panic>
  802d49:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d4c:	8b 40 02             	mov    0x2(%eax),%eax
  802d4f:	85 c0                	test   %eax,%eax
  802d51:	74 11                	je     802d64 <realloc_block+0x286>
  802d53:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d56:	8b 40 02             	mov    0x2(%eax),%eax
  802d59:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d5c:	8b 52 06             	mov    0x6(%edx),%edx
  802d5f:	89 50 06             	mov    %edx,0x6(%eax)
  802d62:	eb 19                	jmp    802d7d <realloc_block+0x29f>
  802d64:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d67:	8a 00                	mov    (%eax),%al
  802d69:	0f b6 d0             	movzbl %al,%edx
  802d6c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d6f:	8b 40 06             	mov    0x6(%eax),%eax
  802d72:	c1 e2 04             	shl    $0x4,%edx
  802d75:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d7b:	89 02                	mov    %eax,(%edx)
  802d7d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d80:	8b 40 06             	mov    0x6(%eax),%eax
  802d83:	85 c0                	test   %eax,%eax
  802d85:	74 11                	je     802d98 <realloc_block+0x2ba>
  802d87:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d8a:	8b 40 06             	mov    0x6(%eax),%eax
  802d8d:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d90:	8b 52 02             	mov    0x2(%edx),%edx
  802d93:	89 50 02             	mov    %edx,0x2(%eax)
  802d96:	eb 19                	jmp    802db1 <realloc_block+0x2d3>
  802d98:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d9b:	8a 00                	mov    (%eax),%al
  802d9d:	0f b6 d0             	movzbl %al,%edx
  802da0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802da3:	8b 40 02             	mov    0x2(%eax),%eax
  802da6:	c1 e2 04             	shl    $0x4,%edx
  802da9:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802daf:	89 02                	mov    %eax,(%edx)
  802db1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802db4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dbb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dbe:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dc5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dc8:	8a 00                	mov    (%eax),%al
  802dca:	0f b6 c0             	movzbl %al,%eax
  802dcd:	89 c2                	mov    %eax,%edx
  802dcf:	c1 e2 04             	shl    $0x4,%edx
  802dd2:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802dd8:	8b 12                	mov    (%edx),%edx
  802dda:	4a                   	dec    %edx
  802ddb:	c1 e0 04             	shl    $0x4,%eax
  802dde:	05 6c 40 80 00       	add    $0x80406c,%eax
  802de3:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802de5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802de8:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802deb:	73 06                	jae    802df3 <realloc_block+0x315>
  802ded:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df0:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802df3:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802df6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802df9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802dfc:	0f 8c 10 ff ff ff    	jl     802d12 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802e02:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e05:	83 c0 0a             	add    $0xa,%eax
  802e08:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  802e0e:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802e11:	74 23                	je     802e36 <realloc_block+0x358>
  802e13:	83 ec 0c             	sub    $0xc,%esp
  802e16:	ff 75 08             	pushl  0x8(%ebp)
  802e19:	e8 bb f5 ff ff       	call   8023d9 <get_block_size>
  802e1e:	83 c4 10             	add    $0x10,%esp
  802e21:	83 e8 0a             	sub    $0xa,%eax
  802e24:	83 ec 04             	sub    $0x4,%esp
  802e27:	50                   	push   %eax
  802e28:	ff 75 08             	pushl  0x8(%ebp)
  802e2b:	ff 75 c0             	pushl  -0x40(%ebp)
  802e2e:	e8 c9 e2 ff ff       	call   8010fc <memmove>
  802e33:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802e36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e39:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802e3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e3f:	88 c2                	mov    %al,%dl
  802e41:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e44:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802e46:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e49:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802e4d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e50:	eb 52                	jmp    802ea4 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802e52:	83 ec 0c             	sub    $0xc,%esp
  802e55:	ff 75 0c             	pushl  0xc(%ebp)
  802e58:	e8 ac f5 ff ff       	call   802409 <alloc_block>
  802e5d:	83 c4 10             	add    $0x10,%esp
  802e60:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802e63:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802e67:	74 36                	je     802e9f <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e69:	83 ec 0c             	sub    $0xc,%esp
  802e6c:	ff 75 08             	pushl  0x8(%ebp)
  802e6f:	e8 65 f5 ff ff       	call   8023d9 <get_block_size>
  802e74:	83 c4 10             	add    $0x10,%esp
  802e77:	83 e8 0a             	sub    $0xa,%eax
  802e7a:	83 ec 04             	sub    $0x4,%esp
  802e7d:	50                   	push   %eax
  802e7e:	ff 75 08             	pushl  0x8(%ebp)
  802e81:	ff 75 b8             	pushl  -0x48(%ebp)
  802e84:	e8 fb e1 ff ff       	call   801084 <memcpy>
  802e89:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802e8c:	83 ec 0c             	sub    $0xc,%esp
  802e8f:	ff 75 08             	pushl  0x8(%ebp)
  802e92:	e8 28 fa ff ff       	call   8028bf <free_block>
  802e97:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802e9a:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802e9d:	eb 05                	jmp    802ea4 <realloc_block+0x3c6>
	}
	return NULL;
  802e9f:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802ea4:	c9                   	leave  
  802ea5:	c3                   	ret    

00802ea6 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802ea6:	55                   	push   %ebp
  802ea7:	89 e5                	mov    %esp,%ebp
  802ea9:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  802eac:	8b 45 08             	mov    0x8(%ebp),%eax
  802eaf:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802eb2:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802eb6:	83 ec 0c             	sub    $0xc,%esp
  802eb9:	50                   	push   %eax
  802eba:	e8 d4 f0 ff ff       	call   801f93 <sys_cputc>
  802ebf:	83 c4 10             	add    $0x10,%esp
}
  802ec2:	90                   	nop
  802ec3:	c9                   	leave  
  802ec4:	c3                   	ret    

00802ec5 <getchar>:


int
getchar(void)
{
  802ec5:	55                   	push   %ebp
  802ec6:	89 e5                	mov    %esp,%ebp
  802ec8:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  802ecb:	e8 62 ef ff ff       	call   801e32 <sys_cgetc>
  802ed0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802ed3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802ed7:	74 f2                	je     802ecb <getchar+0x6>
	return c;
  802ed9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802edc:	c9                   	leave  
  802edd:	c3                   	ret    

00802ede <iscons>:

int iscons(int fdnum)
{
  802ede:	55                   	push   %ebp
  802edf:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  802ee1:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802ee6:	5d                   	pop    %ebp
  802ee7:	c3                   	ret    

00802ee8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802ee8:	55                   	push   %ebp
  802ee9:	89 e5                	mov    %esp,%ebp
  802eeb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802eee:	8d 45 10             	lea    0x10(%ebp),%eax
  802ef1:	83 c0 04             	add    $0x4,%eax
  802ef4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802ef7:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802efc:	85 c0                	test   %eax,%eax
  802efe:	74 16                	je     802f16 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802f00:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802f05:	83 ec 08             	sub    $0x8,%esp
  802f08:	50                   	push   %eax
  802f09:	68 38 3a 80 00       	push   $0x803a38
  802f0e:	e8 ff d5 ff ff       	call   800512 <cprintf>
  802f13:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802f16:	a1 04 40 80 00       	mov    0x804004,%eax
  802f1b:	83 ec 0c             	sub    $0xc,%esp
  802f1e:	ff 75 0c             	pushl  0xc(%ebp)
  802f21:	ff 75 08             	pushl  0x8(%ebp)
  802f24:	50                   	push   %eax
  802f25:	68 40 3a 80 00       	push   $0x803a40
  802f2a:	6a 74                	push   $0x74
  802f2c:	e8 0e d6 ff ff       	call   80053f <cprintf_colored>
  802f31:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802f34:	8b 45 10             	mov    0x10(%ebp),%eax
  802f37:	83 ec 08             	sub    $0x8,%esp
  802f3a:	ff 75 f4             	pushl  -0xc(%ebp)
  802f3d:	50                   	push   %eax
  802f3e:	e8 60 d5 ff ff       	call   8004a3 <vcprintf>
  802f43:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802f46:	83 ec 08             	sub    $0x8,%esp
  802f49:	6a 00                	push   $0x0
  802f4b:	68 68 3a 80 00       	push   $0x803a68
  802f50:	e8 4e d5 ff ff       	call   8004a3 <vcprintf>
  802f55:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802f58:	e8 c7 d4 ff ff       	call   800424 <exit>

	// should not return here
	while (1) ;
  802f5d:	eb fe                	jmp    802f5d <_panic+0x75>

00802f5f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802f5f:	55                   	push   %ebp
  802f60:	89 e5                	mov    %esp,%ebp
  802f62:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802f65:	a1 20 40 80 00       	mov    0x804020,%eax
  802f6a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802f70:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f73:	39 c2                	cmp    %eax,%edx
  802f75:	74 14                	je     802f8b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802f77:	83 ec 04             	sub    $0x4,%esp
  802f7a:	68 6c 3a 80 00       	push   $0x803a6c
  802f7f:	6a 26                	push   $0x26
  802f81:	68 b8 3a 80 00       	push   $0x803ab8
  802f86:	e8 5d ff ff ff       	call   802ee8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802f8b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802f92:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802f99:	e9 c5 00 00 00       	jmp    803063 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802f9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fa1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  802fab:	01 d0                	add    %edx,%eax
  802fad:	8b 00                	mov    (%eax),%eax
  802faf:	85 c0                	test   %eax,%eax
  802fb1:	75 08                	jne    802fbb <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802fb3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802fb6:	e9 a5 00 00 00       	jmp    803060 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802fbb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802fc2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802fc9:	eb 69                	jmp    803034 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802fcb:	a1 20 40 80 00       	mov    0x804020,%eax
  802fd0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802fd6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802fd9:	89 d0                	mov    %edx,%eax
  802fdb:	01 c0                	add    %eax,%eax
  802fdd:	01 d0                	add    %edx,%eax
  802fdf:	c1 e0 03             	shl    $0x3,%eax
  802fe2:	01 c8                	add    %ecx,%eax
  802fe4:	8a 40 04             	mov    0x4(%eax),%al
  802fe7:	84 c0                	test   %al,%al
  802fe9:	75 46                	jne    803031 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802feb:	a1 20 40 80 00       	mov    0x804020,%eax
  802ff0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802ff6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802ff9:	89 d0                	mov    %edx,%eax
  802ffb:	01 c0                	add    %eax,%eax
  802ffd:	01 d0                	add    %edx,%eax
  802fff:	c1 e0 03             	shl    $0x3,%eax
  803002:	01 c8                	add    %ecx,%eax
  803004:	8b 00                	mov    (%eax),%eax
  803006:	89 45 dc             	mov    %eax,-0x24(%ebp)
  803009:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80300c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803011:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  803013:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803016:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80301d:	8b 45 08             	mov    0x8(%ebp),%eax
  803020:	01 c8                	add    %ecx,%eax
  803022:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803024:	39 c2                	cmp    %eax,%edx
  803026:	75 09                	jne    803031 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  803028:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80302f:	eb 15                	jmp    803046 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803031:	ff 45 e8             	incl   -0x18(%ebp)
  803034:	a1 20 40 80 00       	mov    0x804020,%eax
  803039:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80303f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803042:	39 c2                	cmp    %eax,%edx
  803044:	77 85                	ja     802fcb <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803046:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80304a:	75 14                	jne    803060 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80304c:	83 ec 04             	sub    $0x4,%esp
  80304f:	68 c4 3a 80 00       	push   $0x803ac4
  803054:	6a 3a                	push   $0x3a
  803056:	68 b8 3a 80 00       	push   $0x803ab8
  80305b:	e8 88 fe ff ff       	call   802ee8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  803060:	ff 45 f0             	incl   -0x10(%ebp)
  803063:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803066:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803069:	0f 8c 2f ff ff ff    	jl     802f9e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80306f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803076:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80307d:	eb 26                	jmp    8030a5 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80307f:	a1 20 40 80 00       	mov    0x804020,%eax
  803084:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80308a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80308d:	89 d0                	mov    %edx,%eax
  80308f:	01 c0                	add    %eax,%eax
  803091:	01 d0                	add    %edx,%eax
  803093:	c1 e0 03             	shl    $0x3,%eax
  803096:	01 c8                	add    %ecx,%eax
  803098:	8a 40 04             	mov    0x4(%eax),%al
  80309b:	3c 01                	cmp    $0x1,%al
  80309d:	75 03                	jne    8030a2 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80309f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030a2:	ff 45 e0             	incl   -0x20(%ebp)
  8030a5:	a1 20 40 80 00       	mov    0x804020,%eax
  8030aa:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8030b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030b3:	39 c2                	cmp    %eax,%edx
  8030b5:	77 c8                	ja     80307f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8030b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030ba:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8030bd:	74 14                	je     8030d3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8030bf:	83 ec 04             	sub    $0x4,%esp
  8030c2:	68 18 3b 80 00       	push   $0x803b18
  8030c7:	6a 44                	push   $0x44
  8030c9:	68 b8 3a 80 00       	push   $0x803ab8
  8030ce:	e8 15 fe ff ff       	call   802ee8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8030d3:	90                   	nop
  8030d4:	c9                   	leave  
  8030d5:	c3                   	ret    
  8030d6:	66 90                	xchg   %ax,%ax

008030d8 <__udivdi3>:
  8030d8:	55                   	push   %ebp
  8030d9:	57                   	push   %edi
  8030da:	56                   	push   %esi
  8030db:	53                   	push   %ebx
  8030dc:	83 ec 1c             	sub    $0x1c,%esp
  8030df:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8030e3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8030e7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030eb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8030ef:	89 ca                	mov    %ecx,%edx
  8030f1:	89 f8                	mov    %edi,%eax
  8030f3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8030f7:	85 f6                	test   %esi,%esi
  8030f9:	75 2d                	jne    803128 <__udivdi3+0x50>
  8030fb:	39 cf                	cmp    %ecx,%edi
  8030fd:	77 65                	ja     803164 <__udivdi3+0x8c>
  8030ff:	89 fd                	mov    %edi,%ebp
  803101:	85 ff                	test   %edi,%edi
  803103:	75 0b                	jne    803110 <__udivdi3+0x38>
  803105:	b8 01 00 00 00       	mov    $0x1,%eax
  80310a:	31 d2                	xor    %edx,%edx
  80310c:	f7 f7                	div    %edi
  80310e:	89 c5                	mov    %eax,%ebp
  803110:	31 d2                	xor    %edx,%edx
  803112:	89 c8                	mov    %ecx,%eax
  803114:	f7 f5                	div    %ebp
  803116:	89 c1                	mov    %eax,%ecx
  803118:	89 d8                	mov    %ebx,%eax
  80311a:	f7 f5                	div    %ebp
  80311c:	89 cf                	mov    %ecx,%edi
  80311e:	89 fa                	mov    %edi,%edx
  803120:	83 c4 1c             	add    $0x1c,%esp
  803123:	5b                   	pop    %ebx
  803124:	5e                   	pop    %esi
  803125:	5f                   	pop    %edi
  803126:	5d                   	pop    %ebp
  803127:	c3                   	ret    
  803128:	39 ce                	cmp    %ecx,%esi
  80312a:	77 28                	ja     803154 <__udivdi3+0x7c>
  80312c:	0f bd fe             	bsr    %esi,%edi
  80312f:	83 f7 1f             	xor    $0x1f,%edi
  803132:	75 40                	jne    803174 <__udivdi3+0x9c>
  803134:	39 ce                	cmp    %ecx,%esi
  803136:	72 0a                	jb     803142 <__udivdi3+0x6a>
  803138:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80313c:	0f 87 9e 00 00 00    	ja     8031e0 <__udivdi3+0x108>
  803142:	b8 01 00 00 00       	mov    $0x1,%eax
  803147:	89 fa                	mov    %edi,%edx
  803149:	83 c4 1c             	add    $0x1c,%esp
  80314c:	5b                   	pop    %ebx
  80314d:	5e                   	pop    %esi
  80314e:	5f                   	pop    %edi
  80314f:	5d                   	pop    %ebp
  803150:	c3                   	ret    
  803151:	8d 76 00             	lea    0x0(%esi),%esi
  803154:	31 ff                	xor    %edi,%edi
  803156:	31 c0                	xor    %eax,%eax
  803158:	89 fa                	mov    %edi,%edx
  80315a:	83 c4 1c             	add    $0x1c,%esp
  80315d:	5b                   	pop    %ebx
  80315e:	5e                   	pop    %esi
  80315f:	5f                   	pop    %edi
  803160:	5d                   	pop    %ebp
  803161:	c3                   	ret    
  803162:	66 90                	xchg   %ax,%ax
  803164:	89 d8                	mov    %ebx,%eax
  803166:	f7 f7                	div    %edi
  803168:	31 ff                	xor    %edi,%edi
  80316a:	89 fa                	mov    %edi,%edx
  80316c:	83 c4 1c             	add    $0x1c,%esp
  80316f:	5b                   	pop    %ebx
  803170:	5e                   	pop    %esi
  803171:	5f                   	pop    %edi
  803172:	5d                   	pop    %ebp
  803173:	c3                   	ret    
  803174:	bd 20 00 00 00       	mov    $0x20,%ebp
  803179:	89 eb                	mov    %ebp,%ebx
  80317b:	29 fb                	sub    %edi,%ebx
  80317d:	89 f9                	mov    %edi,%ecx
  80317f:	d3 e6                	shl    %cl,%esi
  803181:	89 c5                	mov    %eax,%ebp
  803183:	88 d9                	mov    %bl,%cl
  803185:	d3 ed                	shr    %cl,%ebp
  803187:	89 e9                	mov    %ebp,%ecx
  803189:	09 f1                	or     %esi,%ecx
  80318b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80318f:	89 f9                	mov    %edi,%ecx
  803191:	d3 e0                	shl    %cl,%eax
  803193:	89 c5                	mov    %eax,%ebp
  803195:	89 d6                	mov    %edx,%esi
  803197:	88 d9                	mov    %bl,%cl
  803199:	d3 ee                	shr    %cl,%esi
  80319b:	89 f9                	mov    %edi,%ecx
  80319d:	d3 e2                	shl    %cl,%edx
  80319f:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031a3:	88 d9                	mov    %bl,%cl
  8031a5:	d3 e8                	shr    %cl,%eax
  8031a7:	09 c2                	or     %eax,%edx
  8031a9:	89 d0                	mov    %edx,%eax
  8031ab:	89 f2                	mov    %esi,%edx
  8031ad:	f7 74 24 0c          	divl   0xc(%esp)
  8031b1:	89 d6                	mov    %edx,%esi
  8031b3:	89 c3                	mov    %eax,%ebx
  8031b5:	f7 e5                	mul    %ebp
  8031b7:	39 d6                	cmp    %edx,%esi
  8031b9:	72 19                	jb     8031d4 <__udivdi3+0xfc>
  8031bb:	74 0b                	je     8031c8 <__udivdi3+0xf0>
  8031bd:	89 d8                	mov    %ebx,%eax
  8031bf:	31 ff                	xor    %edi,%edi
  8031c1:	e9 58 ff ff ff       	jmp    80311e <__udivdi3+0x46>
  8031c6:	66 90                	xchg   %ax,%ax
  8031c8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8031cc:	89 f9                	mov    %edi,%ecx
  8031ce:	d3 e2                	shl    %cl,%edx
  8031d0:	39 c2                	cmp    %eax,%edx
  8031d2:	73 e9                	jae    8031bd <__udivdi3+0xe5>
  8031d4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8031d7:	31 ff                	xor    %edi,%edi
  8031d9:	e9 40 ff ff ff       	jmp    80311e <__udivdi3+0x46>
  8031de:	66 90                	xchg   %ax,%ax
  8031e0:	31 c0                	xor    %eax,%eax
  8031e2:	e9 37 ff ff ff       	jmp    80311e <__udivdi3+0x46>
  8031e7:	90                   	nop

008031e8 <__umoddi3>:
  8031e8:	55                   	push   %ebp
  8031e9:	57                   	push   %edi
  8031ea:	56                   	push   %esi
  8031eb:	53                   	push   %ebx
  8031ec:	83 ec 1c             	sub    $0x1c,%esp
  8031ef:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8031f3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8031f7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8031fb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8031ff:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803203:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803207:	89 f3                	mov    %esi,%ebx
  803209:	89 fa                	mov    %edi,%edx
  80320b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80320f:	89 34 24             	mov    %esi,(%esp)
  803212:	85 c0                	test   %eax,%eax
  803214:	75 1a                	jne    803230 <__umoddi3+0x48>
  803216:	39 f7                	cmp    %esi,%edi
  803218:	0f 86 a2 00 00 00    	jbe    8032c0 <__umoddi3+0xd8>
  80321e:	89 c8                	mov    %ecx,%eax
  803220:	89 f2                	mov    %esi,%edx
  803222:	f7 f7                	div    %edi
  803224:	89 d0                	mov    %edx,%eax
  803226:	31 d2                	xor    %edx,%edx
  803228:	83 c4 1c             	add    $0x1c,%esp
  80322b:	5b                   	pop    %ebx
  80322c:	5e                   	pop    %esi
  80322d:	5f                   	pop    %edi
  80322e:	5d                   	pop    %ebp
  80322f:	c3                   	ret    
  803230:	39 f0                	cmp    %esi,%eax
  803232:	0f 87 ac 00 00 00    	ja     8032e4 <__umoddi3+0xfc>
  803238:	0f bd e8             	bsr    %eax,%ebp
  80323b:	83 f5 1f             	xor    $0x1f,%ebp
  80323e:	0f 84 ac 00 00 00    	je     8032f0 <__umoddi3+0x108>
  803244:	bf 20 00 00 00       	mov    $0x20,%edi
  803249:	29 ef                	sub    %ebp,%edi
  80324b:	89 fe                	mov    %edi,%esi
  80324d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803251:	89 e9                	mov    %ebp,%ecx
  803253:	d3 e0                	shl    %cl,%eax
  803255:	89 d7                	mov    %edx,%edi
  803257:	89 f1                	mov    %esi,%ecx
  803259:	d3 ef                	shr    %cl,%edi
  80325b:	09 c7                	or     %eax,%edi
  80325d:	89 e9                	mov    %ebp,%ecx
  80325f:	d3 e2                	shl    %cl,%edx
  803261:	89 14 24             	mov    %edx,(%esp)
  803264:	89 d8                	mov    %ebx,%eax
  803266:	d3 e0                	shl    %cl,%eax
  803268:	89 c2                	mov    %eax,%edx
  80326a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80326e:	d3 e0                	shl    %cl,%eax
  803270:	89 44 24 04          	mov    %eax,0x4(%esp)
  803274:	8b 44 24 08          	mov    0x8(%esp),%eax
  803278:	89 f1                	mov    %esi,%ecx
  80327a:	d3 e8                	shr    %cl,%eax
  80327c:	09 d0                	or     %edx,%eax
  80327e:	d3 eb                	shr    %cl,%ebx
  803280:	89 da                	mov    %ebx,%edx
  803282:	f7 f7                	div    %edi
  803284:	89 d3                	mov    %edx,%ebx
  803286:	f7 24 24             	mull   (%esp)
  803289:	89 c6                	mov    %eax,%esi
  80328b:	89 d1                	mov    %edx,%ecx
  80328d:	39 d3                	cmp    %edx,%ebx
  80328f:	0f 82 87 00 00 00    	jb     80331c <__umoddi3+0x134>
  803295:	0f 84 91 00 00 00    	je     80332c <__umoddi3+0x144>
  80329b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80329f:	29 f2                	sub    %esi,%edx
  8032a1:	19 cb                	sbb    %ecx,%ebx
  8032a3:	89 d8                	mov    %ebx,%eax
  8032a5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8032a9:	d3 e0                	shl    %cl,%eax
  8032ab:	89 e9                	mov    %ebp,%ecx
  8032ad:	d3 ea                	shr    %cl,%edx
  8032af:	09 d0                	or     %edx,%eax
  8032b1:	89 e9                	mov    %ebp,%ecx
  8032b3:	d3 eb                	shr    %cl,%ebx
  8032b5:	89 da                	mov    %ebx,%edx
  8032b7:	83 c4 1c             	add    $0x1c,%esp
  8032ba:	5b                   	pop    %ebx
  8032bb:	5e                   	pop    %esi
  8032bc:	5f                   	pop    %edi
  8032bd:	5d                   	pop    %ebp
  8032be:	c3                   	ret    
  8032bf:	90                   	nop
  8032c0:	89 fd                	mov    %edi,%ebp
  8032c2:	85 ff                	test   %edi,%edi
  8032c4:	75 0b                	jne    8032d1 <__umoddi3+0xe9>
  8032c6:	b8 01 00 00 00       	mov    $0x1,%eax
  8032cb:	31 d2                	xor    %edx,%edx
  8032cd:	f7 f7                	div    %edi
  8032cf:	89 c5                	mov    %eax,%ebp
  8032d1:	89 f0                	mov    %esi,%eax
  8032d3:	31 d2                	xor    %edx,%edx
  8032d5:	f7 f5                	div    %ebp
  8032d7:	89 c8                	mov    %ecx,%eax
  8032d9:	f7 f5                	div    %ebp
  8032db:	89 d0                	mov    %edx,%eax
  8032dd:	e9 44 ff ff ff       	jmp    803226 <__umoddi3+0x3e>
  8032e2:	66 90                	xchg   %ax,%ax
  8032e4:	89 c8                	mov    %ecx,%eax
  8032e6:	89 f2                	mov    %esi,%edx
  8032e8:	83 c4 1c             	add    $0x1c,%esp
  8032eb:	5b                   	pop    %ebx
  8032ec:	5e                   	pop    %esi
  8032ed:	5f                   	pop    %edi
  8032ee:	5d                   	pop    %ebp
  8032ef:	c3                   	ret    
  8032f0:	3b 04 24             	cmp    (%esp),%eax
  8032f3:	72 06                	jb     8032fb <__umoddi3+0x113>
  8032f5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8032f9:	77 0f                	ja     80330a <__umoddi3+0x122>
  8032fb:	89 f2                	mov    %esi,%edx
  8032fd:	29 f9                	sub    %edi,%ecx
  8032ff:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803303:	89 14 24             	mov    %edx,(%esp)
  803306:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80330a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80330e:	8b 14 24             	mov    (%esp),%edx
  803311:	83 c4 1c             	add    $0x1c,%esp
  803314:	5b                   	pop    %ebx
  803315:	5e                   	pop    %esi
  803316:	5f                   	pop    %edi
  803317:	5d                   	pop    %ebp
  803318:	c3                   	ret    
  803319:	8d 76 00             	lea    0x0(%esi),%esi
  80331c:	2b 04 24             	sub    (%esp),%eax
  80331f:	19 fa                	sbb    %edi,%edx
  803321:	89 d1                	mov    %edx,%ecx
  803323:	89 c6                	mov    %eax,%esi
  803325:	e9 71 ff ff ff       	jmp    80329b <__umoddi3+0xb3>
  80332a:	66 90                	xchg   %ax,%ax
  80332c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803330:	72 ea                	jb     80331c <__umoddi3+0x134>
  803332:	89 d9                	mov    %ebx,%ecx
  803334:	e9 62 ff ff ff       	jmp    80329b <__umoddi3+0xb3>
