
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
  800052:	68 00 33 80 00       	push   $0x803300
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
  8000db:	e8 72 19 00 00       	call   801a52 <free>
  8000e0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000e3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000e6:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e9:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ec:	68 1e 33 80 00       	push   $0x80331e
  8000f1:	e8 8e 04 00 00       	call   800584 <atomic_cprintf>
  8000f6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000f9:	e8 c9 20 00 00       	call   8021c7 <inctst>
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
  8001c1:	e8 f9 1e 00 00       	call   8020bf <sys_getenvindex>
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
  800232:	bb af 34 80 00       	mov    $0x8034af,%ebx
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
  80026a:	e8 50 20 00 00       	call   8022bf <sys_utilities>
  80026f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800272:	e8 d0 1b 00 00       	call   801e47 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800277:	83 ec 0c             	sub    $0xc,%esp
  80027a:	68 4c 33 80 00       	push   $0x80334c
  80027f:	e8 8e 02 00 00       	call   800512 <cprintf>
  800284:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800287:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80028a:	85 c0                	test   %eax,%eax
  80028c:	74 58                	je     8002e6 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80028e:	e8 4a 20 00 00       	call   8022dd <sys_get_optimal_num_faults>
  800293:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800296:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80029c:	bb 13 35 80 00       	mov    $0x803513,%ebx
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
  8002c9:	e8 f1 1f 00 00       	call   8022bf <sys_utilities>
  8002ce:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002d1:	83 ec 08             	sub    $0x8,%esp
  8002d4:	ff 75 dc             	pushl  -0x24(%ebp)
  8002d7:	68 74 33 80 00       	push   $0x803374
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
  800301:	68 98 33 80 00       	push   $0x803398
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
  800332:	68 c4 33 80 00       	push   $0x8033c4
  800337:	e8 d6 01 00 00       	call   800512 <cprintf>
  80033c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80033f:	a1 20 40 80 00       	mov    0x804020,%eax
  800344:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80034a:	83 ec 08             	sub    $0x8,%esp
  80034d:	50                   	push   %eax
  80034e:	68 21 34 80 00       	push   $0x803421
  800353:	e8 ba 01 00 00       	call   800512 <cprintf>
  800358:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80035b:	83 ec 0c             	sub    $0xc,%esp
  80035e:	68 3a 34 80 00       	push   $0x80343a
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
  80038d:	68 56 34 80 00       	push   $0x803456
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
  8003a6:	68 65 34 80 00       	push   $0x803465
  8003ab:	e8 62 01 00 00       	call   800512 <cprintf>
  8003b0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b8:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	50                   	push   %eax
  8003c2:	68 6c 34 80 00       	push   $0x80346c
  8003c7:	e8 46 01 00 00       	call   800512 <cprintf>
  8003cc:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8003cf:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d4:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8003da:	83 ec 08             	sub    $0x8,%esp
  8003dd:	50                   	push   %eax
  8003de:	68 8c 34 80 00       	push   $0x80348c
  8003e3:	e8 2a 01 00 00       	call   800512 <cprintf>
  8003e8:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003eb:	83 ec 0c             	sub    $0xc,%esp
  8003ee:	68 4c 33 80 00       	push   $0x80334c
  8003f3:	e8 1a 01 00 00       	call   800512 <cprintf>
  8003f8:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003fb:	e8 61 1a 00 00       	call   801e61 <sys_unlock_cons>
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
  800419:	e8 6d 1c 00 00       	call   80208b <sys_destroy_env>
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
  80042a:	e8 c2 1c 00 00       	call   8020f1 <sys_exit_env>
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
  80047d:	e8 81 19 00 00       	call   801e03 <sys_cputs>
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
  8004fb:	e8 03 19 00 00       	call   801e03 <sys_cputs>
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
  80058a:	e8 b8 18 00 00       	call   801e47 <sys_lock_cons>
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
  8005aa:	e8 b2 18 00 00       	call   801e61 <sys_unlock_cons>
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
  8005f4:	e8 8b 2a 00 00       	call   803084 <__udivdi3>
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
  800644:	e8 4b 2b 00 00       	call   803194 <__umoddi3>
  800649:	83 c4 10             	add    $0x10,%esp
  80064c:	05 94 37 80 00       	add    $0x803794,%eax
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
  80079f:	8b 04 85 b8 37 80 00 	mov    0x8037b8(,%eax,4),%eax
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
  800880:	8b 34 9d 00 36 80 00 	mov    0x803600(,%ebx,4),%esi
  800887:	85 f6                	test   %esi,%esi
  800889:	75 19                	jne    8008a4 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80088b:	53                   	push   %ebx
  80088c:	68 a5 37 80 00       	push   $0x8037a5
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
  8008a5:	68 ae 37 80 00       	push   $0x8037ae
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
  8008d2:	be b1 37 80 00       	mov    $0x8037b1,%esi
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
  800bfd:	68 28 39 80 00       	push   $0x803928
  800c02:	e8 0b f9 ff ff       	call   800512 <cprintf>
  800c07:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800c0a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800c11:	83 ec 0c             	sub    $0xc,%esp
  800c14:	6a 00                	push   $0x0
  800c16:	e8 71 22 00 00       	call   802e8c <iscons>
  800c1b:	83 c4 10             	add    $0x10,%esp
  800c1e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800c21:	e8 4d 22 00 00       	call   802e73 <getchar>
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
  800c3f:	68 2b 39 80 00       	push   $0x80392b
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
  800c6c:	e8 e3 21 00 00       	call   802e54 <cputchar>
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
  800ca3:	e8 ac 21 00 00       	call   802e54 <cputchar>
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
  800ccc:	e8 83 21 00 00       	call   802e54 <cputchar>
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
  800cf0:	e8 52 11 00 00       	call   801e47 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cf5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cf9:	74 13                	je     800d0e <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cfb:	83 ec 08             	sub    $0x8,%esp
  800cfe:	ff 75 08             	pushl  0x8(%ebp)
  800d01:	68 28 39 80 00       	push   $0x803928
  800d06:	e8 07 f8 ff ff       	call   800512 <cprintf>
  800d0b:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800d0e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800d15:	83 ec 0c             	sub    $0xc,%esp
  800d18:	6a 00                	push   $0x0
  800d1a:	e8 6d 21 00 00       	call   802e8c <iscons>
  800d1f:	83 c4 10             	add    $0x10,%esp
  800d22:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800d25:	e8 49 21 00 00       	call   802e73 <getchar>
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
  800d43:	68 2b 39 80 00       	push   $0x80392b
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
  800d70:	e8 df 20 00 00       	call   802e54 <cputchar>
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
  800da7:	e8 a8 20 00 00       	call   802e54 <cputchar>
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
  800dd0:	e8 7f 20 00 00       	call   802e54 <cputchar>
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
  800deb:	e8 71 10 00 00       	call   801e61 <sys_unlock_cons>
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
  80160e:	e8 38 0d 00 00       	call   80234b <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801613:	e8 e2 0b 00 00       	call   8021fa <sys_get_uheap_strategy>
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
  801801:	e8 4c 02 00 00       	call   801a52 <free>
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
  801822:	e9 29 02 00 00       	jmp    801a50 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801827:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80182e:	77 13                	ja     801843 <malloc+0x37>
  801830:	83 ec 0c             	sub    $0xc,%esp
  801833:	ff 75 08             	pushl  0x8(%ebp)
  801836:	e8 ca 0b 00 00       	call   802405 <alloc_block>
  80183b:	83 c4 10             	add    $0x10,%esp
  80183e:	e9 0d 02 00 00       	jmp    801a50 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801843:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80184a:	76 0a                	jbe    801856 <malloc+0x4a>
  80184c:	b8 00 00 00 00       	mov    $0x0,%eax
  801851:	e9 fa 01 00 00       	jmp    801a50 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801856:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80185d:	8b 55 08             	mov    0x8(%ebp),%edx
  801860:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801863:	01 d0                	add    %edx,%eax
  801865:	48                   	dec    %eax
  801866:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801869:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80186c:	ba 00 00 00 00       	mov    $0x0,%edx
  801871:	f7 75 ec             	divl   -0x14(%ebp)
  801874:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801877:	29 d0                	sub    %edx,%eax
  801879:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80187c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801883:	a1 08 40 80 00       	mov    0x804008,%eax
  801888:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80188b:	eb 4b                	jmp    8018d8 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80188d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801890:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801897:	3b 45 08             	cmp    0x8(%ebp),%eax
  80189a:	75 08                	jne    8018a4 <malloc+0x98>
			mx = cur;
  80189c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80189f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8018a2:	eb 3d                	jmp    8018e1 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8018a4:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018ab:	74 18                	je     8018c5 <malloc+0xb9>
  8018ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b0:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8018b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ba:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018c1:	39 c2                	cmp    %eax,%edx
  8018c3:	73 06                	jae    8018cb <malloc+0xbf>
  8018c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8018cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ce:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018d8:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8018df:	75 ac                	jne    80188d <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018e1:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018e8:	0f 84 a3 00 00 00    	je     801991 <malloc+0x185>
  8018ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f1:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018f8:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018fb:	0f 86 90 00 00 00    	jbe    801991 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801901:	83 ec 0c             	sub    $0xc,%esp
  801904:	ff 75 f0             	pushl  -0x10(%ebp)
  801907:	e8 51 fd ff ff       	call   80165d <ugetaddr>
  80190c:	83 c4 10             	add    $0x10,%esp
  80190f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801912:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801915:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80191c:	2b 45 08             	sub    0x8(%ebp),%eax
  80191f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801922:	8b 45 08             	mov    0x8(%ebp),%eax
  801925:	c1 e8 0c             	shr    $0xc,%eax
  801928:	89 c2                	mov    %eax,%edx
  80192a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80192d:	01 d0                	add    %edx,%eax
  80192f:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801932:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801935:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80193c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80193f:	83 ec 0c             	sub    $0xc,%esp
  801942:	ff 75 f0             	pushl  -0x10(%ebp)
  801945:	e8 23 fd ff ff       	call   80166d <uremgap>
  80194a:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80194d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801950:	8b 55 08             	mov    0x8(%ebp),%edx
  801953:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  80195a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80195d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801960:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  801967:	83 ec 08             	sub    $0x8,%esp
  80196a:	ff 75 dc             	pushl  -0x24(%ebp)
  80196d:	ff 75 d8             	pushl  -0x28(%ebp)
  801970:	e8 94 fd ff ff       	call   801709 <uaddgap>
  801975:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801978:	83 ec 08             	sub    $0x8,%esp
  80197b:	ff 75 08             	pushl  0x8(%ebp)
  80197e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801981:	e8 a9 09 00 00       	call   80232f <sys_allocate_user_mem>
  801986:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801989:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80198c:	e9 bf 00 00 00       	jmp    801a50 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801991:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801998:	74 51                	je     8019eb <malloc+0x1df>
  80199a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80199d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8019a4:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019a7:	75 42                	jne    8019eb <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8019a9:	83 ec 0c             	sub    $0xc,%esp
  8019ac:	ff 75 f0             	pushl  -0x10(%ebp)
  8019af:	e8 a9 fc ff ff       	call   80165d <ugetaddr>
  8019b4:	83 c4 10             	add    $0x10,%esp
  8019b7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8019ba:	83 ec 0c             	sub    $0xc,%esp
  8019bd:	ff 75 f0             	pushl  -0x10(%ebp)
  8019c0:	e8 a8 fc ff ff       	call   80166d <uremgap>
  8019c5:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8019c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8019ce:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8019d5:	83 ec 08             	sub    $0x8,%esp
  8019d8:	ff 75 08             	pushl  0x8(%ebp)
  8019db:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019de:	e8 4c 09 00 00       	call   80232f <sys_allocate_user_mem>
  8019e3:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019e6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019e9:	eb 65                	jmp    801a50 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8019eb:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019f0:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019f5:	29 c2                	sub    %eax,%edx
  8019f7:	89 d0                	mov    %edx,%eax
  8019f9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019fc:	73 07                	jae    801a05 <malloc+0x1f9>
  8019fe:	b8 00 00 00 00       	mov    $0x0,%eax
  801a03:	eb 4b                	jmp    801a50 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801a05:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a0a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801a0d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a10:	83 ec 0c             	sub    $0xc,%esp
  801a13:	50                   	push   %eax
  801a14:	e8 25 fc ff ff       	call   80163e <ugetindex>
  801a19:	83 c4 10             	add    $0x10,%esp
  801a1c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801a1f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a22:	8b 55 08             	mov    0x8(%ebp),%edx
  801a25:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801a2c:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801a32:	8b 45 08             	mov    0x8(%ebp),%eax
  801a35:	01 d0                	add    %edx,%eax
  801a37:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801a3c:	83 ec 08             	sub    $0x8,%esp
  801a3f:	ff 75 08             	pushl  0x8(%ebp)
  801a42:	ff 75 d0             	pushl  -0x30(%ebp)
  801a45:	e8 e5 08 00 00       	call   80232f <sys_allocate_user_mem>
  801a4a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a4d:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a50:	c9                   	leave  
  801a51:	c3                   	ret    

