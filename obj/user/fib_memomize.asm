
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
  800052:	68 80 2f 80 00       	push   $0x802f80
  800057:	e8 72 0c 00 00       	call   800cce <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp
	index = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e0 fe ff ff    	lea    -0x120(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 74 11 00 00       	call   8011e6 <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f0             	mov    %eax,-0x10(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  800078:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80007b:	40                   	inc    %eax
  80007c:	c1 e0 03             	shl    $0x3,%eax
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	50                   	push   %eax
  800083:	e8 68 17 00 00       	call   8017f0 <malloc>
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
  8000db:	e8 56 19 00 00       	call   801a36 <free>
  8000e0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000e3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000e6:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e9:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ec:	68 9e 2f 80 00       	push   $0x802f9e
  8000f1:	e8 72 04 00 00       	call   800568 <atomic_cprintf>
  8000f6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000f9:	e8 ad 20 00 00       	call   8021ab <inctst>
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
  8001c1:	e8 dd 1e 00 00       	call   8020a3 <sys_getenvindex>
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
  800226:	0f 84 b8 01 00 00    	je     8003e4 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80022c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800232:	bb f0 30 80 00       	mov    $0x8030f0,%ebx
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
  80026a:	e8 34 20 00 00       	call   8022a3 <sys_utilities>
  80026f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800272:	e8 b4 1b 00 00       	call   801e2b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800277:	83 ec 0c             	sub    $0xc,%esp
  80027a:	68 cc 2f 80 00       	push   $0x802fcc
  80027f:	e8 72 02 00 00       	call   8004f6 <cprintf>
  800284:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800287:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80028a:	85 c0                	test   %eax,%eax
  80028c:	74 58                	je     8002e6 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80028e:	e8 2e 20 00 00       	call   8022c1 <sys_get_optimal_num_faults>
  800293:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800296:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80029c:	bb 54 31 80 00       	mov    $0x803154,%ebx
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
  8002c9:	e8 d5 1f 00 00       	call   8022a3 <sys_utilities>
  8002ce:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002d1:	83 ec 08             	sub    $0x8,%esp
  8002d4:	ff 75 dc             	pushl  -0x24(%ebp)
  8002d7:	68 f4 2f 80 00       	push   $0x802ff4
  8002dc:	e8 15 02 00 00       	call   8004f6 <cprintf>
  8002e1:	83 c4 10             	add    $0x10,%esp
  8002e4:	eb 59                	jmp    80033f <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002e6:	a1 20 40 80 00       	mov    0x804020,%eax
  8002eb:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8002f1:	a1 20 40 80 00       	mov    0x804020,%eax
  8002f6:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002fc:	83 ec 04             	sub    $0x4,%esp
  8002ff:	52                   	push   %edx
  800300:	50                   	push   %eax
  800301:	68 18 30 80 00       	push   $0x803018
  800306:	e8 eb 01 00 00       	call   8004f6 <cprintf>
  80030b:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80030e:	a1 20 40 80 00       	mov    0x804020,%eax
  800313:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800319:	a1 20 40 80 00       	mov    0x804020,%eax
  80031e:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800324:	a1 20 40 80 00       	mov    0x804020,%eax
  800329:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80032f:	51                   	push   %ecx
  800330:	52                   	push   %edx
  800331:	50                   	push   %eax
  800332:	68 40 30 80 00       	push   $0x803040
  800337:	e8 ba 01 00 00       	call   8004f6 <cprintf>
  80033c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80033f:	a1 20 40 80 00       	mov    0x804020,%eax
  800344:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80034a:	83 ec 08             	sub    $0x8,%esp
  80034d:	50                   	push   %eax
  80034e:	68 98 30 80 00       	push   $0x803098
  800353:	e8 9e 01 00 00       	call   8004f6 <cprintf>
  800358:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80035b:	83 ec 0c             	sub    $0xc,%esp
  80035e:	68 ac 30 80 00       	push   $0x8030ac
  800363:	e8 8e 01 00 00       	call   8004f6 <cprintf>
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
  80038d:	68 c3 30 80 00       	push   $0x8030c3
  800392:	e8 5f 01 00 00       	call   8004f6 <cprintf>
  800397:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80039a:	ff 45 e4             	incl   -0x1c(%ebp)
  80039d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8003a1:	7e d1                	jle    800374 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8003a3:	83 ec 0c             	sub    $0xc,%esp
  8003a6:	68 d2 30 80 00       	push   $0x8030d2
  8003ab:	e8 46 01 00 00       	call   8004f6 <cprintf>
  8003b0:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8003b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b8:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	50                   	push   %eax
  8003c2:	68 d6 30 80 00       	push   $0x8030d6
  8003c7:	e8 2a 01 00 00       	call   8004f6 <cprintf>
  8003cc:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003cf:	83 ec 0c             	sub    $0xc,%esp
  8003d2:	68 cc 2f 80 00       	push   $0x802fcc
  8003d7:	e8 1a 01 00 00       	call   8004f6 <cprintf>
  8003dc:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003df:	e8 61 1a 00 00       	call   801e45 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003e4:	e8 1f 00 00 00       	call   800408 <exit>
}
  8003e9:	90                   	nop
  8003ea:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003ed:	5b                   	pop    %ebx
  8003ee:	5e                   	pop    %esi
  8003ef:	5f                   	pop    %edi
  8003f0:	5d                   	pop    %ebp
  8003f1:	c3                   	ret    

008003f2 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003f2:	55                   	push   %ebp
  8003f3:	89 e5                	mov    %esp,%ebp
  8003f5:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003f8:	83 ec 0c             	sub    $0xc,%esp
  8003fb:	6a 00                	push   $0x0
  8003fd:	e8 6d 1c 00 00       	call   80206f <sys_destroy_env>
  800402:	83 c4 10             	add    $0x10,%esp
}
  800405:	90                   	nop
  800406:	c9                   	leave  
  800407:	c3                   	ret    

00800408 <exit>:

void
exit(void)
{
  800408:	55                   	push   %ebp
  800409:	89 e5                	mov    %esp,%ebp
  80040b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80040e:	e8 c2 1c 00 00       	call   8020d5 <sys_exit_env>
}
  800413:	90                   	nop
  800414:	c9                   	leave  
  800415:	c3                   	ret    

00800416 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800416:	55                   	push   %ebp
  800417:	89 e5                	mov    %esp,%ebp
  800419:	53                   	push   %ebx
  80041a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80041d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800420:	8b 00                	mov    (%eax),%eax
  800422:	8d 48 01             	lea    0x1(%eax),%ecx
  800425:	8b 55 0c             	mov    0xc(%ebp),%edx
  800428:	89 0a                	mov    %ecx,(%edx)
  80042a:	8b 55 08             	mov    0x8(%ebp),%edx
  80042d:	88 d1                	mov    %dl,%cl
  80042f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800432:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800436:	8b 45 0c             	mov    0xc(%ebp),%eax
  800439:	8b 00                	mov    (%eax),%eax
  80043b:	3d ff 00 00 00       	cmp    $0xff,%eax
  800440:	75 30                	jne    800472 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800442:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  800448:	a0 40 40 80 00       	mov    0x804040,%al
  80044d:	0f b6 c0             	movzbl %al,%eax
  800450:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800453:	8b 09                	mov    (%ecx),%ecx
  800455:	89 cb                	mov    %ecx,%ebx
  800457:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80045a:	83 c1 08             	add    $0x8,%ecx
  80045d:	52                   	push   %edx
  80045e:	50                   	push   %eax
  80045f:	53                   	push   %ebx
  800460:	51                   	push   %ecx
  800461:	e8 81 19 00 00       	call   801de7 <sys_cputs>
  800466:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800469:	8b 45 0c             	mov    0xc(%ebp),%eax
  80046c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800472:	8b 45 0c             	mov    0xc(%ebp),%eax
  800475:	8b 40 04             	mov    0x4(%eax),%eax
  800478:	8d 50 01             	lea    0x1(%eax),%edx
  80047b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80047e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800481:	90                   	nop
  800482:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800485:	c9                   	leave  
  800486:	c3                   	ret    

00800487 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800487:	55                   	push   %ebp
  800488:	89 e5                	mov    %esp,%ebp
  80048a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800490:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800497:	00 00 00 
	b.cnt = 0;
  80049a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8004a1:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8004a4:	ff 75 0c             	pushl  0xc(%ebp)
  8004a7:	ff 75 08             	pushl  0x8(%ebp)
  8004aa:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004b0:	50                   	push   %eax
  8004b1:	68 16 04 80 00       	push   $0x800416
  8004b6:	e8 5a 02 00 00       	call   800715 <vprintfmt>
  8004bb:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8004be:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  8004c4:	a0 40 40 80 00       	mov    0x804040,%al
  8004c9:	0f b6 c0             	movzbl %al,%eax
  8004cc:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8004d2:	52                   	push   %edx
  8004d3:	50                   	push   %eax
  8004d4:	51                   	push   %ecx
  8004d5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004db:	83 c0 08             	add    $0x8,%eax
  8004de:	50                   	push   %eax
  8004df:	e8 03 19 00 00       	call   801de7 <sys_cputs>
  8004e4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8004e7:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8004ee:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8004f4:	c9                   	leave  
  8004f5:	c3                   	ret    

008004f6 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8004f6:	55                   	push   %ebp
  8004f7:	89 e5                	mov    %esp,%ebp
  8004f9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004fc:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800503:	8d 45 0c             	lea    0xc(%ebp),%eax
  800506:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800509:	8b 45 08             	mov    0x8(%ebp),%eax
  80050c:	83 ec 08             	sub    $0x8,%esp
  80050f:	ff 75 f4             	pushl  -0xc(%ebp)
  800512:	50                   	push   %eax
  800513:	e8 6f ff ff ff       	call   800487 <vcprintf>
  800518:	83 c4 10             	add    $0x10,%esp
  80051b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80051e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800521:	c9                   	leave  
  800522:	c3                   	ret    

00800523 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800523:	55                   	push   %ebp
  800524:	89 e5                	mov    %esp,%ebp
  800526:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800529:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800530:	8b 45 08             	mov    0x8(%ebp),%eax
  800533:	c1 e0 08             	shl    $0x8,%eax
  800536:	a3 a8 41 a0 00       	mov    %eax,0xa041a8
	va_start(ap, fmt);
  80053b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80053e:	83 c0 04             	add    $0x4,%eax
  800541:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800544:	8b 45 0c             	mov    0xc(%ebp),%eax
  800547:	83 ec 08             	sub    $0x8,%esp
  80054a:	ff 75 f4             	pushl  -0xc(%ebp)
  80054d:	50                   	push   %eax
  80054e:	e8 34 ff ff ff       	call   800487 <vcprintf>
  800553:	83 c4 10             	add    $0x10,%esp
  800556:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800559:	c7 05 a8 41 a0 00 00 	movl   $0x700,0xa041a8
  800560:	07 00 00 

	return cnt;
  800563:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800566:	c9                   	leave  
  800567:	c3                   	ret    

00800568 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800568:	55                   	push   %ebp
  800569:	89 e5                	mov    %esp,%ebp
  80056b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80056e:	e8 b8 18 00 00       	call   801e2b <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800573:	8d 45 0c             	lea    0xc(%ebp),%eax
  800576:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800579:	8b 45 08             	mov    0x8(%ebp),%eax
  80057c:	83 ec 08             	sub    $0x8,%esp
  80057f:	ff 75 f4             	pushl  -0xc(%ebp)
  800582:	50                   	push   %eax
  800583:	e8 ff fe ff ff       	call   800487 <vcprintf>
  800588:	83 c4 10             	add    $0x10,%esp
  80058b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80058e:	e8 b2 18 00 00       	call   801e45 <sys_unlock_cons>
	return cnt;
  800593:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800596:	c9                   	leave  
  800597:	c3                   	ret    

00800598 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800598:	55                   	push   %ebp
  800599:	89 e5                	mov    %esp,%ebp
  80059b:	53                   	push   %ebx
  80059c:	83 ec 14             	sub    $0x14,%esp
  80059f:	8b 45 10             	mov    0x10(%ebp),%eax
  8005a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8005a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8005a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8005ab:	8b 45 18             	mov    0x18(%ebp),%eax
  8005ae:	ba 00 00 00 00       	mov    $0x0,%edx
  8005b3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8005b6:	77 55                	ja     80060d <printnum+0x75>
  8005b8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8005bb:	72 05                	jb     8005c2 <printnum+0x2a>
  8005bd:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8005c0:	77 4b                	ja     80060d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8005c2:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8005c5:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8005c8:	8b 45 18             	mov    0x18(%ebp),%eax
  8005cb:	ba 00 00 00 00       	mov    $0x0,%edx
  8005d0:	52                   	push   %edx
  8005d1:	50                   	push   %eax
  8005d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8005d5:	ff 75 f0             	pushl  -0x10(%ebp)
  8005d8:	e8 2f 27 00 00       	call   802d0c <__udivdi3>
  8005dd:	83 c4 10             	add    $0x10,%esp
  8005e0:	83 ec 04             	sub    $0x4,%esp
  8005e3:	ff 75 20             	pushl  0x20(%ebp)
  8005e6:	53                   	push   %ebx
  8005e7:	ff 75 18             	pushl  0x18(%ebp)
  8005ea:	52                   	push   %edx
  8005eb:	50                   	push   %eax
  8005ec:	ff 75 0c             	pushl  0xc(%ebp)
  8005ef:	ff 75 08             	pushl  0x8(%ebp)
  8005f2:	e8 a1 ff ff ff       	call   800598 <printnum>
  8005f7:	83 c4 20             	add    $0x20,%esp
  8005fa:	eb 1a                	jmp    800616 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8005fc:	83 ec 08             	sub    $0x8,%esp
  8005ff:	ff 75 0c             	pushl  0xc(%ebp)
  800602:	ff 75 20             	pushl  0x20(%ebp)
  800605:	8b 45 08             	mov    0x8(%ebp),%eax
  800608:	ff d0                	call   *%eax
  80060a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80060d:	ff 4d 1c             	decl   0x1c(%ebp)
  800610:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800614:	7f e6                	jg     8005fc <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800616:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800619:	bb 00 00 00 00       	mov    $0x0,%ebx
  80061e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800621:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800624:	53                   	push   %ebx
  800625:	51                   	push   %ecx
  800626:	52                   	push   %edx
  800627:	50                   	push   %eax
  800628:	e8 ef 27 00 00       	call   802e1c <__umoddi3>
  80062d:	83 c4 10             	add    $0x10,%esp
  800630:	05 d4 33 80 00       	add    $0x8033d4,%eax
  800635:	8a 00                	mov    (%eax),%al
  800637:	0f be c0             	movsbl %al,%eax
  80063a:	83 ec 08             	sub    $0x8,%esp
  80063d:	ff 75 0c             	pushl  0xc(%ebp)
  800640:	50                   	push   %eax
  800641:	8b 45 08             	mov    0x8(%ebp),%eax
  800644:	ff d0                	call   *%eax
  800646:	83 c4 10             	add    $0x10,%esp
}
  800649:	90                   	nop
  80064a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80064d:	c9                   	leave  
  80064e:	c3                   	ret    

0080064f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80064f:	55                   	push   %ebp
  800650:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800652:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800656:	7e 1c                	jle    800674 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800658:	8b 45 08             	mov    0x8(%ebp),%eax
  80065b:	8b 00                	mov    (%eax),%eax
  80065d:	8d 50 08             	lea    0x8(%eax),%edx
  800660:	8b 45 08             	mov    0x8(%ebp),%eax
  800663:	89 10                	mov    %edx,(%eax)
  800665:	8b 45 08             	mov    0x8(%ebp),%eax
  800668:	8b 00                	mov    (%eax),%eax
  80066a:	83 e8 08             	sub    $0x8,%eax
  80066d:	8b 50 04             	mov    0x4(%eax),%edx
  800670:	8b 00                	mov    (%eax),%eax
  800672:	eb 40                	jmp    8006b4 <getuint+0x65>
	else if (lflag)
  800674:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800678:	74 1e                	je     800698 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80067a:	8b 45 08             	mov    0x8(%ebp),%eax
  80067d:	8b 00                	mov    (%eax),%eax
  80067f:	8d 50 04             	lea    0x4(%eax),%edx
  800682:	8b 45 08             	mov    0x8(%ebp),%eax
  800685:	89 10                	mov    %edx,(%eax)
  800687:	8b 45 08             	mov    0x8(%ebp),%eax
  80068a:	8b 00                	mov    (%eax),%eax
  80068c:	83 e8 04             	sub    $0x4,%eax
  80068f:	8b 00                	mov    (%eax),%eax
  800691:	ba 00 00 00 00       	mov    $0x0,%edx
  800696:	eb 1c                	jmp    8006b4 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800698:	8b 45 08             	mov    0x8(%ebp),%eax
  80069b:	8b 00                	mov    (%eax),%eax
  80069d:	8d 50 04             	lea    0x4(%eax),%edx
  8006a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a3:	89 10                	mov    %edx,(%eax)
  8006a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a8:	8b 00                	mov    (%eax),%eax
  8006aa:	83 e8 04             	sub    $0x4,%eax
  8006ad:	8b 00                	mov    (%eax),%eax
  8006af:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8006b4:	5d                   	pop    %ebp
  8006b5:	c3                   	ret    

008006b6 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8006b6:	55                   	push   %ebp
  8006b7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8006b9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8006bd:	7e 1c                	jle    8006db <getint+0x25>
		return va_arg(*ap, long long);
  8006bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c2:	8b 00                	mov    (%eax),%eax
  8006c4:	8d 50 08             	lea    0x8(%eax),%edx
  8006c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ca:	89 10                	mov    %edx,(%eax)
  8006cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cf:	8b 00                	mov    (%eax),%eax
  8006d1:	83 e8 08             	sub    $0x8,%eax
  8006d4:	8b 50 04             	mov    0x4(%eax),%edx
  8006d7:	8b 00                	mov    (%eax),%eax
  8006d9:	eb 38                	jmp    800713 <getint+0x5d>
	else if (lflag)
  8006db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8006df:	74 1a                	je     8006fb <getint+0x45>
		return va_arg(*ap, long);
  8006e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e4:	8b 00                	mov    (%eax),%eax
  8006e6:	8d 50 04             	lea    0x4(%eax),%edx
  8006e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ec:	89 10                	mov    %edx,(%eax)
  8006ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f1:	8b 00                	mov    (%eax),%eax
  8006f3:	83 e8 04             	sub    $0x4,%eax
  8006f6:	8b 00                	mov    (%eax),%eax
  8006f8:	99                   	cltd   
  8006f9:	eb 18                	jmp    800713 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8006fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006fe:	8b 00                	mov    (%eax),%eax
  800700:	8d 50 04             	lea    0x4(%eax),%edx
  800703:	8b 45 08             	mov    0x8(%ebp),%eax
  800706:	89 10                	mov    %edx,(%eax)
  800708:	8b 45 08             	mov    0x8(%ebp),%eax
  80070b:	8b 00                	mov    (%eax),%eax
  80070d:	83 e8 04             	sub    $0x4,%eax
  800710:	8b 00                	mov    (%eax),%eax
  800712:	99                   	cltd   
}
  800713:	5d                   	pop    %ebp
  800714:	c3                   	ret    

