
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
  800057:	e8 71 0c 00 00       	call   800ccd <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp
	index = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e0 fe ff ff    	lea    -0x120(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 73 11 00 00       	call   8011e5 <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f0             	mov    %eax,-0x10(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  800078:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80007b:	40                   	inc    %eax
  80007c:	c1 e0 03             	shl    $0x3,%eax
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	50                   	push   %eax
  800083:	e8 67 17 00 00       	call   8017ef <malloc>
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
  8000db:	e8 55 19 00 00       	call   801a35 <free>
  8000e0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000e3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000e6:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e9:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ec:	68 9e 2f 80 00       	push   $0x802f9e
  8000f1:	e8 71 04 00 00       	call   800567 <atomic_cprintf>
  8000f6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000f9:	e8 ac 20 00 00       	call   8021aa <inctst>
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
  8001c1:	e8 dc 1e 00 00       	call   8020a2 <sys_getenvindex>
  8001c6:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8001c9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8001cc:	89 d0                	mov    %edx,%eax
  8001ce:	c1 e0 03             	shl    $0x3,%eax
  8001d1:	01 d0                	add    %edx,%eax
  8001d3:	c1 e0 07             	shl    $0x7,%eax
  8001d6:	29 d0                	sub    %edx,%eax
  8001d8:	c1 e0 02             	shl    $0x2,%eax
  8001db:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001e0:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001e5:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ea:	8a 40 10             	mov    0x10(%eax),%al
  8001ed:	84 c0                	test   %al,%al
  8001ef:	74 0d                	je     8001fe <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001f1:	a1 20 40 80 00       	mov    0x804020,%eax
  8001f6:	83 c0 10             	add    $0x10,%eax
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
  800226:	0f 84 b7 01 00 00    	je     8003e3 <libmain+0x22e>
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
  80026a:	e8 33 20 00 00       	call   8022a2 <sys_utilities>
  80026f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800272:	e8 b3 1b 00 00       	call   801e2a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800277:	83 ec 0c             	sub    $0xc,%esp
  80027a:	68 cc 2f 80 00       	push   $0x802fcc
  80027f:	e8 71 02 00 00       	call   8004f5 <cprintf>
  800284:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800287:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80028a:	85 c0                	test   %eax,%eax
  80028c:	74 58                	je     8002e6 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80028e:	e8 2d 20 00 00       	call   8022c0 <sys_get_optimal_num_faults>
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
  8002c9:	e8 d4 1f 00 00       	call   8022a2 <sys_utilities>
  8002ce:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002d1:	83 ec 08             	sub    $0x8,%esp
  8002d4:	ff 75 dc             	pushl  -0x24(%ebp)
  8002d7:	68 f4 2f 80 00       	push   $0x802ff4
  8002dc:	e8 14 02 00 00       	call   8004f5 <cprintf>
  8002e1:	83 c4 10             	add    $0x10,%esp
  8002e4:	eb 59                	jmp    80033f <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002e6:	a1 20 40 80 00       	mov    0x804020,%eax
  8002eb:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8002f1:	a1 20 40 80 00       	mov    0x804020,%eax
  8002f6:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  8002fc:	83 ec 04             	sub    $0x4,%esp
  8002ff:	52                   	push   %edx
  800300:	50                   	push   %eax
  800301:	68 18 30 80 00       	push   $0x803018
  800306:	e8 ea 01 00 00       	call   8004f5 <cprintf>
  80030b:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80030e:	a1 20 40 80 00       	mov    0x804020,%eax
  800313:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800319:	a1 20 40 80 00       	mov    0x804020,%eax
  80031e:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  800324:	a1 20 40 80 00       	mov    0x804020,%eax
  800329:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80032f:	51                   	push   %ecx
  800330:	52                   	push   %edx
  800331:	50                   	push   %eax
  800332:	68 40 30 80 00       	push   $0x803040
  800337:	e8 b9 01 00 00       	call   8004f5 <cprintf>
  80033c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80033f:	a1 20 40 80 00       	mov    0x804020,%eax
  800344:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80034a:	83 ec 08             	sub    $0x8,%esp
  80034d:	50                   	push   %eax
  80034e:	68 98 30 80 00       	push   $0x803098
  800353:	e8 9d 01 00 00       	call   8004f5 <cprintf>
  800358:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80035b:	83 ec 0c             	sub    $0xc,%esp
  80035e:	68 ac 30 80 00       	push   $0x8030ac
  800363:	e8 8d 01 00 00       	call   8004f5 <cprintf>
  800368:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80036b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800372:	eb 28                	jmp    80039c <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800374:	a1 20 40 80 00       	mov    0x804020,%eax
  800379:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80037c:	81 c2 74 04 00 00    	add    $0x474,%edx
  800382:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800385:	83 ec 04             	sub    $0x4,%esp
  800388:	50                   	push   %eax
  800389:	ff 75 e4             	pushl  -0x1c(%ebp)
  80038c:	68 c3 30 80 00       	push   $0x8030c3
  800391:	e8 5f 01 00 00       	call   8004f5 <cprintf>
  800396:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800399:	ff 45 e4             	incl   -0x1c(%ebp)
  80039c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8003a0:	7e d2                	jle    800374 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8003a2:	83 ec 0c             	sub    $0xc,%esp
  8003a5:	68 d2 30 80 00       	push   $0x8030d2
  8003aa:	e8 46 01 00 00       	call   8004f5 <cprintf>
  8003af:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8003b2:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b7:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8003bd:	83 ec 08             	sub    $0x8,%esp
  8003c0:	50                   	push   %eax
  8003c1:	68 d6 30 80 00       	push   $0x8030d6
  8003c6:	e8 2a 01 00 00       	call   8004f5 <cprintf>
  8003cb:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003ce:	83 ec 0c             	sub    $0xc,%esp
  8003d1:	68 cc 2f 80 00       	push   $0x802fcc
  8003d6:	e8 1a 01 00 00       	call   8004f5 <cprintf>
  8003db:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003de:	e8 61 1a 00 00       	call   801e44 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003e3:	e8 1f 00 00 00       	call   800407 <exit>
}
  8003e8:	90                   	nop
  8003e9:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003ec:	5b                   	pop    %ebx
  8003ed:	5e                   	pop    %esi
  8003ee:	5f                   	pop    %edi
  8003ef:	5d                   	pop    %ebp
  8003f0:	c3                   	ret    

008003f1 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003f1:	55                   	push   %ebp
  8003f2:	89 e5                	mov    %esp,%ebp
  8003f4:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003f7:	83 ec 0c             	sub    $0xc,%esp
  8003fa:	6a 00                	push   $0x0
  8003fc:	e8 6d 1c 00 00       	call   80206e <sys_destroy_env>
  800401:	83 c4 10             	add    $0x10,%esp
}
  800404:	90                   	nop
  800405:	c9                   	leave  
  800406:	c3                   	ret    

00800407 <exit>:

void
exit(void)
{
  800407:	55                   	push   %ebp
  800408:	89 e5                	mov    %esp,%ebp
  80040a:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80040d:	e8 c2 1c 00 00       	call   8020d4 <sys_exit_env>
}
  800412:	90                   	nop
  800413:	c9                   	leave  
  800414:	c3                   	ret    

00800415 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800415:	55                   	push   %ebp
  800416:	89 e5                	mov    %esp,%ebp
  800418:	53                   	push   %ebx
  800419:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80041c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041f:	8b 00                	mov    (%eax),%eax
  800421:	8d 48 01             	lea    0x1(%eax),%ecx
  800424:	8b 55 0c             	mov    0xc(%ebp),%edx
  800427:	89 0a                	mov    %ecx,(%edx)
  800429:	8b 55 08             	mov    0x8(%ebp),%edx
  80042c:	88 d1                	mov    %dl,%cl
  80042e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800431:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800435:	8b 45 0c             	mov    0xc(%ebp),%eax
  800438:	8b 00                	mov    (%eax),%eax
  80043a:	3d ff 00 00 00       	cmp    $0xff,%eax
  80043f:	75 30                	jne    800471 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800441:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  800447:	a0 40 40 80 00       	mov    0x804040,%al
  80044c:	0f b6 c0             	movzbl %al,%eax
  80044f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800452:	8b 09                	mov    (%ecx),%ecx
  800454:	89 cb                	mov    %ecx,%ebx
  800456:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800459:	83 c1 08             	add    $0x8,%ecx
  80045c:	52                   	push   %edx
  80045d:	50                   	push   %eax
  80045e:	53                   	push   %ebx
  80045f:	51                   	push   %ecx
  800460:	e8 81 19 00 00       	call   801de6 <sys_cputs>
  800465:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800468:	8b 45 0c             	mov    0xc(%ebp),%eax
  80046b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800471:	8b 45 0c             	mov    0xc(%ebp),%eax
  800474:	8b 40 04             	mov    0x4(%eax),%eax
  800477:	8d 50 01             	lea    0x1(%eax),%edx
  80047a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80047d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800480:	90                   	nop
  800481:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800484:	c9                   	leave  
  800485:	c3                   	ret    

00800486 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800486:	55                   	push   %ebp
  800487:	89 e5                	mov    %esp,%ebp
  800489:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80048f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800496:	00 00 00 
	b.cnt = 0;
  800499:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8004a0:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8004a3:	ff 75 0c             	pushl  0xc(%ebp)
  8004a6:	ff 75 08             	pushl  0x8(%ebp)
  8004a9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004af:	50                   	push   %eax
  8004b0:	68 15 04 80 00       	push   $0x800415
  8004b5:	e8 5a 02 00 00       	call   800714 <vprintfmt>
  8004ba:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8004bd:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  8004c3:	a0 40 40 80 00       	mov    0x804040,%al
  8004c8:	0f b6 c0             	movzbl %al,%eax
  8004cb:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8004d1:	52                   	push   %edx
  8004d2:	50                   	push   %eax
  8004d3:	51                   	push   %ecx
  8004d4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004da:	83 c0 08             	add    $0x8,%eax
  8004dd:	50                   	push   %eax
  8004de:	e8 03 19 00 00       	call   801de6 <sys_cputs>
  8004e3:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8004e6:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8004ed:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8004f3:	c9                   	leave  
  8004f4:	c3                   	ret    

008004f5 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8004f5:	55                   	push   %ebp
  8004f6:	89 e5                	mov    %esp,%ebp
  8004f8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004fb:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800502:	8d 45 0c             	lea    0xc(%ebp),%eax
  800505:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800508:	8b 45 08             	mov    0x8(%ebp),%eax
  80050b:	83 ec 08             	sub    $0x8,%esp
  80050e:	ff 75 f4             	pushl  -0xc(%ebp)
  800511:	50                   	push   %eax
  800512:	e8 6f ff ff ff       	call   800486 <vcprintf>
  800517:	83 c4 10             	add    $0x10,%esp
  80051a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80051d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800520:	c9                   	leave  
  800521:	c3                   	ret    

00800522 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800522:	55                   	push   %ebp
  800523:	89 e5                	mov    %esp,%ebp
  800525:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800528:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80052f:	8b 45 08             	mov    0x8(%ebp),%eax
  800532:	c1 e0 08             	shl    $0x8,%eax
  800535:	a3 a8 41 a0 00       	mov    %eax,0xa041a8
	va_start(ap, fmt);
  80053a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80053d:	83 c0 04             	add    $0x4,%eax
  800540:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800543:	8b 45 0c             	mov    0xc(%ebp),%eax
  800546:	83 ec 08             	sub    $0x8,%esp
  800549:	ff 75 f4             	pushl  -0xc(%ebp)
  80054c:	50                   	push   %eax
  80054d:	e8 34 ff ff ff       	call   800486 <vcprintf>
  800552:	83 c4 10             	add    $0x10,%esp
  800555:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800558:	c7 05 a8 41 a0 00 00 	movl   $0x700,0xa041a8
  80055f:	07 00 00 

	return cnt;
  800562:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800565:	c9                   	leave  
  800566:	c3                   	ret    

00800567 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800567:	55                   	push   %ebp
  800568:	89 e5                	mov    %esp,%ebp
  80056a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80056d:	e8 b8 18 00 00       	call   801e2a <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800572:	8d 45 0c             	lea    0xc(%ebp),%eax
  800575:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800578:	8b 45 08             	mov    0x8(%ebp),%eax
  80057b:	83 ec 08             	sub    $0x8,%esp
  80057e:	ff 75 f4             	pushl  -0xc(%ebp)
  800581:	50                   	push   %eax
  800582:	e8 ff fe ff ff       	call   800486 <vcprintf>
  800587:	83 c4 10             	add    $0x10,%esp
  80058a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80058d:	e8 b2 18 00 00       	call   801e44 <sys_unlock_cons>
	return cnt;
  800592:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800595:	c9                   	leave  
  800596:	c3                   	ret    

00800597 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800597:	55                   	push   %ebp
  800598:	89 e5                	mov    %esp,%ebp
  80059a:	53                   	push   %ebx
  80059b:	83 ec 14             	sub    $0x14,%esp
  80059e:	8b 45 10             	mov    0x10(%ebp),%eax
  8005a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8005a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8005a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8005aa:	8b 45 18             	mov    0x18(%ebp),%eax
  8005ad:	ba 00 00 00 00       	mov    $0x0,%edx
  8005b2:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8005b5:	77 55                	ja     80060c <printnum+0x75>
  8005b7:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8005ba:	72 05                	jb     8005c1 <printnum+0x2a>
  8005bc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8005bf:	77 4b                	ja     80060c <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8005c1:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8005c4:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8005c7:	8b 45 18             	mov    0x18(%ebp),%eax
  8005ca:	ba 00 00 00 00       	mov    $0x0,%edx
  8005cf:	52                   	push   %edx
  8005d0:	50                   	push   %eax
  8005d1:	ff 75 f4             	pushl  -0xc(%ebp)
  8005d4:	ff 75 f0             	pushl  -0x10(%ebp)
  8005d7:	e8 30 27 00 00       	call   802d0c <__udivdi3>
  8005dc:	83 c4 10             	add    $0x10,%esp
  8005df:	83 ec 04             	sub    $0x4,%esp
  8005e2:	ff 75 20             	pushl  0x20(%ebp)
  8005e5:	53                   	push   %ebx
  8005e6:	ff 75 18             	pushl  0x18(%ebp)
  8005e9:	52                   	push   %edx
  8005ea:	50                   	push   %eax
  8005eb:	ff 75 0c             	pushl  0xc(%ebp)
  8005ee:	ff 75 08             	pushl  0x8(%ebp)
  8005f1:	e8 a1 ff ff ff       	call   800597 <printnum>
  8005f6:	83 c4 20             	add    $0x20,%esp
  8005f9:	eb 1a                	jmp    800615 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8005fb:	83 ec 08             	sub    $0x8,%esp
  8005fe:	ff 75 0c             	pushl  0xc(%ebp)
  800601:	ff 75 20             	pushl  0x20(%ebp)
  800604:	8b 45 08             	mov    0x8(%ebp),%eax
  800607:	ff d0                	call   *%eax
  800609:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80060c:	ff 4d 1c             	decl   0x1c(%ebp)
  80060f:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800613:	7f e6                	jg     8005fb <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800615:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800618:	bb 00 00 00 00       	mov    $0x0,%ebx
  80061d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800620:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800623:	53                   	push   %ebx
  800624:	51                   	push   %ecx
  800625:	52                   	push   %edx
  800626:	50                   	push   %eax
  800627:	e8 f0 27 00 00       	call   802e1c <__umoddi3>
  80062c:	83 c4 10             	add    $0x10,%esp
  80062f:	05 d4 33 80 00       	add    $0x8033d4,%eax
  800634:	8a 00                	mov    (%eax),%al
  800636:	0f be c0             	movsbl %al,%eax
  800639:	83 ec 08             	sub    $0x8,%esp
  80063c:	ff 75 0c             	pushl  0xc(%ebp)
  80063f:	50                   	push   %eax
  800640:	8b 45 08             	mov    0x8(%ebp),%eax
  800643:	ff d0                	call   *%eax
  800645:	83 c4 10             	add    $0x10,%esp
}
  800648:	90                   	nop
  800649:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80064c:	c9                   	leave  
  80064d:	c3                   	ret    

0080064e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80064e:	55                   	push   %ebp
  80064f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800651:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800655:	7e 1c                	jle    800673 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800657:	8b 45 08             	mov    0x8(%ebp),%eax
  80065a:	8b 00                	mov    (%eax),%eax
  80065c:	8d 50 08             	lea    0x8(%eax),%edx
  80065f:	8b 45 08             	mov    0x8(%ebp),%eax
  800662:	89 10                	mov    %edx,(%eax)
  800664:	8b 45 08             	mov    0x8(%ebp),%eax
  800667:	8b 00                	mov    (%eax),%eax
  800669:	83 e8 08             	sub    $0x8,%eax
  80066c:	8b 50 04             	mov    0x4(%eax),%edx
  80066f:	8b 00                	mov    (%eax),%eax
  800671:	eb 40                	jmp    8006b3 <getuint+0x65>
	else if (lflag)
  800673:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800677:	74 1e                	je     800697 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800679:	8b 45 08             	mov    0x8(%ebp),%eax
  80067c:	8b 00                	mov    (%eax),%eax
  80067e:	8d 50 04             	lea    0x4(%eax),%edx
  800681:	8b 45 08             	mov    0x8(%ebp),%eax
  800684:	89 10                	mov    %edx,(%eax)
  800686:	8b 45 08             	mov    0x8(%ebp),%eax
  800689:	8b 00                	mov    (%eax),%eax
  80068b:	83 e8 04             	sub    $0x4,%eax
  80068e:	8b 00                	mov    (%eax),%eax
  800690:	ba 00 00 00 00       	mov    $0x0,%edx
  800695:	eb 1c                	jmp    8006b3 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800697:	8b 45 08             	mov    0x8(%ebp),%eax
  80069a:	8b 00                	mov    (%eax),%eax
  80069c:	8d 50 04             	lea    0x4(%eax),%edx
  80069f:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a2:	89 10                	mov    %edx,(%eax)
  8006a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a7:	8b 00                	mov    (%eax),%eax
  8006a9:	83 e8 04             	sub    $0x4,%eax
  8006ac:	8b 00                	mov    (%eax),%eax
  8006ae:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8006b3:	5d                   	pop    %ebp
  8006b4:	c3                   	ret    

008006b5 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8006b5:	55                   	push   %ebp
  8006b6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8006b8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8006bc:	7e 1c                	jle    8006da <getint+0x25>
		return va_arg(*ap, long long);
  8006be:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c1:	8b 00                	mov    (%eax),%eax
  8006c3:	8d 50 08             	lea    0x8(%eax),%edx
  8006c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c9:	89 10                	mov    %edx,(%eax)
  8006cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ce:	8b 00                	mov    (%eax),%eax
  8006d0:	83 e8 08             	sub    $0x8,%eax
  8006d3:	8b 50 04             	mov    0x4(%eax),%edx
  8006d6:	8b 00                	mov    (%eax),%eax
  8006d8:	eb 38                	jmp    800712 <getint+0x5d>
	else if (lflag)
  8006da:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8006de:	74 1a                	je     8006fa <getint+0x45>
		return va_arg(*ap, long);
  8006e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e3:	8b 00                	mov    (%eax),%eax
  8006e5:	8d 50 04             	lea    0x4(%eax),%edx
  8006e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006eb:	89 10                	mov    %edx,(%eax)
  8006ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f0:	8b 00                	mov    (%eax),%eax
  8006f2:	83 e8 04             	sub    $0x4,%eax
  8006f5:	8b 00                	mov    (%eax),%eax
  8006f7:	99                   	cltd   
  8006f8:	eb 18                	jmp    800712 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8006fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8006fd:	8b 00                	mov    (%eax),%eax
  8006ff:	8d 50 04             	lea    0x4(%eax),%edx
  800702:	8b 45 08             	mov    0x8(%ebp),%eax
  800705:	89 10                	mov    %edx,(%eax)
  800707:	8b 45 08             	mov    0x8(%ebp),%eax
  80070a:	8b 00                	mov    (%eax),%eax
  80070c:	83 e8 04             	sub    $0x4,%eax
  80070f:	8b 00                	mov    (%eax),%eax
  800711:	99                   	cltd   
}
  800712:	5d                   	pop    %ebp
  800713:	c3                   	ret    