00801a52 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a52:	55                   	push   %ebp
  801a53:	89 e5                	mov    %esp,%ebp
  801a55:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a58:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a61:	85 c0                	test   %eax,%eax
  801a63:	0f 89 fd 01 00 00    	jns    801c66 <free+0x214>
  801a69:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a6e:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a71:	0f 83 ef 01 00 00    	jae    801c66 <free+0x214>
  801a77:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a7b:	0f 84 e5 01 00 00    	je     801c66 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a84:	50                   	push   %eax
  801a85:	e8 b4 fb ff ff       	call   80163e <ugetindex>
  801a8a:	83 c4 04             	add    $0x4,%esp
  801a8d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a90:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a93:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801a9a:	85 c0                	test   %eax,%eax
  801a9c:	74 13                	je     801ab1 <free+0x5f>
		free_block(virtual_address);
  801a9e:	83 ec 0c             	sub    $0xc,%esp
  801aa1:	ff 75 08             	pushl  0x8(%ebp)
  801aa4:	e8 12 0e 00 00       	call   8028bb <free_block>
  801aa9:	83 c4 10             	add    $0x10,%esp
		return;
  801aac:	e9 b9 01 00 00       	jmp    801c6a <free+0x218>
	}
	uint32 size = usz[index];
  801ab1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ab4:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801abb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801abe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ac1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801ac4:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801acb:	a1 08 40 80 00       	mov    0x804008,%eax
  801ad0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ad3:	eb 1b                	jmp    801af0 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ad5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ad8:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801adb:	73 1e                	jae    801afb <free+0xa9>
  801add:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ae0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ae3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ae6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801aed:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801af0:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801af7:	75 dc                	jne    801ad5 <free+0x83>
  801af9:	eb 01                	jmp    801afc <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801afb:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801afc:	83 ec 08             	sub    $0x8,%esp
  801aff:	ff 75 e0             	pushl  -0x20(%ebp)
  801b02:	ff 75 f0             	pushl  -0x10(%ebp)
  801b05:	e8 ff fb ff ff       	call   801709 <uaddgap>
  801b0a:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801b0d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b10:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b17:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801b1a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b1d:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801b24:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801b27:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801b2e:	74 55                	je     801b85 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801b30:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b33:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b3a:	c1 e8 0c             	shr    $0xc,%eax
  801b3d:	89 c2                	mov    %eax,%edx
  801b3f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b42:	01 d0                	add    %edx,%eax
  801b44:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b47:	75 3c                	jne    801b85 <free+0x133>
			usz[cur] += usz[nxt];
  801b49:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b4c:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b53:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b56:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b5d:	01 c2                	add    %eax,%edx
  801b5f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b62:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801b69:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b6c:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b73:	00 00 00 00 
			uremgap(nxt);
  801b77:	83 ec 0c             	sub    $0xc,%esp
  801b7a:	ff 75 dc             	pushl  -0x24(%ebp)
  801b7d:	e8 eb fa ff ff       	call   80166d <uremgap>
  801b82:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b85:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b8c:	74 5b                	je     801be9 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b8e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b91:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b98:	c1 e8 0c             	shr    $0xc,%eax
  801b9b:	89 c2                	mov    %eax,%edx
  801b9d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ba0:	01 d0                	add    %edx,%eax
  801ba2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801ba5:	75 42                	jne    801be9 <free+0x197>
			usz[prv] += usz[cur];
  801ba7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801baa:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801bb1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bb4:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bbb:	01 c2                	add    %eax,%edx
  801bbd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bc0:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801bc7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bca:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bd1:	00 00 00 00 
			uremgap(cur);
  801bd5:	83 ec 0c             	sub    $0xc,%esp
  801bd8:	ff 75 e0             	pushl  -0x20(%ebp)
  801bdb:	e8 8d fa ff ff       	call   80166d <uremgap>
  801be0:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801be3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801be6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801be9:	83 ec 08             	sub    $0x8,%esp
  801bec:	ff 75 e4             	pushl  -0x1c(%ebp)
  801bef:	ff 75 ec             	pushl  -0x14(%ebp)
  801bf2:	e8 1c 07 00 00       	call   802313 <sys_free_user_mem>
  801bf7:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bfa:	eb 5c                	jmp    801c58 <free+0x206>
		uint32 tmp = ULastGap;
  801bfc:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c01:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c04:	83 ec 0c             	sub    $0xc,%esp
  801c07:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c0a:	e8 4e fa ff ff       	call   80165d <ugetaddr>
  801c0f:	83 c4 10             	add    $0x10,%esp
  801c12:	89 c2                	mov    %eax,%edx
  801c14:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c17:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801c1e:	01 c2                	add    %eax,%edx
  801c20:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801c25:	39 c2                	cmp    %eax,%edx
  801c27:	75 40                	jne    801c69 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801c29:	83 ec 0c             	sub    $0xc,%esp
  801c2c:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c2f:	e8 29 fa ff ff       	call   80165d <ugetaddr>
  801c34:	83 c4 10             	add    $0x10,%esp
  801c37:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801c3c:	83 ec 0c             	sub    $0xc,%esp
  801c3f:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c42:	e8 26 fa ff ff       	call   80166d <uremgap>
  801c47:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c4a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c4d:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c54:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c58:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c5d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c62:	75 98                	jne    801bfc <free+0x1aa>
  801c64:	eb 04                	jmp    801c6a <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c66:	90                   	nop
  801c67:	eb 01                	jmp    801c6a <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c69:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c6a:	c9                   	leave  
  801c6b:	c3                   	ret    

00801c6c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c6c:	55                   	push   %ebp
  801c6d:	89 e5                	mov    %esp,%ebp
  801c6f:	83 ec 38             	sub    $0x38,%esp
  801c72:	8b 45 10             	mov    0x10(%ebp),%eax
  801c75:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c78:	e8 82 f9 ff ff       	call   8015ff <uheap_init>
	if (size == 0) return NULL ;
  801c7d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c81:	75 0a                	jne    801c8d <smalloc+0x21>
  801c83:	b8 00 00 00 00       	mov    $0x0,%eax
  801c88:	e9 87 00 00 00       	jmp    801d14 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c8d:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c94:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c9a:	01 d0                	add    %edx,%eax
  801c9c:	48                   	dec    %eax
  801c9d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801ca0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ca3:	ba 00 00 00 00       	mov    $0x0,%edx
  801ca8:	f7 75 f4             	divl   -0xc(%ebp)
  801cab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cae:	29 d0                	sub    %edx,%eax
  801cb0:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801cb3:	83 ec 0c             	sub    $0xc,%esp
  801cb6:	ff 75 ec             	pushl  -0x14(%ebp)
  801cb9:	e8 4e fb ff ff       	call   80180c <malloc>
  801cbe:	83 c4 10             	add    $0x10,%esp
  801cc1:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801cc4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801cc8:	75 07                	jne    801cd1 <smalloc+0x65>
  801cca:	b8 00 00 00 00       	mov    $0x0,%eax
  801ccf:	eb 43                	jmp    801d14 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801cd1:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801cd5:	ff 75 e8             	pushl  -0x18(%ebp)
  801cd8:	50                   	push   %eax
  801cd9:	ff 75 0c             	pushl  0xc(%ebp)
  801cdc:	ff 75 08             	pushl  0x8(%ebp)
  801cdf:	e8 eb 02 00 00       	call   801fcf <sys_create_shared_object>
  801ce4:	83 c4 10             	add    $0x10,%esp
  801ce7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801cea:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801cee:	74 0c                	je     801cfc <smalloc+0x90>
  801cf0:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801cf4:	74 06                	je     801cfc <smalloc+0x90>
  801cf6:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801cfa:	75 15                	jne    801d11 <smalloc+0xa5>
		free(va);
  801cfc:	83 ec 0c             	sub    $0xc,%esp
  801cff:	ff 75 e8             	pushl  -0x18(%ebp)
  801d02:	e8 4b fd ff ff       	call   801a52 <free>
  801d07:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801d0a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d0f:	eb 03                	jmp    801d14 <smalloc+0xa8>
	}
	return va;
  801d11:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801d14:	c9                   	leave  
  801d15:	c3                   	ret    

00801d16 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801d16:	55                   	push   %ebp
  801d17:	89 e5                	mov    %esp,%ebp
  801d19:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d1c:	e8 de f8 ff ff       	call   8015ff <uheap_init>
	//==============================================================
	int size = 0;
  801d21:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d28:	8b 45 08             	mov    0x8(%ebp),%eax
  801d2b:	83 ec 04             	sub    $0x4,%esp
  801d2e:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801d31:	52                   	push   %edx
  801d32:	ff 75 0c             	pushl  0xc(%ebp)
  801d35:	50                   	push   %eax
  801d36:	e8 be 02 00 00       	call   801ff9 <sys_get_share_info>
  801d3b:	83 c4 10             	add    $0x10,%esp
  801d3e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801d41:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801d45:	75 07                	jne    801d4e <sget+0x38>
  801d47:	b8 00 00 00 00       	mov    $0x0,%eax
  801d4c:	eb 6b                	jmp    801db9 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801d4e:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d55:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d58:	89 c2                	mov    %eax,%edx
  801d5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d5d:	01 d0                	add    %edx,%eax
  801d5f:	48                   	dec    %eax
  801d60:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d63:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d66:	ba 00 00 00 00       	mov    $0x0,%edx
  801d6b:	f7 75 f0             	divl   -0x10(%ebp)
  801d6e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d71:	29 d0                	sub    %edx,%eax
  801d73:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d76:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d79:	83 ec 0c             	sub    $0xc,%esp
  801d7c:	50                   	push   %eax
  801d7d:	e8 8a fa ff ff       	call   80180c <malloc>
  801d82:	83 c4 10             	add    $0x10,%esp
  801d85:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d88:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d8c:	75 07                	jne    801d95 <sget+0x7f>
  801d8e:	b8 00 00 00 00       	mov    $0x0,%eax
  801d93:	eb 24                	jmp    801db9 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d95:	83 ec 08             	sub    $0x8,%esp
  801d98:	ff 75 e8             	pushl  -0x18(%ebp)
  801d9b:	ff 75 f4             	pushl  -0xc(%ebp)
  801d9e:	e8 74 02 00 00       	call   802017 <sys_get_shared_object>
  801da3:	83 c4 10             	add    $0x10,%esp
  801da6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801da9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801dad:	75 05                	jne    801db4 <sget+0x9e>
  801daf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801db2:	eb 05                	jmp    801db9 <sget+0xa3>
	else return NULL;
  801db4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801db9:	c9                   	leave  
  801dba:	c3                   	ret    

00801dbb <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801dbb:	55                   	push   %ebp
  801dbc:	89 e5                	mov    %esp,%ebp
  801dbe:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801dc1:	83 ec 04             	sub    $0x4,%esp
  801dc4:	68 3c 39 80 00       	push   $0x80393c
  801dc9:	68 0f 01 00 00       	push   $0x10f
  801dce:	68 60 39 80 00       	push   $0x803960
  801dd3:	e8 be 10 00 00       	call   802e96 <_panic>

00801dd8 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801dd8:	55                   	push   %ebp
  801dd9:	89 e5                	mov    %esp,%ebp
  801ddb:	57                   	push   %edi
  801ddc:	56                   	push   %esi
  801ddd:	53                   	push   %ebx
  801dde:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801de1:	8b 45 08             	mov    0x8(%ebp),%eax
  801de4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801de7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801dea:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ded:	8b 7d 18             	mov    0x18(%ebp),%edi
  801df0:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801df3:	cd 30                	int    $0x30
  801df5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801df8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801dfb:	83 c4 10             	add    $0x10,%esp
  801dfe:	5b                   	pop    %ebx
  801dff:	5e                   	pop    %esi
  801e00:	5f                   	pop    %edi
  801e01:	5d                   	pop    %ebp
  801e02:	c3                   	ret    

00801e03 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e03:	55                   	push   %ebp
  801e04:	89 e5                	mov    %esp,%ebp
  801e06:	83 ec 04             	sub    $0x4,%esp
  801e09:	8b 45 10             	mov    0x10(%ebp),%eax
  801e0c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e0f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e12:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e16:	8b 45 08             	mov    0x8(%ebp),%eax
  801e19:	6a 00                	push   $0x0
  801e1b:	51                   	push   %ecx
  801e1c:	52                   	push   %edx
  801e1d:	ff 75 0c             	pushl  0xc(%ebp)
  801e20:	50                   	push   %eax
  801e21:	6a 00                	push   $0x0
  801e23:	e8 b0 ff ff ff       	call   801dd8 <syscall>
  801e28:	83 c4 18             	add    $0x18,%esp
}
  801e2b:	90                   	nop
  801e2c:	c9                   	leave  
  801e2d:	c3                   	ret    

00801e2e <sys_cgetc>:

int
sys_cgetc(void)
{
  801e2e:	55                   	push   %ebp
  801e2f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e31:	6a 00                	push   $0x0
  801e33:	6a 00                	push   $0x0
  801e35:	6a 00                	push   $0x0
  801e37:	6a 00                	push   $0x0
  801e39:	6a 00                	push   $0x0
  801e3b:	6a 02                	push   $0x2
  801e3d:	e8 96 ff ff ff       	call   801dd8 <syscall>
  801e42:	83 c4 18             	add    $0x18,%esp
}
  801e45:	c9                   	leave  
  801e46:	c3                   	ret    

00801e47 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e47:	55                   	push   %ebp
  801e48:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e4a:	6a 00                	push   $0x0
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 00                	push   $0x0
  801e50:	6a 00                	push   $0x0
  801e52:	6a 00                	push   $0x0
  801e54:	6a 03                	push   $0x3
  801e56:	e8 7d ff ff ff       	call   801dd8 <syscall>
  801e5b:	83 c4 18             	add    $0x18,%esp
}
  801e5e:	90                   	nop
  801e5f:	c9                   	leave  
  801e60:	c3                   	ret    

00801e61 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e61:	55                   	push   %ebp
  801e62:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e64:	6a 00                	push   $0x0
  801e66:	6a 00                	push   $0x0
  801e68:	6a 00                	push   $0x0
  801e6a:	6a 00                	push   $0x0
  801e6c:	6a 00                	push   $0x0
  801e6e:	6a 04                	push   $0x4
  801e70:	e8 63 ff ff ff       	call   801dd8 <syscall>
  801e75:	83 c4 18             	add    $0x18,%esp
}
  801e78:	90                   	nop
  801e79:	c9                   	leave  
  801e7a:	c3                   	ret    

00801e7b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e7b:	55                   	push   %ebp
  801e7c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e7e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e81:	8b 45 08             	mov    0x8(%ebp),%eax
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	52                   	push   %edx
  801e8b:	50                   	push   %eax
  801e8c:	6a 08                	push   $0x8
  801e8e:	e8 45 ff ff ff       	call   801dd8 <syscall>
  801e93:	83 c4 18             	add    $0x18,%esp
}
  801e96:	c9                   	leave  
  801e97:	c3                   	ret    

00801e98 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e98:	55                   	push   %ebp
  801e99:	89 e5                	mov    %esp,%ebp
  801e9b:	56                   	push   %esi
  801e9c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e9d:	8b 75 18             	mov    0x18(%ebp),%esi
  801ea0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ea3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ea6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ea9:	8b 45 08             	mov    0x8(%ebp),%eax
  801eac:	56                   	push   %esi
  801ead:	53                   	push   %ebx
  801eae:	51                   	push   %ecx
  801eaf:	52                   	push   %edx
  801eb0:	50                   	push   %eax
  801eb1:	6a 09                	push   $0x9
  801eb3:	e8 20 ff ff ff       	call   801dd8 <syscall>
  801eb8:	83 c4 18             	add    $0x18,%esp
}
  801ebb:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ebe:	5b                   	pop    %ebx
  801ebf:	5e                   	pop    %esi
  801ec0:	5d                   	pop    %ebp
  801ec1:	c3                   	ret    