00800715 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800715:	55                   	push   %ebp
  800716:	89 e5                	mov    %esp,%ebp
  800718:	56                   	push   %esi
  800719:	53                   	push   %ebx
  80071a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80071d:	eb 17                	jmp    800736 <vprintfmt+0x21>
			if (ch == '\0')
  80071f:	85 db                	test   %ebx,%ebx
  800721:	0f 84 c1 03 00 00    	je     800ae8 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800727:	83 ec 08             	sub    $0x8,%esp
  80072a:	ff 75 0c             	pushl  0xc(%ebp)
  80072d:	53                   	push   %ebx
  80072e:	8b 45 08             	mov    0x8(%ebp),%eax
  800731:	ff d0                	call   *%eax
  800733:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800736:	8b 45 10             	mov    0x10(%ebp),%eax
  800739:	8d 50 01             	lea    0x1(%eax),%edx
  80073c:	89 55 10             	mov    %edx,0x10(%ebp)
  80073f:	8a 00                	mov    (%eax),%al
  800741:	0f b6 d8             	movzbl %al,%ebx
  800744:	83 fb 25             	cmp    $0x25,%ebx
  800747:	75 d6                	jne    80071f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800749:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80074d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800754:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80075b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800762:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800769:	8b 45 10             	mov    0x10(%ebp),%eax
  80076c:	8d 50 01             	lea    0x1(%eax),%edx
  80076f:	89 55 10             	mov    %edx,0x10(%ebp)
  800772:	8a 00                	mov    (%eax),%al
  800774:	0f b6 d8             	movzbl %al,%ebx
  800777:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80077a:	83 f8 5b             	cmp    $0x5b,%eax
  80077d:	0f 87 3d 03 00 00    	ja     800ac0 <vprintfmt+0x3ab>
  800783:	8b 04 85 f8 33 80 00 	mov    0x8033f8(,%eax,4),%eax
  80078a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80078c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800790:	eb d7                	jmp    800769 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800792:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800796:	eb d1                	jmp    800769 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800798:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80079f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007a2:	89 d0                	mov    %edx,%eax
  8007a4:	c1 e0 02             	shl    $0x2,%eax
  8007a7:	01 d0                	add    %edx,%eax
  8007a9:	01 c0                	add    %eax,%eax
  8007ab:	01 d8                	add    %ebx,%eax
  8007ad:	83 e8 30             	sub    $0x30,%eax
  8007b0:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8007b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8007b6:	8a 00                	mov    (%eax),%al
  8007b8:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8007bb:	83 fb 2f             	cmp    $0x2f,%ebx
  8007be:	7e 3e                	jle    8007fe <vprintfmt+0xe9>
  8007c0:	83 fb 39             	cmp    $0x39,%ebx
  8007c3:	7f 39                	jg     8007fe <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8007c5:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8007c8:	eb d5                	jmp    80079f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8007ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8007cd:	83 c0 04             	add    $0x4,%eax
  8007d0:	89 45 14             	mov    %eax,0x14(%ebp)
  8007d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8007d6:	83 e8 04             	sub    $0x4,%eax
  8007d9:	8b 00                	mov    (%eax),%eax
  8007db:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8007de:	eb 1f                	jmp    8007ff <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8007e0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007e4:	79 83                	jns    800769 <vprintfmt+0x54>
				width = 0;
  8007e6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8007ed:	e9 77 ff ff ff       	jmp    800769 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8007f2:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8007f9:	e9 6b ff ff ff       	jmp    800769 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8007fe:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8007ff:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800803:	0f 89 60 ff ff ff    	jns    800769 <vprintfmt+0x54>
				width = precision, precision = -1;
  800809:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80080c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80080f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800816:	e9 4e ff ff ff       	jmp    800769 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80081b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80081e:	e9 46 ff ff ff       	jmp    800769 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800823:	8b 45 14             	mov    0x14(%ebp),%eax
  800826:	83 c0 04             	add    $0x4,%eax
  800829:	89 45 14             	mov    %eax,0x14(%ebp)
  80082c:	8b 45 14             	mov    0x14(%ebp),%eax
  80082f:	83 e8 04             	sub    $0x4,%eax
  800832:	8b 00                	mov    (%eax),%eax
  800834:	83 ec 08             	sub    $0x8,%esp
  800837:	ff 75 0c             	pushl  0xc(%ebp)
  80083a:	50                   	push   %eax
  80083b:	8b 45 08             	mov    0x8(%ebp),%eax
  80083e:	ff d0                	call   *%eax
  800840:	83 c4 10             	add    $0x10,%esp
			break;
  800843:	e9 9b 02 00 00       	jmp    800ae3 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800848:	8b 45 14             	mov    0x14(%ebp),%eax
  80084b:	83 c0 04             	add    $0x4,%eax
  80084e:	89 45 14             	mov    %eax,0x14(%ebp)
  800851:	8b 45 14             	mov    0x14(%ebp),%eax
  800854:	83 e8 04             	sub    $0x4,%eax
  800857:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800859:	85 db                	test   %ebx,%ebx
  80085b:	79 02                	jns    80085f <vprintfmt+0x14a>
				err = -err;
  80085d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80085f:	83 fb 64             	cmp    $0x64,%ebx
  800862:	7f 0b                	jg     80086f <vprintfmt+0x15a>
  800864:	8b 34 9d 40 32 80 00 	mov    0x803240(,%ebx,4),%esi
  80086b:	85 f6                	test   %esi,%esi
  80086d:	75 19                	jne    800888 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80086f:	53                   	push   %ebx
  800870:	68 e5 33 80 00       	push   $0x8033e5
  800875:	ff 75 0c             	pushl  0xc(%ebp)
  800878:	ff 75 08             	pushl  0x8(%ebp)
  80087b:	e8 70 02 00 00       	call   800af0 <printfmt>
  800880:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800883:	e9 5b 02 00 00       	jmp    800ae3 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800888:	56                   	push   %esi
  800889:	68 ee 33 80 00       	push   $0x8033ee
  80088e:	ff 75 0c             	pushl  0xc(%ebp)
  800891:	ff 75 08             	pushl  0x8(%ebp)
  800894:	e8 57 02 00 00       	call   800af0 <printfmt>
  800899:	83 c4 10             	add    $0x10,%esp
			break;
  80089c:	e9 42 02 00 00       	jmp    800ae3 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8008a1:	8b 45 14             	mov    0x14(%ebp),%eax
  8008a4:	83 c0 04             	add    $0x4,%eax
  8008a7:	89 45 14             	mov    %eax,0x14(%ebp)
  8008aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8008ad:	83 e8 04             	sub    $0x4,%eax
  8008b0:	8b 30                	mov    (%eax),%esi
  8008b2:	85 f6                	test   %esi,%esi
  8008b4:	75 05                	jne    8008bb <vprintfmt+0x1a6>
				p = "(null)";
  8008b6:	be f1 33 80 00       	mov    $0x8033f1,%esi
			if (width > 0 && padc != '-')
  8008bb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008bf:	7e 6d                	jle    80092e <vprintfmt+0x219>
  8008c1:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8008c5:	74 67                	je     80092e <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8008c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008ca:	83 ec 08             	sub    $0x8,%esp
  8008cd:	50                   	push   %eax
  8008ce:	56                   	push   %esi
  8008cf:	e8 26 05 00 00       	call   800dfa <strnlen>
  8008d4:	83 c4 10             	add    $0x10,%esp
  8008d7:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8008da:	eb 16                	jmp    8008f2 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8008dc:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8008e0:	83 ec 08             	sub    $0x8,%esp
  8008e3:	ff 75 0c             	pushl  0xc(%ebp)
  8008e6:	50                   	push   %eax
  8008e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ea:	ff d0                	call   *%eax
  8008ec:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8008ef:	ff 4d e4             	decl   -0x1c(%ebp)
  8008f2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008f6:	7f e4                	jg     8008dc <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008f8:	eb 34                	jmp    80092e <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8008fa:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8008fe:	74 1c                	je     80091c <vprintfmt+0x207>
  800900:	83 fb 1f             	cmp    $0x1f,%ebx
  800903:	7e 05                	jle    80090a <vprintfmt+0x1f5>
  800905:	83 fb 7e             	cmp    $0x7e,%ebx
  800908:	7e 12                	jle    80091c <vprintfmt+0x207>
					putch('?', putdat);
  80090a:	83 ec 08             	sub    $0x8,%esp
  80090d:	ff 75 0c             	pushl  0xc(%ebp)
  800910:	6a 3f                	push   $0x3f
  800912:	8b 45 08             	mov    0x8(%ebp),%eax
  800915:	ff d0                	call   *%eax
  800917:	83 c4 10             	add    $0x10,%esp
  80091a:	eb 0f                	jmp    80092b <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80091c:	83 ec 08             	sub    $0x8,%esp
  80091f:	ff 75 0c             	pushl  0xc(%ebp)
  800922:	53                   	push   %ebx
  800923:	8b 45 08             	mov    0x8(%ebp),%eax
  800926:	ff d0                	call   *%eax
  800928:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80092b:	ff 4d e4             	decl   -0x1c(%ebp)
  80092e:	89 f0                	mov    %esi,%eax
  800930:	8d 70 01             	lea    0x1(%eax),%esi
  800933:	8a 00                	mov    (%eax),%al
  800935:	0f be d8             	movsbl %al,%ebx
  800938:	85 db                	test   %ebx,%ebx
  80093a:	74 24                	je     800960 <vprintfmt+0x24b>
  80093c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800940:	78 b8                	js     8008fa <vprintfmt+0x1e5>
  800942:	ff 4d e0             	decl   -0x20(%ebp)
  800945:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800949:	79 af                	jns    8008fa <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80094b:	eb 13                	jmp    800960 <vprintfmt+0x24b>
				putch(' ', putdat);
  80094d:	83 ec 08             	sub    $0x8,%esp
  800950:	ff 75 0c             	pushl  0xc(%ebp)
  800953:	6a 20                	push   $0x20
  800955:	8b 45 08             	mov    0x8(%ebp),%eax
  800958:	ff d0                	call   *%eax
  80095a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80095d:	ff 4d e4             	decl   -0x1c(%ebp)
  800960:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800964:	7f e7                	jg     80094d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800966:	e9 78 01 00 00       	jmp    800ae3 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80096b:	83 ec 08             	sub    $0x8,%esp
  80096e:	ff 75 e8             	pushl  -0x18(%ebp)
  800971:	8d 45 14             	lea    0x14(%ebp),%eax
  800974:	50                   	push   %eax
  800975:	e8 3c fd ff ff       	call   8006b6 <getint>
  80097a:	83 c4 10             	add    $0x10,%esp
  80097d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800980:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800983:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800986:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800989:	85 d2                	test   %edx,%edx
  80098b:	79 23                	jns    8009b0 <vprintfmt+0x29b>
				putch('-', putdat);
  80098d:	83 ec 08             	sub    $0x8,%esp
  800990:	ff 75 0c             	pushl  0xc(%ebp)
  800993:	6a 2d                	push   $0x2d
  800995:	8b 45 08             	mov    0x8(%ebp),%eax
  800998:	ff d0                	call   *%eax
  80099a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80099d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009a0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8009a3:	f7 d8                	neg    %eax
  8009a5:	83 d2 00             	adc    $0x0,%edx
  8009a8:	f7 da                	neg    %edx
  8009aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009ad:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8009b0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009b7:	e9 bc 00 00 00       	jmp    800a78 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8009bc:	83 ec 08             	sub    $0x8,%esp
  8009bf:	ff 75 e8             	pushl  -0x18(%ebp)
  8009c2:	8d 45 14             	lea    0x14(%ebp),%eax
  8009c5:	50                   	push   %eax
  8009c6:	e8 84 fc ff ff       	call   80064f <getuint>
  8009cb:	83 c4 10             	add    $0x10,%esp
  8009ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009d1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8009d4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009db:	e9 98 00 00 00       	jmp    800a78 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8009e0:	83 ec 08             	sub    $0x8,%esp
  8009e3:	ff 75 0c             	pushl  0xc(%ebp)
  8009e6:	6a 58                	push   $0x58
  8009e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009eb:	ff d0                	call   *%eax
  8009ed:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009f0:	83 ec 08             	sub    $0x8,%esp
  8009f3:	ff 75 0c             	pushl  0xc(%ebp)
  8009f6:	6a 58                	push   $0x58
  8009f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fb:	ff d0                	call   *%eax
  8009fd:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a00:	83 ec 08             	sub    $0x8,%esp
  800a03:	ff 75 0c             	pushl  0xc(%ebp)
  800a06:	6a 58                	push   $0x58
  800a08:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0b:	ff d0                	call   *%eax
  800a0d:	83 c4 10             	add    $0x10,%esp
			break;
  800a10:	e9 ce 00 00 00       	jmp    800ae3 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800a15:	83 ec 08             	sub    $0x8,%esp
  800a18:	ff 75 0c             	pushl  0xc(%ebp)
  800a1b:	6a 30                	push   $0x30
  800a1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a20:	ff d0                	call   *%eax
  800a22:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800a25:	83 ec 08             	sub    $0x8,%esp
  800a28:	ff 75 0c             	pushl  0xc(%ebp)
  800a2b:	6a 78                	push   $0x78
  800a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a30:	ff d0                	call   *%eax
  800a32:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800a35:	8b 45 14             	mov    0x14(%ebp),%eax
  800a38:	83 c0 04             	add    $0x4,%eax
  800a3b:	89 45 14             	mov    %eax,0x14(%ebp)
  800a3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800a41:	83 e8 04             	sub    $0x4,%eax
  800a44:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800a46:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a49:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800a50:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800a57:	eb 1f                	jmp    800a78 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800a59:	83 ec 08             	sub    $0x8,%esp
  800a5c:	ff 75 e8             	pushl  -0x18(%ebp)
  800a5f:	8d 45 14             	lea    0x14(%ebp),%eax
  800a62:	50                   	push   %eax
  800a63:	e8 e7 fb ff ff       	call   80064f <getuint>
  800a68:	83 c4 10             	add    $0x10,%esp
  800a6b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a6e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a71:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a78:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a7f:	83 ec 04             	sub    $0x4,%esp
  800a82:	52                   	push   %edx
  800a83:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a86:	50                   	push   %eax
  800a87:	ff 75 f4             	pushl  -0xc(%ebp)
  800a8a:	ff 75 f0             	pushl  -0x10(%ebp)
  800a8d:	ff 75 0c             	pushl  0xc(%ebp)
  800a90:	ff 75 08             	pushl  0x8(%ebp)
  800a93:	e8 00 fb ff ff       	call   800598 <printnum>
  800a98:	83 c4 20             	add    $0x20,%esp
			break;
  800a9b:	eb 46                	jmp    800ae3 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a9d:	83 ec 08             	sub    $0x8,%esp
  800aa0:	ff 75 0c             	pushl  0xc(%ebp)
  800aa3:	53                   	push   %ebx
  800aa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa7:	ff d0                	call   *%eax
  800aa9:	83 c4 10             	add    $0x10,%esp
			break;
  800aac:	eb 35                	jmp    800ae3 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800aae:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800ab5:	eb 2c                	jmp    800ae3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800ab7:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800abe:	eb 23                	jmp    800ae3 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800ac0:	83 ec 08             	sub    $0x8,%esp
  800ac3:	ff 75 0c             	pushl  0xc(%ebp)
  800ac6:	6a 25                	push   $0x25
  800ac8:	8b 45 08             	mov    0x8(%ebp),%eax
  800acb:	ff d0                	call   *%eax
  800acd:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800ad0:	ff 4d 10             	decl   0x10(%ebp)
  800ad3:	eb 03                	jmp    800ad8 <vprintfmt+0x3c3>
  800ad5:	ff 4d 10             	decl   0x10(%ebp)
  800ad8:	8b 45 10             	mov    0x10(%ebp),%eax
  800adb:	48                   	dec    %eax
  800adc:	8a 00                	mov    (%eax),%al
  800ade:	3c 25                	cmp    $0x25,%al
  800ae0:	75 f3                	jne    800ad5 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ae2:	90                   	nop
		}
	}
  800ae3:	e9 35 fc ff ff       	jmp    80071d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ae8:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ae9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800aec:	5b                   	pop    %ebx
  800aed:	5e                   	pop    %esi
  800aee:	5d                   	pop    %ebp
  800aef:	c3                   	ret    

00800af0 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800af0:	55                   	push   %ebp
  800af1:	89 e5                	mov    %esp,%ebp
  800af3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800af6:	8d 45 10             	lea    0x10(%ebp),%eax
  800af9:	83 c0 04             	add    $0x4,%eax
  800afc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800aff:	8b 45 10             	mov    0x10(%ebp),%eax
  800b02:	ff 75 f4             	pushl  -0xc(%ebp)
  800b05:	50                   	push   %eax
  800b06:	ff 75 0c             	pushl  0xc(%ebp)
  800b09:	ff 75 08             	pushl  0x8(%ebp)
  800b0c:	e8 04 fc ff ff       	call   800715 <vprintfmt>
  800b11:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800b14:	90                   	nop
  800b15:	c9                   	leave  
  800b16:	c3                   	ret    

00800b17 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800b17:	55                   	push   %ebp
  800b18:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800b1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b1d:	8b 40 08             	mov    0x8(%eax),%eax
  800b20:	8d 50 01             	lea    0x1(%eax),%edx
  800b23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b26:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800b29:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b2c:	8b 10                	mov    (%eax),%edx
  800b2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b31:	8b 40 04             	mov    0x4(%eax),%eax
  800b34:	39 c2                	cmp    %eax,%edx
  800b36:	73 12                	jae    800b4a <sprintputch+0x33>
		*b->buf++ = ch;
  800b38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b3b:	8b 00                	mov    (%eax),%eax
  800b3d:	8d 48 01             	lea    0x1(%eax),%ecx
  800b40:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b43:	89 0a                	mov    %ecx,(%edx)
  800b45:	8b 55 08             	mov    0x8(%ebp),%edx
  800b48:	88 10                	mov    %dl,(%eax)
}
  800b4a:	90                   	nop
  800b4b:	5d                   	pop    %ebp
  800b4c:	c3                   	ret    

00800b4d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800b4d:	55                   	push   %ebp
  800b4e:	89 e5                	mov    %esp,%ebp
  800b50:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800b53:	8b 45 08             	mov    0x8(%ebp),%eax
  800b56:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800b59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b5c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800b5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b62:	01 d0                	add    %edx,%eax
  800b64:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b67:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b6e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b72:	74 06                	je     800b7a <vsnprintf+0x2d>
  800b74:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b78:	7f 07                	jg     800b81 <vsnprintf+0x34>
		return -E_INVAL;
  800b7a:	b8 03 00 00 00       	mov    $0x3,%eax
  800b7f:	eb 20                	jmp    800ba1 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b81:	ff 75 14             	pushl  0x14(%ebp)
  800b84:	ff 75 10             	pushl  0x10(%ebp)
  800b87:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800b8a:	50                   	push   %eax
  800b8b:	68 17 0b 80 00       	push   $0x800b17
  800b90:	e8 80 fb ff ff       	call   800715 <vprintfmt>
  800b95:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b98:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b9b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ba1:	c9                   	leave  
  800ba2:	c3                   	ret    

00800ba3 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ba3:	55                   	push   %ebp
  800ba4:	89 e5                	mov    %esp,%ebp
  800ba6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ba9:	8d 45 10             	lea    0x10(%ebp),%eax
  800bac:	83 c0 04             	add    $0x4,%eax
  800baf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800bb2:	8b 45 10             	mov    0x10(%ebp),%eax
  800bb5:	ff 75 f4             	pushl  -0xc(%ebp)
  800bb8:	50                   	push   %eax
  800bb9:	ff 75 0c             	pushl  0xc(%ebp)
  800bbc:	ff 75 08             	pushl  0x8(%ebp)
  800bbf:	e8 89 ff ff ff       	call   800b4d <vsnprintf>
  800bc4:	83 c4 10             	add    $0x10,%esp
  800bc7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800bca:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bcd:	c9                   	leave  
  800bce:	c3                   	ret    

00800bcf <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800bcf:	55                   	push   %ebp
  800bd0:	89 e5                	mov    %esp,%ebp
  800bd2:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800bd5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800bd9:	74 13                	je     800bee <readline+0x1f>
		cprintf("%s", prompt);
  800bdb:	83 ec 08             	sub    $0x8,%esp
  800bde:	ff 75 08             	pushl  0x8(%ebp)
  800be1:	68 68 35 80 00       	push   $0x803568
  800be6:	e8 0b f9 ff ff       	call   8004f6 <cprintf>
  800beb:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800bee:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800bf5:	83 ec 0c             	sub    $0xc,%esp
  800bf8:	6a 00                	push   $0x0
  800bfa:	e8 14 1f 00 00       	call   802b13 <iscons>
  800bff:	83 c4 10             	add    $0x10,%esp
  800c02:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800c05:	e8 f0 1e 00 00       	call   802afa <getchar>
  800c0a:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800c0d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c11:	79 22                	jns    800c35 <readline+0x66>
			if (c != -E_EOF)
  800c13:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800c17:	0f 84 ad 00 00 00    	je     800cca <readline+0xfb>
				cprintf("read error: %e\n", c);
  800c1d:	83 ec 08             	sub    $0x8,%esp
  800c20:	ff 75 ec             	pushl  -0x14(%ebp)
  800c23:	68 6b 35 80 00       	push   $0x80356b
  800c28:	e8 c9 f8 ff ff       	call   8004f6 <cprintf>
  800c2d:	83 c4 10             	add    $0x10,%esp
			break;
  800c30:	e9 95 00 00 00       	jmp    800cca <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800c35:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c39:	7e 34                	jle    800c6f <readline+0xa0>
  800c3b:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c42:	7f 2b                	jg     800c6f <readline+0xa0>
			if (echoing)
  800c44:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c48:	74 0e                	je     800c58 <readline+0x89>
				cputchar(c);
  800c4a:	83 ec 0c             	sub    $0xc,%esp
  800c4d:	ff 75 ec             	pushl  -0x14(%ebp)
  800c50:	e8 86 1e 00 00       	call   802adb <cputchar>
  800c55:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800c58:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c5b:	8d 50 01             	lea    0x1(%eax),%edx
  800c5e:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800c61:	89 c2                	mov    %eax,%edx
  800c63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c66:	01 d0                	add    %edx,%eax
  800c68:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800c6b:	88 10                	mov    %dl,(%eax)
  800c6d:	eb 56                	jmp    800cc5 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800c6f:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800c73:	75 1f                	jne    800c94 <readline+0xc5>
  800c75:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800c79:	7e 19                	jle    800c94 <readline+0xc5>
			if (echoing)
  800c7b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c7f:	74 0e                	je     800c8f <readline+0xc0>
				cputchar(c);
  800c81:	83 ec 0c             	sub    $0xc,%esp
  800c84:	ff 75 ec             	pushl  -0x14(%ebp)
  800c87:	e8 4f 1e 00 00       	call   802adb <cputchar>
  800c8c:	83 c4 10             	add    $0x10,%esp

			i--;
  800c8f:	ff 4d f4             	decl   -0xc(%ebp)
  800c92:	eb 31                	jmp    800cc5 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800c94:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800c98:	74 0a                	je     800ca4 <readline+0xd5>
  800c9a:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800c9e:	0f 85 61 ff ff ff    	jne    800c05 <readline+0x36>
			if (echoing)
  800ca4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800ca8:	74 0e                	je     800cb8 <readline+0xe9>
				cputchar(c);
  800caa:	83 ec 0c             	sub    $0xc,%esp
  800cad:	ff 75 ec             	pushl  -0x14(%ebp)
  800cb0:	e8 26 1e 00 00       	call   802adb <cputchar>
  800cb5:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800cb8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbe:	01 d0                	add    %edx,%eax
  800cc0:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800cc3:	eb 06                	jmp    800ccb <readline+0xfc>
		}
	}
  800cc5:	e9 3b ff ff ff       	jmp    800c05 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800cca:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800ccb:	90                   	nop
  800ccc:	c9                   	leave  
  800ccd:	c3                   	ret    