00800714 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800714:	55                   	push   %ebp
  800715:	89 e5                	mov    %esp,%ebp
  800717:	56                   	push   %esi
  800718:	53                   	push   %ebx
  800719:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80071c:	eb 17                	jmp    800735 <vprintfmt+0x21>
			if (ch == '\0')
  80071e:	85 db                	test   %ebx,%ebx
  800720:	0f 84 c1 03 00 00    	je     800ae7 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800726:	83 ec 08             	sub    $0x8,%esp
  800729:	ff 75 0c             	pushl  0xc(%ebp)
  80072c:	53                   	push   %ebx
  80072d:	8b 45 08             	mov    0x8(%ebp),%eax
  800730:	ff d0                	call   *%eax
  800732:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800735:	8b 45 10             	mov    0x10(%ebp),%eax
  800738:	8d 50 01             	lea    0x1(%eax),%edx
  80073b:	89 55 10             	mov    %edx,0x10(%ebp)
  80073e:	8a 00                	mov    (%eax),%al
  800740:	0f b6 d8             	movzbl %al,%ebx
  800743:	83 fb 25             	cmp    $0x25,%ebx
  800746:	75 d6                	jne    80071e <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800748:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80074c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800753:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80075a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800761:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800768:	8b 45 10             	mov    0x10(%ebp),%eax
  80076b:	8d 50 01             	lea    0x1(%eax),%edx
  80076e:	89 55 10             	mov    %edx,0x10(%ebp)
  800771:	8a 00                	mov    (%eax),%al
  800773:	0f b6 d8             	movzbl %al,%ebx
  800776:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800779:	83 f8 5b             	cmp    $0x5b,%eax
  80077c:	0f 87 3d 03 00 00    	ja     800abf <vprintfmt+0x3ab>
  800782:	8b 04 85 f8 33 80 00 	mov    0x8033f8(,%eax,4),%eax
  800789:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80078b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80078f:	eb d7                	jmp    800768 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800791:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800795:	eb d1                	jmp    800768 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800797:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80079e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007a1:	89 d0                	mov    %edx,%eax
  8007a3:	c1 e0 02             	shl    $0x2,%eax
  8007a6:	01 d0                	add    %edx,%eax
  8007a8:	01 c0                	add    %eax,%eax
  8007aa:	01 d8                	add    %ebx,%eax
  8007ac:	83 e8 30             	sub    $0x30,%eax
  8007af:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8007b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8007b5:	8a 00                	mov    (%eax),%al
  8007b7:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8007ba:	83 fb 2f             	cmp    $0x2f,%ebx
  8007bd:	7e 3e                	jle    8007fd <vprintfmt+0xe9>
  8007bf:	83 fb 39             	cmp    $0x39,%ebx
  8007c2:	7f 39                	jg     8007fd <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8007c4:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8007c7:	eb d5                	jmp    80079e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8007c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8007cc:	83 c0 04             	add    $0x4,%eax
  8007cf:	89 45 14             	mov    %eax,0x14(%ebp)
  8007d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8007d5:	83 e8 04             	sub    $0x4,%eax
  8007d8:	8b 00                	mov    (%eax),%eax
  8007da:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8007dd:	eb 1f                	jmp    8007fe <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8007df:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007e3:	79 83                	jns    800768 <vprintfmt+0x54>
				width = 0;
  8007e5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8007ec:	e9 77 ff ff ff       	jmp    800768 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8007f1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8007f8:	e9 6b ff ff ff       	jmp    800768 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8007fd:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8007fe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800802:	0f 89 60 ff ff ff    	jns    800768 <vprintfmt+0x54>
				width = precision, precision = -1;
  800808:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80080b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80080e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800815:	e9 4e ff ff ff       	jmp    800768 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80081a:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80081d:	e9 46 ff ff ff       	jmp    800768 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800822:	8b 45 14             	mov    0x14(%ebp),%eax
  800825:	83 c0 04             	add    $0x4,%eax
  800828:	89 45 14             	mov    %eax,0x14(%ebp)
  80082b:	8b 45 14             	mov    0x14(%ebp),%eax
  80082e:	83 e8 04             	sub    $0x4,%eax
  800831:	8b 00                	mov    (%eax),%eax
  800833:	83 ec 08             	sub    $0x8,%esp
  800836:	ff 75 0c             	pushl  0xc(%ebp)
  800839:	50                   	push   %eax
  80083a:	8b 45 08             	mov    0x8(%ebp),%eax
  80083d:	ff d0                	call   *%eax
  80083f:	83 c4 10             	add    $0x10,%esp
			break;
  800842:	e9 9b 02 00 00       	jmp    800ae2 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800847:	8b 45 14             	mov    0x14(%ebp),%eax
  80084a:	83 c0 04             	add    $0x4,%eax
  80084d:	89 45 14             	mov    %eax,0x14(%ebp)
  800850:	8b 45 14             	mov    0x14(%ebp),%eax
  800853:	83 e8 04             	sub    $0x4,%eax
  800856:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800858:	85 db                	test   %ebx,%ebx
  80085a:	79 02                	jns    80085e <vprintfmt+0x14a>
				err = -err;
  80085c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80085e:	83 fb 64             	cmp    $0x64,%ebx
  800861:	7f 0b                	jg     80086e <vprintfmt+0x15a>
  800863:	8b 34 9d 40 32 80 00 	mov    0x803240(,%ebx,4),%esi
  80086a:	85 f6                	test   %esi,%esi
  80086c:	75 19                	jne    800887 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80086e:	53                   	push   %ebx
  80086f:	68 e5 33 80 00       	push   $0x8033e5
  800874:	ff 75 0c             	pushl  0xc(%ebp)
  800877:	ff 75 08             	pushl  0x8(%ebp)
  80087a:	e8 70 02 00 00       	call   800aef <printfmt>
  80087f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800882:	e9 5b 02 00 00       	jmp    800ae2 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800887:	56                   	push   %esi
  800888:	68 ee 33 80 00       	push   $0x8033ee
  80088d:	ff 75 0c             	pushl  0xc(%ebp)
  800890:	ff 75 08             	pushl  0x8(%ebp)
  800893:	e8 57 02 00 00       	call   800aef <printfmt>
  800898:	83 c4 10             	add    $0x10,%esp
			break;
  80089b:	e9 42 02 00 00       	jmp    800ae2 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8008a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8008a3:	83 c0 04             	add    $0x4,%eax
  8008a6:	89 45 14             	mov    %eax,0x14(%ebp)
  8008a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8008ac:	83 e8 04             	sub    $0x4,%eax
  8008af:	8b 30                	mov    (%eax),%esi
  8008b1:	85 f6                	test   %esi,%esi
  8008b3:	75 05                	jne    8008ba <vprintfmt+0x1a6>
				p = "(null)";
  8008b5:	be f1 33 80 00       	mov    $0x8033f1,%esi
			if (width > 0 && padc != '-')
  8008ba:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008be:	7e 6d                	jle    80092d <vprintfmt+0x219>
  8008c0:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8008c4:	74 67                	je     80092d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8008c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008c9:	83 ec 08             	sub    $0x8,%esp
  8008cc:	50                   	push   %eax
  8008cd:	56                   	push   %esi
  8008ce:	e8 26 05 00 00       	call   800df9 <strnlen>
  8008d3:	83 c4 10             	add    $0x10,%esp
  8008d6:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8008d9:	eb 16                	jmp    8008f1 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8008db:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8008df:	83 ec 08             	sub    $0x8,%esp
  8008e2:	ff 75 0c             	pushl  0xc(%ebp)
  8008e5:	50                   	push   %eax
  8008e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e9:	ff d0                	call   *%eax
  8008eb:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8008ee:	ff 4d e4             	decl   -0x1c(%ebp)
  8008f1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008f5:	7f e4                	jg     8008db <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008f7:	eb 34                	jmp    80092d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8008f9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8008fd:	74 1c                	je     80091b <vprintfmt+0x207>
  8008ff:	83 fb 1f             	cmp    $0x1f,%ebx
  800902:	7e 05                	jle    800909 <vprintfmt+0x1f5>
  800904:	83 fb 7e             	cmp    $0x7e,%ebx
  800907:	7e 12                	jle    80091b <vprintfmt+0x207>
					putch('?', putdat);
  800909:	83 ec 08             	sub    $0x8,%esp
  80090c:	ff 75 0c             	pushl  0xc(%ebp)
  80090f:	6a 3f                	push   $0x3f
  800911:	8b 45 08             	mov    0x8(%ebp),%eax
  800914:	ff d0                	call   *%eax
  800916:	83 c4 10             	add    $0x10,%esp
  800919:	eb 0f                	jmp    80092a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80091b:	83 ec 08             	sub    $0x8,%esp
  80091e:	ff 75 0c             	pushl  0xc(%ebp)
  800921:	53                   	push   %ebx
  800922:	8b 45 08             	mov    0x8(%ebp),%eax
  800925:	ff d0                	call   *%eax
  800927:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80092a:	ff 4d e4             	decl   -0x1c(%ebp)
  80092d:	89 f0                	mov    %esi,%eax
  80092f:	8d 70 01             	lea    0x1(%eax),%esi
  800932:	8a 00                	mov    (%eax),%al
  800934:	0f be d8             	movsbl %al,%ebx
  800937:	85 db                	test   %ebx,%ebx
  800939:	74 24                	je     80095f <vprintfmt+0x24b>
  80093b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80093f:	78 b8                	js     8008f9 <vprintfmt+0x1e5>
  800941:	ff 4d e0             	decl   -0x20(%ebp)
  800944:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800948:	79 af                	jns    8008f9 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80094a:	eb 13                	jmp    80095f <vprintfmt+0x24b>
				putch(' ', putdat);
  80094c:	83 ec 08             	sub    $0x8,%esp
  80094f:	ff 75 0c             	pushl  0xc(%ebp)
  800952:	6a 20                	push   $0x20
  800954:	8b 45 08             	mov    0x8(%ebp),%eax
  800957:	ff d0                	call   *%eax
  800959:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80095c:	ff 4d e4             	decl   -0x1c(%ebp)
  80095f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800963:	7f e7                	jg     80094c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800965:	e9 78 01 00 00       	jmp    800ae2 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80096a:	83 ec 08             	sub    $0x8,%esp
  80096d:	ff 75 e8             	pushl  -0x18(%ebp)
  800970:	8d 45 14             	lea    0x14(%ebp),%eax
  800973:	50                   	push   %eax
  800974:	e8 3c fd ff ff       	call   8006b5 <getint>
  800979:	83 c4 10             	add    $0x10,%esp
  80097c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80097f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800982:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800985:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800988:	85 d2                	test   %edx,%edx
  80098a:	79 23                	jns    8009af <vprintfmt+0x29b>
				putch('-', putdat);
  80098c:	83 ec 08             	sub    $0x8,%esp
  80098f:	ff 75 0c             	pushl  0xc(%ebp)
  800992:	6a 2d                	push   $0x2d
  800994:	8b 45 08             	mov    0x8(%ebp),%eax
  800997:	ff d0                	call   *%eax
  800999:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80099c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80099f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8009a2:	f7 d8                	neg    %eax
  8009a4:	83 d2 00             	adc    $0x0,%edx
  8009a7:	f7 da                	neg    %edx
  8009a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009ac:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8009af:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009b6:	e9 bc 00 00 00       	jmp    800a77 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8009bb:	83 ec 08             	sub    $0x8,%esp
  8009be:	ff 75 e8             	pushl  -0x18(%ebp)
  8009c1:	8d 45 14             	lea    0x14(%ebp),%eax
  8009c4:	50                   	push   %eax
  8009c5:	e8 84 fc ff ff       	call   80064e <getuint>
  8009ca:	83 c4 10             	add    $0x10,%esp
  8009cd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009d0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8009d3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009da:	e9 98 00 00 00       	jmp    800a77 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8009df:	83 ec 08             	sub    $0x8,%esp
  8009e2:	ff 75 0c             	pushl  0xc(%ebp)
  8009e5:	6a 58                	push   $0x58
  8009e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ea:	ff d0                	call   *%eax
  8009ec:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009ef:	83 ec 08             	sub    $0x8,%esp
  8009f2:	ff 75 0c             	pushl  0xc(%ebp)
  8009f5:	6a 58                	push   $0x58
  8009f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fa:	ff d0                	call   *%eax
  8009fc:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009ff:	83 ec 08             	sub    $0x8,%esp
  800a02:	ff 75 0c             	pushl  0xc(%ebp)
  800a05:	6a 58                	push   $0x58
  800a07:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0a:	ff d0                	call   *%eax
  800a0c:	83 c4 10             	add    $0x10,%esp
			break;
  800a0f:	e9 ce 00 00 00       	jmp    800ae2 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800a14:	83 ec 08             	sub    $0x8,%esp
  800a17:	ff 75 0c             	pushl  0xc(%ebp)
  800a1a:	6a 30                	push   $0x30
  800a1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1f:	ff d0                	call   *%eax
  800a21:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800a24:	83 ec 08             	sub    $0x8,%esp
  800a27:	ff 75 0c             	pushl  0xc(%ebp)
  800a2a:	6a 78                	push   $0x78
  800a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a2f:	ff d0                	call   *%eax
  800a31:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800a34:	8b 45 14             	mov    0x14(%ebp),%eax
  800a37:	83 c0 04             	add    $0x4,%eax
  800a3a:	89 45 14             	mov    %eax,0x14(%ebp)
  800a3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800a40:	83 e8 04             	sub    $0x4,%eax
  800a43:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800a45:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a48:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800a4f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800a56:	eb 1f                	jmp    800a77 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800a58:	83 ec 08             	sub    $0x8,%esp
  800a5b:	ff 75 e8             	pushl  -0x18(%ebp)
  800a5e:	8d 45 14             	lea    0x14(%ebp),%eax
  800a61:	50                   	push   %eax
  800a62:	e8 e7 fb ff ff       	call   80064e <getuint>
  800a67:	83 c4 10             	add    $0x10,%esp
  800a6a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a6d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a70:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a77:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a7e:	83 ec 04             	sub    $0x4,%esp
  800a81:	52                   	push   %edx
  800a82:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a85:	50                   	push   %eax
  800a86:	ff 75 f4             	pushl  -0xc(%ebp)
  800a89:	ff 75 f0             	pushl  -0x10(%ebp)
  800a8c:	ff 75 0c             	pushl  0xc(%ebp)
  800a8f:	ff 75 08             	pushl  0x8(%ebp)
  800a92:	e8 00 fb ff ff       	call   800597 <printnum>
  800a97:	83 c4 20             	add    $0x20,%esp
			break;
  800a9a:	eb 46                	jmp    800ae2 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a9c:	83 ec 08             	sub    $0x8,%esp
  800a9f:	ff 75 0c             	pushl  0xc(%ebp)
  800aa2:	53                   	push   %ebx
  800aa3:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa6:	ff d0                	call   *%eax
  800aa8:	83 c4 10             	add    $0x10,%esp
			break;
  800aab:	eb 35                	jmp    800ae2 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800aad:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800ab4:	eb 2c                	jmp    800ae2 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800ab6:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800abd:	eb 23                	jmp    800ae2 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800abf:	83 ec 08             	sub    $0x8,%esp
  800ac2:	ff 75 0c             	pushl  0xc(%ebp)
  800ac5:	6a 25                	push   $0x25
  800ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aca:	ff d0                	call   *%eax
  800acc:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800acf:	ff 4d 10             	decl   0x10(%ebp)
  800ad2:	eb 03                	jmp    800ad7 <vprintfmt+0x3c3>
  800ad4:	ff 4d 10             	decl   0x10(%ebp)
  800ad7:	8b 45 10             	mov    0x10(%ebp),%eax
  800ada:	48                   	dec    %eax
  800adb:	8a 00                	mov    (%eax),%al
  800add:	3c 25                	cmp    $0x25,%al
  800adf:	75 f3                	jne    800ad4 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ae1:	90                   	nop
		}
	}
  800ae2:	e9 35 fc ff ff       	jmp    80071c <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ae7:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ae8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800aeb:	5b                   	pop    %ebx
  800aec:	5e                   	pop    %esi
  800aed:	5d                   	pop    %ebp
  800aee:	c3                   	ret    

00800aef <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800aef:	55                   	push   %ebp
  800af0:	89 e5                	mov    %esp,%ebp
  800af2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800af5:	8d 45 10             	lea    0x10(%ebp),%eax
  800af8:	83 c0 04             	add    $0x4,%eax
  800afb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800afe:	8b 45 10             	mov    0x10(%ebp),%eax
  800b01:	ff 75 f4             	pushl  -0xc(%ebp)
  800b04:	50                   	push   %eax
  800b05:	ff 75 0c             	pushl  0xc(%ebp)
  800b08:	ff 75 08             	pushl  0x8(%ebp)
  800b0b:	e8 04 fc ff ff       	call   800714 <vprintfmt>
  800b10:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800b13:	90                   	nop
  800b14:	c9                   	leave  
  800b15:	c3                   	ret    

00800b16 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800b16:	55                   	push   %ebp
  800b17:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800b19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b1c:	8b 40 08             	mov    0x8(%eax),%eax
  800b1f:	8d 50 01             	lea    0x1(%eax),%edx
  800b22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b25:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800b28:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b2b:	8b 10                	mov    (%eax),%edx
  800b2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b30:	8b 40 04             	mov    0x4(%eax),%eax
  800b33:	39 c2                	cmp    %eax,%edx
  800b35:	73 12                	jae    800b49 <sprintputch+0x33>
		*b->buf++ = ch;
  800b37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b3a:	8b 00                	mov    (%eax),%eax
  800b3c:	8d 48 01             	lea    0x1(%eax),%ecx
  800b3f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b42:	89 0a                	mov    %ecx,(%edx)
  800b44:	8b 55 08             	mov    0x8(%ebp),%edx
  800b47:	88 10                	mov    %dl,(%eax)
}
  800b49:	90                   	nop
  800b4a:	5d                   	pop    %ebp
  800b4b:	c3                   	ret    

00800b4c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800b4c:	55                   	push   %ebp
  800b4d:	89 e5                	mov    %esp,%ebp
  800b4f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800b52:	8b 45 08             	mov    0x8(%ebp),%eax
  800b55:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800b58:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b5b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800b5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b61:	01 d0                	add    %edx,%eax
  800b63:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b66:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b6d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b71:	74 06                	je     800b79 <vsnprintf+0x2d>
  800b73:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b77:	7f 07                	jg     800b80 <vsnprintf+0x34>
		return -E_INVAL;
  800b79:	b8 03 00 00 00       	mov    $0x3,%eax
  800b7e:	eb 20                	jmp    800ba0 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b80:	ff 75 14             	pushl  0x14(%ebp)
  800b83:	ff 75 10             	pushl  0x10(%ebp)
  800b86:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800b89:	50                   	push   %eax
  800b8a:	68 16 0b 80 00       	push   $0x800b16
  800b8f:	e8 80 fb ff ff       	call   800714 <vprintfmt>
  800b94:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b97:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b9a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ba0:	c9                   	leave  
  800ba1:	c3                   	ret    

00800ba2 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ba2:	55                   	push   %ebp
  800ba3:	89 e5                	mov    %esp,%ebp
  800ba5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ba8:	8d 45 10             	lea    0x10(%ebp),%eax
  800bab:	83 c0 04             	add    $0x4,%eax
  800bae:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800bb1:	8b 45 10             	mov    0x10(%ebp),%eax
  800bb4:	ff 75 f4             	pushl  -0xc(%ebp)
  800bb7:	50                   	push   %eax
  800bb8:	ff 75 0c             	pushl  0xc(%ebp)
  800bbb:	ff 75 08             	pushl  0x8(%ebp)
  800bbe:	e8 89 ff ff ff       	call   800b4c <vsnprintf>
  800bc3:	83 c4 10             	add    $0x10,%esp
  800bc6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800bc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bcc:	c9                   	leave  
  800bcd:	c3                   	ret    