00801ec2 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801ec2:	55                   	push   %ebp
  801ec3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801ec5:	6a 00                	push   $0x0
  801ec7:	6a 00                	push   $0x0
  801ec9:	6a 00                	push   $0x0
  801ecb:	6a 00                	push   $0x0
  801ecd:	ff 75 08             	pushl  0x8(%ebp)
  801ed0:	6a 0a                	push   $0xa
  801ed2:	e8 01 ff ff ff       	call   801dd8 <syscall>
  801ed7:	83 c4 18             	add    $0x18,%esp
}
  801eda:	c9                   	leave  
  801edb:	c3                   	ret    

00801edc <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801edc:	55                   	push   %ebp
  801edd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801edf:	6a 00                	push   $0x0
  801ee1:	6a 00                	push   $0x0
  801ee3:	6a 00                	push   $0x0
  801ee5:	ff 75 0c             	pushl  0xc(%ebp)
  801ee8:	ff 75 08             	pushl  0x8(%ebp)
  801eeb:	6a 0b                	push   $0xb
  801eed:	e8 e6 fe ff ff       	call   801dd8 <syscall>
  801ef2:	83 c4 18             	add    $0x18,%esp
}
  801ef5:	c9                   	leave  
  801ef6:	c3                   	ret    

00801ef7 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801ef7:	55                   	push   %ebp
  801ef8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801efa:	6a 00                	push   $0x0
  801efc:	6a 00                	push   $0x0
  801efe:	6a 00                	push   $0x0
  801f00:	6a 00                	push   $0x0
  801f02:	6a 00                	push   $0x0
  801f04:	6a 0c                	push   $0xc
  801f06:	e8 cd fe ff ff       	call   801dd8 <syscall>
  801f0b:	83 c4 18             	add    $0x18,%esp
}
  801f0e:	c9                   	leave  
  801f0f:	c3                   	ret    

00801f10 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f10:	55                   	push   %ebp
  801f11:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f13:	6a 00                	push   $0x0
  801f15:	6a 00                	push   $0x0
  801f17:	6a 00                	push   $0x0
  801f19:	6a 00                	push   $0x0
  801f1b:	6a 00                	push   $0x0
  801f1d:	6a 0d                	push   $0xd
  801f1f:	e8 b4 fe ff ff       	call   801dd8 <syscall>
  801f24:	83 c4 18             	add    $0x18,%esp
}
  801f27:	c9                   	leave  
  801f28:	c3                   	ret    

00801f29 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f29:	55                   	push   %ebp
  801f2a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f2c:	6a 00                	push   $0x0
  801f2e:	6a 00                	push   $0x0
  801f30:	6a 00                	push   $0x0
  801f32:	6a 00                	push   $0x0
  801f34:	6a 00                	push   $0x0
  801f36:	6a 0e                	push   $0xe
  801f38:	e8 9b fe ff ff       	call   801dd8 <syscall>
  801f3d:	83 c4 18             	add    $0x18,%esp
}
  801f40:	c9                   	leave  
  801f41:	c3                   	ret    

00801f42 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f42:	55                   	push   %ebp
  801f43:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f45:	6a 00                	push   $0x0
  801f47:	6a 00                	push   $0x0
  801f49:	6a 00                	push   $0x0
  801f4b:	6a 00                	push   $0x0
  801f4d:	6a 00                	push   $0x0
  801f4f:	6a 0f                	push   $0xf
  801f51:	e8 82 fe ff ff       	call   801dd8 <syscall>
  801f56:	83 c4 18             	add    $0x18,%esp
}
  801f59:	c9                   	leave  
  801f5a:	c3                   	ret    

00801f5b <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f5b:	55                   	push   %ebp
  801f5c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f5e:	6a 00                	push   $0x0
  801f60:	6a 00                	push   $0x0
  801f62:	6a 00                	push   $0x0
  801f64:	6a 00                	push   $0x0
  801f66:	ff 75 08             	pushl  0x8(%ebp)
  801f69:	6a 10                	push   $0x10
  801f6b:	e8 68 fe ff ff       	call   801dd8 <syscall>
  801f70:	83 c4 18             	add    $0x18,%esp
}
  801f73:	c9                   	leave  
  801f74:	c3                   	ret    

00801f75 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f75:	55                   	push   %ebp
  801f76:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f78:	6a 00                	push   $0x0
  801f7a:	6a 00                	push   $0x0
  801f7c:	6a 00                	push   $0x0
  801f7e:	6a 00                	push   $0x0
  801f80:	6a 00                	push   $0x0
  801f82:	6a 11                	push   $0x11
  801f84:	e8 4f fe ff ff       	call   801dd8 <syscall>
  801f89:	83 c4 18             	add    $0x18,%esp
}
  801f8c:	90                   	nop
  801f8d:	c9                   	leave  
  801f8e:	c3                   	ret    

00801f8f <sys_cputc>:

void
sys_cputc(const char c)
{
  801f8f:	55                   	push   %ebp
  801f90:	89 e5                	mov    %esp,%ebp
  801f92:	83 ec 04             	sub    $0x4,%esp
  801f95:	8b 45 08             	mov    0x8(%ebp),%eax
  801f98:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f9b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f9f:	6a 00                	push   $0x0
  801fa1:	6a 00                	push   $0x0
  801fa3:	6a 00                	push   $0x0
  801fa5:	6a 00                	push   $0x0
  801fa7:	50                   	push   %eax
  801fa8:	6a 01                	push   $0x1
  801faa:	e8 29 fe ff ff       	call   801dd8 <syscall>
  801faf:	83 c4 18             	add    $0x18,%esp
}
  801fb2:	90                   	nop
  801fb3:	c9                   	leave  
  801fb4:	c3                   	ret    

00801fb5 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801fb5:	55                   	push   %ebp
  801fb6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801fb8:	6a 00                	push   $0x0
  801fba:	6a 00                	push   $0x0
  801fbc:	6a 00                	push   $0x0
  801fbe:	6a 00                	push   $0x0
  801fc0:	6a 00                	push   $0x0
  801fc2:	6a 14                	push   $0x14
  801fc4:	e8 0f fe ff ff       	call   801dd8 <syscall>
  801fc9:	83 c4 18             	add    $0x18,%esp
}
  801fcc:	90                   	nop
  801fcd:	c9                   	leave  
  801fce:	c3                   	ret    

00801fcf <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801fcf:	55                   	push   %ebp
  801fd0:	89 e5                	mov    %esp,%ebp
  801fd2:	83 ec 04             	sub    $0x4,%esp
  801fd5:	8b 45 10             	mov    0x10(%ebp),%eax
  801fd8:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801fdb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fde:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801fe2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe5:	6a 00                	push   $0x0
  801fe7:	51                   	push   %ecx
  801fe8:	52                   	push   %edx
  801fe9:	ff 75 0c             	pushl  0xc(%ebp)
  801fec:	50                   	push   %eax
  801fed:	6a 15                	push   $0x15
  801fef:	e8 e4 fd ff ff       	call   801dd8 <syscall>
  801ff4:	83 c4 18             	add    $0x18,%esp
}
  801ff7:	c9                   	leave  
  801ff8:	c3                   	ret    

00801ff9 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801ff9:	55                   	push   %ebp
  801ffa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801ffc:	8b 55 10             	mov    0x10(%ebp),%edx
  801fff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802002:	6a 00                	push   $0x0
  802004:	6a 00                	push   $0x0
  802006:	52                   	push   %edx
  802007:	50                   	push   %eax
  802008:	ff 75 08             	pushl  0x8(%ebp)
  80200b:	6a 16                	push   $0x16
  80200d:	e8 c6 fd ff ff       	call   801dd8 <syscall>
  802012:	83 c4 18             	add    $0x18,%esp
}
  802015:	c9                   	leave  
  802016:	c3                   	ret    

00802017 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802017:	55                   	push   %ebp
  802018:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80201a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80201d:	8b 45 08             	mov    0x8(%ebp),%eax
  802020:	6a 00                	push   $0x0
  802022:	6a 00                	push   $0x0
  802024:	6a 00                	push   $0x0
  802026:	52                   	push   %edx
  802027:	50                   	push   %eax
  802028:	6a 17                	push   $0x17
  80202a:	e8 a9 fd ff ff       	call   801dd8 <syscall>
  80202f:	83 c4 18             	add    $0x18,%esp
}
  802032:	c9                   	leave  
  802033:	c3                   	ret    

00802034 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802034:	55                   	push   %ebp
  802035:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802037:	8b 55 0c             	mov    0xc(%ebp),%edx
  80203a:	8b 45 08             	mov    0x8(%ebp),%eax
  80203d:	6a 00                	push   $0x0
  80203f:	6a 00                	push   $0x0
  802041:	6a 00                	push   $0x0
  802043:	52                   	push   %edx
  802044:	50                   	push   %eax
  802045:	6a 18                	push   $0x18
  802047:	e8 8c fd ff ff       	call   801dd8 <syscall>
  80204c:	83 c4 18             	add    $0x18,%esp
}
  80204f:	c9                   	leave  
  802050:	c3                   	ret    

00802051 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802051:	55                   	push   %ebp
  802052:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802054:	8b 45 08             	mov    0x8(%ebp),%eax
  802057:	6a 00                	push   $0x0
  802059:	ff 75 14             	pushl  0x14(%ebp)
  80205c:	ff 75 10             	pushl  0x10(%ebp)
  80205f:	ff 75 0c             	pushl  0xc(%ebp)
  802062:	50                   	push   %eax
  802063:	6a 19                	push   $0x19
  802065:	e8 6e fd ff ff       	call   801dd8 <syscall>
  80206a:	83 c4 18             	add    $0x18,%esp
}
  80206d:	c9                   	leave  
  80206e:	c3                   	ret    

0080206f <sys_run_env>:

void sys_run_env(int32 envId)
{
  80206f:	55                   	push   %ebp
  802070:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802072:	8b 45 08             	mov    0x8(%ebp),%eax
  802075:	6a 00                	push   $0x0
  802077:	6a 00                	push   $0x0
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	50                   	push   %eax
  80207e:	6a 1a                	push   $0x1a
  802080:	e8 53 fd ff ff       	call   801dd8 <syscall>
  802085:	83 c4 18             	add    $0x18,%esp
}
  802088:	90                   	nop
  802089:	c9                   	leave  
  80208a:	c3                   	ret    

0080208b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80208b:	55                   	push   %ebp
  80208c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80208e:	8b 45 08             	mov    0x8(%ebp),%eax
  802091:	6a 00                	push   $0x0
  802093:	6a 00                	push   $0x0
  802095:	6a 00                	push   $0x0
  802097:	6a 00                	push   $0x0
  802099:	50                   	push   %eax
  80209a:	6a 1b                	push   $0x1b
  80209c:	e8 37 fd ff ff       	call   801dd8 <syscall>
  8020a1:	83 c4 18             	add    $0x18,%esp
}
  8020a4:	c9                   	leave  
  8020a5:	c3                   	ret    

008020a6 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8020a6:	55                   	push   %ebp
  8020a7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8020a9:	6a 00                	push   $0x0
  8020ab:	6a 00                	push   $0x0
  8020ad:	6a 00                	push   $0x0
  8020af:	6a 00                	push   $0x0
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 05                	push   $0x5
  8020b5:	e8 1e fd ff ff       	call   801dd8 <syscall>
  8020ba:	83 c4 18             	add    $0x18,%esp
}
  8020bd:	c9                   	leave  
  8020be:	c3                   	ret    

008020bf <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8020bf:	55                   	push   %ebp
  8020c0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8020c2:	6a 00                	push   $0x0
  8020c4:	6a 00                	push   $0x0
  8020c6:	6a 00                	push   $0x0
  8020c8:	6a 00                	push   $0x0
  8020ca:	6a 00                	push   $0x0
  8020cc:	6a 06                	push   $0x6
  8020ce:	e8 05 fd ff ff       	call   801dd8 <syscall>
  8020d3:	83 c4 18             	add    $0x18,%esp
}
  8020d6:	c9                   	leave  
  8020d7:	c3                   	ret    

008020d8 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8020d8:	55                   	push   %ebp
  8020d9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8020db:	6a 00                	push   $0x0
  8020dd:	6a 00                	push   $0x0
  8020df:	6a 00                	push   $0x0
  8020e1:	6a 00                	push   $0x0
  8020e3:	6a 00                	push   $0x0
  8020e5:	6a 07                	push   $0x7
  8020e7:	e8 ec fc ff ff       	call   801dd8 <syscall>
  8020ec:	83 c4 18             	add    $0x18,%esp
}
  8020ef:	c9                   	leave  
  8020f0:	c3                   	ret    

008020f1 <sys_exit_env>:


void sys_exit_env(void)
{
  8020f1:	55                   	push   %ebp
  8020f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8020f4:	6a 00                	push   $0x0
  8020f6:	6a 00                	push   $0x0
  8020f8:	6a 00                	push   $0x0
  8020fa:	6a 00                	push   $0x0
  8020fc:	6a 00                	push   $0x0
  8020fe:	6a 1c                	push   $0x1c
  802100:	e8 d3 fc ff ff       	call   801dd8 <syscall>
  802105:	83 c4 18             	add    $0x18,%esp
}
  802108:	90                   	nop
  802109:	c9                   	leave  
  80210a:	c3                   	ret    

0080210b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80210b:	55                   	push   %ebp
  80210c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80210e:	6a 00                	push   $0x0
  802110:	6a 00                	push   $0x0
  802112:	ff 75 10             	pushl  0x10(%ebp)
  802115:	ff 75 0c             	pushl  0xc(%ebp)
  802118:	ff 75 08             	pushl  0x8(%ebp)
  80211b:	6a 13                	push   $0x13
  80211d:	e8 b6 fc ff ff       	call   801dd8 <syscall>
  802122:	83 c4 18             	add    $0x18,%esp
	return ;
  802125:	90                   	nop
}
  802126:	c9                   	leave  
  802127:	c3                   	ret    