00800cce <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800cce:	55                   	push   %ebp
  800ccf:	89 e5                	mov    %esp,%ebp
  800cd1:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800cd4:	e8 52 11 00 00       	call   801e2b <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cd9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cdd:	74 13                	je     800cf2 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cdf:	83 ec 08             	sub    $0x8,%esp
  800ce2:	ff 75 08             	pushl  0x8(%ebp)
  800ce5:	68 68 35 80 00       	push   $0x803568
  800cea:	e8 07 f8 ff ff       	call   8004f6 <cprintf>
  800cef:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800cf2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800cf9:	83 ec 0c             	sub    $0xc,%esp
  800cfc:	6a 00                	push   $0x0
  800cfe:	e8 10 1e 00 00       	call   802b13 <iscons>
  800d03:	83 c4 10             	add    $0x10,%esp
  800d06:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800d09:	e8 ec 1d 00 00       	call   802afa <getchar>
  800d0e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800d11:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800d15:	79 22                	jns    800d39 <atomic_readline+0x6b>
				if (c != -E_EOF)
  800d17:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800d1b:	0f 84 ad 00 00 00    	je     800dce <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800d21:	83 ec 08             	sub    $0x8,%esp
  800d24:	ff 75 ec             	pushl  -0x14(%ebp)
  800d27:	68 6b 35 80 00       	push   $0x80356b
  800d2c:	e8 c5 f7 ff ff       	call   8004f6 <cprintf>
  800d31:	83 c4 10             	add    $0x10,%esp
				break;
  800d34:	e9 95 00 00 00       	jmp    800dce <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800d39:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800d3d:	7e 34                	jle    800d73 <atomic_readline+0xa5>
  800d3f:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800d46:	7f 2b                	jg     800d73 <atomic_readline+0xa5>
				if (echoing)
  800d48:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d4c:	74 0e                	je     800d5c <atomic_readline+0x8e>
					cputchar(c);
  800d4e:	83 ec 0c             	sub    $0xc,%esp
  800d51:	ff 75 ec             	pushl  -0x14(%ebp)
  800d54:	e8 82 1d 00 00       	call   802adb <cputchar>
  800d59:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800d5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800d5f:	8d 50 01             	lea    0x1(%eax),%edx
  800d62:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800d65:	89 c2                	mov    %eax,%edx
  800d67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d6a:	01 d0                	add    %edx,%eax
  800d6c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800d6f:	88 10                	mov    %dl,(%eax)
  800d71:	eb 56                	jmp    800dc9 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800d73:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800d77:	75 1f                	jne    800d98 <atomic_readline+0xca>
  800d79:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800d7d:	7e 19                	jle    800d98 <atomic_readline+0xca>
				if (echoing)
  800d7f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d83:	74 0e                	je     800d93 <atomic_readline+0xc5>
					cputchar(c);
  800d85:	83 ec 0c             	sub    $0xc,%esp
  800d88:	ff 75 ec             	pushl  -0x14(%ebp)
  800d8b:	e8 4b 1d 00 00       	call   802adb <cputchar>
  800d90:	83 c4 10             	add    $0x10,%esp
				i--;
  800d93:	ff 4d f4             	decl   -0xc(%ebp)
  800d96:	eb 31                	jmp    800dc9 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800d98:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800d9c:	74 0a                	je     800da8 <atomic_readline+0xda>
  800d9e:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800da2:	0f 85 61 ff ff ff    	jne    800d09 <atomic_readline+0x3b>
				if (echoing)
  800da8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800dac:	74 0e                	je     800dbc <atomic_readline+0xee>
					cputchar(c);
  800dae:	83 ec 0c             	sub    $0xc,%esp
  800db1:	ff 75 ec             	pushl  -0x14(%ebp)
  800db4:	e8 22 1d 00 00       	call   802adb <cputchar>
  800db9:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800dbc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc2:	01 d0                	add    %edx,%eax
  800dc4:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800dc7:	eb 06                	jmp    800dcf <atomic_readline+0x101>
			}
		}
  800dc9:	e9 3b ff ff ff       	jmp    800d09 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800dce:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800dcf:	e8 71 10 00 00       	call   801e45 <sys_unlock_cons>
}
  800dd4:	90                   	nop
  800dd5:	c9                   	leave  
  800dd6:	c3                   	ret    

00800dd7 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800dd7:	55                   	push   %ebp
  800dd8:	89 e5                	mov    %esp,%ebp
  800dda:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ddd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800de4:	eb 06                	jmp    800dec <strlen+0x15>
		n++;
  800de6:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800de9:	ff 45 08             	incl   0x8(%ebp)
  800dec:	8b 45 08             	mov    0x8(%ebp),%eax
  800def:	8a 00                	mov    (%eax),%al
  800df1:	84 c0                	test   %al,%al
  800df3:	75 f1                	jne    800de6 <strlen+0xf>
		n++;
	return n;
  800df5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800df8:	c9                   	leave  
  800df9:	c3                   	ret    

00800dfa <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800dfa:	55                   	push   %ebp
  800dfb:	89 e5                	mov    %esp,%ebp
  800dfd:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e00:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e07:	eb 09                	jmp    800e12 <strnlen+0x18>
		n++;
  800e09:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e0c:	ff 45 08             	incl   0x8(%ebp)
  800e0f:	ff 4d 0c             	decl   0xc(%ebp)
  800e12:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e16:	74 09                	je     800e21 <strnlen+0x27>
  800e18:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1b:	8a 00                	mov    (%eax),%al
  800e1d:	84 c0                	test   %al,%al
  800e1f:	75 e8                	jne    800e09 <strnlen+0xf>
		n++;
	return n;
  800e21:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e24:	c9                   	leave  
  800e25:	c3                   	ret    

00800e26 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e26:	55                   	push   %ebp
  800e27:	89 e5                	mov    %esp,%ebp
  800e29:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e32:	90                   	nop
  800e33:	8b 45 08             	mov    0x8(%ebp),%eax
  800e36:	8d 50 01             	lea    0x1(%eax),%edx
  800e39:	89 55 08             	mov    %edx,0x8(%ebp)
  800e3c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e3f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e42:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e45:	8a 12                	mov    (%edx),%dl
  800e47:	88 10                	mov    %dl,(%eax)
  800e49:	8a 00                	mov    (%eax),%al
  800e4b:	84 c0                	test   %al,%al
  800e4d:	75 e4                	jne    800e33 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e4f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e52:	c9                   	leave  
  800e53:	c3                   	ret    

00800e54 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e54:	55                   	push   %ebp
  800e55:	89 e5                	mov    %esp,%ebp
  800e57:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e60:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e67:	eb 1f                	jmp    800e88 <strncpy+0x34>
		*dst++ = *src;
  800e69:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6c:	8d 50 01             	lea    0x1(%eax),%edx
  800e6f:	89 55 08             	mov    %edx,0x8(%ebp)
  800e72:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e75:	8a 12                	mov    (%edx),%dl
  800e77:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e79:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7c:	8a 00                	mov    (%eax),%al
  800e7e:	84 c0                	test   %al,%al
  800e80:	74 03                	je     800e85 <strncpy+0x31>
			src++;
  800e82:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e85:	ff 45 fc             	incl   -0x4(%ebp)
  800e88:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e8b:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e8e:	72 d9                	jb     800e69 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e90:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e93:	c9                   	leave  
  800e94:	c3                   	ret    

00800e95 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e95:	55                   	push   %ebp
  800e96:	89 e5                	mov    %esp,%ebp
  800e98:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800ea1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea5:	74 30                	je     800ed7 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ea7:	eb 16                	jmp    800ebf <strlcpy+0x2a>
			*dst++ = *src++;
  800ea9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eac:	8d 50 01             	lea    0x1(%eax),%edx
  800eaf:	89 55 08             	mov    %edx,0x8(%ebp)
  800eb2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eb5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800eb8:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ebb:	8a 12                	mov    (%edx),%dl
  800ebd:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800ebf:	ff 4d 10             	decl   0x10(%ebp)
  800ec2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ec6:	74 09                	je     800ed1 <strlcpy+0x3c>
  800ec8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ecb:	8a 00                	mov    (%eax),%al
  800ecd:	84 c0                	test   %al,%al
  800ecf:	75 d8                	jne    800ea9 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800ed1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed4:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ed7:	8b 55 08             	mov    0x8(%ebp),%edx
  800eda:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800edd:	29 c2                	sub    %eax,%edx
  800edf:	89 d0                	mov    %edx,%eax
}
  800ee1:	c9                   	leave  
  800ee2:	c3                   	ret    

00800ee3 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ee3:	55                   	push   %ebp
  800ee4:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ee6:	eb 06                	jmp    800eee <strcmp+0xb>
		p++, q++;
  800ee8:	ff 45 08             	incl   0x8(%ebp)
  800eeb:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800eee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef1:	8a 00                	mov    (%eax),%al
  800ef3:	84 c0                	test   %al,%al
  800ef5:	74 0e                	je     800f05 <strcmp+0x22>
  800ef7:	8b 45 08             	mov    0x8(%ebp),%eax
  800efa:	8a 10                	mov    (%eax),%dl
  800efc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eff:	8a 00                	mov    (%eax),%al
  800f01:	38 c2                	cmp    %al,%dl
  800f03:	74 e3                	je     800ee8 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f05:	8b 45 08             	mov    0x8(%ebp),%eax
  800f08:	8a 00                	mov    (%eax),%al
  800f0a:	0f b6 d0             	movzbl %al,%edx
  800f0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f10:	8a 00                	mov    (%eax),%al
  800f12:	0f b6 c0             	movzbl %al,%eax
  800f15:	29 c2                	sub    %eax,%edx
  800f17:	89 d0                	mov    %edx,%eax
}
  800f19:	5d                   	pop    %ebp
  800f1a:	c3                   	ret    

00800f1b <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f1b:	55                   	push   %ebp
  800f1c:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f1e:	eb 09                	jmp    800f29 <strncmp+0xe>
		n--, p++, q++;
  800f20:	ff 4d 10             	decl   0x10(%ebp)
  800f23:	ff 45 08             	incl   0x8(%ebp)
  800f26:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f29:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f2d:	74 17                	je     800f46 <strncmp+0x2b>
  800f2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f32:	8a 00                	mov    (%eax),%al
  800f34:	84 c0                	test   %al,%al
  800f36:	74 0e                	je     800f46 <strncmp+0x2b>
  800f38:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3b:	8a 10                	mov    (%eax),%dl
  800f3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f40:	8a 00                	mov    (%eax),%al
  800f42:	38 c2                	cmp    %al,%dl
  800f44:	74 da                	je     800f20 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f46:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f4a:	75 07                	jne    800f53 <strncmp+0x38>
		return 0;
  800f4c:	b8 00 00 00 00       	mov    $0x0,%eax
  800f51:	eb 14                	jmp    800f67 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f53:	8b 45 08             	mov    0x8(%ebp),%eax
  800f56:	8a 00                	mov    (%eax),%al
  800f58:	0f b6 d0             	movzbl %al,%edx
  800f5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5e:	8a 00                	mov    (%eax),%al
  800f60:	0f b6 c0             	movzbl %al,%eax
  800f63:	29 c2                	sub    %eax,%edx
  800f65:	89 d0                	mov    %edx,%eax
}
  800f67:	5d                   	pop    %ebp
  800f68:	c3                   	ret    

00800f69 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f69:	55                   	push   %ebp
  800f6a:	89 e5                	mov    %esp,%ebp
  800f6c:	83 ec 04             	sub    $0x4,%esp
  800f6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f72:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f75:	eb 12                	jmp    800f89 <strchr+0x20>
		if (*s == c)
  800f77:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7a:	8a 00                	mov    (%eax),%al
  800f7c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f7f:	75 05                	jne    800f86 <strchr+0x1d>
			return (char *) s;
  800f81:	8b 45 08             	mov    0x8(%ebp),%eax
  800f84:	eb 11                	jmp    800f97 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f86:	ff 45 08             	incl   0x8(%ebp)
  800f89:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8c:	8a 00                	mov    (%eax),%al
  800f8e:	84 c0                	test   %al,%al
  800f90:	75 e5                	jne    800f77 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f92:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f97:	c9                   	leave  
  800f98:	c3                   	ret    

00800f99 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f99:	55                   	push   %ebp
  800f9a:	89 e5                	mov    %esp,%ebp
  800f9c:	83 ec 04             	sub    $0x4,%esp
  800f9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa2:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fa5:	eb 0d                	jmp    800fb4 <strfind+0x1b>
		if (*s == c)
  800fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800faa:	8a 00                	mov    (%eax),%al
  800fac:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800faf:	74 0e                	je     800fbf <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800fb1:	ff 45 08             	incl   0x8(%ebp)
  800fb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb7:	8a 00                	mov    (%eax),%al
  800fb9:	84 c0                	test   %al,%al
  800fbb:	75 ea                	jne    800fa7 <strfind+0xe>
  800fbd:	eb 01                	jmp    800fc0 <strfind+0x27>
		if (*s == c)
			break;
  800fbf:	90                   	nop
	return (char *) s;
  800fc0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fc3:	c9                   	leave  
  800fc4:	c3                   	ret    

00800fc5 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fc5:	55                   	push   %ebp
  800fc6:	89 e5                	mov    %esp,%ebp
  800fc8:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fce:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fd1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fd5:	76 63                	jbe    80103a <memset+0x75>
		uint64 data_block = c;
  800fd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fda:	99                   	cltd   
  800fdb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fde:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fe1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe7:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800feb:	c1 e0 08             	shl    $0x8,%eax
  800fee:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ff1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ff4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ff7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ffa:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800ffe:	c1 e0 10             	shl    $0x10,%eax
  801001:	09 45 f0             	or     %eax,-0x10(%ebp)
  801004:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801007:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80100a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80100d:	89 c2                	mov    %eax,%edx
  80100f:	b8 00 00 00 00       	mov    $0x0,%eax
  801014:	09 45 f0             	or     %eax,-0x10(%ebp)
  801017:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80101a:	eb 18                	jmp    801034 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80101c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80101f:	8d 41 08             	lea    0x8(%ecx),%eax
  801022:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801025:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801028:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80102b:	89 01                	mov    %eax,(%ecx)
  80102d:	89 51 04             	mov    %edx,0x4(%ecx)
  801030:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801034:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801038:	77 e2                	ja     80101c <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80103a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80103e:	74 23                	je     801063 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801040:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801043:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801046:	eb 0e                	jmp    801056 <memset+0x91>
			*p8++ = (uint8)c;
  801048:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80104b:	8d 50 01             	lea    0x1(%eax),%edx
  80104e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801051:	8b 55 0c             	mov    0xc(%ebp),%edx
  801054:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801056:	8b 45 10             	mov    0x10(%ebp),%eax
  801059:	8d 50 ff             	lea    -0x1(%eax),%edx
  80105c:	89 55 10             	mov    %edx,0x10(%ebp)
  80105f:	85 c0                	test   %eax,%eax
  801061:	75 e5                	jne    801048 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801063:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801066:	c9                   	leave  
  801067:	c3                   	ret    