00800bce <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800bce:	55                   	push   %ebp
  800bcf:	89 e5                	mov    %esp,%ebp
  800bd1:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800bd4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800bd8:	74 13                	je     800bed <readline+0x1f>
		cprintf("%s", prompt);
  800bda:	83 ec 08             	sub    $0x8,%esp
  800bdd:	ff 75 08             	pushl  0x8(%ebp)
  800be0:	68 68 35 80 00       	push   $0x803568
  800be5:	e8 0b f9 ff ff       	call   8004f5 <cprintf>
  800bea:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800bed:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800bf4:	83 ec 0c             	sub    $0xc,%esp
  800bf7:	6a 00                	push   $0x0
  800bf9:	e8 14 1f 00 00       	call   802b12 <iscons>
  800bfe:	83 c4 10             	add    $0x10,%esp
  800c01:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800c04:	e8 f0 1e 00 00       	call   802af9 <getchar>
  800c09:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800c0c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c10:	79 22                	jns    800c34 <readline+0x66>
			if (c != -E_EOF)
  800c12:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800c16:	0f 84 ad 00 00 00    	je     800cc9 <readline+0xfb>
				cprintf("read error: %e\n", c);
  800c1c:	83 ec 08             	sub    $0x8,%esp
  800c1f:	ff 75 ec             	pushl  -0x14(%ebp)
  800c22:	68 6b 35 80 00       	push   $0x80356b
  800c27:	e8 c9 f8 ff ff       	call   8004f5 <cprintf>
  800c2c:	83 c4 10             	add    $0x10,%esp
			break;
  800c2f:	e9 95 00 00 00       	jmp    800cc9 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800c34:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c38:	7e 34                	jle    800c6e <readline+0xa0>
  800c3a:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c41:	7f 2b                	jg     800c6e <readline+0xa0>
			if (echoing)
  800c43:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c47:	74 0e                	je     800c57 <readline+0x89>
				cputchar(c);
  800c49:	83 ec 0c             	sub    $0xc,%esp
  800c4c:	ff 75 ec             	pushl  -0x14(%ebp)
  800c4f:	e8 86 1e 00 00       	call   802ada <cputchar>
  800c54:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800c57:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c5a:	8d 50 01             	lea    0x1(%eax),%edx
  800c5d:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800c60:	89 c2                	mov    %eax,%edx
  800c62:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c65:	01 d0                	add    %edx,%eax
  800c67:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800c6a:	88 10                	mov    %dl,(%eax)
  800c6c:	eb 56                	jmp    800cc4 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800c6e:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800c72:	75 1f                	jne    800c93 <readline+0xc5>
  800c74:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800c78:	7e 19                	jle    800c93 <readline+0xc5>
			if (echoing)
  800c7a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c7e:	74 0e                	je     800c8e <readline+0xc0>
				cputchar(c);
  800c80:	83 ec 0c             	sub    $0xc,%esp
  800c83:	ff 75 ec             	pushl  -0x14(%ebp)
  800c86:	e8 4f 1e 00 00       	call   802ada <cputchar>
  800c8b:	83 c4 10             	add    $0x10,%esp

			i--;
  800c8e:	ff 4d f4             	decl   -0xc(%ebp)
  800c91:	eb 31                	jmp    800cc4 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800c93:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800c97:	74 0a                	je     800ca3 <readline+0xd5>
  800c99:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800c9d:	0f 85 61 ff ff ff    	jne    800c04 <readline+0x36>
			if (echoing)
  800ca3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800ca7:	74 0e                	je     800cb7 <readline+0xe9>
				cputchar(c);
  800ca9:	83 ec 0c             	sub    $0xc,%esp
  800cac:	ff 75 ec             	pushl  -0x14(%ebp)
  800caf:	e8 26 1e 00 00       	call   802ada <cputchar>
  800cb4:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800cb7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbd:	01 d0                	add    %edx,%eax
  800cbf:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800cc2:	eb 06                	jmp    800cca <readline+0xfc>
		}
	}
  800cc4:	e9 3b ff ff ff       	jmp    800c04 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800cc9:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800cca:	90                   	nop
  800ccb:	c9                   	leave  
  800ccc:	c3                   	ret    

00800ccd <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800ccd:	55                   	push   %ebp
  800cce:	89 e5                	mov    %esp,%ebp
  800cd0:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800cd3:	e8 52 11 00 00       	call   801e2a <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cd8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cdc:	74 13                	je     800cf1 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cde:	83 ec 08             	sub    $0x8,%esp
  800ce1:	ff 75 08             	pushl  0x8(%ebp)
  800ce4:	68 68 35 80 00       	push   $0x803568
  800ce9:	e8 07 f8 ff ff       	call   8004f5 <cprintf>
  800cee:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800cf1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800cf8:	83 ec 0c             	sub    $0xc,%esp
  800cfb:	6a 00                	push   $0x0
  800cfd:	e8 10 1e 00 00       	call   802b12 <iscons>
  800d02:	83 c4 10             	add    $0x10,%esp
  800d05:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800d08:	e8 ec 1d 00 00       	call   802af9 <getchar>
  800d0d:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800d10:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800d14:	79 22                	jns    800d38 <atomic_readline+0x6b>
				if (c != -E_EOF)
  800d16:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800d1a:	0f 84 ad 00 00 00    	je     800dcd <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800d20:	83 ec 08             	sub    $0x8,%esp
  800d23:	ff 75 ec             	pushl  -0x14(%ebp)
  800d26:	68 6b 35 80 00       	push   $0x80356b
  800d2b:	e8 c5 f7 ff ff       	call   8004f5 <cprintf>
  800d30:	83 c4 10             	add    $0x10,%esp
				break;
  800d33:	e9 95 00 00 00       	jmp    800dcd <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800d38:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800d3c:	7e 34                	jle    800d72 <atomic_readline+0xa5>
  800d3e:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800d45:	7f 2b                	jg     800d72 <atomic_readline+0xa5>
				if (echoing)
  800d47:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d4b:	74 0e                	je     800d5b <atomic_readline+0x8e>
					cputchar(c);
  800d4d:	83 ec 0c             	sub    $0xc,%esp
  800d50:	ff 75 ec             	pushl  -0x14(%ebp)
  800d53:	e8 82 1d 00 00       	call   802ada <cputchar>
  800d58:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800d5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800d5e:	8d 50 01             	lea    0x1(%eax),%edx
  800d61:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800d64:	89 c2                	mov    %eax,%edx
  800d66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d69:	01 d0                	add    %edx,%eax
  800d6b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800d6e:	88 10                	mov    %dl,(%eax)
  800d70:	eb 56                	jmp    800dc8 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800d72:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800d76:	75 1f                	jne    800d97 <atomic_readline+0xca>
  800d78:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800d7c:	7e 19                	jle    800d97 <atomic_readline+0xca>
				if (echoing)
  800d7e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d82:	74 0e                	je     800d92 <atomic_readline+0xc5>
					cputchar(c);
  800d84:	83 ec 0c             	sub    $0xc,%esp
  800d87:	ff 75 ec             	pushl  -0x14(%ebp)
  800d8a:	e8 4b 1d 00 00       	call   802ada <cputchar>
  800d8f:	83 c4 10             	add    $0x10,%esp
				i--;
  800d92:	ff 4d f4             	decl   -0xc(%ebp)
  800d95:	eb 31                	jmp    800dc8 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800d97:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800d9b:	74 0a                	je     800da7 <atomic_readline+0xda>
  800d9d:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800da1:	0f 85 61 ff ff ff    	jne    800d08 <atomic_readline+0x3b>
				if (echoing)
  800da7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800dab:	74 0e                	je     800dbb <atomic_readline+0xee>
					cputchar(c);
  800dad:	83 ec 0c             	sub    $0xc,%esp
  800db0:	ff 75 ec             	pushl  -0x14(%ebp)
  800db3:	e8 22 1d 00 00       	call   802ada <cputchar>
  800db8:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800dbb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dbe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc1:	01 d0                	add    %edx,%eax
  800dc3:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800dc6:	eb 06                	jmp    800dce <atomic_readline+0x101>
			}
		}
  800dc8:	e9 3b ff ff ff       	jmp    800d08 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800dcd:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800dce:	e8 71 10 00 00       	call   801e44 <sys_unlock_cons>
}
  800dd3:	90                   	nop
  800dd4:	c9                   	leave  
  800dd5:	c3                   	ret    

00800dd6 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800dd6:	55                   	push   %ebp
  800dd7:	89 e5                	mov    %esp,%ebp
  800dd9:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ddc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800de3:	eb 06                	jmp    800deb <strlen+0x15>
		n++;
  800de5:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800de8:	ff 45 08             	incl   0x8(%ebp)
  800deb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dee:	8a 00                	mov    (%eax),%al
  800df0:	84 c0                	test   %al,%al
  800df2:	75 f1                	jne    800de5 <strlen+0xf>
		n++;
	return n;
  800df4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800df7:	c9                   	leave  
  800df8:	c3                   	ret    

00800df9 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800df9:	55                   	push   %ebp
  800dfa:	89 e5                	mov    %esp,%ebp
  800dfc:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dff:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e06:	eb 09                	jmp    800e11 <strnlen+0x18>
		n++;
  800e08:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e0b:	ff 45 08             	incl   0x8(%ebp)
  800e0e:	ff 4d 0c             	decl   0xc(%ebp)
  800e11:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e15:	74 09                	je     800e20 <strnlen+0x27>
  800e17:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1a:	8a 00                	mov    (%eax),%al
  800e1c:	84 c0                	test   %al,%al
  800e1e:	75 e8                	jne    800e08 <strnlen+0xf>
		n++;
	return n;
  800e20:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e23:	c9                   	leave  
  800e24:	c3                   	ret    

00800e25 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e25:	55                   	push   %ebp
  800e26:	89 e5                	mov    %esp,%ebp
  800e28:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e31:	90                   	nop
  800e32:	8b 45 08             	mov    0x8(%ebp),%eax
  800e35:	8d 50 01             	lea    0x1(%eax),%edx
  800e38:	89 55 08             	mov    %edx,0x8(%ebp)
  800e3b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e3e:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e41:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e44:	8a 12                	mov    (%edx),%dl
  800e46:	88 10                	mov    %dl,(%eax)
  800e48:	8a 00                	mov    (%eax),%al
  800e4a:	84 c0                	test   %al,%al
  800e4c:	75 e4                	jne    800e32 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e4e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e51:	c9                   	leave  
  800e52:	c3                   	ret    

00800e53 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e53:	55                   	push   %ebp
  800e54:	89 e5                	mov    %esp,%ebp
  800e56:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e59:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e5f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e66:	eb 1f                	jmp    800e87 <strncpy+0x34>
		*dst++ = *src;
  800e68:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6b:	8d 50 01             	lea    0x1(%eax),%edx
  800e6e:	89 55 08             	mov    %edx,0x8(%ebp)
  800e71:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e74:	8a 12                	mov    (%edx),%dl
  800e76:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e78:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7b:	8a 00                	mov    (%eax),%al
  800e7d:	84 c0                	test   %al,%al
  800e7f:	74 03                	je     800e84 <strncpy+0x31>
			src++;
  800e81:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e84:	ff 45 fc             	incl   -0x4(%ebp)
  800e87:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e8a:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e8d:	72 d9                	jb     800e68 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e8f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e92:	c9                   	leave  
  800e93:	c3                   	ret    

00800e94 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e94:	55                   	push   %ebp
  800e95:	89 e5                	mov    %esp,%ebp
  800e97:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800ea0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea4:	74 30                	je     800ed6 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ea6:	eb 16                	jmp    800ebe <strlcpy+0x2a>
			*dst++ = *src++;
  800ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eab:	8d 50 01             	lea    0x1(%eax),%edx
  800eae:	89 55 08             	mov    %edx,0x8(%ebp)
  800eb1:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eb4:	8d 4a 01             	lea    0x1(%edx),%ecx
  800eb7:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800eba:	8a 12                	mov    (%edx),%dl
  800ebc:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800ebe:	ff 4d 10             	decl   0x10(%ebp)
  800ec1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ec5:	74 09                	je     800ed0 <strlcpy+0x3c>
  800ec7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eca:	8a 00                	mov    (%eax),%al
  800ecc:	84 c0                	test   %al,%al
  800ece:	75 d8                	jne    800ea8 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800ed0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed3:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ed6:	8b 55 08             	mov    0x8(%ebp),%edx
  800ed9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800edc:	29 c2                	sub    %eax,%edx
  800ede:	89 d0                	mov    %edx,%eax
}
  800ee0:	c9                   	leave  
  800ee1:	c3                   	ret    

00800ee2 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ee2:	55                   	push   %ebp
  800ee3:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ee5:	eb 06                	jmp    800eed <strcmp+0xb>
		p++, q++;
  800ee7:	ff 45 08             	incl   0x8(%ebp)
  800eea:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800eed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef0:	8a 00                	mov    (%eax),%al
  800ef2:	84 c0                	test   %al,%al
  800ef4:	74 0e                	je     800f04 <strcmp+0x22>
  800ef6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef9:	8a 10                	mov    (%eax),%dl
  800efb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efe:	8a 00                	mov    (%eax),%al
  800f00:	38 c2                	cmp    %al,%dl
  800f02:	74 e3                	je     800ee7 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f04:	8b 45 08             	mov    0x8(%ebp),%eax
  800f07:	8a 00                	mov    (%eax),%al
  800f09:	0f b6 d0             	movzbl %al,%edx
  800f0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f0f:	8a 00                	mov    (%eax),%al
  800f11:	0f b6 c0             	movzbl %al,%eax
  800f14:	29 c2                	sub    %eax,%edx
  800f16:	89 d0                	mov    %edx,%eax
}
  800f18:	5d                   	pop    %ebp
  800f19:	c3                   	ret    

00800f1a <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f1a:	55                   	push   %ebp
  800f1b:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f1d:	eb 09                	jmp    800f28 <strncmp+0xe>
		n--, p++, q++;
  800f1f:	ff 4d 10             	decl   0x10(%ebp)
  800f22:	ff 45 08             	incl   0x8(%ebp)
  800f25:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f28:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f2c:	74 17                	je     800f45 <strncmp+0x2b>
  800f2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f31:	8a 00                	mov    (%eax),%al
  800f33:	84 c0                	test   %al,%al
  800f35:	74 0e                	je     800f45 <strncmp+0x2b>
  800f37:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3a:	8a 10                	mov    (%eax),%dl
  800f3c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3f:	8a 00                	mov    (%eax),%al
  800f41:	38 c2                	cmp    %al,%dl
  800f43:	74 da                	je     800f1f <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f45:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f49:	75 07                	jne    800f52 <strncmp+0x38>
		return 0;
  800f4b:	b8 00 00 00 00       	mov    $0x0,%eax
  800f50:	eb 14                	jmp    800f66 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f52:	8b 45 08             	mov    0x8(%ebp),%eax
  800f55:	8a 00                	mov    (%eax),%al
  800f57:	0f b6 d0             	movzbl %al,%edx
  800f5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5d:	8a 00                	mov    (%eax),%al
  800f5f:	0f b6 c0             	movzbl %al,%eax
  800f62:	29 c2                	sub    %eax,%edx
  800f64:	89 d0                	mov    %edx,%eax
}
  800f66:	5d                   	pop    %ebp
  800f67:	c3                   	ret    

00800f68 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f68:	55                   	push   %ebp
  800f69:	89 e5                	mov    %esp,%ebp
  800f6b:	83 ec 04             	sub    $0x4,%esp
  800f6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f71:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f74:	eb 12                	jmp    800f88 <strchr+0x20>
		if (*s == c)
  800f76:	8b 45 08             	mov    0x8(%ebp),%eax
  800f79:	8a 00                	mov    (%eax),%al
  800f7b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f7e:	75 05                	jne    800f85 <strchr+0x1d>
			return (char *) s;
  800f80:	8b 45 08             	mov    0x8(%ebp),%eax
  800f83:	eb 11                	jmp    800f96 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f85:	ff 45 08             	incl   0x8(%ebp)
  800f88:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8b:	8a 00                	mov    (%eax),%al
  800f8d:	84 c0                	test   %al,%al
  800f8f:	75 e5                	jne    800f76 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f91:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f96:	c9                   	leave  
  800f97:	c3                   	ret    

00800f98 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f98:	55                   	push   %ebp
  800f99:	89 e5                	mov    %esp,%ebp
  800f9b:	83 ec 04             	sub    $0x4,%esp
  800f9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa1:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fa4:	eb 0d                	jmp    800fb3 <strfind+0x1b>
		if (*s == c)
  800fa6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa9:	8a 00                	mov    (%eax),%al
  800fab:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fae:	74 0e                	je     800fbe <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800fb0:	ff 45 08             	incl   0x8(%ebp)
  800fb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb6:	8a 00                	mov    (%eax),%al
  800fb8:	84 c0                	test   %al,%al
  800fba:	75 ea                	jne    800fa6 <strfind+0xe>
  800fbc:	eb 01                	jmp    800fbf <strfind+0x27>
		if (*s == c)
			break;
  800fbe:	90                   	nop
	return (char *) s;
  800fbf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fc2:	c9                   	leave  
  800fc3:	c3                   	ret    

00800fc4 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fc4:	55                   	push   %ebp
  800fc5:	89 e5                	mov    %esp,%ebp
  800fc7:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fca:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fd0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fd4:	76 63                	jbe    801039 <memset+0x75>
		uint64 data_block = c;
  800fd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd9:	99                   	cltd   
  800fda:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fdd:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fe0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe6:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fea:	c1 e0 08             	shl    $0x8,%eax
  800fed:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ff0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ff3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ff6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ff9:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800ffd:	c1 e0 10             	shl    $0x10,%eax
  801000:	09 45 f0             	or     %eax,-0x10(%ebp)
  801003:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801006:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801009:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80100c:	89 c2                	mov    %eax,%edx
  80100e:	b8 00 00 00 00       	mov    $0x0,%eax
  801013:	09 45 f0             	or     %eax,-0x10(%ebp)
  801016:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801019:	eb 18                	jmp    801033 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80101b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80101e:	8d 41 08             	lea    0x8(%ecx),%eax
  801021:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801024:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801027:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80102a:	89 01                	mov    %eax,(%ecx)
  80102c:	89 51 04             	mov    %edx,0x4(%ecx)
  80102f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801033:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801037:	77 e2                	ja     80101b <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801039:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80103d:	74 23                	je     801062 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80103f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801042:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801045:	eb 0e                	jmp    801055 <memset+0x91>
			*p8++ = (uint8)c;
  801047:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80104a:	8d 50 01             	lea    0x1(%eax),%edx
  80104d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801050:	8b 55 0c             	mov    0xc(%ebp),%edx
  801053:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801055:	8b 45 10             	mov    0x10(%ebp),%eax
  801058:	8d 50 ff             	lea    -0x1(%eax),%edx
  80105b:	89 55 10             	mov    %edx,0x10(%ebp)
  80105e:	85 c0                	test   %eax,%eax
  801060:	75 e5                	jne    801047 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801062:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801065:	c9                   	leave  
  801066:	c3                   	ret    