00802128 <sys_rcr2>:
uint32 sys_rcr2()
{
  802128:	55                   	push   %ebp
  802129:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80212b:	6a 00                	push   $0x0
  80212d:	6a 00                	push   $0x0
  80212f:	6a 00                	push   $0x0
  802131:	6a 00                	push   $0x0
  802133:	6a 00                	push   $0x0
  802135:	6a 1e                	push   $0x1e
  802137:	e8 9c fc ff ff       	call   801dd8 <syscall>
  80213c:	83 c4 18             	add    $0x18,%esp
}
  80213f:	c9                   	leave  
  802140:	c3                   	ret    

00802141 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802141:	55                   	push   %ebp
  802142:	89 e5                	mov    %esp,%ebp
  802144:	83 ec 04             	sub    $0x4,%esp
  802147:	8b 45 08             	mov    0x8(%ebp),%eax
  80214a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80214d:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802151:	6a 00                	push   $0x0
  802153:	6a 00                	push   $0x0
  802155:	6a 00                	push   $0x0
  802157:	6a 00                	push   $0x0
  802159:	50                   	push   %eax
  80215a:	6a 1f                	push   $0x1f
  80215c:	e8 77 fc ff ff       	call   801dd8 <syscall>
  802161:	83 c4 18             	add    $0x18,%esp
	return ;
  802164:	90                   	nop
}
  802165:	c9                   	leave  
  802166:	c3                   	ret    

00802167 <rsttst>:
void rsttst()
{
  802167:	55                   	push   %ebp
  802168:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80216a:	6a 00                	push   $0x0
  80216c:	6a 00                	push   $0x0
  80216e:	6a 00                	push   $0x0
  802170:	6a 00                	push   $0x0
  802172:	6a 00                	push   $0x0
  802174:	6a 21                	push   $0x21
  802176:	e8 5d fc ff ff       	call   801dd8 <syscall>
  80217b:	83 c4 18             	add    $0x18,%esp
	return ;
  80217e:	90                   	nop
}
  80217f:	c9                   	leave  
  802180:	c3                   	ret    

00802181 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802181:	55                   	push   %ebp
  802182:	89 e5                	mov    %esp,%ebp
  802184:	83 ec 04             	sub    $0x4,%esp
  802187:	8b 45 14             	mov    0x14(%ebp),%eax
  80218a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80218d:	8b 55 18             	mov    0x18(%ebp),%edx
  802190:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802194:	52                   	push   %edx
  802195:	50                   	push   %eax
  802196:	ff 75 10             	pushl  0x10(%ebp)
  802199:	ff 75 0c             	pushl  0xc(%ebp)
  80219c:	ff 75 08             	pushl  0x8(%ebp)
  80219f:	6a 20                	push   $0x20
  8021a1:	e8 32 fc ff ff       	call   801dd8 <syscall>
  8021a6:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a9:	90                   	nop
}
  8021aa:	c9                   	leave  
  8021ab:	c3                   	ret    

008021ac <chktst>:
void chktst(uint32 n)
{
  8021ac:	55                   	push   %ebp
  8021ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8021af:	6a 00                	push   $0x0
  8021b1:	6a 00                	push   $0x0
  8021b3:	6a 00                	push   $0x0
  8021b5:	6a 00                	push   $0x0
  8021b7:	ff 75 08             	pushl  0x8(%ebp)
  8021ba:	6a 22                	push   $0x22
  8021bc:	e8 17 fc ff ff       	call   801dd8 <syscall>
  8021c1:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c4:	90                   	nop
}
  8021c5:	c9                   	leave  
  8021c6:	c3                   	ret    

008021c7 <inctst>:

void inctst()
{
  8021c7:	55                   	push   %ebp
  8021c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8021ca:	6a 00                	push   $0x0
  8021cc:	6a 00                	push   $0x0
  8021ce:	6a 00                	push   $0x0
  8021d0:	6a 00                	push   $0x0
  8021d2:	6a 00                	push   $0x0
  8021d4:	6a 23                	push   $0x23
  8021d6:	e8 fd fb ff ff       	call   801dd8 <syscall>
  8021db:	83 c4 18             	add    $0x18,%esp
	return ;
  8021de:	90                   	nop
}
  8021df:	c9                   	leave  
  8021e0:	c3                   	ret    

008021e1 <gettst>:
uint32 gettst()
{
  8021e1:	55                   	push   %ebp
  8021e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8021e4:	6a 00                	push   $0x0
  8021e6:	6a 00                	push   $0x0
  8021e8:	6a 00                	push   $0x0
  8021ea:	6a 00                	push   $0x0
  8021ec:	6a 00                	push   $0x0
  8021ee:	6a 24                	push   $0x24
  8021f0:	e8 e3 fb ff ff       	call   801dd8 <syscall>
  8021f5:	83 c4 18             	add    $0x18,%esp
}
  8021f8:	c9                   	leave  
  8021f9:	c3                   	ret    

008021fa <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8021fa:	55                   	push   %ebp
  8021fb:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8021fd:	6a 00                	push   $0x0
  8021ff:	6a 00                	push   $0x0
  802201:	6a 00                	push   $0x0
  802203:	6a 00                	push   $0x0
  802205:	6a 00                	push   $0x0
  802207:	6a 25                	push   $0x25
  802209:	e8 ca fb ff ff       	call   801dd8 <syscall>
  80220e:	83 c4 18             	add    $0x18,%esp
  802211:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802216:	a1 48 40 80 00       	mov    0x804048,%eax
}
  80221b:	c9                   	leave  
  80221c:	c3                   	ret    

0080221d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80221d:	55                   	push   %ebp
  80221e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802220:	8b 45 08             	mov    0x8(%ebp),%eax
  802223:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802228:	6a 00                	push   $0x0
  80222a:	6a 00                	push   $0x0
  80222c:	6a 00                	push   $0x0
  80222e:	6a 00                	push   $0x0
  802230:	ff 75 08             	pushl  0x8(%ebp)
  802233:	6a 26                	push   $0x26
  802235:	e8 9e fb ff ff       	call   801dd8 <syscall>
  80223a:	83 c4 18             	add    $0x18,%esp
	return ;
  80223d:	90                   	nop
}
  80223e:	c9                   	leave  
  80223f:	c3                   	ret    

00802240 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802240:	55                   	push   %ebp
  802241:	89 e5                	mov    %esp,%ebp
  802243:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802244:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802247:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80224a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80224d:	8b 45 08             	mov    0x8(%ebp),%eax
  802250:	6a 00                	push   $0x0
  802252:	53                   	push   %ebx
  802253:	51                   	push   %ecx
  802254:	52                   	push   %edx
  802255:	50                   	push   %eax
  802256:	6a 27                	push   $0x27
  802258:	e8 7b fb ff ff       	call   801dd8 <syscall>
  80225d:	83 c4 18             	add    $0x18,%esp
}
  802260:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802263:	c9                   	leave  
  802264:	c3                   	ret    

00802265 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802265:	55                   	push   %ebp
  802266:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802268:	8b 55 0c             	mov    0xc(%ebp),%edx
  80226b:	8b 45 08             	mov    0x8(%ebp),%eax
  80226e:	6a 00                	push   $0x0
  802270:	6a 00                	push   $0x0
  802272:	6a 00                	push   $0x0
  802274:	52                   	push   %edx
  802275:	50                   	push   %eax
  802276:	6a 28                	push   $0x28
  802278:	e8 5b fb ff ff       	call   801dd8 <syscall>
  80227d:	83 c4 18             	add    $0x18,%esp
}
  802280:	c9                   	leave  
  802281:	c3                   	ret    

00802282 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802282:	55                   	push   %ebp
  802283:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802285:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802288:	8b 55 0c             	mov    0xc(%ebp),%edx
  80228b:	8b 45 08             	mov    0x8(%ebp),%eax
  80228e:	6a 00                	push   $0x0
  802290:	51                   	push   %ecx
  802291:	ff 75 10             	pushl  0x10(%ebp)
  802294:	52                   	push   %edx
  802295:	50                   	push   %eax
  802296:	6a 29                	push   $0x29
  802298:	e8 3b fb ff ff       	call   801dd8 <syscall>
  80229d:	83 c4 18             	add    $0x18,%esp
}
  8022a0:	c9                   	leave  
  8022a1:	c3                   	ret    

008022a2 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8022a2:	55                   	push   %ebp
  8022a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8022a5:	6a 00                	push   $0x0
  8022a7:	6a 00                	push   $0x0
  8022a9:	ff 75 10             	pushl  0x10(%ebp)
  8022ac:	ff 75 0c             	pushl  0xc(%ebp)
  8022af:	ff 75 08             	pushl  0x8(%ebp)
  8022b2:	6a 12                	push   $0x12
  8022b4:	e8 1f fb ff ff       	call   801dd8 <syscall>
  8022b9:	83 c4 18             	add    $0x18,%esp
	return ;
  8022bc:	90                   	nop
}
  8022bd:	c9                   	leave  
  8022be:	c3                   	ret    

008022bf <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8022bf:	55                   	push   %ebp
  8022c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8022c2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c8:	6a 00                	push   $0x0
  8022ca:	6a 00                	push   $0x0
  8022cc:	6a 00                	push   $0x0
  8022ce:	52                   	push   %edx
  8022cf:	50                   	push   %eax
  8022d0:	6a 2a                	push   $0x2a
  8022d2:	e8 01 fb ff ff       	call   801dd8 <syscall>
  8022d7:	83 c4 18             	add    $0x18,%esp
	return;
  8022da:	90                   	nop
}
  8022db:	c9                   	leave  
  8022dc:	c3                   	ret    

008022dd <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8022dd:	55                   	push   %ebp
  8022de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8022e0:	6a 00                	push   $0x0
  8022e2:	6a 00                	push   $0x0
  8022e4:	6a 00                	push   $0x0
  8022e6:	6a 00                	push   $0x0
  8022e8:	6a 00                	push   $0x0
  8022ea:	6a 2b                	push   $0x2b
  8022ec:	e8 e7 fa ff ff       	call   801dd8 <syscall>
  8022f1:	83 c4 18             	add    $0x18,%esp
}
  8022f4:	c9                   	leave  
  8022f5:	c3                   	ret    

008022f6 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8022f6:	55                   	push   %ebp
  8022f7:	89 e5                	mov    %esp,%ebp
  8022f9:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8022fc:	83 ec 04             	sub    $0x4,%esp
  8022ff:	68 6c 39 80 00       	push   $0x80396c
  802304:	68 0a 01 00 00       	push   $0x10a
  802309:	68 7c 39 80 00       	push   $0x80397c
  80230e:	e8 83 0b 00 00       	call   802e96 <_panic>

00802313 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802313:	55                   	push   %ebp
  802314:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802316:	6a 00                	push   $0x0
  802318:	6a 00                	push   $0x0
  80231a:	6a 00                	push   $0x0
  80231c:	ff 75 0c             	pushl  0xc(%ebp)
  80231f:	ff 75 08             	pushl  0x8(%ebp)
  802322:	6a 33                	push   $0x33
  802324:	e8 af fa ff ff       	call   801dd8 <syscall>
  802329:	83 c4 18             	add    $0x18,%esp
	return;
  80232c:	90                   	nop
}
  80232d:	c9                   	leave  
  80232e:	c3                   	ret    

0080232f <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80232f:	55                   	push   %ebp
  802330:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802332:	6a 00                	push   $0x0
  802334:	6a 00                	push   $0x0
  802336:	6a 00                	push   $0x0
  802338:	ff 75 0c             	pushl  0xc(%ebp)
  80233b:	ff 75 08             	pushl  0x8(%ebp)
  80233e:	6a 34                	push   $0x34
  802340:	e8 93 fa ff ff       	call   801dd8 <syscall>
  802345:	83 c4 18             	add    $0x18,%esp
	return ;
  802348:	90                   	nop
}
  802349:	c9                   	leave  
  80234a:	c3                   	ret    

0080234b <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80234b:	55                   	push   %ebp
  80234c:	89 e5                	mov    %esp,%ebp
  80234e:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802351:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802358:	eb 36                	jmp    802390 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80235a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80235d:	c1 e0 04             	shl    $0x4,%eax
  802360:	05 60 40 80 00       	add    $0x804060,%eax
  802365:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80236b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80236e:	c1 e0 04             	shl    $0x4,%eax
  802371:	05 64 40 80 00       	add    $0x804064,%eax
  802376:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80237c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80237f:	c1 e0 04             	shl    $0x4,%eax
  802382:	05 6c 40 80 00       	add    $0x80406c,%eax
  802387:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80238d:	ff 45 fc             	incl   -0x4(%ebp)
  802390:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802394:	7e c4                	jle    80235a <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802396:	90                   	nop
  802397:	c9                   	leave  
  802398:	c3                   	ret    

00802399 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802399:	55                   	push   %ebp
  80239a:	89 e5                	mov    %esp,%ebp
  80239c:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80239f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8023a6:	eb 24                	jmp    8023cc <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8023a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023ab:	c1 e0 04             	shl    $0x4,%eax
  8023ae:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023b3:	8b 00                	mov    (%eax),%eax
  8023b5:	83 ec 04             	sub    $0x4,%esp
  8023b8:	50                   	push   %eax
  8023b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8023bc:	68 8c 39 80 00       	push   $0x80398c
  8023c1:	e8 4c e1 ff ff       	call   800512 <cprintf>
  8023c6:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023c9:	ff 45 f4             	incl   -0xc(%ebp)
  8023cc:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8023d0:	7e d6                	jle    8023a8 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8023d2:	90                   	nop
  8023d3:	c9                   	leave  
  8023d4:	c3                   	ret    

008023d5 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8023d5:	55                   	push   %ebp
  8023d6:	89 e5                	mov    %esp,%ebp
  8023d8:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8023db:	8b 45 08             	mov    0x8(%ebp),%eax
  8023de:	83 e8 0a             	sub    $0xa,%eax
  8023e1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8023e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023e7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8023ea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8023ed:	8a 00                	mov    (%eax),%al
  8023ef:	0f b6 c0             	movzbl %al,%eax
  8023f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8023f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023f8:	ba 01 00 00 00       	mov    $0x1,%edx
  8023fd:	88 c1                	mov    %al,%cl
  8023ff:	d3 e2                	shl    %cl,%edx
  802401:	89 d0                	mov    %edx,%eax

}
  802403:	c9                   	leave  
  802404:	c3                   	ret    