00801068 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801068:	55                   	push   %ebp
  801069:	89 e5                	mov    %esp,%ebp
  80106b:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80106e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801071:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801074:	8b 45 08             	mov    0x8(%ebp),%eax
  801077:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80107a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80107e:	76 24                	jbe    8010a4 <memcpy+0x3c>
		while(n >= 8){
  801080:	eb 1c                	jmp    80109e <memcpy+0x36>
			*d64 = *s64;
  801082:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801085:	8b 50 04             	mov    0x4(%eax),%edx
  801088:	8b 00                	mov    (%eax),%eax
  80108a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80108d:	89 01                	mov    %eax,(%ecx)
  80108f:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801092:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801096:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80109a:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80109e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010a2:	77 de                	ja     801082 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8010a4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010a8:	74 31                	je     8010db <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8010b0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8010b6:	eb 16                	jmp    8010ce <memcpy+0x66>
			*d8++ = *s8++;
  8010b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010bb:	8d 50 01             	lea    0x1(%eax),%edx
  8010be:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8010c1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010c4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010c7:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010ca:	8a 12                	mov    (%edx),%dl
  8010cc:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010d4:	89 55 10             	mov    %edx,0x10(%ebp)
  8010d7:	85 c0                	test   %eax,%eax
  8010d9:	75 dd                	jne    8010b8 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010db:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010de:	c9                   	leave  
  8010df:	c3                   	ret    

008010e0 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010e0:	55                   	push   %ebp
  8010e1:	89 e5                	mov    %esp,%ebp
  8010e3:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ef:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010f8:	73 50                	jae    80114a <memmove+0x6a>
  8010fa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010fd:	8b 45 10             	mov    0x10(%ebp),%eax
  801100:	01 d0                	add    %edx,%eax
  801102:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801105:	76 43                	jbe    80114a <memmove+0x6a>
		s += n;
  801107:	8b 45 10             	mov    0x10(%ebp),%eax
  80110a:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80110d:	8b 45 10             	mov    0x10(%ebp),%eax
  801110:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801113:	eb 10                	jmp    801125 <memmove+0x45>
			*--d = *--s;
  801115:	ff 4d f8             	decl   -0x8(%ebp)
  801118:	ff 4d fc             	decl   -0x4(%ebp)
  80111b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111e:	8a 10                	mov    (%eax),%dl
  801120:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801123:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801125:	8b 45 10             	mov    0x10(%ebp),%eax
  801128:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112b:	89 55 10             	mov    %edx,0x10(%ebp)
  80112e:	85 c0                	test   %eax,%eax
  801130:	75 e3                	jne    801115 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801132:	eb 23                	jmp    801157 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801134:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801137:	8d 50 01             	lea    0x1(%eax),%edx
  80113a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80113d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801140:	8d 4a 01             	lea    0x1(%edx),%ecx
  801143:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801146:	8a 12                	mov    (%edx),%dl
  801148:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80114a:	8b 45 10             	mov    0x10(%ebp),%eax
  80114d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801150:	89 55 10             	mov    %edx,0x10(%ebp)
  801153:	85 c0                	test   %eax,%eax
  801155:	75 dd                	jne    801134 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801157:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80115a:	c9                   	leave  
  80115b:	c3                   	ret    

0080115c <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80115c:	55                   	push   %ebp
  80115d:	89 e5                	mov    %esp,%ebp
  80115f:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801162:	8b 45 08             	mov    0x8(%ebp),%eax
  801165:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801168:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116b:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80116e:	eb 2a                	jmp    80119a <memcmp+0x3e>
		if (*s1 != *s2)
  801170:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801173:	8a 10                	mov    (%eax),%dl
  801175:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801178:	8a 00                	mov    (%eax),%al
  80117a:	38 c2                	cmp    %al,%dl
  80117c:	74 16                	je     801194 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80117e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801181:	8a 00                	mov    (%eax),%al
  801183:	0f b6 d0             	movzbl %al,%edx
  801186:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801189:	8a 00                	mov    (%eax),%al
  80118b:	0f b6 c0             	movzbl %al,%eax
  80118e:	29 c2                	sub    %eax,%edx
  801190:	89 d0                	mov    %edx,%eax
  801192:	eb 18                	jmp    8011ac <memcmp+0x50>
		s1++, s2++;
  801194:	ff 45 fc             	incl   -0x4(%ebp)
  801197:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80119a:	8b 45 10             	mov    0x10(%ebp),%eax
  80119d:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011a0:	89 55 10             	mov    %edx,0x10(%ebp)
  8011a3:	85 c0                	test   %eax,%eax
  8011a5:	75 c9                	jne    801170 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8011a7:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011ac:	c9                   	leave  
  8011ad:	c3                   	ret    

008011ae <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8011ae:	55                   	push   %ebp
  8011af:	89 e5                	mov    %esp,%ebp
  8011b1:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011b4:	8b 55 08             	mov    0x8(%ebp),%edx
  8011b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ba:	01 d0                	add    %edx,%eax
  8011bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011bf:	eb 15                	jmp    8011d6 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c4:	8a 00                	mov    (%eax),%al
  8011c6:	0f b6 d0             	movzbl %al,%edx
  8011c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011cc:	0f b6 c0             	movzbl %al,%eax
  8011cf:	39 c2                	cmp    %eax,%edx
  8011d1:	74 0d                	je     8011e0 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011d3:	ff 45 08             	incl   0x8(%ebp)
  8011d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d9:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011dc:	72 e3                	jb     8011c1 <memfind+0x13>
  8011de:	eb 01                	jmp    8011e1 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011e0:	90                   	nop
	return (void *) s;
  8011e1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011e4:	c9                   	leave  
  8011e5:	c3                   	ret    

008011e6 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011e6:	55                   	push   %ebp
  8011e7:	89 e5                	mov    %esp,%ebp
  8011e9:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011ec:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011f3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011fa:	eb 03                	jmp    8011ff <strtol+0x19>
		s++;
  8011fc:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801202:	8a 00                	mov    (%eax),%al
  801204:	3c 20                	cmp    $0x20,%al
  801206:	74 f4                	je     8011fc <strtol+0x16>
  801208:	8b 45 08             	mov    0x8(%ebp),%eax
  80120b:	8a 00                	mov    (%eax),%al
  80120d:	3c 09                	cmp    $0x9,%al
  80120f:	74 eb                	je     8011fc <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801211:	8b 45 08             	mov    0x8(%ebp),%eax
  801214:	8a 00                	mov    (%eax),%al
  801216:	3c 2b                	cmp    $0x2b,%al
  801218:	75 05                	jne    80121f <strtol+0x39>
		s++;
  80121a:	ff 45 08             	incl   0x8(%ebp)
  80121d:	eb 13                	jmp    801232 <strtol+0x4c>
	else if (*s == '-')
  80121f:	8b 45 08             	mov    0x8(%ebp),%eax
  801222:	8a 00                	mov    (%eax),%al
  801224:	3c 2d                	cmp    $0x2d,%al
  801226:	75 0a                	jne    801232 <strtol+0x4c>
		s++, neg = 1;
  801228:	ff 45 08             	incl   0x8(%ebp)
  80122b:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801232:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801236:	74 06                	je     80123e <strtol+0x58>
  801238:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80123c:	75 20                	jne    80125e <strtol+0x78>
  80123e:	8b 45 08             	mov    0x8(%ebp),%eax
  801241:	8a 00                	mov    (%eax),%al
  801243:	3c 30                	cmp    $0x30,%al
  801245:	75 17                	jne    80125e <strtol+0x78>
  801247:	8b 45 08             	mov    0x8(%ebp),%eax
  80124a:	40                   	inc    %eax
  80124b:	8a 00                	mov    (%eax),%al
  80124d:	3c 78                	cmp    $0x78,%al
  80124f:	75 0d                	jne    80125e <strtol+0x78>
		s += 2, base = 16;
  801251:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801255:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80125c:	eb 28                	jmp    801286 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80125e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801262:	75 15                	jne    801279 <strtol+0x93>
  801264:	8b 45 08             	mov    0x8(%ebp),%eax
  801267:	8a 00                	mov    (%eax),%al
  801269:	3c 30                	cmp    $0x30,%al
  80126b:	75 0c                	jne    801279 <strtol+0x93>
		s++, base = 8;
  80126d:	ff 45 08             	incl   0x8(%ebp)
  801270:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801277:	eb 0d                	jmp    801286 <strtol+0xa0>
	else if (base == 0)
  801279:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80127d:	75 07                	jne    801286 <strtol+0xa0>
		base = 10;
  80127f:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801286:	8b 45 08             	mov    0x8(%ebp),%eax
  801289:	8a 00                	mov    (%eax),%al
  80128b:	3c 2f                	cmp    $0x2f,%al
  80128d:	7e 19                	jle    8012a8 <strtol+0xc2>
  80128f:	8b 45 08             	mov    0x8(%ebp),%eax
  801292:	8a 00                	mov    (%eax),%al
  801294:	3c 39                	cmp    $0x39,%al
  801296:	7f 10                	jg     8012a8 <strtol+0xc2>
			dig = *s - '0';
  801298:	8b 45 08             	mov    0x8(%ebp),%eax
  80129b:	8a 00                	mov    (%eax),%al
  80129d:	0f be c0             	movsbl %al,%eax
  8012a0:	83 e8 30             	sub    $0x30,%eax
  8012a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012a6:	eb 42                	jmp    8012ea <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ab:	8a 00                	mov    (%eax),%al
  8012ad:	3c 60                	cmp    $0x60,%al
  8012af:	7e 19                	jle    8012ca <strtol+0xe4>
  8012b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b4:	8a 00                	mov    (%eax),%al
  8012b6:	3c 7a                	cmp    $0x7a,%al
  8012b8:	7f 10                	jg     8012ca <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bd:	8a 00                	mov    (%eax),%al
  8012bf:	0f be c0             	movsbl %al,%eax
  8012c2:	83 e8 57             	sub    $0x57,%eax
  8012c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012c8:	eb 20                	jmp    8012ea <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cd:	8a 00                	mov    (%eax),%al
  8012cf:	3c 40                	cmp    $0x40,%al
  8012d1:	7e 39                	jle    80130c <strtol+0x126>
  8012d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d6:	8a 00                	mov    (%eax),%al
  8012d8:	3c 5a                	cmp    $0x5a,%al
  8012da:	7f 30                	jg     80130c <strtol+0x126>
			dig = *s - 'A' + 10;
  8012dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012df:	8a 00                	mov    (%eax),%al
  8012e1:	0f be c0             	movsbl %al,%eax
  8012e4:	83 e8 37             	sub    $0x37,%eax
  8012e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012ed:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012f0:	7d 19                	jge    80130b <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012f2:	ff 45 08             	incl   0x8(%ebp)
  8012f5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012f8:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012fc:	89 c2                	mov    %eax,%edx
  8012fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801301:	01 d0                	add    %edx,%eax
  801303:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801306:	e9 7b ff ff ff       	jmp    801286 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80130b:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80130c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801310:	74 08                	je     80131a <strtol+0x134>
		*endptr = (char *) s;
  801312:	8b 45 0c             	mov    0xc(%ebp),%eax
  801315:	8b 55 08             	mov    0x8(%ebp),%edx
  801318:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80131a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80131e:	74 07                	je     801327 <strtol+0x141>
  801320:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801323:	f7 d8                	neg    %eax
  801325:	eb 03                	jmp    80132a <strtol+0x144>
  801327:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80132a:	c9                   	leave  
  80132b:	c3                   	ret    

0080132c <ltostr>:

void
ltostr(long value, char *str)
{
  80132c:	55                   	push   %ebp
  80132d:	89 e5                	mov    %esp,%ebp
  80132f:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801332:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801339:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801340:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801344:	79 13                	jns    801359 <ltostr+0x2d>
	{
		neg = 1;
  801346:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80134d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801350:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801353:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801356:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801359:	8b 45 08             	mov    0x8(%ebp),%eax
  80135c:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801361:	99                   	cltd   
  801362:	f7 f9                	idiv   %ecx
  801364:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801367:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80136a:	8d 50 01             	lea    0x1(%eax),%edx
  80136d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801370:	89 c2                	mov    %eax,%edx
  801372:	8b 45 0c             	mov    0xc(%ebp),%eax
  801375:	01 d0                	add    %edx,%eax
  801377:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80137a:	83 c2 30             	add    $0x30,%edx
  80137d:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80137f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801382:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801387:	f7 e9                	imul   %ecx
  801389:	c1 fa 02             	sar    $0x2,%edx
  80138c:	89 c8                	mov    %ecx,%eax
  80138e:	c1 f8 1f             	sar    $0x1f,%eax
  801391:	29 c2                	sub    %eax,%edx
  801393:	89 d0                	mov    %edx,%eax
  801395:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801398:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80139c:	75 bb                	jne    801359 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80139e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8013a5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013a8:	48                   	dec    %eax
  8013a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8013ac:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013b0:	74 3d                	je     8013ef <ltostr+0xc3>
		start = 1 ;
  8013b2:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013b9:	eb 34                	jmp    8013ef <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c1:	01 d0                	add    %edx,%eax
  8013c3:	8a 00                	mov    (%eax),%al
  8013c5:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013c8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ce:	01 c2                	add    %eax,%edx
  8013d0:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d6:	01 c8                	add    %ecx,%eax
  8013d8:	8a 00                	mov    (%eax),%al
  8013da:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013dc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e2:	01 c2                	add    %eax,%edx
  8013e4:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013e7:	88 02                	mov    %al,(%edx)
		start++ ;
  8013e9:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013ec:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013f2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013f5:	7c c4                	jl     8013bb <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013f7:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013fd:	01 d0                	add    %edx,%eax
  8013ff:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801402:	90                   	nop
  801403:	c9                   	leave  
  801404:	c3                   	ret    

00801405 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801405:	55                   	push   %ebp
  801406:	89 e5                	mov    %esp,%ebp
  801408:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80140b:	ff 75 08             	pushl  0x8(%ebp)
  80140e:	e8 c4 f9 ff ff       	call   800dd7 <strlen>
  801413:	83 c4 04             	add    $0x4,%esp
  801416:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801419:	ff 75 0c             	pushl  0xc(%ebp)
  80141c:	e8 b6 f9 ff ff       	call   800dd7 <strlen>
  801421:	83 c4 04             	add    $0x4,%esp
  801424:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801427:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80142e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801435:	eb 17                	jmp    80144e <strcconcat+0x49>
		final[s] = str1[s] ;
  801437:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80143a:	8b 45 10             	mov    0x10(%ebp),%eax
  80143d:	01 c2                	add    %eax,%edx
  80143f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801442:	8b 45 08             	mov    0x8(%ebp),%eax
  801445:	01 c8                	add    %ecx,%eax
  801447:	8a 00                	mov    (%eax),%al
  801449:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80144b:	ff 45 fc             	incl   -0x4(%ebp)
  80144e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801451:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801454:	7c e1                	jl     801437 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801456:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80145d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801464:	eb 1f                	jmp    801485 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801466:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801469:	8d 50 01             	lea    0x1(%eax),%edx
  80146c:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80146f:	89 c2                	mov    %eax,%edx
  801471:	8b 45 10             	mov    0x10(%ebp),%eax
  801474:	01 c2                	add    %eax,%edx
  801476:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801479:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147c:	01 c8                	add    %ecx,%eax
  80147e:	8a 00                	mov    (%eax),%al
  801480:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801482:	ff 45 f8             	incl   -0x8(%ebp)
  801485:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801488:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80148b:	7c d9                	jl     801466 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80148d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801490:	8b 45 10             	mov    0x10(%ebp),%eax
  801493:	01 d0                	add    %edx,%eax
  801495:	c6 00 00             	movb   $0x0,(%eax)
}
  801498:	90                   	nop
  801499:	c9                   	leave  
  80149a:	c3                   	ret    

0080149b <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80149b:	55                   	push   %ebp
  80149c:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80149e:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8014a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8014aa:	8b 00                	mov    (%eax),%eax
  8014ac:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8014b6:	01 d0                	add    %edx,%eax
  8014b8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014be:	eb 0c                	jmp    8014cc <strsplit+0x31>
			*string++ = 0;
  8014c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c3:	8d 50 01             	lea    0x1(%eax),%edx
  8014c6:	89 55 08             	mov    %edx,0x8(%ebp)
  8014c9:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cf:	8a 00                	mov    (%eax),%al
  8014d1:	84 c0                	test   %al,%al
  8014d3:	74 18                	je     8014ed <strsplit+0x52>
  8014d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d8:	8a 00                	mov    (%eax),%al
  8014da:	0f be c0             	movsbl %al,%eax
  8014dd:	50                   	push   %eax
  8014de:	ff 75 0c             	pushl  0xc(%ebp)
  8014e1:	e8 83 fa ff ff       	call   800f69 <strchr>
  8014e6:	83 c4 08             	add    $0x8,%esp
  8014e9:	85 c0                	test   %eax,%eax
  8014eb:	75 d3                	jne    8014c0 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f0:	8a 00                	mov    (%eax),%al
  8014f2:	84 c0                	test   %al,%al
  8014f4:	74 5a                	je     801550 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014f6:	8b 45 14             	mov    0x14(%ebp),%eax
  8014f9:	8b 00                	mov    (%eax),%eax
  8014fb:	83 f8 0f             	cmp    $0xf,%eax
  8014fe:	75 07                	jne    801507 <strsplit+0x6c>
		{
			return 0;
  801500:	b8 00 00 00 00       	mov    $0x0,%eax
  801505:	eb 66                	jmp    80156d <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801507:	8b 45 14             	mov    0x14(%ebp),%eax
  80150a:	8b 00                	mov    (%eax),%eax
  80150c:	8d 48 01             	lea    0x1(%eax),%ecx
  80150f:	8b 55 14             	mov    0x14(%ebp),%edx
  801512:	89 0a                	mov    %ecx,(%edx)
  801514:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80151b:	8b 45 10             	mov    0x10(%ebp),%eax
  80151e:	01 c2                	add    %eax,%edx
  801520:	8b 45 08             	mov    0x8(%ebp),%eax
  801523:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801525:	eb 03                	jmp    80152a <strsplit+0x8f>
			string++;
  801527:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80152a:	8b 45 08             	mov    0x8(%ebp),%eax
  80152d:	8a 00                	mov    (%eax),%al
  80152f:	84 c0                	test   %al,%al
  801531:	74 8b                	je     8014be <strsplit+0x23>
  801533:	8b 45 08             	mov    0x8(%ebp),%eax
  801536:	8a 00                	mov    (%eax),%al
  801538:	0f be c0             	movsbl %al,%eax
  80153b:	50                   	push   %eax
  80153c:	ff 75 0c             	pushl  0xc(%ebp)
  80153f:	e8 25 fa ff ff       	call   800f69 <strchr>
  801544:	83 c4 08             	add    $0x8,%esp
  801547:	85 c0                	test   %eax,%eax
  801549:	74 dc                	je     801527 <strsplit+0x8c>
			string++;
	}
  80154b:	e9 6e ff ff ff       	jmp    8014be <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801550:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801551:	8b 45 14             	mov    0x14(%ebp),%eax
  801554:	8b 00                	mov    (%eax),%eax
  801556:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80155d:	8b 45 10             	mov    0x10(%ebp),%eax
  801560:	01 d0                	add    %edx,%eax
  801562:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801568:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80156d:	c9                   	leave  
  80156e:	c3                   	ret    

0080156f <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80156f:	55                   	push   %ebp
  801570:	89 e5                	mov    %esp,%ebp
  801572:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801575:	8b 45 08             	mov    0x8(%ebp),%eax
  801578:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80157b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801582:	eb 4a                	jmp    8015ce <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801584:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801587:	8b 45 08             	mov    0x8(%ebp),%eax
  80158a:	01 c2                	add    %eax,%edx
  80158c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80158f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801592:	01 c8                	add    %ecx,%eax
  801594:	8a 00                	mov    (%eax),%al
  801596:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801598:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80159b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80159e:	01 d0                	add    %edx,%eax
  8015a0:	8a 00                	mov    (%eax),%al
  8015a2:	3c 40                	cmp    $0x40,%al
  8015a4:	7e 25                	jle    8015cb <str2lower+0x5c>
  8015a6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ac:	01 d0                	add    %edx,%eax
  8015ae:	8a 00                	mov    (%eax),%al
  8015b0:	3c 5a                	cmp    $0x5a,%al
  8015b2:	7f 17                	jg     8015cb <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8015b4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ba:	01 d0                	add    %edx,%eax
  8015bc:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015bf:	8b 55 08             	mov    0x8(%ebp),%edx
  8015c2:	01 ca                	add    %ecx,%edx
  8015c4:	8a 12                	mov    (%edx),%dl
  8015c6:	83 c2 20             	add    $0x20,%edx
  8015c9:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015cb:	ff 45 fc             	incl   -0x4(%ebp)
  8015ce:	ff 75 0c             	pushl  0xc(%ebp)
  8015d1:	e8 01 f8 ff ff       	call   800dd7 <strlen>
  8015d6:	83 c4 04             	add    $0x4,%esp
  8015d9:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015dc:	7f a6                	jg     801584 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015de:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015e1:	c9                   	leave  
  8015e2:	c3                   	ret    

008015e3 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015e3:	55                   	push   %ebp
  8015e4:	89 e5                	mov    %esp,%ebp
  8015e6:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015e9:	a1 10 40 80 00       	mov    0x804010,%eax
  8015ee:	85 c0                	test   %eax,%eax
  8015f0:	74 2d                	je     80161f <uheap_init+0x3c>
	{
		buddy_init();
  8015f2:	e8 38 0d 00 00       	call   80232f <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015f7:	e8 e2 0b 00 00       	call   8021de <sys_get_uheap_strategy>
  8015fc:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801601:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801608:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80160b:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801612:	00 00 80 
		__firstTimeFlag = 0;
  801615:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  80161c:	00 00 00 
	}
}
  80161f:	90                   	nop
  801620:	c9                   	leave  
  801621:	c3                   	ret    

00801622 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801622:	55                   	push   %ebp
  801623:	89 e5                	mov    %esp,%ebp
  801625:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801628:	8b 45 08             	mov    0x8(%ebp),%eax
  80162b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80162e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801631:	05 00 00 00 80       	add    $0x80000000,%eax
  801636:	c1 e8 0c             	shr    $0xc,%eax
  801639:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  80163c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80163f:	c9                   	leave  
  801640:	c3                   	ret    

00801641 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801641:	55                   	push   %ebp
  801642:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801644:	8b 45 08             	mov    0x8(%ebp),%eax
  801647:	05 00 00 08 00       	add    $0x80000,%eax
  80164c:	c1 e0 0c             	shl    $0xc,%eax
}
  80164f:	5d                   	pop    %ebp
  801650:	c3                   	ret    

00801651 <uremgap>:

void uremgap(uint32 curgap)
{
  801651:	55                   	push   %ebp
  801652:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801654:	8b 45 08             	mov    0x8(%ebp),%eax
  801657:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80165e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801663:	74 1d                	je     801682 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801665:	8b 45 08             	mov    0x8(%ebp),%eax
  801668:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80166f:	8b 55 08             	mov    0x8(%ebp),%edx
  801672:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801679:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801680:	eb 0f                	jmp    801691 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801682:	8b 45 08             	mov    0x8(%ebp),%eax
  801685:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80168c:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801691:	8b 45 08             	mov    0x8(%ebp),%eax
  801694:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80169b:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8016a0:	74 1d                	je     8016bf <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  8016a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a5:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8016ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8016af:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  8016b6:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  8016bd:	eb 0f                	jmp    8016ce <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8016bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c2:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016c9:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8016ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d1:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  8016d8:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8016dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016df:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  8016e6:	00 00 00 a0 
}
  8016ea:	90                   	nop
  8016eb:	5d                   	pop    %ebp
  8016ec:	c3                   	ret    

008016ed <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8016ed:	55                   	push   %ebp
  8016ee:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8016f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f3:	8b 55 08             	mov    0x8(%ebp),%edx
  8016f6:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  8016fd:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801704:	75 1a                	jne    801720 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801706:	8b 15 08 40 80 00    	mov    0x804008,%edx
  80170c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80170f:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801716:	8b 45 0c             	mov    0xc(%ebp),%eax
  801719:	a3 08 40 80 00       	mov    %eax,0x804008
  80171e:	eb 21                	jmp    801741 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801720:	8b 45 08             	mov    0x8(%ebp),%eax
  801723:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  80172a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172d:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801734:	8b 45 08             	mov    0x8(%ebp),%eax
  801737:	8b 55 0c             	mov    0xc(%ebp),%edx
  80173a:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801741:	8b 45 0c             	mov    0xc(%ebp),%eax
  801744:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80174b:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801750:	74 16                	je     801768 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801752:	8b 45 0c             	mov    0xc(%ebp),%eax
  801755:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80175c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80175f:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801766:	eb 08                	jmp    801770 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801768:	8b 45 0c             	mov    0xc(%ebp),%eax
  80176b:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801770:	90                   	nop
  801771:	5d                   	pop    %ebp
  801772:	c3                   	ret    

00801773 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801773:	55                   	push   %ebp
  801774:	89 e5                	mov    %esp,%ebp
  801776:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801779:	83 ec 0c             	sub    $0xc,%esp
  80177c:	68 00 10 00 00       	push   $0x1000
  801781:	e8 6a 00 00 00       	call   8017f0 <malloc>
  801786:	83 c4 10             	add    $0x10,%esp
  801789:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80178c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801790:	75 07                	jne    801799 <create_buddy_space+0x26>
  801792:	b8 00 00 00 00       	mov    $0x0,%eax
  801797:	eb 22                	jmp    8017bb <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801799:	83 ec 0c             	sub    $0xc,%esp
  80179c:	ff 75 f4             	pushl  -0xc(%ebp)
  80179f:	e8 7e fe ff ff       	call   801622 <ugetindex>
  8017a4:	83 c4 10             	add    $0x10,%esp
  8017a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  8017aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017ad:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  8017b4:	01 00 00 00 
	return va;
  8017b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8017bb:	c9                   	leave  
  8017bc:	c3                   	ret    

008017bd <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8017bd:	55                   	push   %ebp
  8017be:	89 e5                	mov    %esp,%ebp
  8017c0:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8017c3:	ff 75 08             	pushl  0x8(%ebp)
  8017c6:	e8 57 fe ff ff       	call   801622 <ugetindex>
  8017cb:	83 c4 04             	add    $0x4,%esp
  8017ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8017d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017d4:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  8017db:	00 00 00 00 
	free(va);
  8017df:	83 ec 0c             	sub    $0xc,%esp
  8017e2:	ff 75 08             	pushl  0x8(%ebp)
  8017e5:	e8 4c 02 00 00       	call   801a36 <free>
  8017ea:	83 c4 10             	add    $0x10,%esp
}
  8017ed:	90                   	nop
  8017ee:	c9                   	leave  
  8017ef:	c3                   	ret    