00801067 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801067:	55                   	push   %ebp
  801068:	89 e5                	mov    %esp,%ebp
  80106a:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80106d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801070:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801073:	8b 45 08             	mov    0x8(%ebp),%eax
  801076:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801079:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80107d:	76 24                	jbe    8010a3 <memcpy+0x3c>
		while(n >= 8){
  80107f:	eb 1c                	jmp    80109d <memcpy+0x36>
			*d64 = *s64;
  801081:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801084:	8b 50 04             	mov    0x4(%eax),%edx
  801087:	8b 00                	mov    (%eax),%eax
  801089:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80108c:	89 01                	mov    %eax,(%ecx)
  80108e:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801091:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801095:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801099:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80109d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010a1:	77 de                	ja     801081 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8010a3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010a7:	74 31                	je     8010da <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8010af:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8010b5:	eb 16                	jmp    8010cd <memcpy+0x66>
			*d8++ = *s8++;
  8010b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ba:	8d 50 01             	lea    0x1(%eax),%edx
  8010bd:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8010c0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010c3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010c6:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010c9:	8a 12                	mov    (%edx),%dl
  8010cb:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010d3:	89 55 10             	mov    %edx,0x10(%ebp)
  8010d6:	85 c0                	test   %eax,%eax
  8010d8:	75 dd                	jne    8010b7 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010da:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010dd:	c9                   	leave  
  8010de:	c3                   	ret    

008010df <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010df:	55                   	push   %ebp
  8010e0:	89 e5                	mov    %esp,%ebp
  8010e2:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ee:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010f7:	73 50                	jae    801149 <memmove+0x6a>
  8010f9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ff:	01 d0                	add    %edx,%eax
  801101:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801104:	76 43                	jbe    801149 <memmove+0x6a>
		s += n;
  801106:	8b 45 10             	mov    0x10(%ebp),%eax
  801109:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80110c:	8b 45 10             	mov    0x10(%ebp),%eax
  80110f:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801112:	eb 10                	jmp    801124 <memmove+0x45>
			*--d = *--s;
  801114:	ff 4d f8             	decl   -0x8(%ebp)
  801117:	ff 4d fc             	decl   -0x4(%ebp)
  80111a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111d:	8a 10                	mov    (%eax),%dl
  80111f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801122:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801124:	8b 45 10             	mov    0x10(%ebp),%eax
  801127:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112a:	89 55 10             	mov    %edx,0x10(%ebp)
  80112d:	85 c0                	test   %eax,%eax
  80112f:	75 e3                	jne    801114 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801131:	eb 23                	jmp    801156 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801133:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801136:	8d 50 01             	lea    0x1(%eax),%edx
  801139:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80113c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80113f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801142:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801145:	8a 12                	mov    (%edx),%dl
  801147:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801149:	8b 45 10             	mov    0x10(%ebp),%eax
  80114c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80114f:	89 55 10             	mov    %edx,0x10(%ebp)
  801152:	85 c0                	test   %eax,%eax
  801154:	75 dd                	jne    801133 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801156:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801159:	c9                   	leave  
  80115a:	c3                   	ret    

0080115b <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80115b:	55                   	push   %ebp
  80115c:	89 e5                	mov    %esp,%ebp
  80115e:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801161:	8b 45 08             	mov    0x8(%ebp),%eax
  801164:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801167:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116a:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80116d:	eb 2a                	jmp    801199 <memcmp+0x3e>
		if (*s1 != *s2)
  80116f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801172:	8a 10                	mov    (%eax),%dl
  801174:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801177:	8a 00                	mov    (%eax),%al
  801179:	38 c2                	cmp    %al,%dl
  80117b:	74 16                	je     801193 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80117d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801180:	8a 00                	mov    (%eax),%al
  801182:	0f b6 d0             	movzbl %al,%edx
  801185:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801188:	8a 00                	mov    (%eax),%al
  80118a:	0f b6 c0             	movzbl %al,%eax
  80118d:	29 c2                	sub    %eax,%edx
  80118f:	89 d0                	mov    %edx,%eax
  801191:	eb 18                	jmp    8011ab <memcmp+0x50>
		s1++, s2++;
  801193:	ff 45 fc             	incl   -0x4(%ebp)
  801196:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801199:	8b 45 10             	mov    0x10(%ebp),%eax
  80119c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80119f:	89 55 10             	mov    %edx,0x10(%ebp)
  8011a2:	85 c0                	test   %eax,%eax
  8011a4:	75 c9                	jne    80116f <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8011a6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011ab:	c9                   	leave  
  8011ac:	c3                   	ret    

008011ad <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8011ad:	55                   	push   %ebp
  8011ae:	89 e5                	mov    %esp,%ebp
  8011b0:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011b3:	8b 55 08             	mov    0x8(%ebp),%edx
  8011b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b9:	01 d0                	add    %edx,%eax
  8011bb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011be:	eb 15                	jmp    8011d5 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c3:	8a 00                	mov    (%eax),%al
  8011c5:	0f b6 d0             	movzbl %al,%edx
  8011c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011cb:	0f b6 c0             	movzbl %al,%eax
  8011ce:	39 c2                	cmp    %eax,%edx
  8011d0:	74 0d                	je     8011df <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011d2:	ff 45 08             	incl   0x8(%ebp)
  8011d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d8:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011db:	72 e3                	jb     8011c0 <memfind+0x13>
  8011dd:	eb 01                	jmp    8011e0 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011df:	90                   	nop
	return (void *) s;
  8011e0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011e3:	c9                   	leave  
  8011e4:	c3                   	ret    

008011e5 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011e5:	55                   	push   %ebp
  8011e6:	89 e5                	mov    %esp,%ebp
  8011e8:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011eb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011f2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011f9:	eb 03                	jmp    8011fe <strtol+0x19>
		s++;
  8011fb:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801201:	8a 00                	mov    (%eax),%al
  801203:	3c 20                	cmp    $0x20,%al
  801205:	74 f4                	je     8011fb <strtol+0x16>
  801207:	8b 45 08             	mov    0x8(%ebp),%eax
  80120a:	8a 00                	mov    (%eax),%al
  80120c:	3c 09                	cmp    $0x9,%al
  80120e:	74 eb                	je     8011fb <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801210:	8b 45 08             	mov    0x8(%ebp),%eax
  801213:	8a 00                	mov    (%eax),%al
  801215:	3c 2b                	cmp    $0x2b,%al
  801217:	75 05                	jne    80121e <strtol+0x39>
		s++;
  801219:	ff 45 08             	incl   0x8(%ebp)
  80121c:	eb 13                	jmp    801231 <strtol+0x4c>
	else if (*s == '-')
  80121e:	8b 45 08             	mov    0x8(%ebp),%eax
  801221:	8a 00                	mov    (%eax),%al
  801223:	3c 2d                	cmp    $0x2d,%al
  801225:	75 0a                	jne    801231 <strtol+0x4c>
		s++, neg = 1;
  801227:	ff 45 08             	incl   0x8(%ebp)
  80122a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801231:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801235:	74 06                	je     80123d <strtol+0x58>
  801237:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80123b:	75 20                	jne    80125d <strtol+0x78>
  80123d:	8b 45 08             	mov    0x8(%ebp),%eax
  801240:	8a 00                	mov    (%eax),%al
  801242:	3c 30                	cmp    $0x30,%al
  801244:	75 17                	jne    80125d <strtol+0x78>
  801246:	8b 45 08             	mov    0x8(%ebp),%eax
  801249:	40                   	inc    %eax
  80124a:	8a 00                	mov    (%eax),%al
  80124c:	3c 78                	cmp    $0x78,%al
  80124e:	75 0d                	jne    80125d <strtol+0x78>
		s += 2, base = 16;
  801250:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801254:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80125b:	eb 28                	jmp    801285 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80125d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801261:	75 15                	jne    801278 <strtol+0x93>
  801263:	8b 45 08             	mov    0x8(%ebp),%eax
  801266:	8a 00                	mov    (%eax),%al
  801268:	3c 30                	cmp    $0x30,%al
  80126a:	75 0c                	jne    801278 <strtol+0x93>
		s++, base = 8;
  80126c:	ff 45 08             	incl   0x8(%ebp)
  80126f:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801276:	eb 0d                	jmp    801285 <strtol+0xa0>
	else if (base == 0)
  801278:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80127c:	75 07                	jne    801285 <strtol+0xa0>
		base = 10;
  80127e:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801285:	8b 45 08             	mov    0x8(%ebp),%eax
  801288:	8a 00                	mov    (%eax),%al
  80128a:	3c 2f                	cmp    $0x2f,%al
  80128c:	7e 19                	jle    8012a7 <strtol+0xc2>
  80128e:	8b 45 08             	mov    0x8(%ebp),%eax
  801291:	8a 00                	mov    (%eax),%al
  801293:	3c 39                	cmp    $0x39,%al
  801295:	7f 10                	jg     8012a7 <strtol+0xc2>
			dig = *s - '0';
  801297:	8b 45 08             	mov    0x8(%ebp),%eax
  80129a:	8a 00                	mov    (%eax),%al
  80129c:	0f be c0             	movsbl %al,%eax
  80129f:	83 e8 30             	sub    $0x30,%eax
  8012a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012a5:	eb 42                	jmp    8012e9 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012aa:	8a 00                	mov    (%eax),%al
  8012ac:	3c 60                	cmp    $0x60,%al
  8012ae:	7e 19                	jle    8012c9 <strtol+0xe4>
  8012b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b3:	8a 00                	mov    (%eax),%al
  8012b5:	3c 7a                	cmp    $0x7a,%al
  8012b7:	7f 10                	jg     8012c9 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bc:	8a 00                	mov    (%eax),%al
  8012be:	0f be c0             	movsbl %al,%eax
  8012c1:	83 e8 57             	sub    $0x57,%eax
  8012c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012c7:	eb 20                	jmp    8012e9 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cc:	8a 00                	mov    (%eax),%al
  8012ce:	3c 40                	cmp    $0x40,%al
  8012d0:	7e 39                	jle    80130b <strtol+0x126>
  8012d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d5:	8a 00                	mov    (%eax),%al
  8012d7:	3c 5a                	cmp    $0x5a,%al
  8012d9:	7f 30                	jg     80130b <strtol+0x126>
			dig = *s - 'A' + 10;
  8012db:	8b 45 08             	mov    0x8(%ebp),%eax
  8012de:	8a 00                	mov    (%eax),%al
  8012e0:	0f be c0             	movsbl %al,%eax
  8012e3:	83 e8 37             	sub    $0x37,%eax
  8012e6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012ec:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012ef:	7d 19                	jge    80130a <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012f1:	ff 45 08             	incl   0x8(%ebp)
  8012f4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012f7:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012fb:	89 c2                	mov    %eax,%edx
  8012fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801300:	01 d0                	add    %edx,%eax
  801302:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801305:	e9 7b ff ff ff       	jmp    801285 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80130a:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80130b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80130f:	74 08                	je     801319 <strtol+0x134>
		*endptr = (char *) s;
  801311:	8b 45 0c             	mov    0xc(%ebp),%eax
  801314:	8b 55 08             	mov    0x8(%ebp),%edx
  801317:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801319:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80131d:	74 07                	je     801326 <strtol+0x141>
  80131f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801322:	f7 d8                	neg    %eax
  801324:	eb 03                	jmp    801329 <strtol+0x144>
  801326:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801329:	c9                   	leave  
  80132a:	c3                   	ret    

0080132b <ltostr>:

void
ltostr(long value, char *str)
{
  80132b:	55                   	push   %ebp
  80132c:	89 e5                	mov    %esp,%ebp
  80132e:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801331:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801338:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80133f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801343:	79 13                	jns    801358 <ltostr+0x2d>
	{
		neg = 1;
  801345:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80134c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134f:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801352:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801355:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801358:	8b 45 08             	mov    0x8(%ebp),%eax
  80135b:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801360:	99                   	cltd   
  801361:	f7 f9                	idiv   %ecx
  801363:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801366:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801369:	8d 50 01             	lea    0x1(%eax),%edx
  80136c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80136f:	89 c2                	mov    %eax,%edx
  801371:	8b 45 0c             	mov    0xc(%ebp),%eax
  801374:	01 d0                	add    %edx,%eax
  801376:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801379:	83 c2 30             	add    $0x30,%edx
  80137c:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80137e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801381:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801386:	f7 e9                	imul   %ecx
  801388:	c1 fa 02             	sar    $0x2,%edx
  80138b:	89 c8                	mov    %ecx,%eax
  80138d:	c1 f8 1f             	sar    $0x1f,%eax
  801390:	29 c2                	sub    %eax,%edx
  801392:	89 d0                	mov    %edx,%eax
  801394:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801397:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80139b:	75 bb                	jne    801358 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80139d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8013a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013a7:	48                   	dec    %eax
  8013a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8013ab:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013af:	74 3d                	je     8013ee <ltostr+0xc3>
		start = 1 ;
  8013b1:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013b8:	eb 34                	jmp    8013ee <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013ba:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c0:	01 d0                	add    %edx,%eax
  8013c2:	8a 00                	mov    (%eax),%al
  8013c4:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013c7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013cd:	01 c2                	add    %eax,%edx
  8013cf:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d5:	01 c8                	add    %ecx,%eax
  8013d7:	8a 00                	mov    (%eax),%al
  8013d9:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013db:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e1:	01 c2                	add    %eax,%edx
  8013e3:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013e6:	88 02                	mov    %al,(%edx)
		start++ ;
  8013e8:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013eb:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013f1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013f4:	7c c4                	jl     8013ba <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013f6:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013fc:	01 d0                	add    %edx,%eax
  8013fe:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801401:	90                   	nop
  801402:	c9                   	leave  
  801403:	c3                   	ret    

00801404 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801404:	55                   	push   %ebp
  801405:	89 e5                	mov    %esp,%ebp
  801407:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80140a:	ff 75 08             	pushl  0x8(%ebp)
  80140d:	e8 c4 f9 ff ff       	call   800dd6 <strlen>
  801412:	83 c4 04             	add    $0x4,%esp
  801415:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801418:	ff 75 0c             	pushl  0xc(%ebp)
  80141b:	e8 b6 f9 ff ff       	call   800dd6 <strlen>
  801420:	83 c4 04             	add    $0x4,%esp
  801423:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801426:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80142d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801434:	eb 17                	jmp    80144d <strcconcat+0x49>
		final[s] = str1[s] ;
  801436:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801439:	8b 45 10             	mov    0x10(%ebp),%eax
  80143c:	01 c2                	add    %eax,%edx
  80143e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801441:	8b 45 08             	mov    0x8(%ebp),%eax
  801444:	01 c8                	add    %ecx,%eax
  801446:	8a 00                	mov    (%eax),%al
  801448:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80144a:	ff 45 fc             	incl   -0x4(%ebp)
  80144d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801450:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801453:	7c e1                	jl     801436 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801455:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80145c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801463:	eb 1f                	jmp    801484 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801465:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801468:	8d 50 01             	lea    0x1(%eax),%edx
  80146b:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80146e:	89 c2                	mov    %eax,%edx
  801470:	8b 45 10             	mov    0x10(%ebp),%eax
  801473:	01 c2                	add    %eax,%edx
  801475:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801478:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147b:	01 c8                	add    %ecx,%eax
  80147d:	8a 00                	mov    (%eax),%al
  80147f:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801481:	ff 45 f8             	incl   -0x8(%ebp)
  801484:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801487:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80148a:	7c d9                	jl     801465 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80148c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80148f:	8b 45 10             	mov    0x10(%ebp),%eax
  801492:	01 d0                	add    %edx,%eax
  801494:	c6 00 00             	movb   $0x0,(%eax)
}
  801497:	90                   	nop
  801498:	c9                   	leave  
  801499:	c3                   	ret    

0080149a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80149a:	55                   	push   %ebp
  80149b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80149d:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8014a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a9:	8b 00                	mov    (%eax),%eax
  8014ab:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8014b5:	01 d0                	add    %edx,%eax
  8014b7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014bd:	eb 0c                	jmp    8014cb <strsplit+0x31>
			*string++ = 0;
  8014bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c2:	8d 50 01             	lea    0x1(%eax),%edx
  8014c5:	89 55 08             	mov    %edx,0x8(%ebp)
  8014c8:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ce:	8a 00                	mov    (%eax),%al
  8014d0:	84 c0                	test   %al,%al
  8014d2:	74 18                	je     8014ec <strsplit+0x52>
  8014d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d7:	8a 00                	mov    (%eax),%al
  8014d9:	0f be c0             	movsbl %al,%eax
  8014dc:	50                   	push   %eax
  8014dd:	ff 75 0c             	pushl  0xc(%ebp)
  8014e0:	e8 83 fa ff ff       	call   800f68 <strchr>
  8014e5:	83 c4 08             	add    $0x8,%esp
  8014e8:	85 c0                	test   %eax,%eax
  8014ea:	75 d3                	jne    8014bf <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ef:	8a 00                	mov    (%eax),%al
  8014f1:	84 c0                	test   %al,%al
  8014f3:	74 5a                	je     80154f <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8014f8:	8b 00                	mov    (%eax),%eax
  8014fa:	83 f8 0f             	cmp    $0xf,%eax
  8014fd:	75 07                	jne    801506 <strsplit+0x6c>
		{
			return 0;
  8014ff:	b8 00 00 00 00       	mov    $0x0,%eax
  801504:	eb 66                	jmp    80156c <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801506:	8b 45 14             	mov    0x14(%ebp),%eax
  801509:	8b 00                	mov    (%eax),%eax
  80150b:	8d 48 01             	lea    0x1(%eax),%ecx
  80150e:	8b 55 14             	mov    0x14(%ebp),%edx
  801511:	89 0a                	mov    %ecx,(%edx)
  801513:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80151a:	8b 45 10             	mov    0x10(%ebp),%eax
  80151d:	01 c2                	add    %eax,%edx
  80151f:	8b 45 08             	mov    0x8(%ebp),%eax
  801522:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801524:	eb 03                	jmp    801529 <strsplit+0x8f>
			string++;
  801526:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801529:	8b 45 08             	mov    0x8(%ebp),%eax
  80152c:	8a 00                	mov    (%eax),%al
  80152e:	84 c0                	test   %al,%al
  801530:	74 8b                	je     8014bd <strsplit+0x23>
  801532:	8b 45 08             	mov    0x8(%ebp),%eax
  801535:	8a 00                	mov    (%eax),%al
  801537:	0f be c0             	movsbl %al,%eax
  80153a:	50                   	push   %eax
  80153b:	ff 75 0c             	pushl  0xc(%ebp)
  80153e:	e8 25 fa ff ff       	call   800f68 <strchr>
  801543:	83 c4 08             	add    $0x8,%esp
  801546:	85 c0                	test   %eax,%eax
  801548:	74 dc                	je     801526 <strsplit+0x8c>
			string++;
	}
  80154a:	e9 6e ff ff ff       	jmp    8014bd <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80154f:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801550:	8b 45 14             	mov    0x14(%ebp),%eax
  801553:	8b 00                	mov    (%eax),%eax
  801555:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80155c:	8b 45 10             	mov    0x10(%ebp),%eax
  80155f:	01 d0                	add    %edx,%eax
  801561:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801567:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80156c:	c9                   	leave  
  80156d:	c3                   	ret    

0080156e <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80156e:	55                   	push   %ebp
  80156f:	89 e5                	mov    %esp,%ebp
  801571:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801574:	8b 45 08             	mov    0x8(%ebp),%eax
  801577:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80157a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801581:	eb 4a                	jmp    8015cd <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801583:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801586:	8b 45 08             	mov    0x8(%ebp),%eax
  801589:	01 c2                	add    %eax,%edx
  80158b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80158e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801591:	01 c8                	add    %ecx,%eax
  801593:	8a 00                	mov    (%eax),%al
  801595:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801597:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80159a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80159d:	01 d0                	add    %edx,%eax
  80159f:	8a 00                	mov    (%eax),%al
  8015a1:	3c 40                	cmp    $0x40,%al
  8015a3:	7e 25                	jle    8015ca <str2lower+0x5c>
  8015a5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ab:	01 d0                	add    %edx,%eax
  8015ad:	8a 00                	mov    (%eax),%al
  8015af:	3c 5a                	cmp    $0x5a,%al
  8015b1:	7f 17                	jg     8015ca <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8015b3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b9:	01 d0                	add    %edx,%eax
  8015bb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015be:	8b 55 08             	mov    0x8(%ebp),%edx
  8015c1:	01 ca                	add    %ecx,%edx
  8015c3:	8a 12                	mov    (%edx),%dl
  8015c5:	83 c2 20             	add    $0x20,%edx
  8015c8:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015ca:	ff 45 fc             	incl   -0x4(%ebp)
  8015cd:	ff 75 0c             	pushl  0xc(%ebp)
  8015d0:	e8 01 f8 ff ff       	call   800dd6 <strlen>
  8015d5:	83 c4 04             	add    $0x4,%esp
  8015d8:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015db:	7f a6                	jg     801583 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015dd:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015e0:	c9                   	leave  
  8015e1:	c3                   	ret    

008015e2 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015e2:	55                   	push   %ebp
  8015e3:	89 e5                	mov    %esp,%ebp
  8015e5:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015e8:	a1 10 40 80 00       	mov    0x804010,%eax
  8015ed:	85 c0                	test   %eax,%eax
  8015ef:	74 2d                	je     80161e <uheap_init+0x3c>
	{
		buddy_init();
  8015f1:	e8 38 0d 00 00       	call   80232e <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015f6:	e8 e2 0b 00 00       	call   8021dd <sys_get_uheap_strategy>
  8015fb:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801600:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801607:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  80160a:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801611:	00 00 80 
		__firstTimeFlag = 0;
  801614:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  80161b:	00 00 00 
	}
}
  80161e:	90                   	nop
  80161f:	c9                   	leave  
  801620:	c3                   	ret    

00801621 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801621:	55                   	push   %ebp
  801622:	89 e5                	mov    %esp,%ebp
  801624:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801627:	8b 45 08             	mov    0x8(%ebp),%eax
  80162a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80162d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801630:	05 00 00 00 80       	add    $0x80000000,%eax
  801635:	c1 e8 0c             	shr    $0xc,%eax
  801638:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  80163b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80163e:	c9                   	leave  
  80163f:	c3                   	ret    

00801640 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801640:	55                   	push   %ebp
  801641:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801643:	8b 45 08             	mov    0x8(%ebp),%eax
  801646:	05 00 00 08 00       	add    $0x80000,%eax
  80164b:	c1 e0 0c             	shl    $0xc,%eax
}
  80164e:	5d                   	pop    %ebp
  80164f:	c3                   	ret    

00801650 <uremgap>:

void uremgap(uint32 curgap)
{
  801650:	55                   	push   %ebp
  801651:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801653:	8b 45 08             	mov    0x8(%ebp),%eax
  801656:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80165d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801662:	74 1d                	je     801681 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801664:	8b 45 08             	mov    0x8(%ebp),%eax
  801667:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80166e:	8b 55 08             	mov    0x8(%ebp),%edx
  801671:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801678:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  80167f:	eb 0f                	jmp    801690 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801681:	8b 45 08             	mov    0x8(%ebp),%eax
  801684:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80168b:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801690:	8b 45 08             	mov    0x8(%ebp),%eax
  801693:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80169a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80169f:	74 1d                	je     8016be <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  8016a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a4:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8016ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8016ae:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  8016b5:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  8016bc:	eb 0f                	jmp    8016cd <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8016be:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c1:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016c8:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8016cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d0:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  8016d7:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8016db:	8b 45 08             	mov    0x8(%ebp),%eax
  8016de:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  8016e5:	00 00 00 a0 
}
  8016e9:	90                   	nop
  8016ea:	5d                   	pop    %ebp
  8016eb:	c3                   	ret    