00802405 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802405:	55                   	push   %ebp
  802406:	89 e5                	mov    %esp,%ebp
  802408:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80240b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80240f:	75 0a                	jne    80241b <alloc_block+0x16>
  802411:	b8 00 00 00 00       	mov    $0x0,%eax
  802416:	e9 9e 04 00 00       	jmp    8028b9 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80241b:	8b 45 08             	mov    0x8(%ebp),%eax
  80241e:	83 c0 0a             	add    $0xa,%eax
  802421:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802424:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80242b:	eb 1e                	jmp    80244b <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80242d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802430:	ba 01 00 00 00       	mov    $0x1,%edx
  802435:	88 c1                	mov    %al,%cl
  802437:	d3 e2                	shl    %cl,%edx
  802439:	89 d0                	mov    %edx,%eax
  80243b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80243e:	72 08                	jb     802448 <alloc_block+0x43>
			level=i;
  802440:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802443:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802446:	eb 09                	jmp    802451 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802448:	ff 45 f0             	incl   -0x10(%ebp)
  80244b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80244f:	7e dc                	jle    80242d <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802451:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802458:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80245b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80245e:	eb 23                	jmp    802483 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802460:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802463:	c1 e0 04             	shl    $0x4,%eax
  802466:	05 6c 40 80 00       	add    $0x80406c,%eax
  80246b:	8b 00                	mov    (%eax),%eax
  80246d:	85 c0                	test   %eax,%eax
  80246f:	74 0f                	je     802480 <alloc_block+0x7b>
			found = 1;
  802471:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802478:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80247b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80247e:	eb 09                	jmp    802489 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802480:	ff 45 e4             	incl   -0x1c(%ebp)
  802483:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802487:	7e d7                	jle    802460 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802489:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80248d:	0f 85 4e 03 00 00    	jne    8027e1 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802493:	e8 f7 f2 ff ff       	call   80178f <create_buddy_space>
  802498:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80249b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80249f:	75 0a                	jne    8024ab <alloc_block+0xa6>
  8024a1:	b8 00 00 00 00       	mov    $0x0,%eax
  8024a6:	e9 0e 04 00 00       	jmp    8028b9 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8024ab:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024ae:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8024b1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024b4:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8024b7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8024ba:	05 00 08 00 00       	add    $0x800,%eax
  8024bf:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8024c2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8024c5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8024c8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024cb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8024cf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024d2:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8024d5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024d8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8024dc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024df:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8024e2:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8024e6:	75 14                	jne    8024fc <alloc_block+0xf7>
  8024e8:	83 ec 04             	sub    $0x4,%esp
  8024eb:	68 9c 39 80 00       	push   $0x80399c
  8024f0:	6a 5a                	push   $0x5a
  8024f2:	68 bf 39 80 00       	push   $0x8039bf
  8024f7:	e8 9a 09 00 00       	call   802e96 <_panic>
  8024fc:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802502:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802505:	89 50 02             	mov    %edx,0x2(%eax)
  802508:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80250b:	8b 40 02             	mov    0x2(%eax),%eax
  80250e:	85 c0                	test   %eax,%eax
  802510:	74 0d                	je     80251f <alloc_block+0x11a>
  802512:	a1 10 41 80 00       	mov    0x804110,%eax
  802517:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80251a:	89 50 06             	mov    %edx,0x6(%eax)
  80251d:	eb 08                	jmp    802527 <alloc_block+0x122>
  80251f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802522:	a3 14 41 80 00       	mov    %eax,0x804114
  802527:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80252a:	a3 10 41 80 00       	mov    %eax,0x804110
  80252f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802532:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802539:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80253e:	40                   	inc    %eax
  80253f:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802544:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802548:	75 14                	jne    80255e <alloc_block+0x159>
  80254a:	83 ec 04             	sub    $0x4,%esp
  80254d:	68 9c 39 80 00       	push   $0x80399c
  802552:	6a 5b                	push   $0x5b
  802554:	68 bf 39 80 00       	push   $0x8039bf
  802559:	e8 38 09 00 00       	call   802e96 <_panic>
  80255e:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802564:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802567:	89 50 02             	mov    %edx,0x2(%eax)
  80256a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80256d:	8b 40 02             	mov    0x2(%eax),%eax
  802570:	85 c0                	test   %eax,%eax
  802572:	74 0d                	je     802581 <alloc_block+0x17c>
  802574:	a1 10 41 80 00       	mov    0x804110,%eax
  802579:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80257c:	89 50 06             	mov    %edx,0x6(%eax)
  80257f:	eb 08                	jmp    802589 <alloc_block+0x184>
  802581:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802584:	a3 14 41 80 00       	mov    %eax,0x804114
  802589:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80258c:	a3 10 41 80 00       	mov    %eax,0x804110
  802591:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802594:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80259b:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8025a0:	40                   	inc    %eax
  8025a1:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  8025a6:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8025ad:	e9 2f 02 00 00       	jmp    8027e1 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8025b2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b5:	c1 e0 04             	shl    $0x4,%eax
  8025b8:	05 60 40 80 00       	add    $0x804060,%eax
  8025bd:	8b 00                	mov    (%eax),%eax
  8025bf:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8025c2:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8025c6:	75 14                	jne    8025dc <alloc_block+0x1d7>
  8025c8:	83 ec 04             	sub    $0x4,%esp
  8025cb:	68 d7 39 80 00       	push   $0x8039d7
  8025d0:	6a 62                	push   $0x62
  8025d2:	68 bf 39 80 00       	push   $0x8039bf
  8025d7:	e8 ba 08 00 00       	call   802e96 <_panic>
  8025dc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025df:	8b 40 02             	mov    0x2(%eax),%eax
  8025e2:	85 c0                	test   %eax,%eax
  8025e4:	74 11                	je     8025f7 <alloc_block+0x1f2>
  8025e6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025e9:	8b 40 02             	mov    0x2(%eax),%eax
  8025ec:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025ef:	8b 52 06             	mov    0x6(%edx),%edx
  8025f2:	89 50 06             	mov    %edx,0x6(%eax)
  8025f5:	eb 14                	jmp    80260b <alloc_block+0x206>
  8025f7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025fa:	8b 40 06             	mov    0x6(%eax),%eax
  8025fd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802600:	c1 e2 04             	shl    $0x4,%edx
  802603:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802609:	89 02                	mov    %eax,(%edx)
  80260b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80260e:	8b 40 06             	mov    0x6(%eax),%eax
  802611:	85 c0                	test   %eax,%eax
  802613:	74 11                	je     802626 <alloc_block+0x221>
  802615:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802618:	8b 40 06             	mov    0x6(%eax),%eax
  80261b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80261e:	8b 52 02             	mov    0x2(%edx),%edx
  802621:	89 50 02             	mov    %edx,0x2(%eax)
  802624:	eb 14                	jmp    80263a <alloc_block+0x235>
  802626:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802629:	8b 40 02             	mov    0x2(%eax),%eax
  80262c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80262f:	c1 e2 04             	shl    $0x4,%edx
  802632:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802638:	89 02                	mov    %eax,(%edx)
  80263a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80263d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802644:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802647:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80264e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802651:	c1 e0 04             	shl    $0x4,%eax
  802654:	05 6c 40 80 00       	add    $0x80406c,%eax
  802659:	8b 00                	mov    (%eax),%eax
  80265b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80265e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802661:	c1 e0 04             	shl    $0x4,%eax
  802664:	05 6c 40 80 00       	add    $0x80406c,%eax
  802669:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80266b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80266e:	48                   	dec    %eax
  80266f:	ba 01 00 00 00       	mov    $0x1,%edx
  802674:	88 c1                	mov    %al,%cl
  802676:	d3 e2                	shl    %cl,%edx
  802678:	89 d0                	mov    %edx,%eax
  80267a:	89 c2                	mov    %eax,%edx
  80267c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80267f:	31 d0                	xor    %edx,%eax
  802681:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802684:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802687:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80268a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802690:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802693:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802695:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802698:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80269c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80269f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8026a3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026a6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026a9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026ac:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8026ae:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8026b2:	75 14                	jne    8026c8 <alloc_block+0x2c3>
  8026b4:	83 ec 04             	sub    $0x4,%esp
  8026b7:	68 9c 39 80 00       	push   $0x80399c
  8026bc:	6a 69                	push   $0x69
  8026be:	68 bf 39 80 00       	push   $0x8039bf
  8026c3:	e8 ce 07 00 00       	call   802e96 <_panic>
  8026c8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026cb:	48                   	dec    %eax
  8026cc:	c1 e0 04             	shl    $0x4,%eax
  8026cf:	05 60 40 80 00       	add    $0x804060,%eax
  8026d4:	8b 10                	mov    (%eax),%edx
  8026d6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026d9:	89 50 02             	mov    %edx,0x2(%eax)
  8026dc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026df:	8b 40 02             	mov    0x2(%eax),%eax
  8026e2:	85 c0                	test   %eax,%eax
  8026e4:	74 16                	je     8026fc <alloc_block+0x2f7>
  8026e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026e9:	48                   	dec    %eax
  8026ea:	c1 e0 04             	shl    $0x4,%eax
  8026ed:	05 60 40 80 00       	add    $0x804060,%eax
  8026f2:	8b 00                	mov    (%eax),%eax
  8026f4:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8026f7:	89 50 06             	mov    %edx,0x6(%eax)
  8026fa:	eb 12                	jmp    80270e <alloc_block+0x309>
  8026fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ff:	48                   	dec    %eax
  802700:	c1 e0 04             	shl    $0x4,%eax
  802703:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802709:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80270c:	89 02                	mov    %eax,(%edx)
  80270e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802711:	48                   	dec    %eax
  802712:	c1 e0 04             	shl    $0x4,%eax
  802715:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80271b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80271e:	89 02                	mov    %eax,(%edx)
  802720:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802723:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80272a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80272d:	48                   	dec    %eax
  80272e:	89 c2                	mov    %eax,%edx
  802730:	c1 e2 04             	shl    $0x4,%edx
  802733:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802739:	8b 12                	mov    (%edx),%edx
  80273b:	42                   	inc    %edx
  80273c:	c1 e0 04             	shl    $0x4,%eax
  80273f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802744:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802746:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80274a:	75 14                	jne    802760 <alloc_block+0x35b>
  80274c:	83 ec 04             	sub    $0x4,%esp
  80274f:	68 9c 39 80 00       	push   $0x80399c
  802754:	6a 6a                	push   $0x6a
  802756:	68 bf 39 80 00       	push   $0x8039bf
  80275b:	e8 36 07 00 00       	call   802e96 <_panic>
  802760:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802763:	48                   	dec    %eax
  802764:	c1 e0 04             	shl    $0x4,%eax
  802767:	05 60 40 80 00       	add    $0x804060,%eax
  80276c:	8b 10                	mov    (%eax),%edx
  80276e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802771:	89 50 02             	mov    %edx,0x2(%eax)
  802774:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802777:	8b 40 02             	mov    0x2(%eax),%eax
  80277a:	85 c0                	test   %eax,%eax
  80277c:	74 16                	je     802794 <alloc_block+0x38f>
  80277e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802781:	48                   	dec    %eax
  802782:	c1 e0 04             	shl    $0x4,%eax
  802785:	05 60 40 80 00       	add    $0x804060,%eax
  80278a:	8b 00                	mov    (%eax),%eax
  80278c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80278f:	89 50 06             	mov    %edx,0x6(%eax)
  802792:	eb 12                	jmp    8027a6 <alloc_block+0x3a1>
  802794:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802797:	48                   	dec    %eax
  802798:	c1 e0 04             	shl    $0x4,%eax
  80279b:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8027a1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027a4:	89 02                	mov    %eax,(%edx)
  8027a6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027a9:	48                   	dec    %eax
  8027aa:	c1 e0 04             	shl    $0x4,%eax
  8027ad:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8027b3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027b6:	89 02                	mov    %eax,(%edx)
  8027b8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027bb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027c5:	48                   	dec    %eax
  8027c6:	89 c2                	mov    %eax,%edx
  8027c8:	c1 e2 04             	shl    $0x4,%edx
  8027cb:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8027d1:	8b 12                	mov    (%edx),%edx
  8027d3:	42                   	inc    %edx
  8027d4:	c1 e0 04             	shl    $0x4,%eax
  8027d7:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027dc:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8027de:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8027e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027e4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027e7:	0f 87 c5 fd ff ff    	ja     8025b2 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8027ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027f0:	c1 e0 04             	shl    $0x4,%eax
  8027f3:	05 60 40 80 00       	add    $0x804060,%eax
  8027f8:	8b 00                	mov    (%eax),%eax
  8027fa:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8027fd:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802801:	75 14                	jne    802817 <alloc_block+0x412>
  802803:	83 ec 04             	sub    $0x4,%esp
  802806:	68 d7 39 80 00       	push   $0x8039d7
  80280b:	6a 6e                	push   $0x6e
  80280d:	68 bf 39 80 00       	push   $0x8039bf
  802812:	e8 7f 06 00 00       	call   802e96 <_panic>
  802817:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80281a:	8b 40 02             	mov    0x2(%eax),%eax
  80281d:	85 c0                	test   %eax,%eax
  80281f:	74 11                	je     802832 <alloc_block+0x42d>
  802821:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802824:	8b 40 02             	mov    0x2(%eax),%eax
  802827:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80282a:	8b 52 06             	mov    0x6(%edx),%edx
  80282d:	89 50 06             	mov    %edx,0x6(%eax)
  802830:	eb 14                	jmp    802846 <alloc_block+0x441>
  802832:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802835:	8b 40 06             	mov    0x6(%eax),%eax
  802838:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80283b:	c1 e2 04             	shl    $0x4,%edx
  80283e:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802844:	89 02                	mov    %eax,(%edx)
  802846:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802849:	8b 40 06             	mov    0x6(%eax),%eax
  80284c:	85 c0                	test   %eax,%eax
  80284e:	74 11                	je     802861 <alloc_block+0x45c>
  802850:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802853:	8b 40 06             	mov    0x6(%eax),%eax
  802856:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802859:	8b 52 02             	mov    0x2(%edx),%edx
  80285c:	89 50 02             	mov    %edx,0x2(%eax)
  80285f:	eb 14                	jmp    802875 <alloc_block+0x470>
  802861:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802864:	8b 40 02             	mov    0x2(%eax),%eax
  802867:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80286a:	c1 e2 04             	shl    $0x4,%edx
  80286d:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802873:	89 02                	mov    %eax,(%edx)
  802875:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802878:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80287f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802882:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802889:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80288c:	c1 e0 04             	shl    $0x4,%eax
  80288f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802894:	8b 00                	mov    (%eax),%eax
  802896:	8d 50 ff             	lea    -0x1(%eax),%edx
  802899:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80289c:	c1 e0 04             	shl    $0x4,%eax
  80289f:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028a4:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8028a6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028a9:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8028ad:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028b0:	83 c0 0a             	add    $0xa,%eax
  8028b3:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8028b6:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8028b9:	c9                   	leave  
  8028ba:	c3                   	ret    