008017f0 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017f0:	55                   	push   %ebp
  8017f1:	89 e5                	mov    %esp,%ebp
  8017f3:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017f6:	e8 e8 fd ff ff       	call   8015e3 <uheap_init>
	if (size == 0) return NULL ;
  8017fb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017ff:	75 0a                	jne    80180b <malloc+0x1b>
  801801:	b8 00 00 00 00       	mov    $0x0,%eax
  801806:	e9 29 02 00 00       	jmp    801a34 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80180b:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801812:	77 13                	ja     801827 <malloc+0x37>
  801814:	83 ec 0c             	sub    $0xc,%esp
  801817:	ff 75 08             	pushl  0x8(%ebp)
  80181a:	e8 ca 0b 00 00       	call   8023e9 <alloc_block>
  80181f:	83 c4 10             	add    $0x10,%esp
  801822:	e9 0d 02 00 00       	jmp    801a34 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801827:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80182e:	76 0a                	jbe    80183a <malloc+0x4a>
  801830:	b8 00 00 00 00       	mov    $0x0,%eax
  801835:	e9 fa 01 00 00       	jmp    801a34 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  80183a:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801841:	8b 55 08             	mov    0x8(%ebp),%edx
  801844:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801847:	01 d0                	add    %edx,%eax
  801849:	48                   	dec    %eax
  80184a:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80184d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801850:	ba 00 00 00 00       	mov    $0x0,%edx
  801855:	f7 75 ec             	divl   -0x14(%ebp)
  801858:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80185b:	29 d0                	sub    %edx,%eax
  80185d:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801860:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801867:	a1 08 40 80 00       	mov    0x804008,%eax
  80186c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80186f:	eb 4b                	jmp    8018bc <malloc+0xcc>
	{
		if(usz[cur] == size){
  801871:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801874:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80187b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80187e:	75 08                	jne    801888 <malloc+0x98>
			mx = cur;
  801880:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801883:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801886:	eb 3d                	jmp    8018c5 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801888:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80188f:	74 18                	je     8018a9 <malloc+0xb9>
  801891:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801894:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  80189b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80189e:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018a5:	39 c2                	cmp    %eax,%edx
  8018a7:	73 06                	jae    8018af <malloc+0xbf>
  8018a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8018af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018b2:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8018b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018bc:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8018c3:	75 ac                	jne    801871 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018c5:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018cc:	0f 84 a3 00 00 00    	je     801975 <malloc+0x185>
  8018d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d5:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018dc:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018df:	0f 86 90 00 00 00    	jbe    801975 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8018e5:	83 ec 0c             	sub    $0xc,%esp
  8018e8:	ff 75 f0             	pushl  -0x10(%ebp)
  8018eb:	e8 51 fd ff ff       	call   801641 <ugetaddr>
  8018f0:	83 c4 10             	add    $0x10,%esp
  8018f3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f9:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801900:	2b 45 08             	sub    0x8(%ebp),%eax
  801903:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801906:	8b 45 08             	mov    0x8(%ebp),%eax
  801909:	c1 e8 0c             	shr    $0xc,%eax
  80190c:	89 c2                	mov    %eax,%edx
  80190e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801911:	01 d0                	add    %edx,%eax
  801913:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801916:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801919:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801920:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801923:	83 ec 0c             	sub    $0xc,%esp
  801926:	ff 75 f0             	pushl  -0x10(%ebp)
  801929:	e8 23 fd ff ff       	call   801651 <uremgap>
  80192e:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801931:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801934:	8b 55 08             	mov    0x8(%ebp),%edx
  801937:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  80193e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801941:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801944:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  80194b:	83 ec 08             	sub    $0x8,%esp
  80194e:	ff 75 dc             	pushl  -0x24(%ebp)
  801951:	ff 75 d8             	pushl  -0x28(%ebp)
  801954:	e8 94 fd ff ff       	call   8016ed <uaddgap>
  801959:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80195c:	83 ec 08             	sub    $0x8,%esp
  80195f:	ff 75 08             	pushl  0x8(%ebp)
  801962:	ff 75 e4             	pushl  -0x1c(%ebp)
  801965:	e8 a9 09 00 00       	call   802313 <sys_allocate_user_mem>
  80196a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80196d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801970:	e9 bf 00 00 00       	jmp    801a34 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801975:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80197c:	74 51                	je     8019cf <malloc+0x1df>
  80197e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801981:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801988:	3b 45 08             	cmp    0x8(%ebp),%eax
  80198b:	75 42                	jne    8019cf <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80198d:	83 ec 0c             	sub    $0xc,%esp
  801990:	ff 75 f0             	pushl  -0x10(%ebp)
  801993:	e8 a9 fc ff ff       	call   801641 <ugetaddr>
  801998:	83 c4 10             	add    $0x10,%esp
  80199b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80199e:	83 ec 0c             	sub    $0xc,%esp
  8019a1:	ff 75 f0             	pushl  -0x10(%ebp)
  8019a4:	e8 a8 fc ff ff       	call   801651 <uremgap>
  8019a9:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8019ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019af:	8b 55 08             	mov    0x8(%ebp),%edx
  8019b2:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8019b9:	83 ec 08             	sub    $0x8,%esp
  8019bc:	ff 75 08             	pushl  0x8(%ebp)
  8019bf:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019c2:	e8 4c 09 00 00       	call   802313 <sys_allocate_user_mem>
  8019c7:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019ca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019cd:	eb 65                	jmp    801a34 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8019cf:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019d4:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019d9:	29 c2                	sub    %eax,%edx
  8019db:	89 d0                	mov    %edx,%eax
  8019dd:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019e0:	73 07                	jae    8019e9 <malloc+0x1f9>
  8019e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8019e7:	eb 4b                	jmp    801a34 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8019e9:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019ee:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019f1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019f4:	83 ec 0c             	sub    $0xc,%esp
  8019f7:	50                   	push   %eax
  8019f8:	e8 25 fc ff ff       	call   801622 <ugetindex>
  8019fd:	83 c4 10             	add    $0x10,%esp
  801a00:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801a03:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a06:	8b 55 08             	mov    0x8(%ebp),%edx
  801a09:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801a10:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801a16:	8b 45 08             	mov    0x8(%ebp),%eax
  801a19:	01 d0                	add    %edx,%eax
  801a1b:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801a20:	83 ec 08             	sub    $0x8,%esp
  801a23:	ff 75 08             	pushl  0x8(%ebp)
  801a26:	ff 75 d0             	pushl  -0x30(%ebp)
  801a29:	e8 e5 08 00 00       	call   802313 <sys_allocate_user_mem>
  801a2e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a31:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a34:	c9                   	leave  
  801a35:	c3                   	ret    

00801a36 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a36:	55                   	push   %ebp
  801a37:	89 e5                	mov    %esp,%ebp
  801a39:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a45:	85 c0                	test   %eax,%eax
  801a47:	0f 89 fd 01 00 00    	jns    801c4a <free+0x214>
  801a4d:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801a52:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a55:	0f 83 ef 01 00 00    	jae    801c4a <free+0x214>
  801a5b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a5f:	0f 84 e5 01 00 00    	je     801c4a <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a65:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a68:	50                   	push   %eax
  801a69:	e8 b4 fb ff ff       	call   801622 <ugetindex>
  801a6e:	83 c4 04             	add    $0x4,%esp
  801a71:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a74:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a77:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801a7e:	85 c0                	test   %eax,%eax
  801a80:	74 13                	je     801a95 <free+0x5f>
		free_block(virtual_address);
  801a82:	83 ec 0c             	sub    $0xc,%esp
  801a85:	ff 75 08             	pushl  0x8(%ebp)
  801a88:	e8 12 0e 00 00       	call   80289f <free_block>
  801a8d:	83 c4 10             	add    $0x10,%esp
		return;
  801a90:	e9 b9 01 00 00       	jmp    801c4e <free+0x218>
	}
	uint32 size = usz[index];
  801a95:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a98:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a9f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801aa2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aa5:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801aa8:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801aaf:	a1 08 40 80 00       	mov    0x804008,%eax
  801ab4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ab7:	eb 1b                	jmp    801ad4 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ab9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801abc:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801abf:	73 1e                	jae    801adf <free+0xa9>
  801ac1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ac4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ac7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aca:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ad1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ad4:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801adb:	75 dc                	jne    801ab9 <free+0x83>
  801add:	eb 01                	jmp    801ae0 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801adf:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801ae0:	83 ec 08             	sub    $0x8,%esp
  801ae3:	ff 75 e0             	pushl  -0x20(%ebp)
  801ae6:	ff 75 f0             	pushl  -0x10(%ebp)
  801ae9:	e8 ff fb ff ff       	call   8016ed <uaddgap>
  801aee:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801af1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af4:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801afb:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801afe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b01:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801b08:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801b0b:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801b12:	74 55                	je     801b69 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801b14:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b17:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b1e:	c1 e8 0c             	shr    $0xc,%eax
  801b21:	89 c2                	mov    %eax,%edx
  801b23:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b26:	01 d0                	add    %edx,%eax
  801b28:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b2b:	75 3c                	jne    801b69 <free+0x133>
			usz[cur] += usz[nxt];
  801b2d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b30:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801b37:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b3a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b41:	01 c2                	add    %eax,%edx
  801b43:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b46:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801b4d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b50:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b57:	00 00 00 00 
			uremgap(nxt);
  801b5b:	83 ec 0c             	sub    $0xc,%esp
  801b5e:	ff 75 dc             	pushl  -0x24(%ebp)
  801b61:	e8 eb fa ff ff       	call   801651 <uremgap>
  801b66:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b69:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b70:	74 5b                	je     801bcd <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b72:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b75:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b7c:	c1 e8 0c             	shr    $0xc,%eax
  801b7f:	89 c2                	mov    %eax,%edx
  801b81:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b84:	01 d0                	add    %edx,%eax
  801b86:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b89:	75 42                	jne    801bcd <free+0x197>
			usz[prv] += usz[cur];
  801b8b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b8e:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801b95:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b98:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b9f:	01 c2                	add    %eax,%edx
  801ba1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ba4:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801bab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bae:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801bb5:	00 00 00 00 
			uremgap(cur);
  801bb9:	83 ec 0c             	sub    $0xc,%esp
  801bbc:	ff 75 e0             	pushl  -0x20(%ebp)
  801bbf:	e8 8d fa ff ff       	call   801651 <uremgap>
  801bc4:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801bc7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bca:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801bcd:	83 ec 08             	sub    $0x8,%esp
  801bd0:	ff 75 e4             	pushl  -0x1c(%ebp)
  801bd3:	ff 75 ec             	pushl  -0x14(%ebp)
  801bd6:	e8 1c 07 00 00       	call   8022f7 <sys_free_user_mem>
  801bdb:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bde:	eb 5c                	jmp    801c3c <free+0x206>
		uint32 tmp = ULastGap;
  801be0:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801be5:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801be8:	83 ec 0c             	sub    $0xc,%esp
  801beb:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bee:	e8 4e fa ff ff       	call   801641 <ugetaddr>
  801bf3:	83 c4 10             	add    $0x10,%esp
  801bf6:	89 c2                	mov    %eax,%edx
  801bf8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bfb:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c02:	01 c2                	add    %eax,%edx
  801c04:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801c09:	39 c2                	cmp    %eax,%edx
  801c0b:	75 40                	jne    801c4d <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801c0d:	83 ec 0c             	sub    $0xc,%esp
  801c10:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c13:	e8 29 fa ff ff       	call   801641 <ugetaddr>
  801c18:	83 c4 10             	add    $0x10,%esp
  801c1b:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801c20:	83 ec 0c             	sub    $0xc,%esp
  801c23:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c26:	e8 26 fa ff ff       	call   801651 <uremgap>
  801c2b:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c2e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c31:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801c38:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c3c:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c41:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c46:	75 98                	jne    801be0 <free+0x1aa>
  801c48:	eb 04                	jmp    801c4e <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c4a:	90                   	nop
  801c4b:	eb 01                	jmp    801c4e <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c4d:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c4e:	c9                   	leave  
  801c4f:	c3                   	ret    

00801c50 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c50:	55                   	push   %ebp
  801c51:	89 e5                	mov    %esp,%ebp
  801c53:	83 ec 38             	sub    $0x38,%esp
  801c56:	8b 45 10             	mov    0x10(%ebp),%eax
  801c59:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c5c:	e8 82 f9 ff ff       	call   8015e3 <uheap_init>
	if (size == 0) return NULL ;
  801c61:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c65:	75 0a                	jne    801c71 <smalloc+0x21>
  801c67:	b8 00 00 00 00       	mov    $0x0,%eax
  801c6c:	e9 87 00 00 00       	jmp    801cf8 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c71:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c78:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c7e:	01 d0                	add    %edx,%eax
  801c80:	48                   	dec    %eax
  801c81:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c87:	ba 00 00 00 00       	mov    $0x0,%edx
  801c8c:	f7 75 f4             	divl   -0xc(%ebp)
  801c8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c92:	29 d0                	sub    %edx,%eax
  801c94:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c97:	83 ec 0c             	sub    $0xc,%esp
  801c9a:	ff 75 ec             	pushl  -0x14(%ebp)
  801c9d:	e8 4e fb ff ff       	call   8017f0 <malloc>
  801ca2:	83 c4 10             	add    $0x10,%esp
  801ca5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801ca8:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801cac:	75 07                	jne    801cb5 <smalloc+0x65>
  801cae:	b8 00 00 00 00       	mov    $0x0,%eax
  801cb3:	eb 43                	jmp    801cf8 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801cb5:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801cb9:	ff 75 e8             	pushl  -0x18(%ebp)
  801cbc:	50                   	push   %eax
  801cbd:	ff 75 0c             	pushl  0xc(%ebp)
  801cc0:	ff 75 08             	pushl  0x8(%ebp)
  801cc3:	e8 eb 02 00 00       	call   801fb3 <sys_create_shared_object>
  801cc8:	83 c4 10             	add    $0x10,%esp
  801ccb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801cce:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801cd2:	74 0c                	je     801ce0 <smalloc+0x90>
  801cd4:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801cd8:	74 06                	je     801ce0 <smalloc+0x90>
  801cda:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801cde:	75 15                	jne    801cf5 <smalloc+0xa5>
		free(va);
  801ce0:	83 ec 0c             	sub    $0xc,%esp
  801ce3:	ff 75 e8             	pushl  -0x18(%ebp)
  801ce6:	e8 4b fd ff ff       	call   801a36 <free>
  801ceb:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801cee:	b8 00 00 00 00       	mov    $0x0,%eax
  801cf3:	eb 03                	jmp    801cf8 <smalloc+0xa8>
	}
	return va;
  801cf5:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cf8:	c9                   	leave  
  801cf9:	c3                   	ret    

00801cfa <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cfa:	55                   	push   %ebp
  801cfb:	89 e5                	mov    %esp,%ebp
  801cfd:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d00:	e8 de f8 ff ff       	call   8015e3 <uheap_init>
	//==============================================================
	int size = 0;
  801d05:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d0c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0f:	83 ec 04             	sub    $0x4,%esp
  801d12:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801d15:	52                   	push   %edx
  801d16:	ff 75 0c             	pushl  0xc(%ebp)
  801d19:	50                   	push   %eax
  801d1a:	e8 be 02 00 00       	call   801fdd <sys_get_share_info>
  801d1f:	83 c4 10             	add    $0x10,%esp
  801d22:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801d25:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801d29:	75 07                	jne    801d32 <sget+0x38>
  801d2b:	b8 00 00 00 00       	mov    $0x0,%eax
  801d30:	eb 6b                	jmp    801d9d <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801d32:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d39:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d3c:	89 c2                	mov    %eax,%edx
  801d3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d41:	01 d0                	add    %edx,%eax
  801d43:	48                   	dec    %eax
  801d44:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d47:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d4a:	ba 00 00 00 00       	mov    $0x0,%edx
  801d4f:	f7 75 f0             	divl   -0x10(%ebp)
  801d52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d55:	29 d0                	sub    %edx,%eax
  801d57:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d5a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d5d:	83 ec 0c             	sub    $0xc,%esp
  801d60:	50                   	push   %eax
  801d61:	e8 8a fa ff ff       	call   8017f0 <malloc>
  801d66:	83 c4 10             	add    $0x10,%esp
  801d69:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d6c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d70:	75 07                	jne    801d79 <sget+0x7f>
  801d72:	b8 00 00 00 00       	mov    $0x0,%eax
  801d77:	eb 24                	jmp    801d9d <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d79:	83 ec 08             	sub    $0x8,%esp
  801d7c:	ff 75 e8             	pushl  -0x18(%ebp)
  801d7f:	ff 75 f4             	pushl  -0xc(%ebp)
  801d82:	e8 74 02 00 00       	call   801ffb <sys_get_shared_object>
  801d87:	83 c4 10             	add    $0x10,%esp
  801d8a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d8d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d91:	75 05                	jne    801d98 <sget+0x9e>
  801d93:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d96:	eb 05                	jmp    801d9d <sget+0xa3>
	else return NULL;
  801d98:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d9d:	c9                   	leave  
  801d9e:	c3                   	ret    

00801d9f <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d9f:	55                   	push   %ebp
  801da0:	89 e5                	mov    %esp,%ebp
  801da2:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801da5:	83 ec 04             	sub    $0x4,%esp
  801da8:	68 7c 35 80 00       	push   $0x80357c
  801dad:	68 0b 01 00 00       	push   $0x10b
  801db2:	68 a0 35 80 00       	push   $0x8035a0
  801db7:	e8 61 0d 00 00       	call   802b1d <_panic>

00801dbc <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801dbc:	55                   	push   %ebp
  801dbd:	89 e5                	mov    %esp,%ebp
  801dbf:	57                   	push   %edi
  801dc0:	56                   	push   %esi
  801dc1:	53                   	push   %ebx
  801dc2:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801dc5:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dcb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801dce:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801dd1:	8b 7d 18             	mov    0x18(%ebp),%edi
  801dd4:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801dd7:	cd 30                	int    $0x30
  801dd9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801ddc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ddf:	83 c4 10             	add    $0x10,%esp
  801de2:	5b                   	pop    %ebx
  801de3:	5e                   	pop    %esi
  801de4:	5f                   	pop    %edi
  801de5:	5d                   	pop    %ebp
  801de6:	c3                   	ret    

00801de7 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801de7:	55                   	push   %ebp
  801de8:	89 e5                	mov    %esp,%ebp
  801dea:	83 ec 04             	sub    $0x4,%esp
  801ded:	8b 45 10             	mov    0x10(%ebp),%eax
  801df0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801df3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801df6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801dfa:	8b 45 08             	mov    0x8(%ebp),%eax
  801dfd:	6a 00                	push   $0x0
  801dff:	51                   	push   %ecx
  801e00:	52                   	push   %edx
  801e01:	ff 75 0c             	pushl  0xc(%ebp)
  801e04:	50                   	push   %eax
  801e05:	6a 00                	push   $0x0
  801e07:	e8 b0 ff ff ff       	call   801dbc <syscall>
  801e0c:	83 c4 18             	add    $0x18,%esp
}
  801e0f:	90                   	nop
  801e10:	c9                   	leave  
  801e11:	c3                   	ret    

00801e12 <sys_cgetc>:

int
sys_cgetc(void)
{
  801e12:	55                   	push   %ebp
  801e13:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e15:	6a 00                	push   $0x0
  801e17:	6a 00                	push   $0x0
  801e19:	6a 00                	push   $0x0
  801e1b:	6a 00                	push   $0x0
  801e1d:	6a 00                	push   $0x0
  801e1f:	6a 02                	push   $0x2
  801e21:	e8 96 ff ff ff       	call   801dbc <syscall>
  801e26:	83 c4 18             	add    $0x18,%esp
}
  801e29:	c9                   	leave  
  801e2a:	c3                   	ret    

00801e2b <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e2b:	55                   	push   %ebp
  801e2c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e2e:	6a 00                	push   $0x0
  801e30:	6a 00                	push   $0x0
  801e32:	6a 00                	push   $0x0
  801e34:	6a 00                	push   $0x0
  801e36:	6a 00                	push   $0x0
  801e38:	6a 03                	push   $0x3
  801e3a:	e8 7d ff ff ff       	call   801dbc <syscall>
  801e3f:	83 c4 18             	add    $0x18,%esp
}
  801e42:	90                   	nop
  801e43:	c9                   	leave  
  801e44:	c3                   	ret    

00801e45 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e45:	55                   	push   %ebp
  801e46:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 00                	push   $0x0
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 00                	push   $0x0
  801e50:	6a 00                	push   $0x0
  801e52:	6a 04                	push   $0x4
  801e54:	e8 63 ff ff ff       	call   801dbc <syscall>
  801e59:	83 c4 18             	add    $0x18,%esp
}
  801e5c:	90                   	nop
  801e5d:	c9                   	leave  
  801e5e:	c3                   	ret    

00801e5f <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e5f:	55                   	push   %ebp
  801e60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e62:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e65:	8b 45 08             	mov    0x8(%ebp),%eax
  801e68:	6a 00                	push   $0x0
  801e6a:	6a 00                	push   $0x0
  801e6c:	6a 00                	push   $0x0
  801e6e:	52                   	push   %edx
  801e6f:	50                   	push   %eax
  801e70:	6a 08                	push   $0x8
  801e72:	e8 45 ff ff ff       	call   801dbc <syscall>
  801e77:	83 c4 18             	add    $0x18,%esp
}
  801e7a:	c9                   	leave  
  801e7b:	c3                   	ret    

00801e7c <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e7c:	55                   	push   %ebp
  801e7d:	89 e5                	mov    %esp,%ebp
  801e7f:	56                   	push   %esi
  801e80:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e81:	8b 75 18             	mov    0x18(%ebp),%esi
  801e84:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e87:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e8a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e90:	56                   	push   %esi
  801e91:	53                   	push   %ebx
  801e92:	51                   	push   %ecx
  801e93:	52                   	push   %edx
  801e94:	50                   	push   %eax
  801e95:	6a 09                	push   $0x9
  801e97:	e8 20 ff ff ff       	call   801dbc <syscall>
  801e9c:	83 c4 18             	add    $0x18,%esp
}
  801e9f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ea2:	5b                   	pop    %ebx
  801ea3:	5e                   	pop    %esi
  801ea4:	5d                   	pop    %ebp
  801ea5:	c3                   	ret    

00801ea6 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801ea6:	55                   	push   %ebp
  801ea7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801ea9:	6a 00                	push   $0x0
  801eab:	6a 00                	push   $0x0
  801ead:	6a 00                	push   $0x0
  801eaf:	6a 00                	push   $0x0
  801eb1:	ff 75 08             	pushl  0x8(%ebp)
  801eb4:	6a 0a                	push   $0xa
  801eb6:	e8 01 ff ff ff       	call   801dbc <syscall>
  801ebb:	83 c4 18             	add    $0x18,%esp
}
  801ebe:	c9                   	leave  
  801ebf:	c3                   	ret    

00801ec0 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801ec0:	55                   	push   %ebp
  801ec1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801ec3:	6a 00                	push   $0x0
  801ec5:	6a 00                	push   $0x0
  801ec7:	6a 00                	push   $0x0
  801ec9:	ff 75 0c             	pushl  0xc(%ebp)
  801ecc:	ff 75 08             	pushl  0x8(%ebp)
  801ecf:	6a 0b                	push   $0xb
  801ed1:	e8 e6 fe ff ff       	call   801dbc <syscall>
  801ed6:	83 c4 18             	add    $0x18,%esp
}
  801ed9:	c9                   	leave  
  801eda:	c3                   	ret    

00801edb <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801edb:	55                   	push   %ebp
  801edc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801ede:	6a 00                	push   $0x0
  801ee0:	6a 00                	push   $0x0
  801ee2:	6a 00                	push   $0x0
  801ee4:	6a 00                	push   $0x0
  801ee6:	6a 00                	push   $0x0
  801ee8:	6a 0c                	push   $0xc
  801eea:	e8 cd fe ff ff       	call   801dbc <syscall>
  801eef:	83 c4 18             	add    $0x18,%esp
}
  801ef2:	c9                   	leave  
  801ef3:	c3                   	ret    

00801ef4 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801ef4:	55                   	push   %ebp
  801ef5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ef7:	6a 00                	push   $0x0
  801ef9:	6a 00                	push   $0x0
  801efb:	6a 00                	push   $0x0
  801efd:	6a 00                	push   $0x0
  801eff:	6a 00                	push   $0x0
  801f01:	6a 0d                	push   $0xd
  801f03:	e8 b4 fe ff ff       	call   801dbc <syscall>
  801f08:	83 c4 18             	add    $0x18,%esp
}
  801f0b:	c9                   	leave  
  801f0c:	c3                   	ret    

00801f0d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f0d:	55                   	push   %ebp
  801f0e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f10:	6a 00                	push   $0x0
  801f12:	6a 00                	push   $0x0
  801f14:	6a 00                	push   $0x0
  801f16:	6a 00                	push   $0x0
  801f18:	6a 00                	push   $0x0
  801f1a:	6a 0e                	push   $0xe
  801f1c:	e8 9b fe ff ff       	call   801dbc <syscall>
  801f21:	83 c4 18             	add    $0x18,%esp
}
  801f24:	c9                   	leave  
  801f25:	c3                   	ret    

00801f26 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f26:	55                   	push   %ebp
  801f27:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f29:	6a 00                	push   $0x0
  801f2b:	6a 00                	push   $0x0
  801f2d:	6a 00                	push   $0x0
  801f2f:	6a 00                	push   $0x0
  801f31:	6a 00                	push   $0x0
  801f33:	6a 0f                	push   $0xf
  801f35:	e8 82 fe ff ff       	call   801dbc <syscall>
  801f3a:	83 c4 18             	add    $0x18,%esp
}
  801f3d:	c9                   	leave  
  801f3e:	c3                   	ret    

00801f3f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f3f:	55                   	push   %ebp
  801f40:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f42:	6a 00                	push   $0x0
  801f44:	6a 00                	push   $0x0
  801f46:	6a 00                	push   $0x0
  801f48:	6a 00                	push   $0x0
  801f4a:	ff 75 08             	pushl  0x8(%ebp)
  801f4d:	6a 10                	push   $0x10
  801f4f:	e8 68 fe ff ff       	call   801dbc <syscall>
  801f54:	83 c4 18             	add    $0x18,%esp
}
  801f57:	c9                   	leave  
  801f58:	c3                   	ret    

00801f59 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f59:	55                   	push   %ebp
  801f5a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f5c:	6a 00                	push   $0x0
  801f5e:	6a 00                	push   $0x0
  801f60:	6a 00                	push   $0x0
  801f62:	6a 00                	push   $0x0
  801f64:	6a 00                	push   $0x0
  801f66:	6a 11                	push   $0x11
  801f68:	e8 4f fe ff ff       	call   801dbc <syscall>
  801f6d:	83 c4 18             	add    $0x18,%esp
}
  801f70:	90                   	nop
  801f71:	c9                   	leave  
  801f72:	c3                   	ret    