008016ec <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8016ec:	55                   	push   %ebp
  8016ed:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8016ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f2:	8b 55 08             	mov    0x8(%ebp),%edx
  8016f5:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  8016fc:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801703:	75 1a                	jne    80171f <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801705:	8b 15 08 40 80 00    	mov    0x804008,%edx
  80170b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80170e:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801715:	8b 45 0c             	mov    0xc(%ebp),%eax
  801718:	a3 08 40 80 00       	mov    %eax,0x804008
  80171d:	eb 21                	jmp    801740 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80171f:	8b 45 08             	mov    0x8(%ebp),%eax
  801722:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801729:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172c:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801733:	8b 45 08             	mov    0x8(%ebp),%eax
  801736:	8b 55 0c             	mov    0xc(%ebp),%edx
  801739:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801740:	8b 45 0c             	mov    0xc(%ebp),%eax
  801743:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80174a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80174f:	74 16                	je     801767 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801751:	8b 45 0c             	mov    0xc(%ebp),%eax
  801754:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80175b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80175e:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801765:	eb 08                	jmp    80176f <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801767:	8b 45 0c             	mov    0xc(%ebp),%eax
  80176a:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  80176f:	90                   	nop
  801770:	5d                   	pop    %ebp
  801771:	c3                   	ret    

00801772 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801772:	55                   	push   %ebp
  801773:	89 e5                	mov    %esp,%ebp
  801775:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801778:	83 ec 0c             	sub    $0xc,%esp
  80177b:	68 00 10 00 00       	push   $0x1000
  801780:	e8 6a 00 00 00       	call   8017ef <malloc>
  801785:	83 c4 10             	add    $0x10,%esp
  801788:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80178b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80178f:	75 07                	jne    801798 <create_buddy_space+0x26>
  801791:	b8 00 00 00 00       	mov    $0x0,%eax
  801796:	eb 22                	jmp    8017ba <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801798:	83 ec 0c             	sub    $0xc,%esp
  80179b:	ff 75 f4             	pushl  -0xc(%ebp)
  80179e:	e8 7e fe ff ff       	call   801621 <ugetindex>
  8017a3:	83 c4 10             	add    $0x10,%esp
  8017a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  8017a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017ac:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  8017b3:	01 00 00 00 
	return va;
  8017b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8017ba:	c9                   	leave  
  8017bb:	c3                   	ret    

008017bc <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8017bc:	55                   	push   %ebp
  8017bd:	89 e5                	mov    %esp,%ebp
  8017bf:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8017c2:	ff 75 08             	pushl  0x8(%ebp)
  8017c5:	e8 57 fe ff ff       	call   801621 <ugetindex>
  8017ca:	83 c4 04             	add    $0x4,%esp
  8017cd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8017d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017d3:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  8017da:	00 00 00 00 
	free(va);
  8017de:	83 ec 0c             	sub    $0xc,%esp
  8017e1:	ff 75 08             	pushl  0x8(%ebp)
  8017e4:	e8 4c 02 00 00       	call   801a35 <free>
  8017e9:	83 c4 10             	add    $0x10,%esp
}
  8017ec:	90                   	nop
  8017ed:	c9                   	leave  
  8017ee:	c3                   	ret    

008017ef <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017ef:	55                   	push   %ebp
  8017f0:	89 e5                	mov    %esp,%ebp
  8017f2:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017f5:	e8 e8 fd ff ff       	call   8015e2 <uheap_init>
	if (size == 0) return NULL ;
  8017fa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017fe:	75 0a                	jne    80180a <malloc+0x1b>
  801800:	b8 00 00 00 00       	mov    $0x0,%eax
  801805:	e9 29 02 00 00       	jmp    801a33 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  80180a:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801811:	77 13                	ja     801826 <malloc+0x37>
  801813:	83 ec 0c             	sub    $0xc,%esp
  801816:	ff 75 08             	pushl  0x8(%ebp)
  801819:	e8 ca 0b 00 00       	call   8023e8 <alloc_block>
  80181e:	83 c4 10             	add    $0x10,%esp
  801821:	e9 0d 02 00 00       	jmp    801a33 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801826:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80182d:	76 0a                	jbe    801839 <malloc+0x4a>
  80182f:	b8 00 00 00 00       	mov    $0x0,%eax
  801834:	e9 fa 01 00 00       	jmp    801a33 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801839:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801840:	8b 55 08             	mov    0x8(%ebp),%edx
  801843:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801846:	01 d0                	add    %edx,%eax
  801848:	48                   	dec    %eax
  801849:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80184c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80184f:	ba 00 00 00 00       	mov    $0x0,%edx
  801854:	f7 75 ec             	divl   -0x14(%ebp)
  801857:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80185a:	29 d0                	sub    %edx,%eax
  80185c:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80185f:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801866:	a1 08 40 80 00       	mov    0x804008,%eax
  80186b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80186e:	eb 4b                	jmp    8018bb <malloc+0xcc>
	{
		if(usz[cur] == size){
  801870:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801873:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80187a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80187d:	75 08                	jne    801887 <malloc+0x98>
			mx = cur;
  80187f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801882:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801885:	eb 3d                	jmp    8018c4 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801887:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80188e:	74 18                	je     8018a8 <malloc+0xb9>
  801890:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801893:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  80189a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80189d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018a4:	39 c2                	cmp    %eax,%edx
  8018a6:	73 06                	jae    8018ae <malloc+0xbf>
  8018a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8018ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018b1:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8018b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018bb:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8018c2:	75 ac                	jne    801870 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018c4:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018cb:	0f 84 a3 00 00 00    	je     801974 <malloc+0x185>
  8018d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d4:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018db:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018de:	0f 86 90 00 00 00    	jbe    801974 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8018e4:	83 ec 0c             	sub    $0xc,%esp
  8018e7:	ff 75 f0             	pushl  -0x10(%ebp)
  8018ea:	e8 51 fd ff ff       	call   801640 <ugetaddr>
  8018ef:	83 c4 10             	add    $0x10,%esp
  8018f2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f8:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018ff:	2b 45 08             	sub    0x8(%ebp),%eax
  801902:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801905:	8b 45 08             	mov    0x8(%ebp),%eax
  801908:	c1 e8 0c             	shr    $0xc,%eax
  80190b:	89 c2                	mov    %eax,%edx
  80190d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801910:	01 d0                	add    %edx,%eax
  801912:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801915:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801918:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80191f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801922:	83 ec 0c             	sub    $0xc,%esp
  801925:	ff 75 f0             	pushl  -0x10(%ebp)
  801928:	e8 23 fd ff ff       	call   801650 <uremgap>
  80192d:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801930:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801933:	8b 55 08             	mov    0x8(%ebp),%edx
  801936:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  80193d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801940:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801943:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  80194a:	83 ec 08             	sub    $0x8,%esp
  80194d:	ff 75 dc             	pushl  -0x24(%ebp)
  801950:	ff 75 d8             	pushl  -0x28(%ebp)
  801953:	e8 94 fd ff ff       	call   8016ec <uaddgap>
  801958:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80195b:	83 ec 08             	sub    $0x8,%esp
  80195e:	ff 75 08             	pushl  0x8(%ebp)
  801961:	ff 75 e4             	pushl  -0x1c(%ebp)
  801964:	e8 a9 09 00 00       	call   802312 <sys_allocate_user_mem>
  801969:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80196c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80196f:	e9 bf 00 00 00       	jmp    801a33 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801974:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80197b:	74 51                	je     8019ce <malloc+0x1df>
  80197d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801980:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801987:	3b 45 08             	cmp    0x8(%ebp),%eax
  80198a:	75 42                	jne    8019ce <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80198c:	83 ec 0c             	sub    $0xc,%esp
  80198f:	ff 75 f0             	pushl  -0x10(%ebp)
  801992:	e8 a9 fc ff ff       	call   801640 <ugetaddr>
  801997:	83 c4 10             	add    $0x10,%esp
  80199a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80199d:	83 ec 0c             	sub    $0xc,%esp
  8019a0:	ff 75 f0             	pushl  -0x10(%ebp)
  8019a3:	e8 a8 fc ff ff       	call   801650 <uremgap>
  8019a8:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8019ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019ae:	8b 55 08             	mov    0x8(%ebp),%edx
  8019b1:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8019b8:	83 ec 08             	sub    $0x8,%esp
  8019bb:	ff 75 08             	pushl  0x8(%ebp)
  8019be:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019c1:	e8 4c 09 00 00       	call   802312 <sys_allocate_user_mem>
  8019c6:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019c9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019cc:	eb 65                	jmp    801a33 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8019ce:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019d3:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019d8:	29 c2                	sub    %eax,%edx
  8019da:	89 d0                	mov    %edx,%eax
  8019dc:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019df:	73 07                	jae    8019e8 <malloc+0x1f9>
  8019e1:	b8 00 00 00 00       	mov    $0x0,%eax
  8019e6:	eb 4b                	jmp    801a33 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8019e8:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019ed:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019f0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019f3:	83 ec 0c             	sub    $0xc,%esp
  8019f6:	50                   	push   %eax
  8019f7:	e8 25 fc ff ff       	call   801621 <ugetindex>
  8019fc:	83 c4 10             	add    $0x10,%esp
  8019ff:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801a02:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a05:	8b 55 08             	mov    0x8(%ebp),%edx
  801a08:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801a0f:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801a15:	8b 45 08             	mov    0x8(%ebp),%eax
  801a18:	01 d0                	add    %edx,%eax
  801a1a:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801a1f:	83 ec 08             	sub    $0x8,%esp
  801a22:	ff 75 08             	pushl  0x8(%ebp)
  801a25:	ff 75 d0             	pushl  -0x30(%ebp)
  801a28:	e8 e5 08 00 00       	call   802312 <sys_allocate_user_mem>
  801a2d:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a30:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a33:	c9                   	leave  
  801a34:	c3                   	ret    

00801a35 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a35:	55                   	push   %ebp
  801a36:	89 e5                	mov    %esp,%ebp
  801a38:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a41:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a44:	85 c0                	test   %eax,%eax
  801a46:	0f 89 fd 01 00 00    	jns    801c49 <free+0x214>
  801a4c:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801a51:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a54:	0f 83 ef 01 00 00    	jae    801c49 <free+0x214>
  801a5a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a5e:	0f 84 e5 01 00 00    	je     801c49 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a64:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a67:	50                   	push   %eax
  801a68:	e8 b4 fb ff ff       	call   801621 <ugetindex>
  801a6d:	83 c4 04             	add    $0x4,%esp
  801a70:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a73:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a76:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801a7d:	85 c0                	test   %eax,%eax
  801a7f:	74 13                	je     801a94 <free+0x5f>
		free_block(virtual_address);
  801a81:	83 ec 0c             	sub    $0xc,%esp
  801a84:	ff 75 08             	pushl  0x8(%ebp)
  801a87:	e8 12 0e 00 00       	call   80289e <free_block>
  801a8c:	83 c4 10             	add    $0x10,%esp
		return;
  801a8f:	e9 b9 01 00 00       	jmp    801c4d <free+0x218>
	}
	uint32 size = usz[index];
  801a94:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a97:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a9e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801aa1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aa4:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801aa7:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801aae:	a1 08 40 80 00       	mov    0x804008,%eax
  801ab3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ab6:	eb 1b                	jmp    801ad3 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ab8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801abb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801abe:	73 1e                	jae    801ade <free+0xa9>
  801ac0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ac3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ac6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ac9:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ad0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ad3:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ada:	75 dc                	jne    801ab8 <free+0x83>
  801adc:	eb 01                	jmp    801adf <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801ade:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801adf:	83 ec 08             	sub    $0x8,%esp
  801ae2:	ff 75 e0             	pushl  -0x20(%ebp)
  801ae5:	ff 75 f0             	pushl  -0x10(%ebp)
  801ae8:	e8 ff fb ff ff       	call   8016ec <uaddgap>
  801aed:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801af0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af3:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801afa:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801afd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b00:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801b07:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801b0a:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801b11:	74 55                	je     801b68 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801b13:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b16:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b1d:	c1 e8 0c             	shr    $0xc,%eax
  801b20:	89 c2                	mov    %eax,%edx
  801b22:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b25:	01 d0                	add    %edx,%eax
  801b27:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b2a:	75 3c                	jne    801b68 <free+0x133>
			usz[cur] += usz[nxt];
  801b2c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b2f:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801b36:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b39:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b40:	01 c2                	add    %eax,%edx
  801b42:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b45:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801b4c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b4f:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b56:	00 00 00 00 
			uremgap(nxt);
  801b5a:	83 ec 0c             	sub    $0xc,%esp
  801b5d:	ff 75 dc             	pushl  -0x24(%ebp)
  801b60:	e8 eb fa ff ff       	call   801650 <uremgap>
  801b65:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b68:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b6f:	74 5b                	je     801bcc <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b71:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b74:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b7b:	c1 e8 0c             	shr    $0xc,%eax
  801b7e:	89 c2                	mov    %eax,%edx
  801b80:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b83:	01 d0                	add    %edx,%eax
  801b85:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b88:	75 42                	jne    801bcc <free+0x197>
			usz[prv] += usz[cur];
  801b8a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b8d:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801b94:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b97:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b9e:	01 c2                	add    %eax,%edx
  801ba0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ba3:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801baa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bad:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801bb4:	00 00 00 00 
			uremgap(cur);
  801bb8:	83 ec 0c             	sub    $0xc,%esp
  801bbb:	ff 75 e0             	pushl  -0x20(%ebp)
  801bbe:	e8 8d fa ff ff       	call   801650 <uremgap>
  801bc3:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801bc6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bc9:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801bcc:	83 ec 08             	sub    $0x8,%esp
  801bcf:	ff 75 e4             	pushl  -0x1c(%ebp)
  801bd2:	ff 75 ec             	pushl  -0x14(%ebp)
  801bd5:	e8 1c 07 00 00       	call   8022f6 <sys_free_user_mem>
  801bda:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bdd:	eb 5c                	jmp    801c3b <free+0x206>
		uint32 tmp = ULastGap;
  801bdf:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801be4:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801be7:	83 ec 0c             	sub    $0xc,%esp
  801bea:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bed:	e8 4e fa ff ff       	call   801640 <ugetaddr>
  801bf2:	83 c4 10             	add    $0x10,%esp
  801bf5:	89 c2                	mov    %eax,%edx
  801bf7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bfa:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801c01:	01 c2                	add    %eax,%edx
  801c03:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801c08:	39 c2                	cmp    %eax,%edx
  801c0a:	75 40                	jne    801c4c <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801c0c:	83 ec 0c             	sub    $0xc,%esp
  801c0f:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c12:	e8 29 fa ff ff       	call   801640 <ugetaddr>
  801c17:	83 c4 10             	add    $0x10,%esp
  801c1a:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801c1f:	83 ec 0c             	sub    $0xc,%esp
  801c22:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c25:	e8 26 fa ff ff       	call   801650 <uremgap>
  801c2a:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c2d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c30:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801c37:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c3b:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c40:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c45:	75 98                	jne    801bdf <free+0x1aa>
  801c47:	eb 04                	jmp    801c4d <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c49:	90                   	nop
  801c4a:	eb 01                	jmp    801c4d <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c4c:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c4d:	c9                   	leave  
  801c4e:	c3                   	ret    

00801c4f <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c4f:	55                   	push   %ebp
  801c50:	89 e5                	mov    %esp,%ebp
  801c52:	83 ec 38             	sub    $0x38,%esp
  801c55:	8b 45 10             	mov    0x10(%ebp),%eax
  801c58:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c5b:	e8 82 f9 ff ff       	call   8015e2 <uheap_init>
	if (size == 0) return NULL ;
  801c60:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c64:	75 0a                	jne    801c70 <smalloc+0x21>
  801c66:	b8 00 00 00 00       	mov    $0x0,%eax
  801c6b:	e9 87 00 00 00       	jmp    801cf7 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c70:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c77:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c7a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c7d:	01 d0                	add    %edx,%eax
  801c7f:	48                   	dec    %eax
  801c80:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c86:	ba 00 00 00 00       	mov    $0x0,%edx
  801c8b:	f7 75 f4             	divl   -0xc(%ebp)
  801c8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c91:	29 d0                	sub    %edx,%eax
  801c93:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c96:	83 ec 0c             	sub    $0xc,%esp
  801c99:	ff 75 ec             	pushl  -0x14(%ebp)
  801c9c:	e8 4e fb ff ff       	call   8017ef <malloc>
  801ca1:	83 c4 10             	add    $0x10,%esp
  801ca4:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801ca7:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801cab:	75 07                	jne    801cb4 <smalloc+0x65>
  801cad:	b8 00 00 00 00       	mov    $0x0,%eax
  801cb2:	eb 43                	jmp    801cf7 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801cb4:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801cb8:	ff 75 e8             	pushl  -0x18(%ebp)
  801cbb:	50                   	push   %eax
  801cbc:	ff 75 0c             	pushl  0xc(%ebp)
  801cbf:	ff 75 08             	pushl  0x8(%ebp)
  801cc2:	e8 eb 02 00 00       	call   801fb2 <sys_create_shared_object>
  801cc7:	83 c4 10             	add    $0x10,%esp
  801cca:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801ccd:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801cd1:	74 0c                	je     801cdf <smalloc+0x90>
  801cd3:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801cd7:	74 06                	je     801cdf <smalloc+0x90>
  801cd9:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801cdd:	75 15                	jne    801cf4 <smalloc+0xa5>
		free(va);
  801cdf:	83 ec 0c             	sub    $0xc,%esp
  801ce2:	ff 75 e8             	pushl  -0x18(%ebp)
  801ce5:	e8 4b fd ff ff       	call   801a35 <free>
  801cea:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801ced:	b8 00 00 00 00       	mov    $0x0,%eax
  801cf2:	eb 03                	jmp    801cf7 <smalloc+0xa8>
	}
	return va;
  801cf4:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cf7:	c9                   	leave  
  801cf8:	c3                   	ret    

00801cf9 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cf9:	55                   	push   %ebp
  801cfa:	89 e5                	mov    %esp,%ebp
  801cfc:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cff:	e8 de f8 ff ff       	call   8015e2 <uheap_init>
	//==============================================================
	int size = 0;
  801d04:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d0b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0e:	83 ec 04             	sub    $0x4,%esp
  801d11:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801d14:	52                   	push   %edx
  801d15:	ff 75 0c             	pushl  0xc(%ebp)
  801d18:	50                   	push   %eax
  801d19:	e8 be 02 00 00       	call   801fdc <sys_get_share_info>
  801d1e:	83 c4 10             	add    $0x10,%esp
  801d21:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801d24:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801d28:	75 07                	jne    801d31 <sget+0x38>
  801d2a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d2f:	eb 6b                	jmp    801d9c <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801d31:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d38:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d3b:	89 c2                	mov    %eax,%edx
  801d3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d40:	01 d0                	add    %edx,%eax
  801d42:	48                   	dec    %eax
  801d43:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d46:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d49:	ba 00 00 00 00       	mov    $0x0,%edx
  801d4e:	f7 75 f0             	divl   -0x10(%ebp)
  801d51:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d54:	29 d0                	sub    %edx,%eax
  801d56:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d59:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d5c:	83 ec 0c             	sub    $0xc,%esp
  801d5f:	50                   	push   %eax
  801d60:	e8 8a fa ff ff       	call   8017ef <malloc>
  801d65:	83 c4 10             	add    $0x10,%esp
  801d68:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d6b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d6f:	75 07                	jne    801d78 <sget+0x7f>
  801d71:	b8 00 00 00 00       	mov    $0x0,%eax
  801d76:	eb 24                	jmp    801d9c <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d78:	83 ec 08             	sub    $0x8,%esp
  801d7b:	ff 75 e8             	pushl  -0x18(%ebp)
  801d7e:	ff 75 f4             	pushl  -0xc(%ebp)
  801d81:	e8 74 02 00 00       	call   801ffa <sys_get_shared_object>
  801d86:	83 c4 10             	add    $0x10,%esp
  801d89:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d8c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d90:	75 05                	jne    801d97 <sget+0x9e>
  801d92:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d95:	eb 05                	jmp    801d9c <sget+0xa3>
	else return NULL;
  801d97:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d9c:	c9                   	leave  
  801d9d:	c3                   	ret    

00801d9e <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d9e:	55                   	push   %ebp
  801d9f:	89 e5                	mov    %esp,%ebp
  801da1:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801da4:	83 ec 04             	sub    $0x4,%esp
  801da7:	68 7c 35 80 00       	push   $0x80357c
  801dac:	68 0b 01 00 00       	push   $0x10b
  801db1:	68 a0 35 80 00       	push   $0x8035a0
  801db6:	e8 61 0d 00 00       	call   802b1c <_panic>