008028bb <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8028bb:	55                   	push   %ebp
  8028bc:	89 e5                	mov    %esp,%ebp
  8028be:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8028c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c4:	83 e8 0a             	sub    $0xa,%eax
  8028c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8028ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028cd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8028d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d3:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8028d7:	e9 1a 01 00 00       	jmp    8029f6 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028df:	83 c0 0a             	add    $0xa,%eax
  8028e2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8028e5:	ff 75 ec             	pushl  -0x14(%ebp)
  8028e8:	e8 e8 fa ff ff       	call   8023d5 <get_block_size>
  8028ed:	83 c4 04             	add    $0x4,%esp
  8028f0:	33 45 f4             	xor    -0xc(%ebp),%eax
  8028f3:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8028f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028f9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8028fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ff:	8a 40 01             	mov    0x1(%eax),%al
  802902:	3c 01                	cmp    $0x1,%al
  802904:	0f 85 f9 00 00 00    	jne    802a03 <free_block+0x148>
  80290a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80290d:	8a 10                	mov    (%eax),%dl
  80290f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802912:	8a 00                	mov    (%eax),%al
  802914:	38 c2                	cmp    %al,%dl
  802916:	0f 85 e7 00 00 00    	jne    802a03 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80291c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80291f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802922:	73 06                	jae    80292a <free_block+0x6f>
  802924:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802927:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80292a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80292e:	75 17                	jne    802947 <free_block+0x8c>
  802930:	83 ec 04             	sub    $0x4,%esp
  802933:	68 d7 39 80 00       	push   $0x8039d7
  802938:	68 83 00 00 00       	push   $0x83
  80293d:	68 bf 39 80 00       	push   $0x8039bf
  802942:	e8 4f 05 00 00       	call   802e96 <_panic>
  802947:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294a:	8b 40 02             	mov    0x2(%eax),%eax
  80294d:	85 c0                	test   %eax,%eax
  80294f:	74 11                	je     802962 <free_block+0xa7>
  802951:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802954:	8b 40 02             	mov    0x2(%eax),%eax
  802957:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80295a:	8b 52 06             	mov    0x6(%edx),%edx
  80295d:	89 50 06             	mov    %edx,0x6(%eax)
  802960:	eb 19                	jmp    80297b <free_block+0xc0>
  802962:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802965:	8a 00                	mov    (%eax),%al
  802967:	0f b6 d0             	movzbl %al,%edx
  80296a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80296d:	8b 40 06             	mov    0x6(%eax),%eax
  802970:	c1 e2 04             	shl    $0x4,%edx
  802973:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802979:	89 02                	mov    %eax,(%edx)
  80297b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80297e:	8b 40 06             	mov    0x6(%eax),%eax
  802981:	85 c0                	test   %eax,%eax
  802983:	74 11                	je     802996 <free_block+0xdb>
  802985:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802988:	8b 40 06             	mov    0x6(%eax),%eax
  80298b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80298e:	8b 52 02             	mov    0x2(%edx),%edx
  802991:	89 50 02             	mov    %edx,0x2(%eax)
  802994:	eb 19                	jmp    8029af <free_block+0xf4>
  802996:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802999:	8a 00                	mov    (%eax),%al
  80299b:	0f b6 d0             	movzbl %al,%edx
  80299e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a1:	8b 40 02             	mov    0x2(%eax),%eax
  8029a4:	c1 e2 04             	shl    $0x4,%edx
  8029a7:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8029ad:	89 02                	mov    %eax,(%edx)
  8029af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029b2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029bc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c6:	8a 00                	mov    (%eax),%al
  8029c8:	0f b6 c0             	movzbl %al,%eax
  8029cb:	89 c2                	mov    %eax,%edx
  8029cd:	c1 e2 04             	shl    $0x4,%edx
  8029d0:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8029d6:	8b 12                	mov    (%edx),%edx
  8029d8:	4a                   	dec    %edx
  8029d9:	c1 e0 04             	shl    $0x4,%eax
  8029dc:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029e1:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8029e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8029e9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ec:	8a 00                	mov    (%eax),%al
  8029ee:	8d 50 01             	lea    0x1(%eax),%edx
  8029f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f4:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8029f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f9:	8a 00                	mov    (%eax),%al
  8029fb:	3c 0b                	cmp    $0xb,%al
  8029fd:	0f 86 d9 fe ff ff    	jbe    8028dc <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802a03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a06:	8a 00                	mov    (%eax),%al
  802a08:	3c 0b                	cmp    $0xb,%al
  802a0a:	76 1c                	jbe    802a28 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802a0c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a0f:	83 c0 0a             	add    $0xa,%eax
  802a12:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802a15:	83 ec 0c             	sub    $0xc,%esp
  802a18:	ff 75 e0             	pushl  -0x20(%ebp)
  802a1b:	e8 b9 ed ff ff       	call   8017d9 <delete_buddy_space>
  802a20:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802a23:	e9 af 00 00 00       	jmp    802ad7 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802a28:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a2c:	75 17                	jne    802a45 <free_block+0x18a>
  802a2e:	83 ec 04             	sub    $0x4,%esp
  802a31:	68 9c 39 80 00       	push   $0x80399c
  802a36:	68 8d 00 00 00       	push   $0x8d
  802a3b:	68 bf 39 80 00       	push   $0x8039bf
  802a40:	e8 51 04 00 00       	call   802e96 <_panic>
  802a45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a48:	8a 00                	mov    (%eax),%al
  802a4a:	0f b6 c0             	movzbl %al,%eax
  802a4d:	c1 e0 04             	shl    $0x4,%eax
  802a50:	05 60 40 80 00       	add    $0x804060,%eax
  802a55:	8b 10                	mov    (%eax),%edx
  802a57:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5a:	89 50 02             	mov    %edx,0x2(%eax)
  802a5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a60:	8b 40 02             	mov    0x2(%eax),%eax
  802a63:	85 c0                	test   %eax,%eax
  802a65:	74 1a                	je     802a81 <free_block+0x1c6>
  802a67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a6a:	8a 00                	mov    (%eax),%al
  802a6c:	0f b6 c0             	movzbl %al,%eax
  802a6f:	c1 e0 04             	shl    $0x4,%eax
  802a72:	05 60 40 80 00       	add    $0x804060,%eax
  802a77:	8b 00                	mov    (%eax),%eax
  802a79:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a7c:	89 50 06             	mov    %edx,0x6(%eax)
  802a7f:	eb 16                	jmp    802a97 <free_block+0x1dc>
  802a81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a84:	8a 00                	mov    (%eax),%al
  802a86:	0f b6 c0             	movzbl %al,%eax
  802a89:	c1 e0 04             	shl    $0x4,%eax
  802a8c:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a95:	89 02                	mov    %eax,(%edx)
  802a97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a9a:	8a 00                	mov    (%eax),%al
  802a9c:	0f b6 c0             	movzbl %al,%eax
  802a9f:	c1 e0 04             	shl    $0x4,%eax
  802aa2:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802aa8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aab:	89 02                	mov    %eax,(%edx)
  802aad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ab7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aba:	8a 00                	mov    (%eax),%al
  802abc:	0f b6 c0             	movzbl %al,%eax
  802abf:	89 c2                	mov    %eax,%edx
  802ac1:	c1 e2 04             	shl    $0x4,%edx
  802ac4:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802aca:	8b 12                	mov    (%edx),%edx
  802acc:	42                   	inc    %edx
  802acd:	c1 e0 04             	shl    $0x4,%eax
  802ad0:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ad5:	89 10                	mov    %edx,(%eax)
}
  802ad7:	90                   	nop
  802ad8:	c9                   	leave  
  802ad9:	c3                   	ret    