00801f73 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f73:	55                   	push   %ebp
  801f74:	89 e5                	mov    %esp,%ebp
  801f76:	83 ec 04             	sub    $0x4,%esp
  801f79:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f7f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f83:	6a 00                	push   $0x0
  801f85:	6a 00                	push   $0x0
  801f87:	6a 00                	push   $0x0
  801f89:	6a 00                	push   $0x0
  801f8b:	50                   	push   %eax
  801f8c:	6a 01                	push   $0x1
  801f8e:	e8 29 fe ff ff       	call   801dbc <syscall>
  801f93:	83 c4 18             	add    $0x18,%esp
}
  801f96:	90                   	nop
  801f97:	c9                   	leave  
  801f98:	c3                   	ret    

00801f99 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f99:	55                   	push   %ebp
  801f9a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f9c:	6a 00                	push   $0x0
  801f9e:	6a 00                	push   $0x0
  801fa0:	6a 00                	push   $0x0
  801fa2:	6a 00                	push   $0x0
  801fa4:	6a 00                	push   $0x0
  801fa6:	6a 14                	push   $0x14
  801fa8:	e8 0f fe ff ff       	call   801dbc <syscall>
  801fad:	83 c4 18             	add    $0x18,%esp
}
  801fb0:	90                   	nop
  801fb1:	c9                   	leave  
  801fb2:	c3                   	ret    

00801fb3 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801fb3:	55                   	push   %ebp
  801fb4:	89 e5                	mov    %esp,%ebp
  801fb6:	83 ec 04             	sub    $0x4,%esp
  801fb9:	8b 45 10             	mov    0x10(%ebp),%eax
  801fbc:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801fbf:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fc2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801fc6:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc9:	6a 00                	push   $0x0
  801fcb:	51                   	push   %ecx
  801fcc:	52                   	push   %edx
  801fcd:	ff 75 0c             	pushl  0xc(%ebp)
  801fd0:	50                   	push   %eax
  801fd1:	6a 15                	push   $0x15
  801fd3:	e8 e4 fd ff ff       	call   801dbc <syscall>
  801fd8:	83 c4 18             	add    $0x18,%esp
}
  801fdb:	c9                   	leave  
  801fdc:	c3                   	ret    

00801fdd <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801fdd:	55                   	push   %ebp
  801fde:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801fe0:	8b 55 10             	mov    0x10(%ebp),%edx
  801fe3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fe6:	6a 00                	push   $0x0
  801fe8:	6a 00                	push   $0x0
  801fea:	52                   	push   %edx
  801feb:	50                   	push   %eax
  801fec:	ff 75 08             	pushl  0x8(%ebp)
  801fef:	6a 16                	push   $0x16
  801ff1:	e8 c6 fd ff ff       	call   801dbc <syscall>
  801ff6:	83 c4 18             	add    $0x18,%esp
}
  801ff9:	c9                   	leave  
  801ffa:	c3                   	ret    

00801ffb <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801ffb:	55                   	push   %ebp
  801ffc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ffe:	8b 55 0c             	mov    0xc(%ebp),%edx
  802001:	8b 45 08             	mov    0x8(%ebp),%eax
  802004:	6a 00                	push   $0x0
  802006:	6a 00                	push   $0x0
  802008:	6a 00                	push   $0x0
  80200a:	52                   	push   %edx
  80200b:	50                   	push   %eax
  80200c:	6a 17                	push   $0x17
  80200e:	e8 a9 fd ff ff       	call   801dbc <syscall>
  802013:	83 c4 18             	add    $0x18,%esp
}
  802016:	c9                   	leave  
  802017:	c3                   	ret    

00802018 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802018:	55                   	push   %ebp
  802019:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80201b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80201e:	8b 45 08             	mov    0x8(%ebp),%eax
  802021:	6a 00                	push   $0x0
  802023:	6a 00                	push   $0x0
  802025:	6a 00                	push   $0x0
  802027:	52                   	push   %edx
  802028:	50                   	push   %eax
  802029:	6a 18                	push   $0x18
  80202b:	e8 8c fd ff ff       	call   801dbc <syscall>
  802030:	83 c4 18             	add    $0x18,%esp
}
  802033:	c9                   	leave  
  802034:	c3                   	ret    

00802035 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802035:	55                   	push   %ebp
  802036:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802038:	8b 45 08             	mov    0x8(%ebp),%eax
  80203b:	6a 00                	push   $0x0
  80203d:	ff 75 14             	pushl  0x14(%ebp)
  802040:	ff 75 10             	pushl  0x10(%ebp)
  802043:	ff 75 0c             	pushl  0xc(%ebp)
  802046:	50                   	push   %eax
  802047:	6a 19                	push   $0x19
  802049:	e8 6e fd ff ff       	call   801dbc <syscall>
  80204e:	83 c4 18             	add    $0x18,%esp
}
  802051:	c9                   	leave  
  802052:	c3                   	ret    

00802053 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802053:	55                   	push   %ebp
  802054:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802056:	8b 45 08             	mov    0x8(%ebp),%eax
  802059:	6a 00                	push   $0x0
  80205b:	6a 00                	push   $0x0
  80205d:	6a 00                	push   $0x0
  80205f:	6a 00                	push   $0x0
  802061:	50                   	push   %eax
  802062:	6a 1a                	push   $0x1a
  802064:	e8 53 fd ff ff       	call   801dbc <syscall>
  802069:	83 c4 18             	add    $0x18,%esp
}
  80206c:	90                   	nop
  80206d:	c9                   	leave  
  80206e:	c3                   	ret    

0080206f <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80206f:	55                   	push   %ebp
  802070:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802072:	8b 45 08             	mov    0x8(%ebp),%eax
  802075:	6a 00                	push   $0x0
  802077:	6a 00                	push   $0x0
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	50                   	push   %eax
  80207e:	6a 1b                	push   $0x1b
  802080:	e8 37 fd ff ff       	call   801dbc <syscall>
  802085:	83 c4 18             	add    $0x18,%esp
}
  802088:	c9                   	leave  
  802089:	c3                   	ret    

0080208a <sys_getenvid>:

int32 sys_getenvid(void)
{
  80208a:	55                   	push   %ebp
  80208b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80208d:	6a 00                	push   $0x0
  80208f:	6a 00                	push   $0x0
  802091:	6a 00                	push   $0x0
  802093:	6a 00                	push   $0x0
  802095:	6a 00                	push   $0x0
  802097:	6a 05                	push   $0x5
  802099:	e8 1e fd ff ff       	call   801dbc <syscall>
  80209e:	83 c4 18             	add    $0x18,%esp
}
  8020a1:	c9                   	leave  
  8020a2:	c3                   	ret    

008020a3 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8020a3:	55                   	push   %ebp
  8020a4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8020a6:	6a 00                	push   $0x0
  8020a8:	6a 00                	push   $0x0
  8020aa:	6a 00                	push   $0x0
  8020ac:	6a 00                	push   $0x0
  8020ae:	6a 00                	push   $0x0
  8020b0:	6a 06                	push   $0x6
  8020b2:	e8 05 fd ff ff       	call   801dbc <syscall>
  8020b7:	83 c4 18             	add    $0x18,%esp
}
  8020ba:	c9                   	leave  
  8020bb:	c3                   	ret    

008020bc <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8020bc:	55                   	push   %ebp
  8020bd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8020bf:	6a 00                	push   $0x0
  8020c1:	6a 00                	push   $0x0
  8020c3:	6a 00                	push   $0x0
  8020c5:	6a 00                	push   $0x0
  8020c7:	6a 00                	push   $0x0
  8020c9:	6a 07                	push   $0x7
  8020cb:	e8 ec fc ff ff       	call   801dbc <syscall>
  8020d0:	83 c4 18             	add    $0x18,%esp
}
  8020d3:	c9                   	leave  
  8020d4:	c3                   	ret    

008020d5 <sys_exit_env>:


void sys_exit_env(void)
{
  8020d5:	55                   	push   %ebp
  8020d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8020d8:	6a 00                	push   $0x0
  8020da:	6a 00                	push   $0x0
  8020dc:	6a 00                	push   $0x0
  8020de:	6a 00                	push   $0x0
  8020e0:	6a 00                	push   $0x0
  8020e2:	6a 1c                	push   $0x1c
  8020e4:	e8 d3 fc ff ff       	call   801dbc <syscall>
  8020e9:	83 c4 18             	add    $0x18,%esp
}
  8020ec:	90                   	nop
  8020ed:	c9                   	leave  
  8020ee:	c3                   	ret    

008020ef <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020ef:	55                   	push   %ebp
  8020f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 00                	push   $0x0
  8020f6:	ff 75 10             	pushl  0x10(%ebp)
  8020f9:	ff 75 0c             	pushl  0xc(%ebp)
  8020fc:	ff 75 08             	pushl  0x8(%ebp)
  8020ff:	6a 13                	push   $0x13
  802101:	e8 b6 fc ff ff       	call   801dbc <syscall>
  802106:	83 c4 18             	add    $0x18,%esp
	return ;
  802109:	90                   	nop
}
  80210a:	c9                   	leave  
  80210b:	c3                   	ret    

0080210c <sys_rcr2>:
uint32 sys_rcr2()
{
  80210c:	55                   	push   %ebp
  80210d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80210f:	6a 00                	push   $0x0
  802111:	6a 00                	push   $0x0
  802113:	6a 00                	push   $0x0
  802115:	6a 00                	push   $0x0
  802117:	6a 00                	push   $0x0
  802119:	6a 1e                	push   $0x1e
  80211b:	e8 9c fc ff ff       	call   801dbc <syscall>
  802120:	83 c4 18             	add    $0x18,%esp
}
  802123:	c9                   	leave  
  802124:	c3                   	ret    

00802125 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802125:	55                   	push   %ebp
  802126:	89 e5                	mov    %esp,%ebp
  802128:	83 ec 04             	sub    $0x4,%esp
  80212b:	8b 45 08             	mov    0x8(%ebp),%eax
  80212e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802131:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802135:	6a 00                	push   $0x0
  802137:	6a 00                	push   $0x0
  802139:	6a 00                	push   $0x0
  80213b:	6a 00                	push   $0x0
  80213d:	50                   	push   %eax
  80213e:	6a 1f                	push   $0x1f
  802140:	e8 77 fc ff ff       	call   801dbc <syscall>
  802145:	83 c4 18             	add    $0x18,%esp
	return ;
  802148:	90                   	nop
}
  802149:	c9                   	leave  
  80214a:	c3                   	ret    

0080214b <rsttst>:
void rsttst()
{
  80214b:	55                   	push   %ebp
  80214c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80214e:	6a 00                	push   $0x0
  802150:	6a 00                	push   $0x0
  802152:	6a 00                	push   $0x0
  802154:	6a 00                	push   $0x0
  802156:	6a 00                	push   $0x0
  802158:	6a 21                	push   $0x21
  80215a:	e8 5d fc ff ff       	call   801dbc <syscall>
  80215f:	83 c4 18             	add    $0x18,%esp
	return ;
  802162:	90                   	nop
}
  802163:	c9                   	leave  
  802164:	c3                   	ret    

00802165 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802165:	55                   	push   %ebp
  802166:	89 e5                	mov    %esp,%ebp
  802168:	83 ec 04             	sub    $0x4,%esp
  80216b:	8b 45 14             	mov    0x14(%ebp),%eax
  80216e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802171:	8b 55 18             	mov    0x18(%ebp),%edx
  802174:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802178:	52                   	push   %edx
  802179:	50                   	push   %eax
  80217a:	ff 75 10             	pushl  0x10(%ebp)
  80217d:	ff 75 0c             	pushl  0xc(%ebp)
  802180:	ff 75 08             	pushl  0x8(%ebp)
  802183:	6a 20                	push   $0x20
  802185:	e8 32 fc ff ff       	call   801dbc <syscall>
  80218a:	83 c4 18             	add    $0x18,%esp
	return ;
  80218d:	90                   	nop
}
  80218e:	c9                   	leave  
  80218f:	c3                   	ret    

00802190 <chktst>:
void chktst(uint32 n)
{
  802190:	55                   	push   %ebp
  802191:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802193:	6a 00                	push   $0x0
  802195:	6a 00                	push   $0x0
  802197:	6a 00                	push   $0x0
  802199:	6a 00                	push   $0x0
  80219b:	ff 75 08             	pushl  0x8(%ebp)
  80219e:	6a 22                	push   $0x22
  8021a0:	e8 17 fc ff ff       	call   801dbc <syscall>
  8021a5:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a8:	90                   	nop
}
  8021a9:	c9                   	leave  
  8021aa:	c3                   	ret    

008021ab <inctst>:

void inctst()
{
  8021ab:	55                   	push   %ebp
  8021ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 00                	push   $0x0
  8021b2:	6a 00                	push   $0x0
  8021b4:	6a 00                	push   $0x0
  8021b6:	6a 00                	push   $0x0
  8021b8:	6a 23                	push   $0x23
  8021ba:	e8 fd fb ff ff       	call   801dbc <syscall>
  8021bf:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c2:	90                   	nop
}
  8021c3:	c9                   	leave  
  8021c4:	c3                   	ret    

008021c5 <gettst>:
uint32 gettst()
{
  8021c5:	55                   	push   %ebp
  8021c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8021c8:	6a 00                	push   $0x0
  8021ca:	6a 00                	push   $0x0
  8021cc:	6a 00                	push   $0x0
  8021ce:	6a 00                	push   $0x0
  8021d0:	6a 00                	push   $0x0
  8021d2:	6a 24                	push   $0x24
  8021d4:	e8 e3 fb ff ff       	call   801dbc <syscall>
  8021d9:	83 c4 18             	add    $0x18,%esp
}
  8021dc:	c9                   	leave  
  8021dd:	c3                   	ret    

008021de <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8021de:	55                   	push   %ebp
  8021df:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8021e1:	6a 00                	push   $0x0
  8021e3:	6a 00                	push   $0x0
  8021e5:	6a 00                	push   $0x0
  8021e7:	6a 00                	push   $0x0
  8021e9:	6a 00                	push   $0x0
  8021eb:	6a 25                	push   $0x25
  8021ed:	e8 ca fb ff ff       	call   801dbc <syscall>
  8021f2:	83 c4 18             	add    $0x18,%esp
  8021f5:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  8021fa:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  8021ff:	c9                   	leave  
  802200:	c3                   	ret    

00802201 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802201:	55                   	push   %ebp
  802202:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802204:	8b 45 08             	mov    0x8(%ebp),%eax
  802207:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80220c:	6a 00                	push   $0x0
  80220e:	6a 00                	push   $0x0
  802210:	6a 00                	push   $0x0
  802212:	6a 00                	push   $0x0
  802214:	ff 75 08             	pushl  0x8(%ebp)
  802217:	6a 26                	push   $0x26
  802219:	e8 9e fb ff ff       	call   801dbc <syscall>
  80221e:	83 c4 18             	add    $0x18,%esp
	return ;
  802221:	90                   	nop
}
  802222:	c9                   	leave  
  802223:	c3                   	ret    

00802224 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802224:	55                   	push   %ebp
  802225:	89 e5                	mov    %esp,%ebp
  802227:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802228:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80222b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80222e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802231:	8b 45 08             	mov    0x8(%ebp),%eax
  802234:	6a 00                	push   $0x0
  802236:	53                   	push   %ebx
  802237:	51                   	push   %ecx
  802238:	52                   	push   %edx
  802239:	50                   	push   %eax
  80223a:	6a 27                	push   $0x27
  80223c:	e8 7b fb ff ff       	call   801dbc <syscall>
  802241:	83 c4 18             	add    $0x18,%esp
}
  802244:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802247:	c9                   	leave  
  802248:	c3                   	ret    

00802249 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802249:	55                   	push   %ebp
  80224a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80224c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80224f:	8b 45 08             	mov    0x8(%ebp),%eax
  802252:	6a 00                	push   $0x0
  802254:	6a 00                	push   $0x0
  802256:	6a 00                	push   $0x0
  802258:	52                   	push   %edx
  802259:	50                   	push   %eax
  80225a:	6a 28                	push   $0x28
  80225c:	e8 5b fb ff ff       	call   801dbc <syscall>
  802261:	83 c4 18             	add    $0x18,%esp
}
  802264:	c9                   	leave  
  802265:	c3                   	ret    

00802266 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802266:	55                   	push   %ebp
  802267:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802269:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80226c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80226f:	8b 45 08             	mov    0x8(%ebp),%eax
  802272:	6a 00                	push   $0x0
  802274:	51                   	push   %ecx
  802275:	ff 75 10             	pushl  0x10(%ebp)
  802278:	52                   	push   %edx
  802279:	50                   	push   %eax
  80227a:	6a 29                	push   $0x29
  80227c:	e8 3b fb ff ff       	call   801dbc <syscall>
  802281:	83 c4 18             	add    $0x18,%esp
}
  802284:	c9                   	leave  
  802285:	c3                   	ret    

00802286 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802286:	55                   	push   %ebp
  802287:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802289:	6a 00                	push   $0x0
  80228b:	6a 00                	push   $0x0
  80228d:	ff 75 10             	pushl  0x10(%ebp)
  802290:	ff 75 0c             	pushl  0xc(%ebp)
  802293:	ff 75 08             	pushl  0x8(%ebp)
  802296:	6a 12                	push   $0x12
  802298:	e8 1f fb ff ff       	call   801dbc <syscall>
  80229d:	83 c4 18             	add    $0x18,%esp
	return ;
  8022a0:	90                   	nop
}
  8022a1:	c9                   	leave  
  8022a2:	c3                   	ret    

008022a3 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8022a3:	55                   	push   %ebp
  8022a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8022a6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ac:	6a 00                	push   $0x0
  8022ae:	6a 00                	push   $0x0
  8022b0:	6a 00                	push   $0x0
  8022b2:	52                   	push   %edx
  8022b3:	50                   	push   %eax
  8022b4:	6a 2a                	push   $0x2a
  8022b6:	e8 01 fb ff ff       	call   801dbc <syscall>
  8022bb:	83 c4 18             	add    $0x18,%esp
	return;
  8022be:	90                   	nop
}
  8022bf:	c9                   	leave  
  8022c0:	c3                   	ret    

008022c1 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8022c1:	55                   	push   %ebp
  8022c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8022c4:	6a 00                	push   $0x0
  8022c6:	6a 00                	push   $0x0
  8022c8:	6a 00                	push   $0x0
  8022ca:	6a 00                	push   $0x0
  8022cc:	6a 00                	push   $0x0
  8022ce:	6a 2b                	push   $0x2b
  8022d0:	e8 e7 fa ff ff       	call   801dbc <syscall>
  8022d5:	83 c4 18             	add    $0x18,%esp
}
  8022d8:	c9                   	leave  
  8022d9:	c3                   	ret    

008022da <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8022da:	55                   	push   %ebp
  8022db:	89 e5                	mov    %esp,%ebp
  8022dd:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8022e0:	83 ec 04             	sub    $0x4,%esp
  8022e3:	68 ac 35 80 00       	push   $0x8035ac
  8022e8:	68 0a 01 00 00       	push   $0x10a
  8022ed:	68 bc 35 80 00       	push   $0x8035bc
  8022f2:	e8 26 08 00 00       	call   802b1d <_panic>

008022f7 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022f7:	55                   	push   %ebp
  8022f8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022fa:	6a 00                	push   $0x0
  8022fc:	6a 00                	push   $0x0
  8022fe:	6a 00                	push   $0x0
  802300:	ff 75 0c             	pushl  0xc(%ebp)
  802303:	ff 75 08             	pushl  0x8(%ebp)
  802306:	6a 33                	push   $0x33
  802308:	e8 af fa ff ff       	call   801dbc <syscall>
  80230d:	83 c4 18             	add    $0x18,%esp
	return;
  802310:	90                   	nop
}
  802311:	c9                   	leave  
  802312:	c3                   	ret    

00802313 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802313:	55                   	push   %ebp
  802314:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802316:	6a 00                	push   $0x0
  802318:	6a 00                	push   $0x0
  80231a:	6a 00                	push   $0x0
  80231c:	ff 75 0c             	pushl  0xc(%ebp)
  80231f:	ff 75 08             	pushl  0x8(%ebp)
  802322:	6a 34                	push   $0x34
  802324:	e8 93 fa ff ff       	call   801dbc <syscall>
  802329:	83 c4 18             	add    $0x18,%esp
	return ;
  80232c:	90                   	nop
}
  80232d:	c9                   	leave  
  80232e:	c3                   	ret    

0080232f <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80232f:	55                   	push   %ebp
  802330:	89 e5                	mov    %esp,%ebp
  802332:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802335:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80233c:	eb 36                	jmp    802374 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80233e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802341:	c1 e0 04             	shl    $0x4,%eax
  802344:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802349:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80234f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802352:	c1 e0 04             	shl    $0x4,%eax
  802355:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  80235a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802360:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802363:	c1 e0 04             	shl    $0x4,%eax
  802366:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80236b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802371:	ff 45 fc             	incl   -0x4(%ebp)
  802374:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802378:	7e c4                	jle    80233e <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80237a:	90                   	nop
  80237b:	c9                   	leave  
  80237c:	c3                   	ret    

0080237d <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80237d:	55                   	push   %ebp
  80237e:	89 e5                	mov    %esp,%ebp
  802380:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802383:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80238a:	eb 24                	jmp    8023b0 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80238c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80238f:	c1 e0 04             	shl    $0x4,%eax
  802392:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802397:	8b 00                	mov    (%eax),%eax
  802399:	83 ec 04             	sub    $0x4,%esp
  80239c:	50                   	push   %eax
  80239d:	ff 75 f4             	pushl  -0xc(%ebp)
  8023a0:	68 cc 35 80 00       	push   $0x8035cc
  8023a5:	e8 4c e1 ff ff       	call   8004f6 <cprintf>
  8023aa:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023ad:	ff 45 f4             	incl   -0xc(%ebp)
  8023b0:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8023b4:	7e d6                	jle    80238c <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8023b6:	90                   	nop
  8023b7:	c9                   	leave  
  8023b8:	c3                   	ret    

008023b9 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8023b9:	55                   	push   %ebp
  8023ba:	89 e5                	mov    %esp,%ebp
  8023bc:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8023bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c2:	83 e8 0a             	sub    $0xa,%eax
  8023c5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8023c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023cb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8023ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8023d1:	8a 00                	mov    (%eax),%al
  8023d3:	0f b6 c0             	movzbl %al,%eax
  8023d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8023d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023dc:	ba 01 00 00 00       	mov    $0x1,%edx
  8023e1:	88 c1                	mov    %al,%cl
  8023e3:	d3 e2                	shl    %cl,%edx
  8023e5:	89 d0                	mov    %edx,%eax

}
  8023e7:	c9                   	leave  
  8023e8:	c3                   	ret    