00801dbb <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801dbb:	55                   	push   %ebp
  801dbc:	89 e5                	mov    %esp,%ebp
  801dbe:	57                   	push   %edi
  801dbf:	56                   	push   %esi
  801dc0:	53                   	push   %ebx
  801dc1:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801dc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dca:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801dcd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801dd0:	8b 7d 18             	mov    0x18(%ebp),%edi
  801dd3:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801dd6:	cd 30                	int    $0x30
  801dd8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801ddb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801dde:	83 c4 10             	add    $0x10,%esp
  801de1:	5b                   	pop    %ebx
  801de2:	5e                   	pop    %esi
  801de3:	5f                   	pop    %edi
  801de4:	5d                   	pop    %ebp
  801de5:	c3                   	ret    

00801de6 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801de6:	55                   	push   %ebp
  801de7:	89 e5                	mov    %esp,%ebp
  801de9:	83 ec 04             	sub    $0x4,%esp
  801dec:	8b 45 10             	mov    0x10(%ebp),%eax
  801def:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801df2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801df5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801df9:	8b 45 08             	mov    0x8(%ebp),%eax
  801dfc:	6a 00                	push   $0x0
  801dfe:	51                   	push   %ecx
  801dff:	52                   	push   %edx
  801e00:	ff 75 0c             	pushl  0xc(%ebp)
  801e03:	50                   	push   %eax
  801e04:	6a 00                	push   $0x0
  801e06:	e8 b0 ff ff ff       	call   801dbb <syscall>
  801e0b:	83 c4 18             	add    $0x18,%esp
}
  801e0e:	90                   	nop
  801e0f:	c9                   	leave  
  801e10:	c3                   	ret    

00801e11 <sys_cgetc>:

int
sys_cgetc(void)
{
  801e11:	55                   	push   %ebp
  801e12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e14:	6a 00                	push   $0x0
  801e16:	6a 00                	push   $0x0
  801e18:	6a 00                	push   $0x0
  801e1a:	6a 00                	push   $0x0
  801e1c:	6a 00                	push   $0x0
  801e1e:	6a 02                	push   $0x2
  801e20:	e8 96 ff ff ff       	call   801dbb <syscall>
  801e25:	83 c4 18             	add    $0x18,%esp
}
  801e28:	c9                   	leave  
  801e29:	c3                   	ret    

00801e2a <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e2a:	55                   	push   %ebp
  801e2b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e2d:	6a 00                	push   $0x0
  801e2f:	6a 00                	push   $0x0
  801e31:	6a 00                	push   $0x0
  801e33:	6a 00                	push   $0x0
  801e35:	6a 00                	push   $0x0
  801e37:	6a 03                	push   $0x3
  801e39:	e8 7d ff ff ff       	call   801dbb <syscall>
  801e3e:	83 c4 18             	add    $0x18,%esp
}
  801e41:	90                   	nop
  801e42:	c9                   	leave  
  801e43:	c3                   	ret    

00801e44 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e44:	55                   	push   %ebp
  801e45:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e47:	6a 00                	push   $0x0
  801e49:	6a 00                	push   $0x0
  801e4b:	6a 00                	push   $0x0
  801e4d:	6a 00                	push   $0x0
  801e4f:	6a 00                	push   $0x0
  801e51:	6a 04                	push   $0x4
  801e53:	e8 63 ff ff ff       	call   801dbb <syscall>
  801e58:	83 c4 18             	add    $0x18,%esp
}
  801e5b:	90                   	nop
  801e5c:	c9                   	leave  
  801e5d:	c3                   	ret    

00801e5e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e5e:	55                   	push   %ebp
  801e5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e61:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e64:	8b 45 08             	mov    0x8(%ebp),%eax
  801e67:	6a 00                	push   $0x0
  801e69:	6a 00                	push   $0x0
  801e6b:	6a 00                	push   $0x0
  801e6d:	52                   	push   %edx
  801e6e:	50                   	push   %eax
  801e6f:	6a 08                	push   $0x8
  801e71:	e8 45 ff ff ff       	call   801dbb <syscall>
  801e76:	83 c4 18             	add    $0x18,%esp
}
  801e79:	c9                   	leave  
  801e7a:	c3                   	ret    

00801e7b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e7b:	55                   	push   %ebp
  801e7c:	89 e5                	mov    %esp,%ebp
  801e7e:	56                   	push   %esi
  801e7f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e80:	8b 75 18             	mov    0x18(%ebp),%esi
  801e83:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e86:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e89:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e8f:	56                   	push   %esi
  801e90:	53                   	push   %ebx
  801e91:	51                   	push   %ecx
  801e92:	52                   	push   %edx
  801e93:	50                   	push   %eax
  801e94:	6a 09                	push   $0x9
  801e96:	e8 20 ff ff ff       	call   801dbb <syscall>
  801e9b:	83 c4 18             	add    $0x18,%esp
}
  801e9e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ea1:	5b                   	pop    %ebx
  801ea2:	5e                   	pop    %esi
  801ea3:	5d                   	pop    %ebp
  801ea4:	c3                   	ret    

00801ea5 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801ea5:	55                   	push   %ebp
  801ea6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801ea8:	6a 00                	push   $0x0
  801eaa:	6a 00                	push   $0x0
  801eac:	6a 00                	push   $0x0
  801eae:	6a 00                	push   $0x0
  801eb0:	ff 75 08             	pushl  0x8(%ebp)
  801eb3:	6a 0a                	push   $0xa
  801eb5:	e8 01 ff ff ff       	call   801dbb <syscall>
  801eba:	83 c4 18             	add    $0x18,%esp
}
  801ebd:	c9                   	leave  
  801ebe:	c3                   	ret    

00801ebf <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801ebf:	55                   	push   %ebp
  801ec0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801ec2:	6a 00                	push   $0x0
  801ec4:	6a 00                	push   $0x0
  801ec6:	6a 00                	push   $0x0
  801ec8:	ff 75 0c             	pushl  0xc(%ebp)
  801ecb:	ff 75 08             	pushl  0x8(%ebp)
  801ece:	6a 0b                	push   $0xb
  801ed0:	e8 e6 fe ff ff       	call   801dbb <syscall>
  801ed5:	83 c4 18             	add    $0x18,%esp
}
  801ed8:	c9                   	leave  
  801ed9:	c3                   	ret    

00801eda <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801eda:	55                   	push   %ebp
  801edb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801edd:	6a 00                	push   $0x0
  801edf:	6a 00                	push   $0x0
  801ee1:	6a 00                	push   $0x0
  801ee3:	6a 00                	push   $0x0
  801ee5:	6a 00                	push   $0x0
  801ee7:	6a 0c                	push   $0xc
  801ee9:	e8 cd fe ff ff       	call   801dbb <syscall>
  801eee:	83 c4 18             	add    $0x18,%esp
}
  801ef1:	c9                   	leave  
  801ef2:	c3                   	ret    

00801ef3 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801ef3:	55                   	push   %ebp
  801ef4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ef6:	6a 00                	push   $0x0
  801ef8:	6a 00                	push   $0x0
  801efa:	6a 00                	push   $0x0
  801efc:	6a 00                	push   $0x0
  801efe:	6a 00                	push   $0x0
  801f00:	6a 0d                	push   $0xd
  801f02:	e8 b4 fe ff ff       	call   801dbb <syscall>
  801f07:	83 c4 18             	add    $0x18,%esp
}
  801f0a:	c9                   	leave  
  801f0b:	c3                   	ret    

00801f0c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f0c:	55                   	push   %ebp
  801f0d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f0f:	6a 00                	push   $0x0
  801f11:	6a 00                	push   $0x0
  801f13:	6a 00                	push   $0x0
  801f15:	6a 00                	push   $0x0
  801f17:	6a 00                	push   $0x0
  801f19:	6a 0e                	push   $0xe
  801f1b:	e8 9b fe ff ff       	call   801dbb <syscall>
  801f20:	83 c4 18             	add    $0x18,%esp
}
  801f23:	c9                   	leave  
  801f24:	c3                   	ret    

00801f25 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f25:	55                   	push   %ebp
  801f26:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f28:	6a 00                	push   $0x0
  801f2a:	6a 00                	push   $0x0
  801f2c:	6a 00                	push   $0x0
  801f2e:	6a 00                	push   $0x0
  801f30:	6a 00                	push   $0x0
  801f32:	6a 0f                	push   $0xf
  801f34:	e8 82 fe ff ff       	call   801dbb <syscall>
  801f39:	83 c4 18             	add    $0x18,%esp
}
  801f3c:	c9                   	leave  
  801f3d:	c3                   	ret    

00801f3e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f3e:	55                   	push   %ebp
  801f3f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f41:	6a 00                	push   $0x0
  801f43:	6a 00                	push   $0x0
  801f45:	6a 00                	push   $0x0
  801f47:	6a 00                	push   $0x0
  801f49:	ff 75 08             	pushl  0x8(%ebp)
  801f4c:	6a 10                	push   $0x10
  801f4e:	e8 68 fe ff ff       	call   801dbb <syscall>
  801f53:	83 c4 18             	add    $0x18,%esp
}
  801f56:	c9                   	leave  
  801f57:	c3                   	ret    

00801f58 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f58:	55                   	push   %ebp
  801f59:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 00                	push   $0x0
  801f63:	6a 00                	push   $0x0
  801f65:	6a 11                	push   $0x11
  801f67:	e8 4f fe ff ff       	call   801dbb <syscall>
  801f6c:	83 c4 18             	add    $0x18,%esp
}
  801f6f:	90                   	nop
  801f70:	c9                   	leave  
  801f71:	c3                   	ret    

00801f72 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f72:	55                   	push   %ebp
  801f73:	89 e5                	mov    %esp,%ebp
  801f75:	83 ec 04             	sub    $0x4,%esp
  801f78:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f7e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f82:	6a 00                	push   $0x0
  801f84:	6a 00                	push   $0x0
  801f86:	6a 00                	push   $0x0
  801f88:	6a 00                	push   $0x0
  801f8a:	50                   	push   %eax
  801f8b:	6a 01                	push   $0x1
  801f8d:	e8 29 fe ff ff       	call   801dbb <syscall>
  801f92:	83 c4 18             	add    $0x18,%esp
}
  801f95:	90                   	nop
  801f96:	c9                   	leave  
  801f97:	c3                   	ret    

00801f98 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f98:	55                   	push   %ebp
  801f99:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f9b:	6a 00                	push   $0x0
  801f9d:	6a 00                	push   $0x0
  801f9f:	6a 00                	push   $0x0
  801fa1:	6a 00                	push   $0x0
  801fa3:	6a 00                	push   $0x0
  801fa5:	6a 14                	push   $0x14
  801fa7:	e8 0f fe ff ff       	call   801dbb <syscall>
  801fac:	83 c4 18             	add    $0x18,%esp
}
  801faf:	90                   	nop
  801fb0:	c9                   	leave  
  801fb1:	c3                   	ret    

00801fb2 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801fb2:	55                   	push   %ebp
  801fb3:	89 e5                	mov    %esp,%ebp
  801fb5:	83 ec 04             	sub    $0x4,%esp
  801fb8:	8b 45 10             	mov    0x10(%ebp),%eax
  801fbb:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801fbe:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fc1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801fc5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc8:	6a 00                	push   $0x0
  801fca:	51                   	push   %ecx
  801fcb:	52                   	push   %edx
  801fcc:	ff 75 0c             	pushl  0xc(%ebp)
  801fcf:	50                   	push   %eax
  801fd0:	6a 15                	push   $0x15
  801fd2:	e8 e4 fd ff ff       	call   801dbb <syscall>
  801fd7:	83 c4 18             	add    $0x18,%esp
}
  801fda:	c9                   	leave  
  801fdb:	c3                   	ret    

00801fdc <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801fdc:	55                   	push   %ebp
  801fdd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801fdf:	8b 55 10             	mov    0x10(%ebp),%edx
  801fe2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fe5:	6a 00                	push   $0x0
  801fe7:	6a 00                	push   $0x0
  801fe9:	52                   	push   %edx
  801fea:	50                   	push   %eax
  801feb:	ff 75 08             	pushl  0x8(%ebp)
  801fee:	6a 16                	push   $0x16
  801ff0:	e8 c6 fd ff ff       	call   801dbb <syscall>
  801ff5:	83 c4 18             	add    $0x18,%esp
}
  801ff8:	c9                   	leave  
  801ff9:	c3                   	ret    

00801ffa <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801ffa:	55                   	push   %ebp
  801ffb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ffd:	8b 55 0c             	mov    0xc(%ebp),%edx
  802000:	8b 45 08             	mov    0x8(%ebp),%eax
  802003:	6a 00                	push   $0x0
  802005:	6a 00                	push   $0x0
  802007:	6a 00                	push   $0x0
  802009:	52                   	push   %edx
  80200a:	50                   	push   %eax
  80200b:	6a 17                	push   $0x17
  80200d:	e8 a9 fd ff ff       	call   801dbb <syscall>
  802012:	83 c4 18             	add    $0x18,%esp
}
  802015:	c9                   	leave  
  802016:	c3                   	ret    

00802017 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802017:	55                   	push   %ebp
  802018:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80201a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80201d:	8b 45 08             	mov    0x8(%ebp),%eax
  802020:	6a 00                	push   $0x0
  802022:	6a 00                	push   $0x0
  802024:	6a 00                	push   $0x0
  802026:	52                   	push   %edx
  802027:	50                   	push   %eax
  802028:	6a 18                	push   $0x18
  80202a:	e8 8c fd ff ff       	call   801dbb <syscall>
  80202f:	83 c4 18             	add    $0x18,%esp
}
  802032:	c9                   	leave  
  802033:	c3                   	ret    

00802034 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802034:	55                   	push   %ebp
  802035:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802037:	8b 45 08             	mov    0x8(%ebp),%eax
  80203a:	6a 00                	push   $0x0
  80203c:	ff 75 14             	pushl  0x14(%ebp)
  80203f:	ff 75 10             	pushl  0x10(%ebp)
  802042:	ff 75 0c             	pushl  0xc(%ebp)
  802045:	50                   	push   %eax
  802046:	6a 19                	push   $0x19
  802048:	e8 6e fd ff ff       	call   801dbb <syscall>
  80204d:	83 c4 18             	add    $0x18,%esp
}
  802050:	c9                   	leave  
  802051:	c3                   	ret    

00802052 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802052:	55                   	push   %ebp
  802053:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802055:	8b 45 08             	mov    0x8(%ebp),%eax
  802058:	6a 00                	push   $0x0
  80205a:	6a 00                	push   $0x0
  80205c:	6a 00                	push   $0x0
  80205e:	6a 00                	push   $0x0
  802060:	50                   	push   %eax
  802061:	6a 1a                	push   $0x1a
  802063:	e8 53 fd ff ff       	call   801dbb <syscall>
  802068:	83 c4 18             	add    $0x18,%esp
}
  80206b:	90                   	nop
  80206c:	c9                   	leave  
  80206d:	c3                   	ret    

0080206e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80206e:	55                   	push   %ebp
  80206f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802071:	8b 45 08             	mov    0x8(%ebp),%eax
  802074:	6a 00                	push   $0x0
  802076:	6a 00                	push   $0x0
  802078:	6a 00                	push   $0x0
  80207a:	6a 00                	push   $0x0
  80207c:	50                   	push   %eax
  80207d:	6a 1b                	push   $0x1b
  80207f:	e8 37 fd ff ff       	call   801dbb <syscall>
  802084:	83 c4 18             	add    $0x18,%esp
}
  802087:	c9                   	leave  
  802088:	c3                   	ret    

00802089 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802089:	55                   	push   %ebp
  80208a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80208c:	6a 00                	push   $0x0
  80208e:	6a 00                	push   $0x0
  802090:	6a 00                	push   $0x0
  802092:	6a 00                	push   $0x0
  802094:	6a 00                	push   $0x0
  802096:	6a 05                	push   $0x5
  802098:	e8 1e fd ff ff       	call   801dbb <syscall>
  80209d:	83 c4 18             	add    $0x18,%esp
}
  8020a0:	c9                   	leave  
  8020a1:	c3                   	ret    

008020a2 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8020a2:	55                   	push   %ebp
  8020a3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8020a5:	6a 00                	push   $0x0
  8020a7:	6a 00                	push   $0x0
  8020a9:	6a 00                	push   $0x0
  8020ab:	6a 00                	push   $0x0
  8020ad:	6a 00                	push   $0x0
  8020af:	6a 06                	push   $0x6
  8020b1:	e8 05 fd ff ff       	call   801dbb <syscall>
  8020b6:	83 c4 18             	add    $0x18,%esp
}
  8020b9:	c9                   	leave  
  8020ba:	c3                   	ret    

008020bb <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8020bb:	55                   	push   %ebp
  8020bc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8020be:	6a 00                	push   $0x0
  8020c0:	6a 00                	push   $0x0
  8020c2:	6a 00                	push   $0x0
  8020c4:	6a 00                	push   $0x0
  8020c6:	6a 00                	push   $0x0
  8020c8:	6a 07                	push   $0x7
  8020ca:	e8 ec fc ff ff       	call   801dbb <syscall>
  8020cf:	83 c4 18             	add    $0x18,%esp
}
  8020d2:	c9                   	leave  
  8020d3:	c3                   	ret    

008020d4 <sys_exit_env>:


void sys_exit_env(void)
{
  8020d4:	55                   	push   %ebp
  8020d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8020d7:	6a 00                	push   $0x0
  8020d9:	6a 00                	push   $0x0
  8020db:	6a 00                	push   $0x0
  8020dd:	6a 00                	push   $0x0
  8020df:	6a 00                	push   $0x0
  8020e1:	6a 1c                	push   $0x1c
  8020e3:	e8 d3 fc ff ff       	call   801dbb <syscall>
  8020e8:	83 c4 18             	add    $0x18,%esp
}
  8020eb:	90                   	nop
  8020ec:	c9                   	leave  
  8020ed:	c3                   	ret    

008020ee <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020ee:	55                   	push   %ebp
  8020ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020f1:	6a 00                	push   $0x0
  8020f3:	6a 00                	push   $0x0
  8020f5:	ff 75 10             	pushl  0x10(%ebp)
  8020f8:	ff 75 0c             	pushl  0xc(%ebp)
  8020fb:	ff 75 08             	pushl  0x8(%ebp)
  8020fe:	6a 13                	push   $0x13
  802100:	e8 b6 fc ff ff       	call   801dbb <syscall>
  802105:	83 c4 18             	add    $0x18,%esp
	return ;
  802108:	90                   	nop
}
  802109:	c9                   	leave  
  80210a:	c3                   	ret    

0080210b <sys_rcr2>:
uint32 sys_rcr2()
{
  80210b:	55                   	push   %ebp
  80210c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80210e:	6a 00                	push   $0x0
  802110:	6a 00                	push   $0x0
  802112:	6a 00                	push   $0x0
  802114:	6a 00                	push   $0x0
  802116:	6a 00                	push   $0x0
  802118:	6a 1e                	push   $0x1e
  80211a:	e8 9c fc ff ff       	call   801dbb <syscall>
  80211f:	83 c4 18             	add    $0x18,%esp
}
  802122:	c9                   	leave  
  802123:	c3                   	ret    

00802124 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802124:	55                   	push   %ebp
  802125:	89 e5                	mov    %esp,%ebp
  802127:	83 ec 04             	sub    $0x4,%esp
  80212a:	8b 45 08             	mov    0x8(%ebp),%eax
  80212d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802130:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802134:	6a 00                	push   $0x0
  802136:	6a 00                	push   $0x0
  802138:	6a 00                	push   $0x0
  80213a:	6a 00                	push   $0x0
  80213c:	50                   	push   %eax
  80213d:	6a 1f                	push   $0x1f
  80213f:	e8 77 fc ff ff       	call   801dbb <syscall>
  802144:	83 c4 18             	add    $0x18,%esp
	return ;
  802147:	90                   	nop
}
  802148:	c9                   	leave  
  802149:	c3                   	ret    

0080214a <rsttst>:
void rsttst()
{
  80214a:	55                   	push   %ebp
  80214b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80214d:	6a 00                	push   $0x0
  80214f:	6a 00                	push   $0x0
  802151:	6a 00                	push   $0x0
  802153:	6a 00                	push   $0x0
  802155:	6a 00                	push   $0x0
  802157:	6a 21                	push   $0x21
  802159:	e8 5d fc ff ff       	call   801dbb <syscall>
  80215e:	83 c4 18             	add    $0x18,%esp
	return ;
  802161:	90                   	nop
}
  802162:	c9                   	leave  
  802163:	c3                   	ret    

00802164 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802164:	55                   	push   %ebp
  802165:	89 e5                	mov    %esp,%ebp
  802167:	83 ec 04             	sub    $0x4,%esp
  80216a:	8b 45 14             	mov    0x14(%ebp),%eax
  80216d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802170:	8b 55 18             	mov    0x18(%ebp),%edx
  802173:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802177:	52                   	push   %edx
  802178:	50                   	push   %eax
  802179:	ff 75 10             	pushl  0x10(%ebp)
  80217c:	ff 75 0c             	pushl  0xc(%ebp)
  80217f:	ff 75 08             	pushl  0x8(%ebp)
  802182:	6a 20                	push   $0x20
  802184:	e8 32 fc ff ff       	call   801dbb <syscall>
  802189:	83 c4 18             	add    $0x18,%esp
	return ;
  80218c:	90                   	nop
}
  80218d:	c9                   	leave  
  80218e:	c3                   	ret    