00802ada <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802ada:	55                   	push   %ebp
  802adb:	89 e5                	mov    %esp,%ebp
  802add:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  802ae0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae3:	83 e8 0a             	sub    $0xa,%eax
  802ae6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802ae9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aec:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802aef:	8b 45 0c             	mov    0xc(%ebp),%eax
  802af2:	83 c0 0a             	add    $0xa,%eax
  802af5:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802af8:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802aff:	eb 1e                	jmp    802b1f <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  802b01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b04:	ba 01 00 00 00       	mov    $0x1,%edx
  802b09:	88 c1                	mov    %al,%cl
  802b0b:	d3 e2                	shl    %cl,%edx
  802b0d:	89 d0                	mov    %edx,%eax
  802b0f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802b12:	72 08                	jb     802b1c <realloc_block+0x42>
			needed_level=i;
  802b14:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b17:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802b1a:	eb 09                	jmp    802b25 <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802b1c:	ff 45 f0             	incl   -0x10(%ebp)
  802b1f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b23:	7e dc                	jle    802b01 <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  802b25:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b28:	8a 00                	mov    (%eax),%al
  802b2a:	0f b6 c0             	movzbl %al,%eax
  802b2d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b30:	0f 8c 0b 01 00 00    	jl     802c41 <realloc_block+0x167>
		while(cur->level>needed_level){
  802b36:	e9 ed 00 00 00       	jmp    802c28 <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  802b3b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b3e:	8a 00                	mov    (%eax),%al
  802b40:	0f b6 c0             	movzbl %al,%eax
  802b43:	48                   	dec    %eax
  802b44:	ba 01 00 00 00       	mov    $0x1,%edx
  802b49:	88 c1                	mov    %al,%cl
  802b4b:	d3 e2                	shl    %cl,%edx
  802b4d:	89 d0                	mov    %edx,%eax
  802b4f:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802b52:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802b55:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b58:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802b5b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b5e:	8a 00                	mov    (%eax),%al
  802b60:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b66:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802b68:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b6b:	8a 10                	mov    (%eax),%dl
  802b6d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b70:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802b72:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b75:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802b79:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b7d:	75 17                	jne    802b96 <realloc_block+0xbc>
  802b7f:	83 ec 04             	sub    $0x4,%esp
  802b82:	68 9c 39 80 00       	push   $0x80399c
  802b87:	68 ae 00 00 00       	push   $0xae
  802b8c:	68 bf 39 80 00       	push   $0x8039bf
  802b91:	e8 00 03 00 00       	call   802e96 <_panic>
  802b96:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b99:	8a 00                	mov    (%eax),%al
  802b9b:	0f b6 c0             	movzbl %al,%eax
  802b9e:	c1 e0 04             	shl    $0x4,%eax
  802ba1:	05 60 40 80 00       	add    $0x804060,%eax
  802ba6:	8b 10                	mov    (%eax),%edx
  802ba8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bab:	89 50 02             	mov    %edx,0x2(%eax)
  802bae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb1:	8b 40 02             	mov    0x2(%eax),%eax
  802bb4:	85 c0                	test   %eax,%eax
  802bb6:	74 1a                	je     802bd2 <realloc_block+0xf8>
  802bb8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bbb:	8a 00                	mov    (%eax),%al
  802bbd:	0f b6 c0             	movzbl %al,%eax
  802bc0:	c1 e0 04             	shl    $0x4,%eax
  802bc3:	05 60 40 80 00       	add    $0x804060,%eax
  802bc8:	8b 00                	mov    (%eax),%eax
  802bca:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bcd:	89 50 06             	mov    %edx,0x6(%eax)
  802bd0:	eb 16                	jmp    802be8 <realloc_block+0x10e>
  802bd2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd5:	8a 00                	mov    (%eax),%al
  802bd7:	0f b6 c0             	movzbl %al,%eax
  802bda:	c1 e0 04             	shl    $0x4,%eax
  802bdd:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802be3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802be6:	89 02                	mov    %eax,(%edx)
  802be8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802beb:	8a 00                	mov    (%eax),%al
  802bed:	0f b6 c0             	movzbl %al,%eax
  802bf0:	c1 e0 04             	shl    $0x4,%eax
  802bf3:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bf9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bfc:	89 02                	mov    %eax,(%edx)
  802bfe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c01:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c08:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c0b:	8a 00                	mov    (%eax),%al
  802c0d:	0f b6 c0             	movzbl %al,%eax
  802c10:	89 c2                	mov    %eax,%edx
  802c12:	c1 e2 04             	shl    $0x4,%edx
  802c15:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802c1b:	8b 12                	mov    (%edx),%edx
  802c1d:	42                   	inc    %edx
  802c1e:	c1 e0 04             	shl    $0x4,%eax
  802c21:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c26:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802c28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c2b:	8a 00                	mov    (%eax),%al
  802c2d:	0f b6 c0             	movzbl %al,%eax
  802c30:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c33:	0f 8f 02 ff ff ff    	jg     802b3b <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802c39:	8b 45 08             	mov    0x8(%ebp),%eax
  802c3c:	e9 11 02 00 00       	jmp    802e52 <realloc_block+0x378>
	}
	uint32 check_address=address;
  802c41:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c44:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802c47:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c4a:	8a 00                	mov    (%eax),%al
  802c4c:	0f b6 c0             	movzbl %al,%eax
  802c4f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802c52:	eb 42                	jmp    802c96 <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c54:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c57:	ba 01 00 00 00       	mov    $0x1,%edx
  802c5c:	88 c1                	mov    %al,%cl
  802c5e:	d3 e2                	shl    %cl,%edx
  802c60:	89 d0                	mov    %edx,%eax
  802c62:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c65:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c68:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c6b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802c6e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c71:	8a 40 01             	mov    0x1(%eax),%al
  802c74:	3c 01                	cmp    $0x1,%al
  802c76:	75 26                	jne    802c9e <realloc_block+0x1c4>
  802c78:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c7b:	8a 00                	mov    (%eax),%al
  802c7d:	0f b6 c0             	movzbl %al,%eax
  802c80:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802c83:	75 19                	jne    802c9e <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  802c85:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c88:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c8b:	73 06                	jae    802c93 <realloc_block+0x1b9>
  802c8d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c90:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c93:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802c96:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c99:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c9c:	7c b6                	jl     802c54 <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802c9e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ca1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ca4:	0f 85 56 01 00 00    	jne    802e00 <realloc_block+0x326>
		check_address=address;
  802caa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cad:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802cb0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cb3:	8a 00                	mov    (%eax),%al
  802cb5:	0f b6 c0             	movzbl %al,%eax
  802cb8:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802cbb:	e9 e4 00 00 00       	jmp    802da4 <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802cc0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cc3:	ba 01 00 00 00       	mov    $0x1,%edx
  802cc8:	88 c1                	mov    %al,%cl
  802cca:	d3 e2                	shl    %cl,%edx
  802ccc:	89 d0                	mov    %edx,%eax
  802cce:	33 45 ec             	xor    -0x14(%ebp),%eax
  802cd1:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802cd4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cd7:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802cda:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802cde:	75 17                	jne    802cf7 <realloc_block+0x21d>
  802ce0:	83 ec 04             	sub    $0x4,%esp
  802ce3:	68 d7 39 80 00       	push   $0x8039d7
  802ce8:	68 c4 00 00 00       	push   $0xc4
  802ced:	68 bf 39 80 00       	push   $0x8039bf
  802cf2:	e8 9f 01 00 00       	call   802e96 <_panic>
  802cf7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cfa:	8b 40 02             	mov    0x2(%eax),%eax
  802cfd:	85 c0                	test   %eax,%eax
  802cff:	74 11                	je     802d12 <realloc_block+0x238>
  802d01:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d04:	8b 40 02             	mov    0x2(%eax),%eax
  802d07:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d0a:	8b 52 06             	mov    0x6(%edx),%edx
  802d0d:	89 50 06             	mov    %edx,0x6(%eax)
  802d10:	eb 19                	jmp    802d2b <realloc_block+0x251>
  802d12:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d15:	8a 00                	mov    (%eax),%al
  802d17:	0f b6 d0             	movzbl %al,%edx
  802d1a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d1d:	8b 40 06             	mov    0x6(%eax),%eax
  802d20:	c1 e2 04             	shl    $0x4,%edx
  802d23:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d29:	89 02                	mov    %eax,(%edx)
  802d2b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d2e:	8b 40 06             	mov    0x6(%eax),%eax
  802d31:	85 c0                	test   %eax,%eax
  802d33:	74 11                	je     802d46 <realloc_block+0x26c>
  802d35:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d38:	8b 40 06             	mov    0x6(%eax),%eax
  802d3b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d3e:	8b 52 02             	mov    0x2(%edx),%edx
  802d41:	89 50 02             	mov    %edx,0x2(%eax)
  802d44:	eb 19                	jmp    802d5f <realloc_block+0x285>
  802d46:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d49:	8a 00                	mov    (%eax),%al
  802d4b:	0f b6 d0             	movzbl %al,%edx
  802d4e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d51:	8b 40 02             	mov    0x2(%eax),%eax
  802d54:	c1 e2 04             	shl    $0x4,%edx
  802d57:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d5d:	89 02                	mov    %eax,(%edx)
  802d5f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d62:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d69:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d6c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d73:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d76:	8a 00                	mov    (%eax),%al
  802d78:	0f b6 c0             	movzbl %al,%eax
  802d7b:	89 c2                	mov    %eax,%edx
  802d7d:	c1 e2 04             	shl    $0x4,%edx
  802d80:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d86:	8b 12                	mov    (%edx),%edx
  802d88:	4a                   	dec    %edx
  802d89:	c1 e0 04             	shl    $0x4,%eax
  802d8c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d91:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802d93:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d96:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d99:	73 06                	jae    802da1 <realloc_block+0x2c7>
  802d9b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d9e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802da1:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802da4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802da7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802daa:	0f 8c 10 ff ff ff    	jl     802cc0 <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802db0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db3:	83 c0 0a             	add    $0xa,%eax
  802db6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802db9:	8b 45 08             	mov    0x8(%ebp),%eax
  802dbc:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802dbf:	74 23                	je     802de4 <realloc_block+0x30a>
  802dc1:	83 ec 0c             	sub    $0xc,%esp
  802dc4:	ff 75 08             	pushl  0x8(%ebp)
  802dc7:	e8 09 f6 ff ff       	call   8023d5 <get_block_size>
  802dcc:	83 c4 10             	add    $0x10,%esp
  802dcf:	83 e8 0a             	sub    $0xa,%eax
  802dd2:	83 ec 04             	sub    $0x4,%esp
  802dd5:	50                   	push   %eax
  802dd6:	ff 75 08             	pushl  0x8(%ebp)
  802dd9:	ff 75 c0             	pushl  -0x40(%ebp)
  802ddc:	e8 1b e3 ff ff       	call   8010fc <memmove>
  802de1:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802de4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de7:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802dea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ded:	88 c2                	mov    %al,%dl
  802def:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802df2:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802df4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802df7:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802dfb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dfe:	eb 52                	jmp    802e52 <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  802e00:	83 ec 0c             	sub    $0xc,%esp
  802e03:	ff 75 0c             	pushl  0xc(%ebp)
  802e06:	e8 fa f5 ff ff       	call   802405 <alloc_block>
  802e0b:	83 c4 10             	add    $0x10,%esp
  802e0e:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802e11:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802e15:	74 36                	je     802e4d <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e17:	83 ec 0c             	sub    $0xc,%esp
  802e1a:	ff 75 08             	pushl  0x8(%ebp)
  802e1d:	e8 b3 f5 ff ff       	call   8023d5 <get_block_size>
  802e22:	83 c4 10             	add    $0x10,%esp
  802e25:	83 e8 0a             	sub    $0xa,%eax
  802e28:	83 ec 04             	sub    $0x4,%esp
  802e2b:	50                   	push   %eax
  802e2c:	ff 75 08             	pushl  0x8(%ebp)
  802e2f:	ff 75 b8             	pushl  -0x48(%ebp)
  802e32:	e8 4d e2 ff ff       	call   801084 <memcpy>
  802e37:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802e3a:	83 ec 0c             	sub    $0xc,%esp
  802e3d:	ff 75 08             	pushl  0x8(%ebp)
  802e40:	e8 76 fa ff ff       	call   8028bb <free_block>
  802e45:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802e48:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802e4b:	eb 05                	jmp    802e52 <realloc_block+0x378>
	}
	return NULL;
  802e4d:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802e52:	c9                   	leave  
  802e53:	c3                   	ret    

00802e54 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802e54:	55                   	push   %ebp
  802e55:	89 e5                	mov    %esp,%ebp
  802e57:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  802e5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e5d:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802e60:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802e64:	83 ec 0c             	sub    $0xc,%esp
  802e67:	50                   	push   %eax
  802e68:	e8 22 f1 ff ff       	call   801f8f <sys_cputc>
  802e6d:	83 c4 10             	add    $0x10,%esp
}
  802e70:	90                   	nop
  802e71:	c9                   	leave  
  802e72:	c3                   	ret    

00802e73 <getchar>:


int
getchar(void)
{
  802e73:	55                   	push   %ebp
  802e74:	89 e5                	mov    %esp,%ebp
  802e76:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  802e79:	e8 b0 ef ff ff       	call   801e2e <sys_cgetc>
  802e7e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e81:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e85:	74 f2                	je     802e79 <getchar+0x6>
	return c;
  802e87:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802e8a:	c9                   	leave  
  802e8b:	c3                   	ret    

00802e8c <iscons>:

int iscons(int fdnum)
{
  802e8c:	55                   	push   %ebp
  802e8d:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  802e8f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802e94:	5d                   	pop    %ebp
  802e95:	c3                   	ret    

00802e96 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802e96:	55                   	push   %ebp
  802e97:	89 e5                	mov    %esp,%ebp
  802e99:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802e9c:	8d 45 10             	lea    0x10(%ebp),%eax
  802e9f:	83 c0 04             	add    $0x4,%eax
  802ea2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802ea5:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802eaa:	85 c0                	test   %eax,%eax
  802eac:	74 16                	je     802ec4 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802eae:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802eb3:	83 ec 08             	sub    $0x8,%esp
  802eb6:	50                   	push   %eax
  802eb7:	68 f8 39 80 00       	push   $0x8039f8
  802ebc:	e8 51 d6 ff ff       	call   800512 <cprintf>
  802ec1:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802ec4:	a1 04 40 80 00       	mov    0x804004,%eax
  802ec9:	83 ec 0c             	sub    $0xc,%esp
  802ecc:	ff 75 0c             	pushl  0xc(%ebp)
  802ecf:	ff 75 08             	pushl  0x8(%ebp)
  802ed2:	50                   	push   %eax
  802ed3:	68 00 3a 80 00       	push   $0x803a00
  802ed8:	6a 74                	push   $0x74
  802eda:	e8 60 d6 ff ff       	call   80053f <cprintf_colored>
  802edf:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802ee2:	8b 45 10             	mov    0x10(%ebp),%eax
  802ee5:	83 ec 08             	sub    $0x8,%esp
  802ee8:	ff 75 f4             	pushl  -0xc(%ebp)
  802eeb:	50                   	push   %eax
  802eec:	e8 b2 d5 ff ff       	call   8004a3 <vcprintf>
  802ef1:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802ef4:	83 ec 08             	sub    $0x8,%esp
  802ef7:	6a 00                	push   $0x0
  802ef9:	68 28 3a 80 00       	push   $0x803a28
  802efe:	e8 a0 d5 ff ff       	call   8004a3 <vcprintf>
  802f03:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802f06:	e8 19 d5 ff ff       	call   800424 <exit>

	// should not return here
	while (1) ;
  802f0b:	eb fe                	jmp    802f0b <_panic+0x75>

00802f0d <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802f0d:	55                   	push   %ebp
  802f0e:	89 e5                	mov    %esp,%ebp
  802f10:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802f13:	a1 20 40 80 00       	mov    0x804020,%eax
  802f18:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802f1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f21:	39 c2                	cmp    %eax,%edx
  802f23:	74 14                	je     802f39 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802f25:	83 ec 04             	sub    $0x4,%esp
  802f28:	68 2c 3a 80 00       	push   $0x803a2c
  802f2d:	6a 26                	push   $0x26
  802f2f:	68 78 3a 80 00       	push   $0x803a78
  802f34:	e8 5d ff ff ff       	call   802e96 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802f39:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802f40:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802f47:	e9 c5 00 00 00       	jmp    803011 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802f4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f56:	8b 45 08             	mov    0x8(%ebp),%eax
  802f59:	01 d0                	add    %edx,%eax
  802f5b:	8b 00                	mov    (%eax),%eax
  802f5d:	85 c0                	test   %eax,%eax
  802f5f:	75 08                	jne    802f69 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802f61:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802f64:	e9 a5 00 00 00       	jmp    80300e <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802f69:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802f70:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802f77:	eb 69                	jmp    802fe2 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802f79:	a1 20 40 80 00       	mov    0x804020,%eax
  802f7e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802f84:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802f87:	89 d0                	mov    %edx,%eax
  802f89:	01 c0                	add    %eax,%eax
  802f8b:	01 d0                	add    %edx,%eax
  802f8d:	c1 e0 03             	shl    $0x3,%eax
  802f90:	01 c8                	add    %ecx,%eax
  802f92:	8a 40 04             	mov    0x4(%eax),%al
  802f95:	84 c0                	test   %al,%al
  802f97:	75 46                	jne    802fdf <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802f99:	a1 20 40 80 00       	mov    0x804020,%eax
  802f9e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802fa4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802fa7:	89 d0                	mov    %edx,%eax
  802fa9:	01 c0                	add    %eax,%eax
  802fab:	01 d0                	add    %edx,%eax
  802fad:	c1 e0 03             	shl    $0x3,%eax
  802fb0:	01 c8                	add    %ecx,%eax
  802fb2:	8b 00                	mov    (%eax),%eax
  802fb4:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802fb7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802fba:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802fbf:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802fc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc4:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802fcb:	8b 45 08             	mov    0x8(%ebp),%eax
  802fce:	01 c8                	add    %ecx,%eax
  802fd0:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802fd2:	39 c2                	cmp    %eax,%edx
  802fd4:	75 09                	jne    802fdf <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802fd6:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802fdd:	eb 15                	jmp    802ff4 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802fdf:	ff 45 e8             	incl   -0x18(%ebp)
  802fe2:	a1 20 40 80 00       	mov    0x804020,%eax
  802fe7:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802fed:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ff0:	39 c2                	cmp    %eax,%edx
  802ff2:	77 85                	ja     802f79 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802ff4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802ff8:	75 14                	jne    80300e <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802ffa:	83 ec 04             	sub    $0x4,%esp
  802ffd:	68 84 3a 80 00       	push   $0x803a84
  803002:	6a 3a                	push   $0x3a
  803004:	68 78 3a 80 00       	push   $0x803a78
  803009:	e8 88 fe ff ff       	call   802e96 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80300e:	ff 45 f0             	incl   -0x10(%ebp)
  803011:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803014:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803017:	0f 8c 2f ff ff ff    	jl     802f4c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80301d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803024:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80302b:	eb 26                	jmp    803053 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80302d:	a1 20 40 80 00       	mov    0x804020,%eax
  803032:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803038:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80303b:	89 d0                	mov    %edx,%eax
  80303d:	01 c0                	add    %eax,%eax
  80303f:	01 d0                	add    %edx,%eax
  803041:	c1 e0 03             	shl    $0x3,%eax
  803044:	01 c8                	add    %ecx,%eax
  803046:	8a 40 04             	mov    0x4(%eax),%al
  803049:	3c 01                	cmp    $0x1,%al
  80304b:	75 03                	jne    803050 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80304d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803050:	ff 45 e0             	incl   -0x20(%ebp)
  803053:	a1 20 40 80 00       	mov    0x804020,%eax
  803058:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80305e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803061:	39 c2                	cmp    %eax,%edx
  803063:	77 c8                	ja     80302d <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803065:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803068:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80306b:	74 14                	je     803081 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80306d:	83 ec 04             	sub    $0x4,%esp
  803070:	68 d8 3a 80 00       	push   $0x803ad8
  803075:	6a 44                	push   $0x44
  803077:	68 78 3a 80 00       	push   $0x803a78
  80307c:	e8 15 fe ff ff       	call   802e96 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803081:	90                   	nop
  803082:	c9                   	leave  
  803083:	c3                   	ret    

00803084 <__udivdi3>:
  803084:	55                   	push   %ebp
  803085:	57                   	push   %edi
  803086:	56                   	push   %esi
  803087:	53                   	push   %ebx
  803088:	83 ec 1c             	sub    $0x1c,%esp
  80308b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80308f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803093:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803097:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80309b:	89 ca                	mov    %ecx,%edx
  80309d:	89 f8                	mov    %edi,%eax
  80309f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8030a3:	85 f6                	test   %esi,%esi
  8030a5:	75 2d                	jne    8030d4 <__udivdi3+0x50>
  8030a7:	39 cf                	cmp    %ecx,%edi
  8030a9:	77 65                	ja     803110 <__udivdi3+0x8c>
  8030ab:	89 fd                	mov    %edi,%ebp
  8030ad:	85 ff                	test   %edi,%edi
  8030af:	75 0b                	jne    8030bc <__udivdi3+0x38>
  8030b1:	b8 01 00 00 00       	mov    $0x1,%eax
  8030b6:	31 d2                	xor    %edx,%edx
  8030b8:	f7 f7                	div    %edi
  8030ba:	89 c5                	mov    %eax,%ebp
  8030bc:	31 d2                	xor    %edx,%edx
  8030be:	89 c8                	mov    %ecx,%eax
  8030c0:	f7 f5                	div    %ebp
  8030c2:	89 c1                	mov    %eax,%ecx
  8030c4:	89 d8                	mov    %ebx,%eax
  8030c6:	f7 f5                	div    %ebp
  8030c8:	89 cf                	mov    %ecx,%edi
  8030ca:	89 fa                	mov    %edi,%edx
  8030cc:	83 c4 1c             	add    $0x1c,%esp
  8030cf:	5b                   	pop    %ebx
  8030d0:	5e                   	pop    %esi
  8030d1:	5f                   	pop    %edi
  8030d2:	5d                   	pop    %ebp
  8030d3:	c3                   	ret    
  8030d4:	39 ce                	cmp    %ecx,%esi
  8030d6:	77 28                	ja     803100 <__udivdi3+0x7c>
  8030d8:	0f bd fe             	bsr    %esi,%edi
  8030db:	83 f7 1f             	xor    $0x1f,%edi
  8030de:	75 40                	jne    803120 <__udivdi3+0x9c>
  8030e0:	39 ce                	cmp    %ecx,%esi
  8030e2:	72 0a                	jb     8030ee <__udivdi3+0x6a>
  8030e4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8030e8:	0f 87 9e 00 00 00    	ja     80318c <__udivdi3+0x108>
  8030ee:	b8 01 00 00 00       	mov    $0x1,%eax
  8030f3:	89 fa                	mov    %edi,%edx
  8030f5:	83 c4 1c             	add    $0x1c,%esp
  8030f8:	5b                   	pop    %ebx
  8030f9:	5e                   	pop    %esi
  8030fa:	5f                   	pop    %edi
  8030fb:	5d                   	pop    %ebp
  8030fc:	c3                   	ret    
  8030fd:	8d 76 00             	lea    0x0(%esi),%esi
  803100:	31 ff                	xor    %edi,%edi
  803102:	31 c0                	xor    %eax,%eax
  803104:	89 fa                	mov    %edi,%edx
  803106:	83 c4 1c             	add    $0x1c,%esp
  803109:	5b                   	pop    %ebx
  80310a:	5e                   	pop    %esi
  80310b:	5f                   	pop    %edi
  80310c:	5d                   	pop    %ebp
  80310d:	c3                   	ret    
  80310e:	66 90                	xchg   %ax,%ax
  803110:	89 d8                	mov    %ebx,%eax
  803112:	f7 f7                	div    %edi
  803114:	31 ff                	xor    %edi,%edi
  803116:	89 fa                	mov    %edi,%edx
  803118:	83 c4 1c             	add    $0x1c,%esp
  80311b:	5b                   	pop    %ebx
  80311c:	5e                   	pop    %esi
  80311d:	5f                   	pop    %edi
  80311e:	5d                   	pop    %ebp
  80311f:	c3                   	ret    
  803120:	bd 20 00 00 00       	mov    $0x20,%ebp
  803125:	89 eb                	mov    %ebp,%ebx
  803127:	29 fb                	sub    %edi,%ebx
  803129:	89 f9                	mov    %edi,%ecx
  80312b:	d3 e6                	shl    %cl,%esi
  80312d:	89 c5                	mov    %eax,%ebp
  80312f:	88 d9                	mov    %bl,%cl
  803131:	d3 ed                	shr    %cl,%ebp
  803133:	89 e9                	mov    %ebp,%ecx
  803135:	09 f1                	or     %esi,%ecx
  803137:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80313b:	89 f9                	mov    %edi,%ecx
  80313d:	d3 e0                	shl    %cl,%eax
  80313f:	89 c5                	mov    %eax,%ebp
  803141:	89 d6                	mov    %edx,%esi
  803143:	88 d9                	mov    %bl,%cl
  803145:	d3 ee                	shr    %cl,%esi
  803147:	89 f9                	mov    %edi,%ecx
  803149:	d3 e2                	shl    %cl,%edx
  80314b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80314f:	88 d9                	mov    %bl,%cl
  803151:	d3 e8                	shr    %cl,%eax
  803153:	09 c2                	or     %eax,%edx
  803155:	89 d0                	mov    %edx,%eax
  803157:	89 f2                	mov    %esi,%edx
  803159:	f7 74 24 0c          	divl   0xc(%esp)
  80315d:	89 d6                	mov    %edx,%esi
  80315f:	89 c3                	mov    %eax,%ebx
  803161:	f7 e5                	mul    %ebp
  803163:	39 d6                	cmp    %edx,%esi
  803165:	72 19                	jb     803180 <__udivdi3+0xfc>
  803167:	74 0b                	je     803174 <__udivdi3+0xf0>
  803169:	89 d8                	mov    %ebx,%eax
  80316b:	31 ff                	xor    %edi,%edi
  80316d:	e9 58 ff ff ff       	jmp    8030ca <__udivdi3+0x46>
  803172:	66 90                	xchg   %ax,%ax
  803174:	8b 54 24 08          	mov    0x8(%esp),%edx
  803178:	89 f9                	mov    %edi,%ecx
  80317a:	d3 e2                	shl    %cl,%edx
  80317c:	39 c2                	cmp    %eax,%edx
  80317e:	73 e9                	jae    803169 <__udivdi3+0xe5>
  803180:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803183:	31 ff                	xor    %edi,%edi
  803185:	e9 40 ff ff ff       	jmp    8030ca <__udivdi3+0x46>
  80318a:	66 90                	xchg   %ax,%ax
  80318c:	31 c0                	xor    %eax,%eax
  80318e:	e9 37 ff ff ff       	jmp    8030ca <__udivdi3+0x46>
  803193:	90                   	nop

00803194 <__umoddi3>:
  803194:	55                   	push   %ebp
  803195:	57                   	push   %edi
  803196:	56                   	push   %esi
  803197:	53                   	push   %ebx
  803198:	83 ec 1c             	sub    $0x1c,%esp
  80319b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80319f:	8b 74 24 34          	mov    0x34(%esp),%esi
  8031a3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8031a7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8031ab:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8031af:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8031b3:	89 f3                	mov    %esi,%ebx
  8031b5:	89 fa                	mov    %edi,%edx
  8031b7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031bb:	89 34 24             	mov    %esi,(%esp)
  8031be:	85 c0                	test   %eax,%eax
  8031c0:	75 1a                	jne    8031dc <__umoddi3+0x48>
  8031c2:	39 f7                	cmp    %esi,%edi
  8031c4:	0f 86 a2 00 00 00    	jbe    80326c <__umoddi3+0xd8>
  8031ca:	89 c8                	mov    %ecx,%eax
  8031cc:	89 f2                	mov    %esi,%edx
  8031ce:	f7 f7                	div    %edi
  8031d0:	89 d0                	mov    %edx,%eax
  8031d2:	31 d2                	xor    %edx,%edx
  8031d4:	83 c4 1c             	add    $0x1c,%esp
  8031d7:	5b                   	pop    %ebx
  8031d8:	5e                   	pop    %esi
  8031d9:	5f                   	pop    %edi
  8031da:	5d                   	pop    %ebp
  8031db:	c3                   	ret    
  8031dc:	39 f0                	cmp    %esi,%eax
  8031de:	0f 87 ac 00 00 00    	ja     803290 <__umoddi3+0xfc>
  8031e4:	0f bd e8             	bsr    %eax,%ebp
  8031e7:	83 f5 1f             	xor    $0x1f,%ebp
  8031ea:	0f 84 ac 00 00 00    	je     80329c <__umoddi3+0x108>
  8031f0:	bf 20 00 00 00       	mov    $0x20,%edi
  8031f5:	29 ef                	sub    %ebp,%edi
  8031f7:	89 fe                	mov    %edi,%esi
  8031f9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8031fd:	89 e9                	mov    %ebp,%ecx
  8031ff:	d3 e0                	shl    %cl,%eax
  803201:	89 d7                	mov    %edx,%edi
  803203:	89 f1                	mov    %esi,%ecx
  803205:	d3 ef                	shr    %cl,%edi
  803207:	09 c7                	or     %eax,%edi
  803209:	89 e9                	mov    %ebp,%ecx
  80320b:	d3 e2                	shl    %cl,%edx
  80320d:	89 14 24             	mov    %edx,(%esp)
  803210:	89 d8                	mov    %ebx,%eax
  803212:	d3 e0                	shl    %cl,%eax
  803214:	89 c2                	mov    %eax,%edx
  803216:	8b 44 24 08          	mov    0x8(%esp),%eax
  80321a:	d3 e0                	shl    %cl,%eax
  80321c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803220:	8b 44 24 08          	mov    0x8(%esp),%eax
  803224:	89 f1                	mov    %esi,%ecx
  803226:	d3 e8                	shr    %cl,%eax
  803228:	09 d0                	or     %edx,%eax
  80322a:	d3 eb                	shr    %cl,%ebx
  80322c:	89 da                	mov    %ebx,%edx
  80322e:	f7 f7                	div    %edi
  803230:	89 d3                	mov    %edx,%ebx
  803232:	f7 24 24             	mull   (%esp)
  803235:	89 c6                	mov    %eax,%esi
  803237:	89 d1                	mov    %edx,%ecx
  803239:	39 d3                	cmp    %edx,%ebx
  80323b:	0f 82 87 00 00 00    	jb     8032c8 <__umoddi3+0x134>
  803241:	0f 84 91 00 00 00    	je     8032d8 <__umoddi3+0x144>
  803247:	8b 54 24 04          	mov    0x4(%esp),%edx
  80324b:	29 f2                	sub    %esi,%edx
  80324d:	19 cb                	sbb    %ecx,%ebx
  80324f:	89 d8                	mov    %ebx,%eax
  803251:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803255:	d3 e0                	shl    %cl,%eax
  803257:	89 e9                	mov    %ebp,%ecx
  803259:	d3 ea                	shr    %cl,%edx
  80325b:	09 d0                	or     %edx,%eax
  80325d:	89 e9                	mov    %ebp,%ecx
  80325f:	d3 eb                	shr    %cl,%ebx
  803261:	89 da                	mov    %ebx,%edx
  803263:	83 c4 1c             	add    $0x1c,%esp
  803266:	5b                   	pop    %ebx
  803267:	5e                   	pop    %esi
  803268:	5f                   	pop    %edi
  803269:	5d                   	pop    %ebp
  80326a:	c3                   	ret    
  80326b:	90                   	nop
  80326c:	89 fd                	mov    %edi,%ebp
  80326e:	85 ff                	test   %edi,%edi
  803270:	75 0b                	jne    80327d <__umoddi3+0xe9>
  803272:	b8 01 00 00 00       	mov    $0x1,%eax
  803277:	31 d2                	xor    %edx,%edx
  803279:	f7 f7                	div    %edi
  80327b:	89 c5                	mov    %eax,%ebp
  80327d:	89 f0                	mov    %esi,%eax
  80327f:	31 d2                	xor    %edx,%edx
  803281:	f7 f5                	div    %ebp
  803283:	89 c8                	mov    %ecx,%eax
  803285:	f7 f5                	div    %ebp
  803287:	89 d0                	mov    %edx,%eax
  803289:	e9 44 ff ff ff       	jmp    8031d2 <__umoddi3+0x3e>
  80328e:	66 90                	xchg   %ax,%ax
  803290:	89 c8                	mov    %ecx,%eax
  803292:	89 f2                	mov    %esi,%edx
  803294:	83 c4 1c             	add    $0x1c,%esp
  803297:	5b                   	pop    %ebx
  803298:	5e                   	pop    %esi
  803299:	5f                   	pop    %edi
  80329a:	5d                   	pop    %ebp
  80329b:	c3                   	ret    
  80329c:	3b 04 24             	cmp    (%esp),%eax
  80329f:	72 06                	jb     8032a7 <__umoddi3+0x113>
  8032a1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8032a5:	77 0f                	ja     8032b6 <__umoddi3+0x122>
  8032a7:	89 f2                	mov    %esi,%edx
  8032a9:	29 f9                	sub    %edi,%ecx
  8032ab:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8032af:	89 14 24             	mov    %edx,(%esp)
  8032b2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8032b6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8032ba:	8b 14 24             	mov    (%esp),%edx
  8032bd:	83 c4 1c             	add    $0x1c,%esp
  8032c0:	5b                   	pop    %ebx
  8032c1:	5e                   	pop    %esi
  8032c2:	5f                   	pop    %edi
  8032c3:	5d                   	pop    %ebp
  8032c4:	c3                   	ret    
  8032c5:	8d 76 00             	lea    0x0(%esi),%esi
  8032c8:	2b 04 24             	sub    (%esp),%eax
  8032cb:	19 fa                	sbb    %edi,%edx
  8032cd:	89 d1                	mov    %edx,%ecx
  8032cf:	89 c6                	mov    %eax,%esi
  8032d1:	e9 71 ff ff ff       	jmp    803247 <__umoddi3+0xb3>
  8032d6:	66 90                	xchg   %ax,%ax
  8032d8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8032dc:	72 ea                	jb     8032c8 <__umoddi3+0x134>
  8032de:	89 d9                	mov    %ebx,%ecx
  8032e0:	e9 62 ff ff ff       	jmp    803247 <__umoddi3+0xb3>