008023e9 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023e9:	55                   	push   %ebp
  8023ea:	89 e5                	mov    %esp,%ebp
  8023ec:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8023ef:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023f3:	75 0a                	jne    8023ff <alloc_block+0x16>
  8023f5:	b8 00 00 00 00       	mov    $0x0,%eax
  8023fa:	e9 9e 04 00 00       	jmp    80289d <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802402:	83 c0 0a             	add    $0xa,%eax
  802405:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802408:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80240f:	eb 1e                	jmp    80242f <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802411:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802414:	ba 01 00 00 00       	mov    $0x1,%edx
  802419:	88 c1                	mov    %al,%cl
  80241b:	d3 e2                	shl    %cl,%edx
  80241d:	89 d0                	mov    %edx,%eax
  80241f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802422:	72 08                	jb     80242c <alloc_block+0x43>
			level=i;
  802424:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802427:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80242a:	eb 09                	jmp    802435 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80242c:	ff 45 f0             	incl   -0x10(%ebp)
  80242f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802433:	7e dc                	jle    802411 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802435:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80243c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80243f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802442:	eb 23                	jmp    802467 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802444:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802447:	c1 e0 04             	shl    $0x4,%eax
  80244a:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80244f:	8b 00                	mov    (%eax),%eax
  802451:	85 c0                	test   %eax,%eax
  802453:	74 0f                	je     802464 <alloc_block+0x7b>
			found = 1;
  802455:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80245c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80245f:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802462:	eb 09                	jmp    80246d <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802464:	ff 45 e4             	incl   -0x1c(%ebp)
  802467:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80246b:	7e d7                	jle    802444 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80246d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802471:	0f 85 4e 03 00 00    	jne    8027c5 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802477:	e8 f7 f2 ff ff       	call   801773 <create_buddy_space>
  80247c:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80247f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802483:	75 0a                	jne    80248f <alloc_block+0xa6>
  802485:	b8 00 00 00 00       	mov    $0x0,%eax
  80248a:	e9 0e 04 00 00       	jmp    80289d <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80248f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802492:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802495:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802498:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80249b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80249e:	05 00 08 00 00       	add    $0x800,%eax
  8024a3:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8024a6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8024a9:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8024ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024af:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8024b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024b6:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8024b9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024bc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8024c0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024c3:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8024c6:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8024ca:	75 14                	jne    8024e0 <alloc_block+0xf7>
  8024cc:	83 ec 04             	sub    $0x4,%esp
  8024cf:	68 dc 35 80 00       	push   $0x8035dc
  8024d4:	6a 5a                	push   $0x5a
  8024d6:	68 ff 35 80 00       	push   $0x8035ff
  8024db:	e8 3d 06 00 00       	call   802b1d <_panic>
  8024e0:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8024e6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024e9:	89 50 02             	mov    %edx,0x2(%eax)
  8024ec:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024ef:	8b 40 02             	mov    0x2(%eax),%eax
  8024f2:	85 c0                	test   %eax,%eax
  8024f4:	74 0d                	je     802503 <alloc_block+0x11a>
  8024f6:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8024fb:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024fe:	89 50 06             	mov    %edx,0x6(%eax)
  802501:	eb 08                	jmp    80250b <alloc_block+0x122>
  802503:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802506:	a3 94 41 a0 00       	mov    %eax,0xa04194
  80250b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80250e:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802513:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802516:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80251d:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802522:	40                   	inc    %eax
  802523:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802528:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80252c:	75 14                	jne    802542 <alloc_block+0x159>
  80252e:	83 ec 04             	sub    $0x4,%esp
  802531:	68 dc 35 80 00       	push   $0x8035dc
  802536:	6a 5b                	push   $0x5b
  802538:	68 ff 35 80 00       	push   $0x8035ff
  80253d:	e8 db 05 00 00       	call   802b1d <_panic>
  802542:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802548:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80254b:	89 50 02             	mov    %edx,0x2(%eax)
  80254e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802551:	8b 40 02             	mov    0x2(%eax),%eax
  802554:	85 c0                	test   %eax,%eax
  802556:	74 0d                	je     802565 <alloc_block+0x17c>
  802558:	a1 90 41 a0 00       	mov    0xa04190,%eax
  80255d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802560:	89 50 06             	mov    %edx,0x6(%eax)
  802563:	eb 08                	jmp    80256d <alloc_block+0x184>
  802565:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802568:	a3 94 41 a0 00       	mov    %eax,0xa04194
  80256d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802570:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802575:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802578:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80257f:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802584:	40                   	inc    %eax
  802585:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  80258a:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802591:	e9 2f 02 00 00       	jmp    8027c5 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802596:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802599:	c1 e0 04             	shl    $0x4,%eax
  80259c:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8025a1:	8b 00                	mov    (%eax),%eax
  8025a3:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8025a6:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8025aa:	75 14                	jne    8025c0 <alloc_block+0x1d7>
  8025ac:	83 ec 04             	sub    $0x4,%esp
  8025af:	68 17 36 80 00       	push   $0x803617
  8025b4:	6a 62                	push   $0x62
  8025b6:	68 ff 35 80 00       	push   $0x8035ff
  8025bb:	e8 5d 05 00 00       	call   802b1d <_panic>
  8025c0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025c3:	8b 40 02             	mov    0x2(%eax),%eax
  8025c6:	85 c0                	test   %eax,%eax
  8025c8:	74 11                	je     8025db <alloc_block+0x1f2>
  8025ca:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025cd:	8b 40 02             	mov    0x2(%eax),%eax
  8025d0:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025d3:	8b 52 06             	mov    0x6(%edx),%edx
  8025d6:	89 50 06             	mov    %edx,0x6(%eax)
  8025d9:	eb 14                	jmp    8025ef <alloc_block+0x206>
  8025db:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025de:	8b 40 06             	mov    0x6(%eax),%eax
  8025e1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025e4:	c1 e2 04             	shl    $0x4,%edx
  8025e7:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8025ed:	89 02                	mov    %eax,(%edx)
  8025ef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025f2:	8b 40 06             	mov    0x6(%eax),%eax
  8025f5:	85 c0                	test   %eax,%eax
  8025f7:	74 11                	je     80260a <alloc_block+0x221>
  8025f9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025fc:	8b 40 06             	mov    0x6(%eax),%eax
  8025ff:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802602:	8b 52 02             	mov    0x2(%edx),%edx
  802605:	89 50 02             	mov    %edx,0x2(%eax)
  802608:	eb 14                	jmp    80261e <alloc_block+0x235>
  80260a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80260d:	8b 40 02             	mov    0x2(%eax),%eax
  802610:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802613:	c1 e2 04             	shl    $0x4,%edx
  802616:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  80261c:	89 02                	mov    %eax,(%edx)
  80261e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802621:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802628:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80262b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802632:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802635:	c1 e0 04             	shl    $0x4,%eax
  802638:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80263d:	8b 00                	mov    (%eax),%eax
  80263f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802642:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802645:	c1 e0 04             	shl    $0x4,%eax
  802648:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80264d:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80264f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802652:	48                   	dec    %eax
  802653:	ba 01 00 00 00       	mov    $0x1,%edx
  802658:	88 c1                	mov    %al,%cl
  80265a:	d3 e2                	shl    %cl,%edx
  80265c:	89 d0                	mov    %edx,%eax
  80265e:	89 c2                	mov    %eax,%edx
  802660:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802663:	31 d0                	xor    %edx,%eax
  802665:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802668:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80266b:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80266e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802671:	8d 50 ff             	lea    -0x1(%eax),%edx
  802674:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802677:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802679:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80267c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802680:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802683:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802687:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80268d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802690:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802692:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802696:	75 14                	jne    8026ac <alloc_block+0x2c3>
  802698:	83 ec 04             	sub    $0x4,%esp
  80269b:	68 dc 35 80 00       	push   $0x8035dc
  8026a0:	6a 69                	push   $0x69
  8026a2:	68 ff 35 80 00       	push   $0x8035ff
  8026a7:	e8 71 04 00 00       	call   802b1d <_panic>
  8026ac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026af:	48                   	dec    %eax
  8026b0:	c1 e0 04             	shl    $0x4,%eax
  8026b3:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8026b8:	8b 10                	mov    (%eax),%edx
  8026ba:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026bd:	89 50 02             	mov    %edx,0x2(%eax)
  8026c0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026c3:	8b 40 02             	mov    0x2(%eax),%eax
  8026c6:	85 c0                	test   %eax,%eax
  8026c8:	74 16                	je     8026e0 <alloc_block+0x2f7>
  8026ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026cd:	48                   	dec    %eax
  8026ce:	c1 e0 04             	shl    $0x4,%eax
  8026d1:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8026d6:	8b 00                	mov    (%eax),%eax
  8026d8:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8026db:	89 50 06             	mov    %edx,0x6(%eax)
  8026de:	eb 12                	jmp    8026f2 <alloc_block+0x309>
  8026e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026e3:	48                   	dec    %eax
  8026e4:	c1 e0 04             	shl    $0x4,%eax
  8026e7:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8026ed:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026f0:	89 02                	mov    %eax,(%edx)
  8026f2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026f5:	48                   	dec    %eax
  8026f6:	c1 e0 04             	shl    $0x4,%eax
  8026f9:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8026ff:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802702:	89 02                	mov    %eax,(%edx)
  802704:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802707:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80270e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802711:	48                   	dec    %eax
  802712:	89 c2                	mov    %eax,%edx
  802714:	c1 e2 04             	shl    $0x4,%edx
  802717:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80271d:	8b 12                	mov    (%edx),%edx
  80271f:	42                   	inc    %edx
  802720:	c1 e0 04             	shl    $0x4,%eax
  802723:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802728:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  80272a:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80272e:	75 14                	jne    802744 <alloc_block+0x35b>
  802730:	83 ec 04             	sub    $0x4,%esp
  802733:	68 dc 35 80 00       	push   $0x8035dc
  802738:	6a 6a                	push   $0x6a
  80273a:	68 ff 35 80 00       	push   $0x8035ff
  80273f:	e8 d9 03 00 00       	call   802b1d <_panic>
  802744:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802747:	48                   	dec    %eax
  802748:	c1 e0 04             	shl    $0x4,%eax
  80274b:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802750:	8b 10                	mov    (%eax),%edx
  802752:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802755:	89 50 02             	mov    %edx,0x2(%eax)
  802758:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80275b:	8b 40 02             	mov    0x2(%eax),%eax
  80275e:	85 c0                	test   %eax,%eax
  802760:	74 16                	je     802778 <alloc_block+0x38f>
  802762:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802765:	48                   	dec    %eax
  802766:	c1 e0 04             	shl    $0x4,%eax
  802769:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80276e:	8b 00                	mov    (%eax),%eax
  802770:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802773:	89 50 06             	mov    %edx,0x6(%eax)
  802776:	eb 12                	jmp    80278a <alloc_block+0x3a1>
  802778:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277b:	48                   	dec    %eax
  80277c:	c1 e0 04             	shl    $0x4,%eax
  80277f:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802785:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802788:	89 02                	mov    %eax,(%edx)
  80278a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80278d:	48                   	dec    %eax
  80278e:	c1 e0 04             	shl    $0x4,%eax
  802791:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802797:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80279a:	89 02                	mov    %eax,(%edx)
  80279c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80279f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027a6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027a9:	48                   	dec    %eax
  8027aa:	89 c2                	mov    %eax,%edx
  8027ac:	c1 e2 04             	shl    $0x4,%edx
  8027af:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8027b5:	8b 12                	mov    (%edx),%edx
  8027b7:	42                   	inc    %edx
  8027b8:	c1 e0 04             	shl    $0x4,%eax
  8027bb:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8027c0:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8027c2:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8027c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027c8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027cb:	0f 87 c5 fd ff ff    	ja     802596 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8027d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027d4:	c1 e0 04             	shl    $0x4,%eax
  8027d7:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027dc:	8b 00                	mov    (%eax),%eax
  8027de:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8027e1:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8027e5:	75 14                	jne    8027fb <alloc_block+0x412>
  8027e7:	83 ec 04             	sub    $0x4,%esp
  8027ea:	68 17 36 80 00       	push   $0x803617
  8027ef:	6a 6e                	push   $0x6e
  8027f1:	68 ff 35 80 00       	push   $0x8035ff
  8027f6:	e8 22 03 00 00       	call   802b1d <_panic>
  8027fb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027fe:	8b 40 02             	mov    0x2(%eax),%eax
  802801:	85 c0                	test   %eax,%eax
  802803:	74 11                	je     802816 <alloc_block+0x42d>
  802805:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802808:	8b 40 02             	mov    0x2(%eax),%eax
  80280b:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80280e:	8b 52 06             	mov    0x6(%edx),%edx
  802811:	89 50 06             	mov    %edx,0x6(%eax)
  802814:	eb 14                	jmp    80282a <alloc_block+0x441>
  802816:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802819:	8b 40 06             	mov    0x6(%eax),%eax
  80281c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80281f:	c1 e2 04             	shl    $0x4,%edx
  802822:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802828:	89 02                	mov    %eax,(%edx)
  80282a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80282d:	8b 40 06             	mov    0x6(%eax),%eax
  802830:	85 c0                	test   %eax,%eax
  802832:	74 11                	je     802845 <alloc_block+0x45c>
  802834:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802837:	8b 40 06             	mov    0x6(%eax),%eax
  80283a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80283d:	8b 52 02             	mov    0x2(%edx),%edx
  802840:	89 50 02             	mov    %edx,0x2(%eax)
  802843:	eb 14                	jmp    802859 <alloc_block+0x470>
  802845:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802848:	8b 40 02             	mov    0x2(%eax),%eax
  80284b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80284e:	c1 e2 04             	shl    $0x4,%edx
  802851:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802857:	89 02                	mov    %eax,(%edx)
  802859:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80285c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802863:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802866:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80286d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802870:	c1 e0 04             	shl    $0x4,%eax
  802873:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802878:	8b 00                	mov    (%eax),%eax
  80287a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80287d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802880:	c1 e0 04             	shl    $0x4,%eax
  802883:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802888:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80288a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80288d:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802891:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802894:	83 c0 0a             	add    $0xa,%eax
  802897:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80289a:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80289d:	c9                   	leave  
  80289e:	c3                   	ret    

0080289f <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80289f:	55                   	push   %ebp
  8028a0:	89 e5                	mov    %esp,%ebp
  8028a2:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8028a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a8:	83 e8 0a             	sub    $0xa,%eax
  8028ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8028ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8028b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b7:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8028bb:	e9 1a 01 00 00       	jmp    8029da <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c3:	83 c0 0a             	add    $0xa,%eax
  8028c6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8028c9:	ff 75 ec             	pushl  -0x14(%ebp)
  8028cc:	e8 e8 fa ff ff       	call   8023b9 <get_block_size>
  8028d1:	83 c4 04             	add    $0x4,%esp
  8028d4:	33 45 f4             	xor    -0xc(%ebp),%eax
  8028d7:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8028da:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028dd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8028e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028e3:	8a 40 01             	mov    0x1(%eax),%al
  8028e6:	3c 01                	cmp    $0x1,%al
  8028e8:	0f 85 f9 00 00 00    	jne    8029e7 <free_block+0x148>
  8028ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f1:	8a 10                	mov    (%eax),%dl
  8028f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f6:	8a 00                	mov    (%eax),%al
  8028f8:	38 c2                	cmp    %al,%dl
  8028fa:	0f 85 e7 00 00 00    	jne    8029e7 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802900:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802903:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802906:	73 06                	jae    80290e <free_block+0x6f>
  802908:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80290b:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80290e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802912:	75 17                	jne    80292b <free_block+0x8c>
  802914:	83 ec 04             	sub    $0x4,%esp
  802917:	68 17 36 80 00       	push   $0x803617
  80291c:	68 83 00 00 00       	push   $0x83
  802921:	68 ff 35 80 00       	push   $0x8035ff
  802926:	e8 f2 01 00 00       	call   802b1d <_panic>
  80292b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80292e:	8b 40 02             	mov    0x2(%eax),%eax
  802931:	85 c0                	test   %eax,%eax
  802933:	74 11                	je     802946 <free_block+0xa7>
  802935:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802938:	8b 40 02             	mov    0x2(%eax),%eax
  80293b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80293e:	8b 52 06             	mov    0x6(%edx),%edx
  802941:	89 50 06             	mov    %edx,0x6(%eax)
  802944:	eb 19                	jmp    80295f <free_block+0xc0>
  802946:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802949:	8a 00                	mov    (%eax),%al
  80294b:	0f b6 d0             	movzbl %al,%edx
  80294e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802951:	8b 40 06             	mov    0x6(%eax),%eax
  802954:	c1 e2 04             	shl    $0x4,%edx
  802957:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  80295d:	89 02                	mov    %eax,(%edx)
  80295f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802962:	8b 40 06             	mov    0x6(%eax),%eax
  802965:	85 c0                	test   %eax,%eax
  802967:	74 11                	je     80297a <free_block+0xdb>
  802969:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80296c:	8b 40 06             	mov    0x6(%eax),%eax
  80296f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802972:	8b 52 02             	mov    0x2(%edx),%edx
  802975:	89 50 02             	mov    %edx,0x2(%eax)
  802978:	eb 19                	jmp    802993 <free_block+0xf4>
  80297a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80297d:	8a 00                	mov    (%eax),%al
  80297f:	0f b6 d0             	movzbl %al,%edx
  802982:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802985:	8b 40 02             	mov    0x2(%eax),%eax
  802988:	c1 e2 04             	shl    $0x4,%edx
  80298b:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802991:	89 02                	mov    %eax,(%edx)
  802993:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802996:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80299d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029a7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029aa:	8a 00                	mov    (%eax),%al
  8029ac:	0f b6 c0             	movzbl %al,%eax
  8029af:	89 c2                	mov    %eax,%edx
  8029b1:	c1 e2 04             	shl    $0x4,%edx
  8029b4:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8029ba:	8b 12                	mov    (%edx),%edx
  8029bc:	4a                   	dec    %edx
  8029bd:	c1 e0 04             	shl    $0x4,%eax
  8029c0:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029c5:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8029c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8029cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029d0:	8a 00                	mov    (%eax),%al
  8029d2:	8d 50 01             	lea    0x1(%eax),%edx
  8029d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d8:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8029da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029dd:	8a 00                	mov    (%eax),%al
  8029df:	3c 0b                	cmp    $0xb,%al
  8029e1:	0f 86 d9 fe ff ff    	jbe    8028c0 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8029e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ea:	8a 00                	mov    (%eax),%al
  8029ec:	3c 0b                	cmp    $0xb,%al
  8029ee:	76 1c                	jbe    802a0c <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029f3:	83 c0 0a             	add    $0xa,%eax
  8029f6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8029f9:	83 ec 0c             	sub    $0xc,%esp
  8029fc:	ff 75 e0             	pushl  -0x20(%ebp)
  8029ff:	e8 b9 ed ff ff       	call   8017bd <delete_buddy_space>
  802a04:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802a07:	e9 af 00 00 00       	jmp    802abb <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802a0c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a10:	75 17                	jne    802a29 <free_block+0x18a>
  802a12:	83 ec 04             	sub    $0x4,%esp
  802a15:	68 dc 35 80 00       	push   $0x8035dc
  802a1a:	68 8d 00 00 00       	push   $0x8d
  802a1f:	68 ff 35 80 00       	push   $0x8035ff
  802a24:	e8 f4 00 00 00       	call   802b1d <_panic>
  802a29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a2c:	8a 00                	mov    (%eax),%al
  802a2e:	0f b6 c0             	movzbl %al,%eax
  802a31:	c1 e0 04             	shl    $0x4,%eax
  802a34:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802a39:	8b 10                	mov    (%eax),%edx
  802a3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3e:	89 50 02             	mov    %edx,0x2(%eax)
  802a41:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a44:	8b 40 02             	mov    0x2(%eax),%eax
  802a47:	85 c0                	test   %eax,%eax
  802a49:	74 1a                	je     802a65 <free_block+0x1c6>
  802a4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a4e:	8a 00                	mov    (%eax),%al
  802a50:	0f b6 c0             	movzbl %al,%eax
  802a53:	c1 e0 04             	shl    $0x4,%eax
  802a56:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802a5b:	8b 00                	mov    (%eax),%eax
  802a5d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a60:	89 50 06             	mov    %edx,0x6(%eax)
  802a63:	eb 16                	jmp    802a7b <free_block+0x1dc>
  802a65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a68:	8a 00                	mov    (%eax),%al
  802a6a:	0f b6 c0             	movzbl %al,%eax
  802a6d:	c1 e0 04             	shl    $0x4,%eax
  802a70:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802a76:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a79:	89 02                	mov    %eax,(%edx)
  802a7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a7e:	8a 00                	mov    (%eax),%al
  802a80:	0f b6 c0             	movzbl %al,%eax
  802a83:	c1 e0 04             	shl    $0x4,%eax
  802a86:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802a8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a8f:	89 02                	mov    %eax,(%edx)
  802a91:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a94:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a9e:	8a 00                	mov    (%eax),%al
  802aa0:	0f b6 c0             	movzbl %al,%eax
  802aa3:	89 c2                	mov    %eax,%edx
  802aa5:	c1 e2 04             	shl    $0x4,%edx
  802aa8:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802aae:	8b 12                	mov    (%edx),%edx
  802ab0:	42                   	inc    %edx
  802ab1:	c1 e0 04             	shl    $0x4,%eax
  802ab4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ab9:	89 10                	mov    %edx,(%eax)
}
  802abb:	90                   	nop
  802abc:	c9                   	leave  
  802abd:	c3                   	ret    

00802abe <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802abe:	55                   	push   %ebp
  802abf:	89 e5                	mov    %esp,%ebp
  802ac1:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802ac4:	83 ec 04             	sub    $0x4,%esp
  802ac7:	68 38 36 80 00       	push   $0x803638
  802acc:	68 9c 00 00 00       	push   $0x9c
  802ad1:	68 ff 35 80 00       	push   $0x8035ff
  802ad6:	e8 42 00 00 00       	call   802b1d <_panic>

00802adb <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802adb:	55                   	push   %ebp
  802adc:	89 e5                	mov    %esp,%ebp
  802ade:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  802ae1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae4:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802ae7:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802aeb:	83 ec 0c             	sub    $0xc,%esp
  802aee:	50                   	push   %eax
  802aef:	e8 7f f4 ff ff       	call   801f73 <sys_cputc>
  802af4:	83 c4 10             	add    $0x10,%esp
}
  802af7:	90                   	nop
  802af8:	c9                   	leave  
  802af9:	c3                   	ret    