0080218f <chktst>:
void chktst(uint32 n)
{
  80218f:	55                   	push   %ebp
  802190:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802192:	6a 00                	push   $0x0
  802194:	6a 00                	push   $0x0
  802196:	6a 00                	push   $0x0
  802198:	6a 00                	push   $0x0
  80219a:	ff 75 08             	pushl  0x8(%ebp)
  80219d:	6a 22                	push   $0x22
  80219f:	e8 17 fc ff ff       	call   801dbb <syscall>
  8021a4:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a7:	90                   	nop
}
  8021a8:	c9                   	leave  
  8021a9:	c3                   	ret    

008021aa <inctst>:

void inctst()
{
  8021aa:	55                   	push   %ebp
  8021ab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8021ad:	6a 00                	push   $0x0
  8021af:	6a 00                	push   $0x0
  8021b1:	6a 00                	push   $0x0
  8021b3:	6a 00                	push   $0x0
  8021b5:	6a 00                	push   $0x0
  8021b7:	6a 23                	push   $0x23
  8021b9:	e8 fd fb ff ff       	call   801dbb <syscall>
  8021be:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c1:	90                   	nop
}
  8021c2:	c9                   	leave  
  8021c3:	c3                   	ret    

008021c4 <gettst>:
uint32 gettst()
{
  8021c4:	55                   	push   %ebp
  8021c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8021c7:	6a 00                	push   $0x0
  8021c9:	6a 00                	push   $0x0
  8021cb:	6a 00                	push   $0x0
  8021cd:	6a 00                	push   $0x0
  8021cf:	6a 00                	push   $0x0
  8021d1:	6a 24                	push   $0x24
  8021d3:	e8 e3 fb ff ff       	call   801dbb <syscall>
  8021d8:	83 c4 18             	add    $0x18,%esp
}
  8021db:	c9                   	leave  
  8021dc:	c3                   	ret    

008021dd <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8021dd:	55                   	push   %ebp
  8021de:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8021e0:	6a 00                	push   $0x0
  8021e2:	6a 00                	push   $0x0
  8021e4:	6a 00                	push   $0x0
  8021e6:	6a 00                	push   $0x0
  8021e8:	6a 00                	push   $0x0
  8021ea:	6a 25                	push   $0x25
  8021ec:	e8 ca fb ff ff       	call   801dbb <syscall>
  8021f1:	83 c4 18             	add    $0x18,%esp
  8021f4:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  8021f9:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  8021fe:	c9                   	leave  
  8021ff:	c3                   	ret    

00802200 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802200:	55                   	push   %ebp
  802201:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802203:	8b 45 08             	mov    0x8(%ebp),%eax
  802206:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80220b:	6a 00                	push   $0x0
  80220d:	6a 00                	push   $0x0
  80220f:	6a 00                	push   $0x0
  802211:	6a 00                	push   $0x0
  802213:	ff 75 08             	pushl  0x8(%ebp)
  802216:	6a 26                	push   $0x26
  802218:	e8 9e fb ff ff       	call   801dbb <syscall>
  80221d:	83 c4 18             	add    $0x18,%esp
	return ;
  802220:	90                   	nop
}
  802221:	c9                   	leave  
  802222:	c3                   	ret    

00802223 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802223:	55                   	push   %ebp
  802224:	89 e5                	mov    %esp,%ebp
  802226:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802227:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80222a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80222d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802230:	8b 45 08             	mov    0x8(%ebp),%eax
  802233:	6a 00                	push   $0x0
  802235:	53                   	push   %ebx
  802236:	51                   	push   %ecx
  802237:	52                   	push   %edx
  802238:	50                   	push   %eax
  802239:	6a 27                	push   $0x27
  80223b:	e8 7b fb ff ff       	call   801dbb <syscall>
  802240:	83 c4 18             	add    $0x18,%esp
}
  802243:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802246:	c9                   	leave  
  802247:	c3                   	ret    

00802248 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802248:	55                   	push   %ebp
  802249:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80224b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80224e:	8b 45 08             	mov    0x8(%ebp),%eax
  802251:	6a 00                	push   $0x0
  802253:	6a 00                	push   $0x0
  802255:	6a 00                	push   $0x0
  802257:	52                   	push   %edx
  802258:	50                   	push   %eax
  802259:	6a 28                	push   $0x28
  80225b:	e8 5b fb ff ff       	call   801dbb <syscall>
  802260:	83 c4 18             	add    $0x18,%esp
}
  802263:	c9                   	leave  
  802264:	c3                   	ret    

00802265 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802265:	55                   	push   %ebp
  802266:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802268:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80226b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80226e:	8b 45 08             	mov    0x8(%ebp),%eax
  802271:	6a 00                	push   $0x0
  802273:	51                   	push   %ecx
  802274:	ff 75 10             	pushl  0x10(%ebp)
  802277:	52                   	push   %edx
  802278:	50                   	push   %eax
  802279:	6a 29                	push   $0x29
  80227b:	e8 3b fb ff ff       	call   801dbb <syscall>
  802280:	83 c4 18             	add    $0x18,%esp
}
  802283:	c9                   	leave  
  802284:	c3                   	ret    

00802285 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802285:	55                   	push   %ebp
  802286:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802288:	6a 00                	push   $0x0
  80228a:	6a 00                	push   $0x0
  80228c:	ff 75 10             	pushl  0x10(%ebp)
  80228f:	ff 75 0c             	pushl  0xc(%ebp)
  802292:	ff 75 08             	pushl  0x8(%ebp)
  802295:	6a 12                	push   $0x12
  802297:	e8 1f fb ff ff       	call   801dbb <syscall>
  80229c:	83 c4 18             	add    $0x18,%esp
	return ;
  80229f:	90                   	nop
}
  8022a0:	c9                   	leave  
  8022a1:	c3                   	ret    

008022a2 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8022a2:	55                   	push   %ebp
  8022a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8022a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ab:	6a 00                	push   $0x0
  8022ad:	6a 00                	push   $0x0
  8022af:	6a 00                	push   $0x0
  8022b1:	52                   	push   %edx
  8022b2:	50                   	push   %eax
  8022b3:	6a 2a                	push   $0x2a
  8022b5:	e8 01 fb ff ff       	call   801dbb <syscall>
  8022ba:	83 c4 18             	add    $0x18,%esp
	return;
  8022bd:	90                   	nop
}
  8022be:	c9                   	leave  
  8022bf:	c3                   	ret    

008022c0 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8022c0:	55                   	push   %ebp
  8022c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8022c3:	6a 00                	push   $0x0
  8022c5:	6a 00                	push   $0x0
  8022c7:	6a 00                	push   $0x0
  8022c9:	6a 00                	push   $0x0
  8022cb:	6a 00                	push   $0x0
  8022cd:	6a 2b                	push   $0x2b
  8022cf:	e8 e7 fa ff ff       	call   801dbb <syscall>
  8022d4:	83 c4 18             	add    $0x18,%esp
}
  8022d7:	c9                   	leave  
  8022d8:	c3                   	ret    

008022d9 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8022d9:	55                   	push   %ebp
  8022da:	89 e5                	mov    %esp,%ebp
  8022dc:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8022df:	83 ec 04             	sub    $0x4,%esp
  8022e2:	68 ac 35 80 00       	push   $0x8035ac
  8022e7:	68 0a 01 00 00       	push   $0x10a
  8022ec:	68 bc 35 80 00       	push   $0x8035bc
  8022f1:	e8 26 08 00 00       	call   802b1c <_panic>

008022f6 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022f6:	55                   	push   %ebp
  8022f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022f9:	6a 00                	push   $0x0
  8022fb:	6a 00                	push   $0x0
  8022fd:	6a 00                	push   $0x0
  8022ff:	ff 75 0c             	pushl  0xc(%ebp)
  802302:	ff 75 08             	pushl  0x8(%ebp)
  802305:	6a 33                	push   $0x33
  802307:	e8 af fa ff ff       	call   801dbb <syscall>
  80230c:	83 c4 18             	add    $0x18,%esp
	return;
  80230f:	90                   	nop
}
  802310:	c9                   	leave  
  802311:	c3                   	ret    

00802312 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802312:	55                   	push   %ebp
  802313:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802315:	6a 00                	push   $0x0
  802317:	6a 00                	push   $0x0
  802319:	6a 00                	push   $0x0
  80231b:	ff 75 0c             	pushl  0xc(%ebp)
  80231e:	ff 75 08             	pushl  0x8(%ebp)
  802321:	6a 34                	push   $0x34
  802323:	e8 93 fa ff ff       	call   801dbb <syscall>
  802328:	83 c4 18             	add    $0x18,%esp
	return ;
  80232b:	90                   	nop
}
  80232c:	c9                   	leave  
  80232d:	c3                   	ret    

0080232e <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80232e:	55                   	push   %ebp
  80232f:	89 e5                	mov    %esp,%ebp
  802331:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802334:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80233b:	eb 36                	jmp    802373 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80233d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802340:	c1 e0 04             	shl    $0x4,%eax
  802343:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802348:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80234e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802351:	c1 e0 04             	shl    $0x4,%eax
  802354:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802359:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80235f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802362:	c1 e0 04             	shl    $0x4,%eax
  802365:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80236a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802370:	ff 45 fc             	incl   -0x4(%ebp)
  802373:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802377:	7e c4                	jle    80233d <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802379:	90                   	nop
  80237a:	c9                   	leave  
  80237b:	c3                   	ret    

0080237c <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80237c:	55                   	push   %ebp
  80237d:	89 e5                	mov    %esp,%ebp
  80237f:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802382:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802389:	eb 24                	jmp    8023af <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80238b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80238e:	c1 e0 04             	shl    $0x4,%eax
  802391:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802396:	8b 00                	mov    (%eax),%eax
  802398:	83 ec 04             	sub    $0x4,%esp
  80239b:	50                   	push   %eax
  80239c:	ff 75 f4             	pushl  -0xc(%ebp)
  80239f:	68 cc 35 80 00       	push   $0x8035cc
  8023a4:	e8 4c e1 ff ff       	call   8004f5 <cprintf>
  8023a9:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023ac:	ff 45 f4             	incl   -0xc(%ebp)
  8023af:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8023b3:	7e d6                	jle    80238b <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8023b5:	90                   	nop
  8023b6:	c9                   	leave  
  8023b7:	c3                   	ret    

008023b8 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8023b8:	55                   	push   %ebp
  8023b9:	89 e5                	mov    %esp,%ebp
  8023bb:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8023be:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c1:	83 e8 0a             	sub    $0xa,%eax
  8023c4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8023c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023ca:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8023cd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8023d0:	8a 00                	mov    (%eax),%al
  8023d2:	0f b6 c0             	movzbl %al,%eax
  8023d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8023d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023db:	ba 01 00 00 00       	mov    $0x1,%edx
  8023e0:	88 c1                	mov    %al,%cl
  8023e2:	d3 e2                	shl    %cl,%edx
  8023e4:	89 d0                	mov    %edx,%eax

}
  8023e6:	c9                   	leave  
  8023e7:	c3                   	ret    

008023e8 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023e8:	55                   	push   %ebp
  8023e9:	89 e5                	mov    %esp,%ebp
  8023eb:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8023ee:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023f2:	75 0a                	jne    8023fe <alloc_block+0x16>
  8023f4:	b8 00 00 00 00       	mov    $0x0,%eax
  8023f9:	e9 9e 04 00 00       	jmp    80289c <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802401:	83 c0 0a             	add    $0xa,%eax
  802404:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802407:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80240e:	eb 1e                	jmp    80242e <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802410:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802413:	ba 01 00 00 00       	mov    $0x1,%edx
  802418:	88 c1                	mov    %al,%cl
  80241a:	d3 e2                	shl    %cl,%edx
  80241c:	89 d0                	mov    %edx,%eax
  80241e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802421:	72 08                	jb     80242b <alloc_block+0x43>
			level=i;
  802423:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802426:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802429:	eb 09                	jmp    802434 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80242b:	ff 45 f0             	incl   -0x10(%ebp)
  80242e:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802432:	7e dc                	jle    802410 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802434:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80243b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80243e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802441:	eb 23                	jmp    802466 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802443:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802446:	c1 e0 04             	shl    $0x4,%eax
  802449:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80244e:	8b 00                	mov    (%eax),%eax
  802450:	85 c0                	test   %eax,%eax
  802452:	74 0f                	je     802463 <alloc_block+0x7b>
			found = 1;
  802454:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80245b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80245e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802461:	eb 09                	jmp    80246c <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802463:	ff 45 e4             	incl   -0x1c(%ebp)
  802466:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80246a:	7e d7                	jle    802443 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80246c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802470:	0f 85 4e 03 00 00    	jne    8027c4 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802476:	e8 f7 f2 ff ff       	call   801772 <create_buddy_space>
  80247b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80247e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802482:	75 0a                	jne    80248e <alloc_block+0xa6>
  802484:	b8 00 00 00 00       	mov    $0x0,%eax
  802489:	e9 0e 04 00 00       	jmp    80289c <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80248e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802491:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802494:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802497:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80249a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80249d:	05 00 08 00 00       	add    $0x800,%eax
  8024a2:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8024a5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8024a8:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8024ab:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024ae:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8024b2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024b5:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8024b8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024bb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8024bf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024c2:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8024c5:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8024c9:	75 14                	jne    8024df <alloc_block+0xf7>
  8024cb:	83 ec 04             	sub    $0x4,%esp
  8024ce:	68 dc 35 80 00       	push   $0x8035dc
  8024d3:	6a 5a                	push   $0x5a
  8024d5:	68 ff 35 80 00       	push   $0x8035ff
  8024da:	e8 3d 06 00 00       	call   802b1c <_panic>
  8024df:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8024e5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024e8:	89 50 02             	mov    %edx,0x2(%eax)
  8024eb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024ee:	8b 40 02             	mov    0x2(%eax),%eax
  8024f1:	85 c0                	test   %eax,%eax
  8024f3:	74 0d                	je     802502 <alloc_block+0x11a>
  8024f5:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8024fa:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024fd:	89 50 06             	mov    %edx,0x6(%eax)
  802500:	eb 08                	jmp    80250a <alloc_block+0x122>
  802502:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802505:	a3 94 41 a0 00       	mov    %eax,0xa04194
  80250a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80250d:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802512:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802515:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80251c:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802521:	40                   	inc    %eax
  802522:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802527:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80252b:	75 14                	jne    802541 <alloc_block+0x159>
  80252d:	83 ec 04             	sub    $0x4,%esp
  802530:	68 dc 35 80 00       	push   $0x8035dc
  802535:	6a 5b                	push   $0x5b
  802537:	68 ff 35 80 00       	push   $0x8035ff
  80253c:	e8 db 05 00 00       	call   802b1c <_panic>
  802541:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802547:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80254a:	89 50 02             	mov    %edx,0x2(%eax)
  80254d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802550:	8b 40 02             	mov    0x2(%eax),%eax
  802553:	85 c0                	test   %eax,%eax
  802555:	74 0d                	je     802564 <alloc_block+0x17c>
  802557:	a1 90 41 a0 00       	mov    0xa04190,%eax
  80255c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80255f:	89 50 06             	mov    %edx,0x6(%eax)
  802562:	eb 08                	jmp    80256c <alloc_block+0x184>
  802564:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802567:	a3 94 41 a0 00       	mov    %eax,0xa04194
  80256c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80256f:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802574:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802577:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80257e:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802583:	40                   	inc    %eax
  802584:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802589:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802590:	e9 2f 02 00 00       	jmp    8027c4 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802595:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802598:	c1 e0 04             	shl    $0x4,%eax
  80259b:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8025a0:	8b 00                	mov    (%eax),%eax
  8025a2:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8025a5:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8025a9:	75 14                	jne    8025bf <alloc_block+0x1d7>
  8025ab:	83 ec 04             	sub    $0x4,%esp
  8025ae:	68 17 36 80 00       	push   $0x803617
  8025b3:	6a 62                	push   $0x62
  8025b5:	68 ff 35 80 00       	push   $0x8035ff
  8025ba:	e8 5d 05 00 00       	call   802b1c <_panic>
  8025bf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025c2:	8b 40 02             	mov    0x2(%eax),%eax
  8025c5:	85 c0                	test   %eax,%eax
  8025c7:	74 11                	je     8025da <alloc_block+0x1f2>
  8025c9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025cc:	8b 40 02             	mov    0x2(%eax),%eax
  8025cf:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025d2:	8b 52 06             	mov    0x6(%edx),%edx
  8025d5:	89 50 06             	mov    %edx,0x6(%eax)
  8025d8:	eb 14                	jmp    8025ee <alloc_block+0x206>
  8025da:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025dd:	8b 40 06             	mov    0x6(%eax),%eax
  8025e0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025e3:	c1 e2 04             	shl    $0x4,%edx
  8025e6:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8025ec:	89 02                	mov    %eax,(%edx)
  8025ee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025f1:	8b 40 06             	mov    0x6(%eax),%eax
  8025f4:	85 c0                	test   %eax,%eax
  8025f6:	74 11                	je     802609 <alloc_block+0x221>
  8025f8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025fb:	8b 40 06             	mov    0x6(%eax),%eax
  8025fe:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802601:	8b 52 02             	mov    0x2(%edx),%edx
  802604:	89 50 02             	mov    %edx,0x2(%eax)
  802607:	eb 14                	jmp    80261d <alloc_block+0x235>
  802609:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80260c:	8b 40 02             	mov    0x2(%eax),%eax
  80260f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802612:	c1 e2 04             	shl    $0x4,%edx
  802615:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  80261b:	89 02                	mov    %eax,(%edx)
  80261d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802620:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802627:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80262a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802631:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802634:	c1 e0 04             	shl    $0x4,%eax
  802637:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80263c:	8b 00                	mov    (%eax),%eax
  80263e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802641:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802644:	c1 e0 04             	shl    $0x4,%eax
  802647:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80264c:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80264e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802651:	48                   	dec    %eax
  802652:	ba 01 00 00 00       	mov    $0x1,%edx
  802657:	88 c1                	mov    %al,%cl
  802659:	d3 e2                	shl    %cl,%edx
  80265b:	89 d0                	mov    %edx,%eax
  80265d:	89 c2                	mov    %eax,%edx
  80265f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802662:	31 d0                	xor    %edx,%eax
  802664:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802667:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80266a:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80266d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802670:	8d 50 ff             	lea    -0x1(%eax),%edx
  802673:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802676:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802678:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80267b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80267f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802682:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802686:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802689:	8d 50 ff             	lea    -0x1(%eax),%edx
  80268c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80268f:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802691:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802695:	75 14                	jne    8026ab <alloc_block+0x2c3>
  802697:	83 ec 04             	sub    $0x4,%esp
  80269a:	68 dc 35 80 00       	push   $0x8035dc
  80269f:	6a 69                	push   $0x69
  8026a1:	68 ff 35 80 00       	push   $0x8035ff
  8026a6:	e8 71 04 00 00       	call   802b1c <_panic>
  8026ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ae:	48                   	dec    %eax
  8026af:	c1 e0 04             	shl    $0x4,%eax
  8026b2:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8026b7:	8b 10                	mov    (%eax),%edx
  8026b9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026bc:	89 50 02             	mov    %edx,0x2(%eax)
  8026bf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026c2:	8b 40 02             	mov    0x2(%eax),%eax
  8026c5:	85 c0                	test   %eax,%eax
  8026c7:	74 16                	je     8026df <alloc_block+0x2f7>
  8026c9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026cc:	48                   	dec    %eax
  8026cd:	c1 e0 04             	shl    $0x4,%eax
  8026d0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8026d5:	8b 00                	mov    (%eax),%eax
  8026d7:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8026da:	89 50 06             	mov    %edx,0x6(%eax)
  8026dd:	eb 12                	jmp    8026f1 <alloc_block+0x309>
  8026df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026e2:	48                   	dec    %eax
  8026e3:	c1 e0 04             	shl    $0x4,%eax
  8026e6:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8026ec:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026ef:	89 02                	mov    %eax,(%edx)
  8026f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026f4:	48                   	dec    %eax
  8026f5:	c1 e0 04             	shl    $0x4,%eax
  8026f8:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8026fe:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802701:	89 02                	mov    %eax,(%edx)
  802703:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802706:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80270d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802710:	48                   	dec    %eax
  802711:	89 c2                	mov    %eax,%edx
  802713:	c1 e2 04             	shl    $0x4,%edx
  802716:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80271c:	8b 12                	mov    (%edx),%edx
  80271e:	42                   	inc    %edx
  80271f:	c1 e0 04             	shl    $0x4,%eax
  802722:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802727:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802729:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80272d:	75 14                	jne    802743 <alloc_block+0x35b>
  80272f:	83 ec 04             	sub    $0x4,%esp
  802732:	68 dc 35 80 00       	push   $0x8035dc
  802737:	6a 6a                	push   $0x6a
  802739:	68 ff 35 80 00       	push   $0x8035ff
  80273e:	e8 d9 03 00 00       	call   802b1c <_panic>
  802743:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802746:	48                   	dec    %eax
  802747:	c1 e0 04             	shl    $0x4,%eax
  80274a:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80274f:	8b 10                	mov    (%eax),%edx
  802751:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802754:	89 50 02             	mov    %edx,0x2(%eax)
  802757:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80275a:	8b 40 02             	mov    0x2(%eax),%eax
  80275d:	85 c0                	test   %eax,%eax
  80275f:	74 16                	je     802777 <alloc_block+0x38f>
  802761:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802764:	48                   	dec    %eax
  802765:	c1 e0 04             	shl    $0x4,%eax
  802768:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80276d:	8b 00                	mov    (%eax),%eax
  80276f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802772:	89 50 06             	mov    %edx,0x6(%eax)
  802775:	eb 12                	jmp    802789 <alloc_block+0x3a1>
  802777:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277a:	48                   	dec    %eax
  80277b:	c1 e0 04             	shl    $0x4,%eax
  80277e:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802784:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802787:	89 02                	mov    %eax,(%edx)
  802789:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80278c:	48                   	dec    %eax
  80278d:	c1 e0 04             	shl    $0x4,%eax
  802790:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802796:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802799:	89 02                	mov    %eax,(%edx)
  80279b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80279e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027a5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027a8:	48                   	dec    %eax
  8027a9:	89 c2                	mov    %eax,%edx
  8027ab:	c1 e2 04             	shl    $0x4,%edx
  8027ae:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8027b4:	8b 12                	mov    (%edx),%edx
  8027b6:	42                   	inc    %edx
  8027b7:	c1 e0 04             	shl    $0x4,%eax
  8027ba:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8027bf:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8027c1:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8027c4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027c7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027ca:	0f 87 c5 fd ff ff    	ja     802595 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8027d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027d3:	c1 e0 04             	shl    $0x4,%eax
  8027d6:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027db:	8b 00                	mov    (%eax),%eax
  8027dd:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8027e0:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8027e4:	75 14                	jne    8027fa <alloc_block+0x412>
  8027e6:	83 ec 04             	sub    $0x4,%esp
  8027e9:	68 17 36 80 00       	push   $0x803617
  8027ee:	6a 6e                	push   $0x6e
  8027f0:	68 ff 35 80 00       	push   $0x8035ff
  8027f5:	e8 22 03 00 00       	call   802b1c <_panic>
  8027fa:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027fd:	8b 40 02             	mov    0x2(%eax),%eax
  802800:	85 c0                	test   %eax,%eax
  802802:	74 11                	je     802815 <alloc_block+0x42d>
  802804:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802807:	8b 40 02             	mov    0x2(%eax),%eax
  80280a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80280d:	8b 52 06             	mov    0x6(%edx),%edx
  802810:	89 50 06             	mov    %edx,0x6(%eax)
  802813:	eb 14                	jmp    802829 <alloc_block+0x441>
  802815:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802818:	8b 40 06             	mov    0x6(%eax),%eax
  80281b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80281e:	c1 e2 04             	shl    $0x4,%edx
  802821:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802827:	89 02                	mov    %eax,(%edx)
  802829:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80282c:	8b 40 06             	mov    0x6(%eax),%eax
  80282f:	85 c0                	test   %eax,%eax
  802831:	74 11                	je     802844 <alloc_block+0x45c>
  802833:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802836:	8b 40 06             	mov    0x6(%eax),%eax
  802839:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80283c:	8b 52 02             	mov    0x2(%edx),%edx
  80283f:	89 50 02             	mov    %edx,0x2(%eax)
  802842:	eb 14                	jmp    802858 <alloc_block+0x470>
  802844:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802847:	8b 40 02             	mov    0x2(%eax),%eax
  80284a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80284d:	c1 e2 04             	shl    $0x4,%edx
  802850:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802856:	89 02                	mov    %eax,(%edx)
  802858:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80285b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802862:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802865:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80286c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80286f:	c1 e0 04             	shl    $0x4,%eax
  802872:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802877:	8b 00                	mov    (%eax),%eax
  802879:	8d 50 ff             	lea    -0x1(%eax),%edx
  80287c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80287f:	c1 e0 04             	shl    $0x4,%eax
  802882:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802887:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802889:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80288c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802890:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802893:	83 c0 0a             	add    $0xa,%eax
  802896:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802899:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80289c:	c9                   	leave  
  80289d:	c3                   	ret    

0080289e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80289e:	55                   	push   %ebp
  80289f:	89 e5                	mov    %esp,%ebp
  8028a1:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8028a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a7:	83 e8 0a             	sub    $0xa,%eax
  8028aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8028ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8028b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b6:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8028ba:	e9 1a 01 00 00       	jmp    8029d9 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c2:	83 c0 0a             	add    $0xa,%eax
  8028c5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8028c8:	ff 75 ec             	pushl  -0x14(%ebp)
  8028cb:	e8 e8 fa ff ff       	call   8023b8 <get_block_size>
  8028d0:	83 c4 04             	add    $0x4,%esp
  8028d3:	33 45 f4             	xor    -0xc(%ebp),%eax
  8028d6:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8028d9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028dc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8028df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028e2:	8a 40 01             	mov    0x1(%eax),%al
  8028e5:	3c 01                	cmp    $0x1,%al
  8028e7:	0f 85 f9 00 00 00    	jne    8029e6 <free_block+0x148>
  8028ed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f0:	8a 10                	mov    (%eax),%dl
  8028f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028f5:	8a 00                	mov    (%eax),%al
  8028f7:	38 c2                	cmp    %al,%dl
  8028f9:	0f 85 e7 00 00 00    	jne    8029e6 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8028ff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802902:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802905:	73 06                	jae    80290d <free_block+0x6f>
  802907:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80290a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80290d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802911:	75 17                	jne    80292a <free_block+0x8c>
  802913:	83 ec 04             	sub    $0x4,%esp
  802916:	68 17 36 80 00       	push   $0x803617
  80291b:	68 83 00 00 00       	push   $0x83
  802920:	68 ff 35 80 00       	push   $0x8035ff
  802925:	e8 f2 01 00 00       	call   802b1c <_panic>
  80292a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80292d:	8b 40 02             	mov    0x2(%eax),%eax
  802930:	85 c0                	test   %eax,%eax
  802932:	74 11                	je     802945 <free_block+0xa7>
  802934:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802937:	8b 40 02             	mov    0x2(%eax),%eax
  80293a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80293d:	8b 52 06             	mov    0x6(%edx),%edx
  802940:	89 50 06             	mov    %edx,0x6(%eax)
  802943:	eb 19                	jmp    80295e <free_block+0xc0>
  802945:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802948:	8a 00                	mov    (%eax),%al
  80294a:	0f b6 d0             	movzbl %al,%edx
  80294d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802950:	8b 40 06             	mov    0x6(%eax),%eax
  802953:	c1 e2 04             	shl    $0x4,%edx
  802956:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  80295c:	89 02                	mov    %eax,(%edx)
  80295e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802961:	8b 40 06             	mov    0x6(%eax),%eax
  802964:	85 c0                	test   %eax,%eax
  802966:	74 11                	je     802979 <free_block+0xdb>
  802968:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80296b:	8b 40 06             	mov    0x6(%eax),%eax
  80296e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802971:	8b 52 02             	mov    0x2(%edx),%edx
  802974:	89 50 02             	mov    %edx,0x2(%eax)
  802977:	eb 19                	jmp    802992 <free_block+0xf4>
  802979:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80297c:	8a 00                	mov    (%eax),%al
  80297e:	0f b6 d0             	movzbl %al,%edx
  802981:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802984:	8b 40 02             	mov    0x2(%eax),%eax
  802987:	c1 e2 04             	shl    $0x4,%edx
  80298a:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802990:	89 02                	mov    %eax,(%edx)
  802992:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802995:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80299c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80299f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029a6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a9:	8a 00                	mov    (%eax),%al
  8029ab:	0f b6 c0             	movzbl %al,%eax
  8029ae:	89 c2                	mov    %eax,%edx
  8029b0:	c1 e2 04             	shl    $0x4,%edx
  8029b3:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8029b9:	8b 12                	mov    (%edx),%edx
  8029bb:	4a                   	dec    %edx
  8029bc:	c1 e0 04             	shl    $0x4,%eax
  8029bf:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029c4:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8029c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8029cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029cf:	8a 00                	mov    (%eax),%al
  8029d1:	8d 50 01             	lea    0x1(%eax),%edx
  8029d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d7:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8029d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029dc:	8a 00                	mov    (%eax),%al
  8029de:	3c 0b                	cmp    $0xb,%al
  8029e0:	0f 86 d9 fe ff ff    	jbe    8028bf <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8029e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e9:	8a 00                	mov    (%eax),%al
  8029eb:	3c 0b                	cmp    $0xb,%al
  8029ed:	76 1c                	jbe    802a0b <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029f2:	83 c0 0a             	add    $0xa,%eax
  8029f5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8029f8:	83 ec 0c             	sub    $0xc,%esp
  8029fb:	ff 75 e0             	pushl  -0x20(%ebp)
  8029fe:	e8 b9 ed ff ff       	call   8017bc <delete_buddy_space>
  802a03:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802a06:	e9 af 00 00 00       	jmp    802aba <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802a0b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a0f:	75 17                	jne    802a28 <free_block+0x18a>
  802a11:	83 ec 04             	sub    $0x4,%esp
  802a14:	68 dc 35 80 00       	push   $0x8035dc
  802a19:	68 8d 00 00 00       	push   $0x8d
  802a1e:	68 ff 35 80 00       	push   $0x8035ff
  802a23:	e8 f4 00 00 00       	call   802b1c <_panic>
  802a28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a2b:	8a 00                	mov    (%eax),%al
  802a2d:	0f b6 c0             	movzbl %al,%eax
  802a30:	c1 e0 04             	shl    $0x4,%eax
  802a33:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802a38:	8b 10                	mov    (%eax),%edx
  802a3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3d:	89 50 02             	mov    %edx,0x2(%eax)
  802a40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a43:	8b 40 02             	mov    0x2(%eax),%eax
  802a46:	85 c0                	test   %eax,%eax
  802a48:	74 1a                	je     802a64 <free_block+0x1c6>
  802a4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a4d:	8a 00                	mov    (%eax),%al
  802a4f:	0f b6 c0             	movzbl %al,%eax
  802a52:	c1 e0 04             	shl    $0x4,%eax
  802a55:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802a5a:	8b 00                	mov    (%eax),%eax
  802a5c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a5f:	89 50 06             	mov    %edx,0x6(%eax)
  802a62:	eb 16                	jmp    802a7a <free_block+0x1dc>
  802a64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a67:	8a 00                	mov    (%eax),%al
  802a69:	0f b6 c0             	movzbl %al,%eax
  802a6c:	c1 e0 04             	shl    $0x4,%eax
  802a6f:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802a75:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a78:	89 02                	mov    %eax,(%edx)
  802a7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a7d:	8a 00                	mov    (%eax),%al
  802a7f:	0f b6 c0             	movzbl %al,%eax
  802a82:	c1 e0 04             	shl    $0x4,%eax
  802a85:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802a8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a8e:	89 02                	mov    %eax,(%edx)
  802a90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a93:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a9d:	8a 00                	mov    (%eax),%al
  802a9f:	0f b6 c0             	movzbl %al,%eax
  802aa2:	89 c2                	mov    %eax,%edx
  802aa4:	c1 e2 04             	shl    $0x4,%edx
  802aa7:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802aad:	8b 12                	mov    (%edx),%edx
  802aaf:	42                   	inc    %edx
  802ab0:	c1 e0 04             	shl    $0x4,%eax
  802ab3:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ab8:	89 10                	mov    %edx,(%eax)
}
  802aba:	90                   	nop
  802abb:	c9                   	leave  
  802abc:	c3                   	ret    

00802abd <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802abd:	55                   	push   %ebp
  802abe:	89 e5                	mov    %esp,%ebp
  802ac0:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802ac3:	83 ec 04             	sub    $0x4,%esp
  802ac6:	68 38 36 80 00       	push   $0x803638
  802acb:	68 9c 00 00 00       	push   $0x9c
  802ad0:	68 ff 35 80 00       	push   $0x8035ff
  802ad5:	e8 42 00 00 00       	call   802b1c <_panic>

00802ada <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802ada:	55                   	push   %ebp
  802adb:	89 e5                	mov    %esp,%ebp
  802add:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  802ae0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae3:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802ae6:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802aea:	83 ec 0c             	sub    $0xc,%esp
  802aed:	50                   	push   %eax
  802aee:	e8 7f f4 ff ff       	call   801f72 <sys_cputc>
  802af3:	83 c4 10             	add    $0x10,%esp
}
  802af6:	90                   	nop
  802af7:	c9                   	leave  
  802af8:	c3                   	ret    

00802af9 <getchar>:


int
getchar(void)
{
  802af9:	55                   	push   %ebp
  802afa:	89 e5                	mov    %esp,%ebp
  802afc:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  802aff:	e8 0d f3 ff ff       	call   801e11 <sys_cgetc>
  802b04:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b07:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802b0b:	74 f2                	je     802aff <getchar+0x6>
	return c;
  802b0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802b10:	c9                   	leave  
  802b11:	c3                   	ret    

00802b12 <iscons>:

int iscons(int fdnum)
{
  802b12:	55                   	push   %ebp
  802b13:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  802b15:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802b1a:	5d                   	pop    %ebp
  802b1b:	c3                   	ret    

00802b1c <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802b1c:	55                   	push   %ebp
  802b1d:	89 e5                	mov    %esp,%ebp
  802b1f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802b22:	8d 45 10             	lea    0x10(%ebp),%eax
  802b25:	83 c0 04             	add    $0x4,%eax
  802b28:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802b2b:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802b30:	85 c0                	test   %eax,%eax
  802b32:	74 16                	je     802b4a <_panic+0x2e>
		cprintf("%s: ", argv0);
  802b34:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802b39:	83 ec 08             	sub    $0x8,%esp
  802b3c:	50                   	push   %eax
  802b3d:	68 5c 36 80 00       	push   $0x80365c
  802b42:	e8 ae d9 ff ff       	call   8004f5 <cprintf>
  802b47:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802b4a:	a1 04 40 80 00       	mov    0x804004,%eax
  802b4f:	83 ec 0c             	sub    $0xc,%esp
  802b52:	ff 75 0c             	pushl  0xc(%ebp)
  802b55:	ff 75 08             	pushl  0x8(%ebp)
  802b58:	50                   	push   %eax
  802b59:	68 64 36 80 00       	push   $0x803664
  802b5e:	6a 74                	push   $0x74
  802b60:	e8 bd d9 ff ff       	call   800522 <cprintf_colored>
  802b65:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802b68:	8b 45 10             	mov    0x10(%ebp),%eax
  802b6b:	83 ec 08             	sub    $0x8,%esp
  802b6e:	ff 75 f4             	pushl  -0xc(%ebp)
  802b71:	50                   	push   %eax
  802b72:	e8 0f d9 ff ff       	call   800486 <vcprintf>
  802b77:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802b7a:	83 ec 08             	sub    $0x8,%esp
  802b7d:	6a 00                	push   $0x0
  802b7f:	68 8c 36 80 00       	push   $0x80368c
  802b84:	e8 fd d8 ff ff       	call   800486 <vcprintf>
  802b89:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802b8c:	e8 76 d8 ff ff       	call   800407 <exit>

	// should not return here
	while (1) ;
  802b91:	eb fe                	jmp    802b91 <_panic+0x75>

00802b93 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802b93:	55                   	push   %ebp
  802b94:	89 e5                	mov    %esp,%ebp
  802b96:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802b99:	a1 20 40 80 00       	mov    0x804020,%eax
  802b9e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802ba4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ba7:	39 c2                	cmp    %eax,%edx
  802ba9:	74 14                	je     802bbf <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802bab:	83 ec 04             	sub    $0x4,%esp
  802bae:	68 90 36 80 00       	push   $0x803690
  802bb3:	6a 26                	push   $0x26
  802bb5:	68 dc 36 80 00       	push   $0x8036dc
  802bba:	e8 5d ff ff ff       	call   802b1c <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802bbf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802bc6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802bcd:	e9 c5 00 00 00       	jmp    802c97 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802bd2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bd5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  802bdf:	01 d0                	add    %edx,%eax
  802be1:	8b 00                	mov    (%eax),%eax
  802be3:	85 c0                	test   %eax,%eax
  802be5:	75 08                	jne    802bef <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802be7:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802bea:	e9 a5 00 00 00       	jmp    802c94 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802bef:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802bf6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802bfd:	eb 69                	jmp    802c68 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802bff:	a1 20 40 80 00       	mov    0x804020,%eax
  802c04:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802c0a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802c0d:	89 d0                	mov    %edx,%eax
  802c0f:	01 c0                	add    %eax,%eax
  802c11:	01 d0                	add    %edx,%eax
  802c13:	c1 e0 03             	shl    $0x3,%eax
  802c16:	01 c8                	add    %ecx,%eax
  802c18:	8a 40 04             	mov    0x4(%eax),%al
  802c1b:	84 c0                	test   %al,%al
  802c1d:	75 46                	jne    802c65 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802c1f:	a1 20 40 80 00       	mov    0x804020,%eax
  802c24:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802c2a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802c2d:	89 d0                	mov    %edx,%eax
  802c2f:	01 c0                	add    %eax,%eax
  802c31:	01 d0                	add    %edx,%eax
  802c33:	c1 e0 03             	shl    $0x3,%eax
  802c36:	01 c8                	add    %ecx,%eax
  802c38:	8b 00                	mov    (%eax),%eax
  802c3a:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802c3d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c40:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802c45:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802c47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c4a:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802c51:	8b 45 08             	mov    0x8(%ebp),%eax
  802c54:	01 c8                	add    %ecx,%eax
  802c56:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802c58:	39 c2                	cmp    %eax,%edx
  802c5a:	75 09                	jne    802c65 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802c5c:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802c63:	eb 15                	jmp    802c7a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c65:	ff 45 e8             	incl   -0x18(%ebp)
  802c68:	a1 20 40 80 00       	mov    0x804020,%eax
  802c6d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802c73:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c76:	39 c2                	cmp    %eax,%edx
  802c78:	77 85                	ja     802bff <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802c7a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802c7e:	75 14                	jne    802c94 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802c80:	83 ec 04             	sub    $0x4,%esp
  802c83:	68 e8 36 80 00       	push   $0x8036e8
  802c88:	6a 3a                	push   $0x3a
  802c8a:	68 dc 36 80 00       	push   $0x8036dc
  802c8f:	e8 88 fe ff ff       	call   802b1c <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802c94:	ff 45 f0             	incl   -0x10(%ebp)
  802c97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c9a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802c9d:	0f 8c 2f ff ff ff    	jl     802bd2 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802ca3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802caa:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802cb1:	eb 26                	jmp    802cd9 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802cb3:	a1 20 40 80 00       	mov    0x804020,%eax
  802cb8:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802cbe:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802cc1:	89 d0                	mov    %edx,%eax
  802cc3:	01 c0                	add    %eax,%eax
  802cc5:	01 d0                	add    %edx,%eax
  802cc7:	c1 e0 03             	shl    $0x3,%eax
  802cca:	01 c8                	add    %ecx,%eax
  802ccc:	8a 40 04             	mov    0x4(%eax),%al
  802ccf:	3c 01                	cmp    $0x1,%al
  802cd1:	75 03                	jne    802cd6 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802cd3:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802cd6:	ff 45 e0             	incl   -0x20(%ebp)
  802cd9:	a1 20 40 80 00       	mov    0x804020,%eax
  802cde:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802ce4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ce7:	39 c2                	cmp    %eax,%edx
  802ce9:	77 c8                	ja     802cb3 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802ceb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cee:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802cf1:	74 14                	je     802d07 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802cf3:	83 ec 04             	sub    $0x4,%esp
  802cf6:	68 3c 37 80 00       	push   $0x80373c
  802cfb:	6a 44                	push   $0x44
  802cfd:	68 dc 36 80 00       	push   $0x8036dc
  802d02:	e8 15 fe ff ff       	call   802b1c <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802d07:	90                   	nop
  802d08:	c9                   	leave  
  802d09:	c3                   	ret    
  802d0a:	66 90                	xchg   %ax,%ax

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