00802afa <getchar>:


int
getchar(void)
{
  802afa:	55                   	push   %ebp
  802afb:	89 e5                	mov    %esp,%ebp
  802afd:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  802b00:	e8 0d f3 ff ff       	call   801e12 <sys_cgetc>
  802b05:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b08:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802b0c:	74 f2                	je     802b00 <getchar+0x6>
	return c;
  802b0e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802b11:	c9                   	leave  
  802b12:	c3                   	ret    

00802b13 <iscons>:

int iscons(int fdnum)
{
  802b13:	55                   	push   %ebp
  802b14:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  802b16:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802b1b:	5d                   	pop    %ebp
  802b1c:	c3                   	ret    

00802b1d <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802b1d:	55                   	push   %ebp
  802b1e:	89 e5                	mov    %esp,%ebp
  802b20:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802b23:	8d 45 10             	lea    0x10(%ebp),%eax
  802b26:	83 c0 04             	add    $0x4,%eax
  802b29:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802b2c:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802b31:	85 c0                	test   %eax,%eax
  802b33:	74 16                	je     802b4b <_panic+0x2e>
		cprintf("%s: ", argv0);
  802b35:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802b3a:	83 ec 08             	sub    $0x8,%esp
  802b3d:	50                   	push   %eax
  802b3e:	68 5c 36 80 00       	push   $0x80365c
  802b43:	e8 ae d9 ff ff       	call   8004f6 <cprintf>
  802b48:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802b4b:	a1 04 40 80 00       	mov    0x804004,%eax
  802b50:	83 ec 0c             	sub    $0xc,%esp
  802b53:	ff 75 0c             	pushl  0xc(%ebp)
  802b56:	ff 75 08             	pushl  0x8(%ebp)
  802b59:	50                   	push   %eax
  802b5a:	68 64 36 80 00       	push   $0x803664
  802b5f:	6a 74                	push   $0x74
  802b61:	e8 bd d9 ff ff       	call   800523 <cprintf_colored>
  802b66:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802b69:	8b 45 10             	mov    0x10(%ebp),%eax
  802b6c:	83 ec 08             	sub    $0x8,%esp
  802b6f:	ff 75 f4             	pushl  -0xc(%ebp)
  802b72:	50                   	push   %eax
  802b73:	e8 0f d9 ff ff       	call   800487 <vcprintf>
  802b78:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802b7b:	83 ec 08             	sub    $0x8,%esp
  802b7e:	6a 00                	push   $0x0
  802b80:	68 8c 36 80 00       	push   $0x80368c
  802b85:	e8 fd d8 ff ff       	call   800487 <vcprintf>
  802b8a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802b8d:	e8 76 d8 ff ff       	call   800408 <exit>

	// should not return here
	while (1) ;
  802b92:	eb fe                	jmp    802b92 <_panic+0x75>

00802b94 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802b94:	55                   	push   %ebp
  802b95:	89 e5                	mov    %esp,%ebp
  802b97:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802b9a:	a1 20 40 80 00       	mov    0x804020,%eax
  802b9f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802ba5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ba8:	39 c2                	cmp    %eax,%edx
  802baa:	74 14                	je     802bc0 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802bac:	83 ec 04             	sub    $0x4,%esp
  802baf:	68 90 36 80 00       	push   $0x803690
  802bb4:	6a 26                	push   $0x26
  802bb6:	68 dc 36 80 00       	push   $0x8036dc
  802bbb:	e8 5d ff ff ff       	call   802b1d <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802bc0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802bc7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802bce:	e9 c5 00 00 00       	jmp    802c98 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802bd3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bd6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  802be0:	01 d0                	add    %edx,%eax
  802be2:	8b 00                	mov    (%eax),%eax
  802be4:	85 c0                	test   %eax,%eax
  802be6:	75 08                	jne    802bf0 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802be8:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802beb:	e9 a5 00 00 00       	jmp    802c95 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802bf0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802bf7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802bfe:	eb 69                	jmp    802c69 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802c00:	a1 20 40 80 00       	mov    0x804020,%eax
  802c05:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802c0b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802c0e:	89 d0                	mov    %edx,%eax
  802c10:	01 c0                	add    %eax,%eax
  802c12:	01 d0                	add    %edx,%eax
  802c14:	c1 e0 03             	shl    $0x3,%eax
  802c17:	01 c8                	add    %ecx,%eax
  802c19:	8a 40 04             	mov    0x4(%eax),%al
  802c1c:	84 c0                	test   %al,%al
  802c1e:	75 46                	jne    802c66 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802c20:	a1 20 40 80 00       	mov    0x804020,%eax
  802c25:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802c2b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802c2e:	89 d0                	mov    %edx,%eax
  802c30:	01 c0                	add    %eax,%eax
  802c32:	01 d0                	add    %edx,%eax
  802c34:	c1 e0 03             	shl    $0x3,%eax
  802c37:	01 c8                	add    %ecx,%eax
  802c39:	8b 00                	mov    (%eax),%eax
  802c3b:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802c3e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c41:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802c46:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802c48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c4b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802c52:	8b 45 08             	mov    0x8(%ebp),%eax
  802c55:	01 c8                	add    %ecx,%eax
  802c57:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802c59:	39 c2                	cmp    %eax,%edx
  802c5b:	75 09                	jne    802c66 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802c5d:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802c64:	eb 15                	jmp    802c7b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c66:	ff 45 e8             	incl   -0x18(%ebp)
  802c69:	a1 20 40 80 00       	mov    0x804020,%eax
  802c6e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802c74:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c77:	39 c2                	cmp    %eax,%edx
  802c79:	77 85                	ja     802c00 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802c7b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802c7f:	75 14                	jne    802c95 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802c81:	83 ec 04             	sub    $0x4,%esp
  802c84:	68 e8 36 80 00       	push   $0x8036e8
  802c89:	6a 3a                	push   $0x3a
  802c8b:	68 dc 36 80 00       	push   $0x8036dc
  802c90:	e8 88 fe ff ff       	call   802b1d <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802c95:	ff 45 f0             	incl   -0x10(%ebp)
  802c98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c9b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802c9e:	0f 8c 2f ff ff ff    	jl     802bd3 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802ca4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802cab:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802cb2:	eb 26                	jmp    802cda <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802cb4:	a1 20 40 80 00       	mov    0x804020,%eax
  802cb9:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802cbf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802cc2:	89 d0                	mov    %edx,%eax
  802cc4:	01 c0                	add    %eax,%eax
  802cc6:	01 d0                	add    %edx,%eax
  802cc8:	c1 e0 03             	shl    $0x3,%eax
  802ccb:	01 c8                	add    %ecx,%eax
  802ccd:	8a 40 04             	mov    0x4(%eax),%al
  802cd0:	3c 01                	cmp    $0x1,%al
  802cd2:	75 03                	jne    802cd7 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802cd4:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802cd7:	ff 45 e0             	incl   -0x20(%ebp)
  802cda:	a1 20 40 80 00       	mov    0x804020,%eax
  802cdf:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802ce5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ce8:	39 c2                	cmp    %eax,%edx
  802cea:	77 c8                	ja     802cb4 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802cec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cef:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802cf2:	74 14                	je     802d08 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802cf4:	83 ec 04             	sub    $0x4,%esp
  802cf7:	68 3c 37 80 00       	push   $0x80373c
  802cfc:	6a 44                	push   $0x44
  802cfe:	68 dc 36 80 00       	push   $0x8036dc
  802d03:	e8 15 fe ff ff       	call   802b1d <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802d08:	90                   	nop
  802d09:	c9                   	leave  
  802d0a:	c3                   	ret    
  802d0b:	90                   	nop

00802d0c <__udivdi3>:
  802d0c:	55                   	push   %ebp
  802d0d:	57                   	push   %edi
  802d0e:	56                   	push   %esi
  802d0f:	53                   	push   %ebx
  802d10:	83 ec 1c             	sub    $0x1c,%esp
  802d13:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802d17:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802d1b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802d1f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802d23:	89 ca                	mov    %ecx,%edx
  802d25:	89 f8                	mov    %edi,%eax
  802d27:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802d2b:	85 f6                	test   %esi,%esi
  802d2d:	75 2d                	jne    802d5c <__udivdi3+0x50>
  802d2f:	39 cf                	cmp    %ecx,%edi
  802d31:	77 65                	ja     802d98 <__udivdi3+0x8c>
  802d33:	89 fd                	mov    %edi,%ebp
  802d35:	85 ff                	test   %edi,%edi
  802d37:	75 0b                	jne    802d44 <__udivdi3+0x38>
  802d39:	b8 01 00 00 00       	mov    $0x1,%eax
  802d3e:	31 d2                	xor    %edx,%edx
  802d40:	f7 f7                	div    %edi
  802d42:	89 c5                	mov    %eax,%ebp
  802d44:	31 d2                	xor    %edx,%edx
  802d46:	89 c8                	mov    %ecx,%eax
  802d48:	f7 f5                	div    %ebp
  802d4a:	89 c1                	mov    %eax,%ecx
  802d4c:	89 d8                	mov    %ebx,%eax
  802d4e:	f7 f5                	div    %ebp
  802d50:	89 cf                	mov    %ecx,%edi
  802d52:	89 fa                	mov    %edi,%edx
  802d54:	83 c4 1c             	add    $0x1c,%esp
  802d57:	5b                   	pop    %ebx
  802d58:	5e                   	pop    %esi
  802d59:	5f                   	pop    %edi
  802d5a:	5d                   	pop    %ebp
  802d5b:	c3                   	ret    
  802d5c:	39 ce                	cmp    %ecx,%esi
  802d5e:	77 28                	ja     802d88 <__udivdi3+0x7c>
  802d60:	0f bd fe             	bsr    %esi,%edi
  802d63:	83 f7 1f             	xor    $0x1f,%edi
  802d66:	75 40                	jne    802da8 <__udivdi3+0x9c>
  802d68:	39 ce                	cmp    %ecx,%esi
  802d6a:	72 0a                	jb     802d76 <__udivdi3+0x6a>
  802d6c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802d70:	0f 87 9e 00 00 00    	ja     802e14 <__udivdi3+0x108>
  802d76:	b8 01 00 00 00       	mov    $0x1,%eax
  802d7b:	89 fa                	mov    %edi,%edx
  802d7d:	83 c4 1c             	add    $0x1c,%esp
  802d80:	5b                   	pop    %ebx
  802d81:	5e                   	pop    %esi
  802d82:	5f                   	pop    %edi
  802d83:	5d                   	pop    %ebp
  802d84:	c3                   	ret    
  802d85:	8d 76 00             	lea    0x0(%esi),%esi
  802d88:	31 ff                	xor    %edi,%edi
  802d8a:	31 c0                	xor    %eax,%eax
  802d8c:	89 fa                	mov    %edi,%edx
  802d8e:	83 c4 1c             	add    $0x1c,%esp
  802d91:	5b                   	pop    %ebx
  802d92:	5e                   	pop    %esi
  802d93:	5f                   	pop    %edi
  802d94:	5d                   	pop    %ebp
  802d95:	c3                   	ret    
  802d96:	66 90                	xchg   %ax,%ax
  802d98:	89 d8                	mov    %ebx,%eax
  802d9a:	f7 f7                	div    %edi
  802d9c:	31 ff                	xor    %edi,%edi
  802d9e:	89 fa                	mov    %edi,%edx
  802da0:	83 c4 1c             	add    $0x1c,%esp
  802da3:	5b                   	pop    %ebx
  802da4:	5e                   	pop    %esi
  802da5:	5f                   	pop    %edi
  802da6:	5d                   	pop    %ebp
  802da7:	c3                   	ret    
  802da8:	bd 20 00 00 00       	mov    $0x20,%ebp
  802dad:	89 eb                	mov    %ebp,%ebx
  802daf:	29 fb                	sub    %edi,%ebx
  802db1:	89 f9                	mov    %edi,%ecx
  802db3:	d3 e6                	shl    %cl,%esi
  802db5:	89 c5                	mov    %eax,%ebp
  802db7:	88 d9                	mov    %bl,%cl
  802db9:	d3 ed                	shr    %cl,%ebp
  802dbb:	89 e9                	mov    %ebp,%ecx
  802dbd:	09 f1                	or     %esi,%ecx
  802dbf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802dc3:	89 f9                	mov    %edi,%ecx
  802dc5:	d3 e0                	shl    %cl,%eax
  802dc7:	89 c5                	mov    %eax,%ebp
  802dc9:	89 d6                	mov    %edx,%esi
  802dcb:	88 d9                	mov    %bl,%cl
  802dcd:	d3 ee                	shr    %cl,%esi
  802dcf:	89 f9                	mov    %edi,%ecx
  802dd1:	d3 e2                	shl    %cl,%edx
  802dd3:	8b 44 24 08          	mov    0x8(%esp),%eax
  802dd7:	88 d9                	mov    %bl,%cl
  802dd9:	d3 e8                	shr    %cl,%eax
  802ddb:	09 c2                	or     %eax,%edx
  802ddd:	89 d0                	mov    %edx,%eax
  802ddf:	89 f2                	mov    %esi,%edx
  802de1:	f7 74 24 0c          	divl   0xc(%esp)
  802de5:	89 d6                	mov    %edx,%esi
  802de7:	89 c3                	mov    %eax,%ebx
  802de9:	f7 e5                	mul    %ebp
  802deb:	39 d6                	cmp    %edx,%esi
  802ded:	72 19                	jb     802e08 <__udivdi3+0xfc>
  802def:	74 0b                	je     802dfc <__udivdi3+0xf0>
  802df1:	89 d8                	mov    %ebx,%eax
  802df3:	31 ff                	xor    %edi,%edi
  802df5:	e9 58 ff ff ff       	jmp    802d52 <__udivdi3+0x46>
  802dfa:	66 90                	xchg   %ax,%ax
  802dfc:	8b 54 24 08          	mov    0x8(%esp),%edx
  802e00:	89 f9                	mov    %edi,%ecx
  802e02:	d3 e2                	shl    %cl,%edx
  802e04:	39 c2                	cmp    %eax,%edx
  802e06:	73 e9                	jae    802df1 <__udivdi3+0xe5>
  802e08:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802e0b:	31 ff                	xor    %edi,%edi
  802e0d:	e9 40 ff ff ff       	jmp    802d52 <__udivdi3+0x46>
  802e12:	66 90                	xchg   %ax,%ax
  802e14:	31 c0                	xor    %eax,%eax
  802e16:	e9 37 ff ff ff       	jmp    802d52 <__udivdi3+0x46>
  802e1b:	90                   	nop

00802e1c <__umoddi3>:
  802e1c:	55                   	push   %ebp
  802e1d:	57                   	push   %edi
  802e1e:	56                   	push   %esi
  802e1f:	53                   	push   %ebx
  802e20:	83 ec 1c             	sub    $0x1c,%esp
  802e23:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802e27:	8b 74 24 34          	mov    0x34(%esp),%esi
  802e2b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802e2f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802e33:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802e37:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802e3b:	89 f3                	mov    %esi,%ebx
  802e3d:	89 fa                	mov    %edi,%edx
  802e3f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802e43:	89 34 24             	mov    %esi,(%esp)
  802e46:	85 c0                	test   %eax,%eax
  802e48:	75 1a                	jne    802e64 <__umoddi3+0x48>
  802e4a:	39 f7                	cmp    %esi,%edi
  802e4c:	0f 86 a2 00 00 00    	jbe    802ef4 <__umoddi3+0xd8>
  802e52:	89 c8                	mov    %ecx,%eax
  802e54:	89 f2                	mov    %esi,%edx
  802e56:	f7 f7                	div    %edi
  802e58:	89 d0                	mov    %edx,%eax
  802e5a:	31 d2                	xor    %edx,%edx
  802e5c:	83 c4 1c             	add    $0x1c,%esp
  802e5f:	5b                   	pop    %ebx
  802e60:	5e                   	pop    %esi
  802e61:	5f                   	pop    %edi
  802e62:	5d                   	pop    %ebp
  802e63:	c3                   	ret    
  802e64:	39 f0                	cmp    %esi,%eax
  802e66:	0f 87 ac 00 00 00    	ja     802f18 <__umoddi3+0xfc>
  802e6c:	0f bd e8             	bsr    %eax,%ebp
  802e6f:	83 f5 1f             	xor    $0x1f,%ebp
  802e72:	0f 84 ac 00 00 00    	je     802f24 <__umoddi3+0x108>
  802e78:	bf 20 00 00 00       	mov    $0x20,%edi
  802e7d:	29 ef                	sub    %ebp,%edi
  802e7f:	89 fe                	mov    %edi,%esi
  802e81:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802e85:	89 e9                	mov    %ebp,%ecx
  802e87:	d3 e0                	shl    %cl,%eax
  802e89:	89 d7                	mov    %edx,%edi
  802e8b:	89 f1                	mov    %esi,%ecx
  802e8d:	d3 ef                	shr    %cl,%edi
  802e8f:	09 c7                	or     %eax,%edi
  802e91:	89 e9                	mov    %ebp,%ecx
  802e93:	d3 e2                	shl    %cl,%edx
  802e95:	89 14 24             	mov    %edx,(%esp)
  802e98:	89 d8                	mov    %ebx,%eax
  802e9a:	d3 e0                	shl    %cl,%eax
  802e9c:	89 c2                	mov    %eax,%edx
  802e9e:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ea2:	d3 e0                	shl    %cl,%eax
  802ea4:	89 44 24 04          	mov    %eax,0x4(%esp)
  802ea8:	8b 44 24 08          	mov    0x8(%esp),%eax
  802eac:	89 f1                	mov    %esi,%ecx
  802eae:	d3 e8                	shr    %cl,%eax
  802eb0:	09 d0                	or     %edx,%eax
  802eb2:	d3 eb                	shr    %cl,%ebx
  802eb4:	89 da                	mov    %ebx,%edx
  802eb6:	f7 f7                	div    %edi
  802eb8:	89 d3                	mov    %edx,%ebx
  802eba:	f7 24 24             	mull   (%esp)
  802ebd:	89 c6                	mov    %eax,%esi
  802ebf:	89 d1                	mov    %edx,%ecx
  802ec1:	39 d3                	cmp    %edx,%ebx
  802ec3:	0f 82 87 00 00 00    	jb     802f50 <__umoddi3+0x134>
  802ec9:	0f 84 91 00 00 00    	je     802f60 <__umoddi3+0x144>
  802ecf:	8b 54 24 04          	mov    0x4(%esp),%edx
  802ed3:	29 f2                	sub    %esi,%edx
  802ed5:	19 cb                	sbb    %ecx,%ebx
  802ed7:	89 d8                	mov    %ebx,%eax
  802ed9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802edd:	d3 e0                	shl    %cl,%eax
  802edf:	89 e9                	mov    %ebp,%ecx
  802ee1:	d3 ea                	shr    %cl,%edx
  802ee3:	09 d0                	or     %edx,%eax
  802ee5:	89 e9                	mov    %ebp,%ecx
  802ee7:	d3 eb                	shr    %cl,%ebx
  802ee9:	89 da                	mov    %ebx,%edx
  802eeb:	83 c4 1c             	add    $0x1c,%esp
  802eee:	5b                   	pop    %ebx
  802eef:	5e                   	pop    %esi
  802ef0:	5f                   	pop    %edi
  802ef1:	5d                   	pop    %ebp
  802ef2:	c3                   	ret    
  802ef3:	90                   	nop
  802ef4:	89 fd                	mov    %edi,%ebp
  802ef6:	85 ff                	test   %edi,%edi
  802ef8:	75 0b                	jne    802f05 <__umoddi3+0xe9>
  802efa:	b8 01 00 00 00       	mov    $0x1,%eax
  802eff:	31 d2                	xor    %edx,%edx
  802f01:	f7 f7                	div    %edi
  802f03:	89 c5                	mov    %eax,%ebp
  802f05:	89 f0                	mov    %esi,%eax
  802f07:	31 d2                	xor    %edx,%edx
  802f09:	f7 f5                	div    %ebp
  802f0b:	89 c8                	mov    %ecx,%eax
  802f0d:	f7 f5                	div    %ebp
  802f0f:	89 d0                	mov    %edx,%eax
  802f11:	e9 44 ff ff ff       	jmp    802e5a <__umoddi3+0x3e>
  802f16:	66 90                	xchg   %ax,%ax
  802f18:	89 c8                	mov    %ecx,%eax
  802f1a:	89 f2                	mov    %esi,%edx
  802f1c:	83 c4 1c             	add    $0x1c,%esp
  802f1f:	5b                   	pop    %ebx
  802f20:	5e                   	pop    %esi
  802f21:	5f                   	pop    %edi
  802f22:	5d                   	pop    %ebp
  802f23:	c3                   	ret    
  802f24:	3b 04 24             	cmp    (%esp),%eax
  802f27:	72 06                	jb     802f2f <__umoddi3+0x113>
  802f29:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802f2d:	77 0f                	ja     802f3e <__umoddi3+0x122>
  802f2f:	89 f2                	mov    %esi,%edx
  802f31:	29 f9                	sub    %edi,%ecx
  802f33:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802f37:	89 14 24             	mov    %edx,(%esp)
  802f3a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802f3e:	8b 44 24 04          	mov    0x4(%esp),%eax
  802f42:	8b 14 24             	mov    (%esp),%edx
  802f45:	83 c4 1c             	add    $0x1c,%esp
  802f48:	5b                   	pop    %ebx
  802f49:	5e                   	pop    %esi
  802f4a:	5f                   	pop    %edi
  802f4b:	5d                   	pop    %ebp
  802f4c:	c3                   	ret    
  802f4d:	8d 76 00             	lea    0x0(%esi),%esi
  802f50:	2b 04 24             	sub    (%esp),%eax
  802f53:	19 fa                	sbb    %edi,%edx
  802f55:	89 d1                	mov    %edx,%ecx
  802f57:	89 c6                	mov    %eax,%esi
  802f59:	e9 71 ff ff ff       	jmp    802ecf <__umoddi3+0xb3>
  802f5e:	66 90                	xchg   %ax,%ax
  802f60:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802f64:	72 ea                	jb     802f50 <__umoddi3+0x134>
  802f66:	89 d9                	mov    %ebx,%ecx
  802f68:	e9 62 ff ff ff       	jmp    802ecf <__umoddi3+0xb3>
