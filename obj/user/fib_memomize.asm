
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
  800052:	68 00 34 80 00       	push   $0x803400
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
  800083:	e8 95 17 00 00       	call   80181d <malloc>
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
  8000db:	e8 87 19 00 00       	call   801a67 <free>
  8000e0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000e3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000e6:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e9:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ec:	68 1e 34 80 00       	push   $0x80341e
  8000f1:	e8 8e 04 00 00       	call   800584 <atomic_cprintf>
  8000f6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000f9:	e8 7a 21 00 00       	call   802278 <inctst>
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
  8001c1:	e8 aa 1f 00 00       	call   802170 <sys_getenvindex>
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
  800232:	bb af 35 80 00       	mov    $0x8035af,%ebx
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
  80026a:	e8 01 21 00 00       	call   802370 <sys_utilities>
  80026f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800272:	e8 81 1c 00 00       	call   801ef8 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800277:	83 ec 0c             	sub    $0xc,%esp
  80027a:	68 4c 34 80 00       	push   $0x80344c
  80027f:	e8 8e 02 00 00       	call   800512 <cprintf>
  800284:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800287:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80028a:	85 c0                	test   %eax,%eax
  80028c:	74 58                	je     8002e6 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80028e:	e8 fb 20 00 00       	call   80238e <sys_get_optimal_num_faults>
  800293:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800296:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80029c:	bb 13 36 80 00       	mov    $0x803613,%ebx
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
  8002c9:	e8 a2 20 00 00       	call   802370 <sys_utilities>
  8002ce:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002d1:	83 ec 08             	sub    $0x8,%esp
  8002d4:	ff 75 dc             	pushl  -0x24(%ebp)
  8002d7:	68 74 34 80 00       	push   $0x803474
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
  800301:	68 98 34 80 00       	push   $0x803498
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
  800332:	68 c4 34 80 00       	push   $0x8034c4
  800337:	e8 d6 01 00 00       	call   800512 <cprintf>
  80033c:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80033f:	a1 20 40 80 00       	mov    0x804020,%eax
  800344:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80034a:	83 ec 08             	sub    $0x8,%esp
  80034d:	50                   	push   %eax
  80034e:	68 21 35 80 00       	push   $0x803521
  800353:	e8 ba 01 00 00       	call   800512 <cprintf>
  800358:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80035b:	83 ec 0c             	sub    $0xc,%esp
  80035e:	68 3a 35 80 00       	push   $0x80353a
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
  80038d:	68 56 35 80 00       	push   $0x803556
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
  8003a6:	68 65 35 80 00       	push   $0x803565
  8003ab:	e8 62 01 00 00       	call   800512 <cprintf>
  8003b0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8003b8:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	50                   	push   %eax
  8003c2:	68 6c 35 80 00       	push   $0x80356c
  8003c7:	e8 46 01 00 00       	call   800512 <cprintf>
  8003cc:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8003cf:	a1 20 40 80 00       	mov    0x804020,%eax
  8003d4:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8003da:	83 ec 08             	sub    $0x8,%esp
  8003dd:	50                   	push   %eax
  8003de:	68 8c 35 80 00       	push   $0x80358c
  8003e3:	e8 2a 01 00 00       	call   800512 <cprintf>
  8003e8:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003eb:	83 ec 0c             	sub    $0xc,%esp
  8003ee:	68 4c 34 80 00       	push   $0x80344c
  8003f3:	e8 1a 01 00 00       	call   800512 <cprintf>
  8003f8:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003fb:	e8 12 1b 00 00       	call   801f12 <sys_unlock_cons>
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
  800419:	e8 1e 1d 00 00       	call   80213c <sys_destroy_env>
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
  80042a:	e8 73 1d 00 00       	call   8021a2 <sys_exit_env>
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
  80047d:	e8 32 1a 00 00       	call   801eb4 <sys_cputs>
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
  8004fb:	e8 b4 19 00 00       	call   801eb4 <sys_cputs>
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
  80058a:	e8 69 19 00 00       	call   801ef8 <sys_lock_cons>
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
  8005aa:	e8 63 19 00 00       	call   801f12 <sys_unlock_cons>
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
  8005f4:	e8 8b 2b 00 00       	call   803184 <__udivdi3>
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
  800644:	e8 4b 2c 00 00       	call   803294 <__umoddi3>
  800649:	83 c4 10             	add    $0x10,%esp
  80064c:	05 94 38 80 00       	add    $0x803894,%eax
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
  80079f:	8b 04 85 b8 38 80 00 	mov    0x8038b8(,%eax,4),%eax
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
  800880:	8b 34 9d 00 37 80 00 	mov    0x803700(,%ebx,4),%esi
  800887:	85 f6                	test   %esi,%esi
  800889:	75 19                	jne    8008a4 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80088b:	53                   	push   %ebx
  80088c:	68 a5 38 80 00       	push   $0x8038a5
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
  8008a5:	68 ae 38 80 00       	push   $0x8038ae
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
  8008d2:	be b1 38 80 00       	mov    $0x8038b1,%esi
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
  800bfd:	68 28 3a 80 00       	push   $0x803a28
  800c02:	e8 0b f9 ff ff       	call   800512 <cprintf>
  800c07:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800c0a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800c11:	83 ec 0c             	sub    $0xc,%esp
  800c14:	6a 00                	push   $0x0
  800c16:	e8 70 23 00 00       	call   802f8b <iscons>
  800c1b:	83 c4 10             	add    $0x10,%esp
  800c1e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800c21:	e8 4c 23 00 00       	call   802f72 <getchar>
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
  800c3f:	68 2b 3a 80 00       	push   $0x803a2b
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
  800c6c:	e8 e2 22 00 00       	call   802f53 <cputchar>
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
  800ca3:	e8 ab 22 00 00       	call   802f53 <cputchar>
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
  800ccc:	e8 82 22 00 00       	call   802f53 <cputchar>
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
  800cf0:	e8 03 12 00 00       	call   801ef8 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cf5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cf9:	74 13                	je     800d0e <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cfb:	83 ec 08             	sub    $0x8,%esp
  800cfe:	ff 75 08             	pushl  0x8(%ebp)
  800d01:	68 28 3a 80 00       	push   $0x803a28
  800d06:	e8 07 f8 ff ff       	call   800512 <cprintf>
  800d0b:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800d0e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800d15:	83 ec 0c             	sub    $0xc,%esp
  800d18:	6a 00                	push   $0x0
  800d1a:	e8 6c 22 00 00       	call   802f8b <iscons>
  800d1f:	83 c4 10             	add    $0x10,%esp
  800d22:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800d25:	e8 48 22 00 00       	call   802f72 <getchar>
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
  800d43:	68 2b 3a 80 00       	push   $0x803a2b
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
  800d70:	e8 de 21 00 00       	call   802f53 <cputchar>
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
  800da7:	e8 a7 21 00 00       	call   802f53 <cputchar>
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
  800dd0:	e8 7e 21 00 00       	call   802f53 <cputchar>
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
  800deb:	e8 22 11 00 00       	call   801f12 <sys_unlock_cons>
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
  80160e:	e8 e9 0d 00 00       	call   8023fc <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801613:	e8 93 0c 00 00       	call   8022ab <sys_get_uheap_strategy>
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
  801673:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80167a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80167f:	74 1d                	je     80169e <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801681:	8b 45 08             	mov    0x8(%ebp),%eax
  801684:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80168b:	8b 55 08             	mov    0x8(%ebp),%edx
  80168e:	8b 14 95 a0 41 98 00 	mov    0x9841a0(,%edx,4),%edx
  801695:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
  80169c:	eb 0f                	jmp    8016ad <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80169e:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a1:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8016a8:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  8016ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b0:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8016b7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8016bc:	74 1d                	je     8016db <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  8016be:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c1:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8016c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8016cb:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  8016d2:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  8016d9:	eb 0f                	jmp    8016ea <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8016db:	8b 45 08             	mov    0x8(%ebp),%eax
  8016de:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8016e5:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8016ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ed:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  8016f4:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8016f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fb:	c7 04 85 a0 41 98 00 	movl   $0xa0000000,0x9841a0(,%eax,4)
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
  801712:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)

    if (idxafter == UMAXXING)
  801719:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801720:	75 1a                	jne    80173c <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801722:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801728:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172b:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        UFirstGap = curgap;
  801732:	8b 45 0c             	mov    0xc(%ebp),%eax
  801735:	a3 08 40 80 00       	mov    %eax,0x804008
  80173a:	eb 21                	jmp    80175d <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  80173c:	8b 45 08             	mov    0x8(%ebp),%eax
  80173f:	8b 14 85 80 41 90 00 	mov    0x904180(,%eax,4),%edx
  801746:	8b 45 0c             	mov    0xc(%ebp),%eax
  801749:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        unext[idxafter] = curgap;
  801750:	8b 45 08             	mov    0x8(%ebp),%eax
  801753:	8b 55 0c             	mov    0xc(%ebp),%edx
  801756:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80175d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801760:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801767:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80176c:	74 16                	je     801784 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80176e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801771:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801778:	8b 55 0c             	mov    0xc(%ebp),%edx
  80177b:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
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
  80179d:	e8 7b 00 00 00       	call   80181d <malloc>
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
  8017c9:	c7 04 85 c0 41 a0 00 	movl   $0x1,0xa041c0(,%eax,4)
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  8017df:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017e8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8017ed:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  8017f0:	ff 75 08             	pushl  0x8(%ebp)
  8017f3:	e8 46 fe ff ff       	call   80163e <ugetindex>
  8017f8:	83 c4 04             	add    $0x4,%esp
  8017fb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  8017fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801801:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
  801808:	00 00 00 00 
	free(va);
  80180c:	83 ec 0c             	sub    $0xc,%esp
  80180f:	ff 75 08             	pushl  0x8(%ebp)
  801812:	e8 50 02 00 00       	call   801a67 <free>
  801817:	83 c4 10             	add    $0x10,%esp
}
  80181a:	90                   	nop
  80181b:	c9                   	leave  
  80181c:	c3                   	ret    

0080181d <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80181d:	55                   	push   %ebp
  80181e:	89 e5                	mov    %esp,%ebp
  801820:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801823:	e8 d7 fd ff ff       	call   8015ff <uheap_init>
	if (size == 0) return NULL ;
  801828:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80182c:	75 0a                	jne    801838 <malloc+0x1b>
  80182e:	b8 00 00 00 00       	mov    $0x0,%eax
  801833:	e9 2d 02 00 00       	jmp    801a65 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801838:	8b 45 08             	mov    0x8(%ebp),%eax
  80183b:	83 c0 0a             	add    $0xa,%eax
  80183e:	3d 00 08 00 00       	cmp    $0x800,%eax
  801843:	77 13                	ja     801858 <malloc+0x3b>
  801845:	83 ec 0c             	sub    $0xc,%esp
  801848:	ff 75 08             	pushl  0x8(%ebp)
  80184b:	e8 66 0c 00 00       	call   8024b6 <alloc_block>
  801850:	83 c4 10             	add    $0x10,%esp
  801853:	e9 0d 02 00 00       	jmp    801a65 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801858:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80185f:	8b 55 08             	mov    0x8(%ebp),%edx
  801862:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801865:	01 d0                	add    %edx,%eax
  801867:	48                   	dec    %eax
  801868:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80186b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80186e:	ba 00 00 00 00       	mov    $0x0,%edx
  801873:	f7 75 ec             	divl   -0x14(%ebp)
  801876:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801879:	29 d0                	sub    %edx,%eax
  80187b:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80187e:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801885:	76 0a                	jbe    801891 <malloc+0x74>
  801887:	b8 00 00 00 00       	mov    $0x0,%eax
  80188c:	e9 d4 01 00 00       	jmp    801a65 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801891:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801898:	a1 08 40 80 00       	mov    0x804008,%eax
  80189d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018a0:	eb 4b                	jmp    8018ed <malloc+0xd0>
	{
		if(usz[cur] == size){
  8018a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a5:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018ac:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018af:	75 08                	jne    8018b9 <malloc+0x9c>
			mx = cur;
  8018b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8018b7:	eb 3d                	jmp    8018f6 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8018b9:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018c0:	74 18                	je     8018da <malloc+0xbd>
  8018c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c5:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  8018cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018cf:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018d6:	39 c2                	cmp    %eax,%edx
  8018d8:	73 06                	jae    8018e0 <malloc+0xc3>
  8018da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018dd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8018e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018e3:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8018ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018ed:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8018f4:	75 ac                	jne    8018a2 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018f6:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018fd:	0f 84 a3 00 00 00    	je     8019a6 <malloc+0x189>
  801903:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801906:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80190d:	3b 45 08             	cmp    0x8(%ebp),%eax
  801910:	0f 86 90 00 00 00    	jbe    8019a6 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801916:	83 ec 0c             	sub    $0xc,%esp
  801919:	ff 75 f0             	pushl  -0x10(%ebp)
  80191c:	e8 3c fd ff ff       	call   80165d <ugetaddr>
  801921:	83 c4 10             	add    $0x10,%esp
  801924:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801927:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80192a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801931:	2b 45 08             	sub    0x8(%ebp),%eax
  801934:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801937:	8b 45 08             	mov    0x8(%ebp),%eax
  80193a:	c1 e8 0c             	shr    $0xc,%eax
  80193d:	89 c2                	mov    %eax,%edx
  80193f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801942:	01 d0                	add    %edx,%eax
  801944:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801947:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80194a:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801951:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801954:	83 ec 0c             	sub    $0xc,%esp
  801957:	ff 75 f0             	pushl  -0x10(%ebp)
  80195a:	e8 0e fd ff ff       	call   80166d <uremgap>
  80195f:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801962:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801965:	8b 55 08             	mov    0x8(%ebp),%edx
  801968:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  80196f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801972:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801975:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uaddgap(prv, newadd);
  80197c:	83 ec 08             	sub    $0x8,%esp
  80197f:	ff 75 dc             	pushl  -0x24(%ebp)
  801982:	ff 75 d8             	pushl  -0x28(%ebp)
  801985:	e8 7f fd ff ff       	call   801709 <uaddgap>
  80198a:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80198d:	83 ec 08             	sub    $0x8,%esp
  801990:	ff 75 08             	pushl  0x8(%ebp)
  801993:	ff 75 e4             	pushl  -0x1c(%ebp)
  801996:	e8 45 0a 00 00       	call   8023e0 <sys_allocate_user_mem>
  80199b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80199e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8019a1:	e9 bf 00 00 00       	jmp    801a65 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8019a6:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8019ad:	74 51                	je     801a00 <malloc+0x1e3>
  8019af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019b2:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8019b9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019bc:	75 42                	jne    801a00 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  8019be:	83 ec 0c             	sub    $0xc,%esp
  8019c1:	ff 75 f0             	pushl  -0x10(%ebp)
  8019c4:	e8 94 fc ff ff       	call   80165d <ugetaddr>
  8019c9:	83 c4 10             	add    $0x10,%esp
  8019cc:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8019cf:	83 ec 0c             	sub    $0xc,%esp
  8019d2:	ff 75 f0             	pushl  -0x10(%ebp)
  8019d5:	e8 93 fc ff ff       	call   80166d <uremgap>
  8019da:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8019dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019e0:	8b 55 08             	mov    0x8(%ebp),%edx
  8019e3:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8019ea:	83 ec 08             	sub    $0x8,%esp
  8019ed:	ff 75 08             	pushl  0x8(%ebp)
  8019f0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019f3:	e8 e8 09 00 00       	call   8023e0 <sys_allocate_user_mem>
  8019f8:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019fb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019fe:	eb 65                	jmp    801a65 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801a00:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a05:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801a0a:	29 c2                	sub    %eax,%edx
  801a0c:	89 d0                	mov    %edx,%eax
  801a0e:	3b 45 08             	cmp    0x8(%ebp),%eax
  801a11:	73 07                	jae    801a1a <malloc+0x1fd>
  801a13:	b8 00 00 00 00       	mov    $0x0,%eax
  801a18:	eb 4b                	jmp    801a65 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801a1a:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a1f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801a22:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a25:	83 ec 0c             	sub    $0xc,%esp
  801a28:	50                   	push   %eax
  801a29:	e8 10 fc ff ff       	call   80163e <ugetindex>
  801a2e:	83 c4 10             	add    $0x10,%esp
  801a31:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801a34:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a37:	8b 55 08             	mov    0x8(%ebp),%edx
  801a3a:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  801a41:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801a47:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4a:	01 d0                	add    %edx,%eax
  801a4c:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801a51:	83 ec 08             	sub    $0x8,%esp
  801a54:	ff 75 08             	pushl  0x8(%ebp)
  801a57:	ff 75 d0             	pushl  -0x30(%ebp)
  801a5a:	e8 81 09 00 00       	call   8023e0 <sys_allocate_user_mem>
  801a5f:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a62:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a65:	c9                   	leave  
  801a66:	c3                   	ret    

00801a67 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a67:	55                   	push   %ebp
  801a68:	89 e5                	mov    %esp,%ebp
  801a6a:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a70:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a73:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a76:	85 c0                	test   %eax,%eax
  801a78:	0f 89 fd 01 00 00    	jns    801c7b <free+0x214>
  801a7e:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a83:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a86:	0f 83 ef 01 00 00    	jae    801c7b <free+0x214>
  801a8c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a90:	0f 84 e5 01 00 00    	je     801c7b <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a96:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a99:	50                   	push   %eax
  801a9a:	e8 9f fb ff ff       	call   80163e <ugetindex>
  801a9f:	83 c4 04             	add    $0x4,%esp
  801aa2:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801aa5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aa8:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  801aaf:	85 c0                	test   %eax,%eax
  801ab1:	74 13                	je     801ac6 <free+0x5f>
		free_block(virtual_address);
  801ab3:	83 ec 0c             	sub    $0xc,%esp
  801ab6:	ff 75 08             	pushl  0x8(%ebp)
  801ab9:	e8 ae 0e 00 00       	call   80296c <free_block>
  801abe:	83 c4 10             	add    $0x10,%esp
		return;
  801ac1:	e9 b9 01 00 00       	jmp    801c7f <free+0x218>
	}
	uint32 size = usz[index];
  801ac6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ac9:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ad0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801ad3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ad6:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801ad9:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ae0:	a1 08 40 80 00       	mov    0x804008,%eax
  801ae5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ae8:	eb 1b                	jmp    801b05 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801aea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aed:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801af0:	73 1e                	jae    801b10 <free+0xa9>
  801af2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801af5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801af8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801afb:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801b02:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b05:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801b0c:	75 dc                	jne    801aea <free+0x83>
  801b0e:	eb 01                	jmp    801b11 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801b10:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801b11:	83 ec 08             	sub    $0x8,%esp
  801b14:	ff 75 e0             	pushl  -0x20(%ebp)
  801b17:	ff 75 f0             	pushl  -0x10(%ebp)
  801b1a:	e8 ea fb ff ff       	call   801709 <uaddgap>
  801b1f:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801b22:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b25:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801b2c:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801b2f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b32:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801b39:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801b3c:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801b43:	74 55                	je     801b9a <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801b45:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b48:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b4f:	c1 e8 0c             	shr    $0xc,%eax
  801b52:	89 c2                	mov    %eax,%edx
  801b54:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b57:	01 d0                	add    %edx,%eax
  801b59:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b5c:	75 3c                	jne    801b9a <free+0x133>
			usz[cur] += usz[nxt];
  801b5e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b61:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b68:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b6b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b72:	01 c2                	add    %eax,%edx
  801b74:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b77:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  801b7e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b81:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801b88:	00 00 00 00 
			uremgap(nxt);
  801b8c:	83 ec 0c             	sub    $0xc,%esp
  801b8f:	ff 75 dc             	pushl  -0x24(%ebp)
  801b92:	e8 d6 fa ff ff       	call   80166d <uremgap>
  801b97:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b9a:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801ba1:	74 5b                	je     801bfe <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801ba3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ba6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801bad:	c1 e8 0c             	shr    $0xc,%eax
  801bb0:	89 c2                	mov    %eax,%edx
  801bb2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bb5:	01 d0                	add    %edx,%eax
  801bb7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801bba:	75 42                	jne    801bfe <free+0x197>
			usz[prv] += usz[cur];
  801bbc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bbf:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801bc6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bc9:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801bd0:	01 c2                	add    %eax,%edx
  801bd2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bd5:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801bdc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bdf:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801be6:	00 00 00 00 
			uremgap(cur);
  801bea:	83 ec 0c             	sub    $0xc,%esp
  801bed:	ff 75 e0             	pushl  -0x20(%ebp)
  801bf0:	e8 78 fa ff ff       	call   80166d <uremgap>
  801bf5:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801bf8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bfb:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801bfe:	83 ec 08             	sub    $0x8,%esp
  801c01:	ff 75 e4             	pushl  -0x1c(%ebp)
  801c04:	ff 75 ec             	pushl  -0x14(%ebp)
  801c07:	e8 b8 07 00 00       	call   8023c4 <sys_free_user_mem>
  801c0c:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801c0f:	eb 5c                	jmp    801c6d <free+0x206>
		uint32 tmp = ULastGap;
  801c11:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c16:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c19:	83 ec 0c             	sub    $0xc,%esp
  801c1c:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c1f:	e8 39 fa ff ff       	call   80165d <ugetaddr>
  801c24:	83 c4 10             	add    $0x10,%esp
  801c27:	89 c2                	mov    %eax,%edx
  801c29:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c2c:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801c33:	01 c2                	add    %eax,%edx
  801c35:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801c3a:	39 c2                	cmp    %eax,%edx
  801c3c:	75 40                	jne    801c7e <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801c3e:	83 ec 0c             	sub    $0xc,%esp
  801c41:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c44:	e8 14 fa ff ff       	call   80165d <ugetaddr>
  801c49:	83 c4 10             	add    $0x10,%esp
  801c4c:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801c51:	83 ec 0c             	sub    $0xc,%esp
  801c54:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c57:	e8 11 fa ff ff       	call   80166d <uremgap>
  801c5c:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c5f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c62:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801c69:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c6d:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c72:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c77:	75 98                	jne    801c11 <free+0x1aa>
  801c79:	eb 04                	jmp    801c7f <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c7b:	90                   	nop
  801c7c:	eb 01                	jmp    801c7f <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c7e:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c7f:	c9                   	leave  
  801c80:	c3                   	ret    

00801c81 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c81:	55                   	push   %ebp
  801c82:	89 e5                	mov    %esp,%ebp
  801c84:	83 ec 38             	sub    $0x38,%esp
  801c87:	8b 45 10             	mov    0x10(%ebp),%eax
  801c8a:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c8d:	e8 6d f9 ff ff       	call   8015ff <uheap_init>
	if (size == 0) return NULL ;
  801c92:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c96:	75 0a                	jne    801ca2 <smalloc+0x21>
  801c98:	b8 00 00 00 00       	mov    $0x0,%eax
  801c9d:	e9 93 00 00 00       	jmp    801d35 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801ca2:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801ca9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801caf:	01 d0                	add    %edx,%eax
  801cb1:	48                   	dec    %eax
  801cb2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801cb5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cb8:	ba 00 00 00 00       	mov    $0x0,%edx
  801cbd:	f7 75 f4             	divl   -0xc(%ebp)
  801cc0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cc3:	29 d0                	sub    %edx,%eax
  801cc5:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801cc8:	83 ec 0c             	sub    $0xc,%esp
  801ccb:	ff 75 ec             	pushl  -0x14(%ebp)
  801cce:	e8 4a fb ff ff       	call   80181d <malloc>
  801cd3:	83 c4 10             	add    $0x10,%esp
  801cd6:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801cd9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801cdd:	75 07                	jne    801ce6 <smalloc+0x65>
  801cdf:	b8 00 00 00 00       	mov    $0x0,%eax
  801ce4:	eb 4f                	jmp    801d35 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801ce6:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801cea:	ff 75 e8             	pushl  -0x18(%ebp)
  801ced:	50                   	push   %eax
  801cee:	ff 75 0c             	pushl  0xc(%ebp)
  801cf1:	ff 75 08             	pushl  0x8(%ebp)
  801cf4:	e8 87 03 00 00       	call   802080 <sys_create_shared_object>
  801cf9:	83 c4 10             	add    $0x10,%esp
  801cfc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801cff:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d03:	7f 15                	jg     801d1a <smalloc+0x99>
		free(va);
  801d05:	83 ec 0c             	sub    $0xc,%esp
  801d08:	ff 75 e8             	pushl  -0x18(%ebp)
  801d0b:	e8 57 fd ff ff       	call   801a67 <free>
  801d10:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801d13:	b8 00 00 00 00       	mov    $0x0,%eax
  801d18:	eb 1b                	jmp    801d35 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801d1a:	83 ec 0c             	sub    $0xc,%esp
  801d1d:	ff 75 e8             	pushl  -0x18(%ebp)
  801d20:	e8 19 f9 ff ff       	call   80163e <ugetindex>
  801d25:	83 c4 10             	add    $0x10,%esp
  801d28:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d2b:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801d32:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801d35:	c9                   	leave  
  801d36:	c3                   	ret    

00801d37 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801d37:	55                   	push   %ebp
  801d38:	89 e5                	mov    %esp,%ebp
  801d3a:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d3d:	e8 bd f8 ff ff       	call   8015ff <uheap_init>
	//==============================================================
	int size = 0;
  801d42:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d49:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4c:	83 ec 04             	sub    $0x4,%esp
  801d4f:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801d52:	52                   	push   %edx
  801d53:	ff 75 0c             	pushl  0xc(%ebp)
  801d56:	50                   	push   %eax
  801d57:	e8 4e 03 00 00       	call   8020aa <sys_get_share_info>
  801d5c:	83 c4 10             	add    $0x10,%esp
  801d5f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801d62:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d66:	7f 0a                	jg     801d72 <sget+0x3b>
  801d68:	b8 00 00 00 00       	mov    $0x0,%eax
  801d6d:	e9 91 00 00 00       	jmp    801e03 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801d72:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d79:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d7c:	89 c2                	mov    %eax,%edx
  801d7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d81:	01 d0                	add    %edx,%eax
  801d83:	48                   	dec    %eax
  801d84:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d87:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d8a:	ba 00 00 00 00       	mov    $0x0,%edx
  801d8f:	f7 75 f0             	divl   -0x10(%ebp)
  801d92:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d95:	29 d0                	sub    %edx,%eax
  801d97:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d9a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d9d:	83 ec 0c             	sub    $0xc,%esp
  801da0:	50                   	push   %eax
  801da1:	e8 77 fa ff ff       	call   80181d <malloc>
  801da6:	83 c4 10             	add    $0x10,%esp
  801da9:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801dac:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801db0:	75 07                	jne    801db9 <sget+0x82>
  801db2:	b8 00 00 00 00       	mov    $0x0,%eax
  801db7:	eb 4a                	jmp    801e03 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801db9:	83 ec 08             	sub    $0x8,%esp
  801dbc:	ff 75 e8             	pushl  -0x18(%ebp)
  801dbf:	ff 75 f4             	pushl  -0xc(%ebp)
  801dc2:	e8 01 03 00 00       	call   8020c8 <sys_get_shared_object>
  801dc7:	83 c4 10             	add    $0x10,%esp
  801dca:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801dcd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801dd1:	74 15                	je     801de8 <sget+0xb1>
		free(va);
  801dd3:	83 ec 0c             	sub    $0xc,%esp
  801dd6:	ff 75 e8             	pushl  -0x18(%ebp)
  801dd9:	e8 89 fc ff ff       	call   801a67 <free>
  801dde:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801de1:	b8 00 00 00 00       	mov    $0x0,%eax
  801de6:	eb 1b                	jmp    801e03 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801de8:	83 ec 0c             	sub    $0xc,%esp
  801deb:	ff 75 e8             	pushl  -0x18(%ebp)
  801dee:	e8 4b f8 ff ff       	call   80163e <ugetindex>
  801df3:	83 c4 10             	add    $0x10,%esp
  801df6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801df9:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801e00:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801e03:	c9                   	leave  
  801e04:	c3                   	ret    

00801e05 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801e05:	55                   	push   %ebp
  801e06:	89 e5                	mov    %esp,%ebp
  801e08:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  801e0e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801e11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e14:	85 c0                	test   %eax,%eax
  801e16:	79 6b                	jns    801e83 <sfree+0x7e>
  801e18:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e1d:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801e20:	73 61                	jae    801e83 <sfree+0x7e>
  801e22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e25:	25 ff 0f 00 00       	and    $0xfff,%eax
  801e2a:	85 c0                	test   %eax,%eax
  801e2c:	75 55                	jne    801e83 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801e2e:	ff 75 08             	pushl  0x8(%ebp)
  801e31:	e8 08 f8 ff ff       	call   80163e <ugetindex>
  801e36:	83 c4 04             	add    $0x4,%esp
  801e39:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801e3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e3f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e46:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801e49:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e4d:	74 37                	je     801e86 <sfree+0x81>
  801e4f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e52:	83 ec 08             	sub    $0x8,%esp
  801e55:	ff 75 08             	pushl  0x8(%ebp)
  801e58:	50                   	push   %eax
  801e59:	e8 87 02 00 00       	call   8020e5 <sys_delete_shared_object>
  801e5e:	83 c4 10             	add    $0x10,%esp
  801e61:	85 c0                	test   %eax,%eax
  801e63:	75 21                	jne    801e86 <sfree+0x81>
	Shared_ID[i]=0;
  801e65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e68:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801e6f:	00 00 00 00 
	free(virtual_address);
  801e73:	83 ec 0c             	sub    $0xc,%esp
  801e76:	ff 75 08             	pushl  0x8(%ebp)
  801e79:	e8 e9 fb ff ff       	call   801a67 <free>
  801e7e:	83 c4 10             	add    $0x10,%esp
  801e81:	eb 04                	jmp    801e87 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801e83:	90                   	nop
  801e84:	eb 01                	jmp    801e87 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801e86:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801e87:	c9                   	leave  
  801e88:	c3                   	ret    

00801e89 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801e89:	55                   	push   %ebp
  801e8a:	89 e5                	mov    %esp,%ebp
  801e8c:	57                   	push   %edi
  801e8d:	56                   	push   %esi
  801e8e:	53                   	push   %ebx
  801e8f:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e92:	8b 45 08             	mov    0x8(%ebp),%eax
  801e95:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e98:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e9b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e9e:	8b 7d 18             	mov    0x18(%ebp),%edi
  801ea1:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801ea4:	cd 30                	int    $0x30
  801ea6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801ea9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801eac:	83 c4 10             	add    $0x10,%esp
  801eaf:	5b                   	pop    %ebx
  801eb0:	5e                   	pop    %esi
  801eb1:	5f                   	pop    %edi
  801eb2:	5d                   	pop    %ebp
  801eb3:	c3                   	ret    

00801eb4 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801eb4:	55                   	push   %ebp
  801eb5:	89 e5                	mov    %esp,%ebp
  801eb7:	83 ec 04             	sub    $0x4,%esp
  801eba:	8b 45 10             	mov    0x10(%ebp),%eax
  801ebd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801ec0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ec3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801ec7:	8b 45 08             	mov    0x8(%ebp),%eax
  801eca:	6a 00                	push   $0x0
  801ecc:	51                   	push   %ecx
  801ecd:	52                   	push   %edx
  801ece:	ff 75 0c             	pushl  0xc(%ebp)
  801ed1:	50                   	push   %eax
  801ed2:	6a 00                	push   $0x0
  801ed4:	e8 b0 ff ff ff       	call   801e89 <syscall>
  801ed9:	83 c4 18             	add    $0x18,%esp
}
  801edc:	90                   	nop
  801edd:	c9                   	leave  
  801ede:	c3                   	ret    

00801edf <sys_cgetc>:

int
sys_cgetc(void)
{
  801edf:	55                   	push   %ebp
  801ee0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801ee2:	6a 00                	push   $0x0
  801ee4:	6a 00                	push   $0x0
  801ee6:	6a 00                	push   $0x0
  801ee8:	6a 00                	push   $0x0
  801eea:	6a 00                	push   $0x0
  801eec:	6a 02                	push   $0x2
  801eee:	e8 96 ff ff ff       	call   801e89 <syscall>
  801ef3:	83 c4 18             	add    $0x18,%esp
}
  801ef6:	c9                   	leave  
  801ef7:	c3                   	ret    

00801ef8 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801ef8:	55                   	push   %ebp
  801ef9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801efb:	6a 00                	push   $0x0
  801efd:	6a 00                	push   $0x0
  801eff:	6a 00                	push   $0x0
  801f01:	6a 00                	push   $0x0
  801f03:	6a 00                	push   $0x0
  801f05:	6a 03                	push   $0x3
  801f07:	e8 7d ff ff ff       	call   801e89 <syscall>
  801f0c:	83 c4 18             	add    $0x18,%esp
}
  801f0f:	90                   	nop
  801f10:	c9                   	leave  
  801f11:	c3                   	ret    

00801f12 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801f12:	55                   	push   %ebp
  801f13:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801f15:	6a 00                	push   $0x0
  801f17:	6a 00                	push   $0x0
  801f19:	6a 00                	push   $0x0
  801f1b:	6a 00                	push   $0x0
  801f1d:	6a 00                	push   $0x0
  801f1f:	6a 04                	push   $0x4
  801f21:	e8 63 ff ff ff       	call   801e89 <syscall>
  801f26:	83 c4 18             	add    $0x18,%esp
}
  801f29:	90                   	nop
  801f2a:	c9                   	leave  
  801f2b:	c3                   	ret    

00801f2c <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801f2c:	55                   	push   %ebp
  801f2d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801f2f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f32:	8b 45 08             	mov    0x8(%ebp),%eax
  801f35:	6a 00                	push   $0x0
  801f37:	6a 00                	push   $0x0
  801f39:	6a 00                	push   $0x0
  801f3b:	52                   	push   %edx
  801f3c:	50                   	push   %eax
  801f3d:	6a 08                	push   $0x8
  801f3f:	e8 45 ff ff ff       	call   801e89 <syscall>
  801f44:	83 c4 18             	add    $0x18,%esp
}
  801f47:	c9                   	leave  
  801f48:	c3                   	ret    

00801f49 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801f49:	55                   	push   %ebp
  801f4a:	89 e5                	mov    %esp,%ebp
  801f4c:	56                   	push   %esi
  801f4d:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801f4e:	8b 75 18             	mov    0x18(%ebp),%esi
  801f51:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f54:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f57:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5d:	56                   	push   %esi
  801f5e:	53                   	push   %ebx
  801f5f:	51                   	push   %ecx
  801f60:	52                   	push   %edx
  801f61:	50                   	push   %eax
  801f62:	6a 09                	push   $0x9
  801f64:	e8 20 ff ff ff       	call   801e89 <syscall>
  801f69:	83 c4 18             	add    $0x18,%esp
}
  801f6c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801f6f:	5b                   	pop    %ebx
  801f70:	5e                   	pop    %esi
  801f71:	5d                   	pop    %ebp
  801f72:	c3                   	ret    

00801f73 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801f73:	55                   	push   %ebp
  801f74:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801f76:	6a 00                	push   $0x0
  801f78:	6a 00                	push   $0x0
  801f7a:	6a 00                	push   $0x0
  801f7c:	6a 00                	push   $0x0
  801f7e:	ff 75 08             	pushl  0x8(%ebp)
  801f81:	6a 0a                	push   $0xa
  801f83:	e8 01 ff ff ff       	call   801e89 <syscall>
  801f88:	83 c4 18             	add    $0x18,%esp
}
  801f8b:	c9                   	leave  
  801f8c:	c3                   	ret    

00801f8d <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801f8d:	55                   	push   %ebp
  801f8e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801f90:	6a 00                	push   $0x0
  801f92:	6a 00                	push   $0x0
  801f94:	6a 00                	push   $0x0
  801f96:	ff 75 0c             	pushl  0xc(%ebp)
  801f99:	ff 75 08             	pushl  0x8(%ebp)
  801f9c:	6a 0b                	push   $0xb
  801f9e:	e8 e6 fe ff ff       	call   801e89 <syscall>
  801fa3:	83 c4 18             	add    $0x18,%esp
}
  801fa6:	c9                   	leave  
  801fa7:	c3                   	ret    

00801fa8 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801fa8:	55                   	push   %ebp
  801fa9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801fab:	6a 00                	push   $0x0
  801fad:	6a 00                	push   $0x0
  801faf:	6a 00                	push   $0x0
  801fb1:	6a 00                	push   $0x0
  801fb3:	6a 00                	push   $0x0
  801fb5:	6a 0c                	push   $0xc
  801fb7:	e8 cd fe ff ff       	call   801e89 <syscall>
  801fbc:	83 c4 18             	add    $0x18,%esp
}
  801fbf:	c9                   	leave  
  801fc0:	c3                   	ret    

00801fc1 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801fc1:	55                   	push   %ebp
  801fc2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801fc4:	6a 00                	push   $0x0
  801fc6:	6a 00                	push   $0x0
  801fc8:	6a 00                	push   $0x0
  801fca:	6a 00                	push   $0x0
  801fcc:	6a 00                	push   $0x0
  801fce:	6a 0d                	push   $0xd
  801fd0:	e8 b4 fe ff ff       	call   801e89 <syscall>
  801fd5:	83 c4 18             	add    $0x18,%esp
}
  801fd8:	c9                   	leave  
  801fd9:	c3                   	ret    

00801fda <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801fda:	55                   	push   %ebp
  801fdb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801fdd:	6a 00                	push   $0x0
  801fdf:	6a 00                	push   $0x0
  801fe1:	6a 00                	push   $0x0
  801fe3:	6a 00                	push   $0x0
  801fe5:	6a 00                	push   $0x0
  801fe7:	6a 0e                	push   $0xe
  801fe9:	e8 9b fe ff ff       	call   801e89 <syscall>
  801fee:	83 c4 18             	add    $0x18,%esp
}
  801ff1:	c9                   	leave  
  801ff2:	c3                   	ret    

00801ff3 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ff3:	55                   	push   %ebp
  801ff4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ff6:	6a 00                	push   $0x0
  801ff8:	6a 00                	push   $0x0
  801ffa:	6a 00                	push   $0x0
  801ffc:	6a 00                	push   $0x0
  801ffe:	6a 00                	push   $0x0
  802000:	6a 0f                	push   $0xf
  802002:	e8 82 fe ff ff       	call   801e89 <syscall>
  802007:	83 c4 18             	add    $0x18,%esp
}
  80200a:	c9                   	leave  
  80200b:	c3                   	ret    

0080200c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80200c:	55                   	push   %ebp
  80200d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80200f:	6a 00                	push   $0x0
  802011:	6a 00                	push   $0x0
  802013:	6a 00                	push   $0x0
  802015:	6a 00                	push   $0x0
  802017:	ff 75 08             	pushl  0x8(%ebp)
  80201a:	6a 10                	push   $0x10
  80201c:	e8 68 fe ff ff       	call   801e89 <syscall>
  802021:	83 c4 18             	add    $0x18,%esp
}
  802024:	c9                   	leave  
  802025:	c3                   	ret    

00802026 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802026:	55                   	push   %ebp
  802027:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802029:	6a 00                	push   $0x0
  80202b:	6a 00                	push   $0x0
  80202d:	6a 00                	push   $0x0
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 11                	push   $0x11
  802035:	e8 4f fe ff ff       	call   801e89 <syscall>
  80203a:	83 c4 18             	add    $0x18,%esp
}
  80203d:	90                   	nop
  80203e:	c9                   	leave  
  80203f:	c3                   	ret    

00802040 <sys_cputc>:

void
sys_cputc(const char c)
{
  802040:	55                   	push   %ebp
  802041:	89 e5                	mov    %esp,%ebp
  802043:	83 ec 04             	sub    $0x4,%esp
  802046:	8b 45 08             	mov    0x8(%ebp),%eax
  802049:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80204c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802050:	6a 00                	push   $0x0
  802052:	6a 00                	push   $0x0
  802054:	6a 00                	push   $0x0
  802056:	6a 00                	push   $0x0
  802058:	50                   	push   %eax
  802059:	6a 01                	push   $0x1
  80205b:	e8 29 fe ff ff       	call   801e89 <syscall>
  802060:	83 c4 18             	add    $0x18,%esp
}
  802063:	90                   	nop
  802064:	c9                   	leave  
  802065:	c3                   	ret    

00802066 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802066:	55                   	push   %ebp
  802067:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802069:	6a 00                	push   $0x0
  80206b:	6a 00                	push   $0x0
  80206d:	6a 00                	push   $0x0
  80206f:	6a 00                	push   $0x0
  802071:	6a 00                	push   $0x0
  802073:	6a 14                	push   $0x14
  802075:	e8 0f fe ff ff       	call   801e89 <syscall>
  80207a:	83 c4 18             	add    $0x18,%esp
}
  80207d:	90                   	nop
  80207e:	c9                   	leave  
  80207f:	c3                   	ret    

00802080 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802080:	55                   	push   %ebp
  802081:	89 e5                	mov    %esp,%ebp
  802083:	83 ec 04             	sub    $0x4,%esp
  802086:	8b 45 10             	mov    0x10(%ebp),%eax
  802089:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80208c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80208f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802093:	8b 45 08             	mov    0x8(%ebp),%eax
  802096:	6a 00                	push   $0x0
  802098:	51                   	push   %ecx
  802099:	52                   	push   %edx
  80209a:	ff 75 0c             	pushl  0xc(%ebp)
  80209d:	50                   	push   %eax
  80209e:	6a 15                	push   $0x15
  8020a0:	e8 e4 fd ff ff       	call   801e89 <syscall>
  8020a5:	83 c4 18             	add    $0x18,%esp
}
  8020a8:	c9                   	leave  
  8020a9:	c3                   	ret    

008020aa <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8020aa:	55                   	push   %ebp
  8020ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8020ad:	8b 55 10             	mov    0x10(%ebp),%edx
  8020b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	52                   	push   %edx
  8020b8:	50                   	push   %eax
  8020b9:	ff 75 08             	pushl  0x8(%ebp)
  8020bc:	6a 16                	push   $0x16
  8020be:	e8 c6 fd ff ff       	call   801e89 <syscall>
  8020c3:	83 c4 18             	add    $0x18,%esp
}
  8020c6:	c9                   	leave  
  8020c7:	c3                   	ret    

008020c8 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8020c8:	55                   	push   %ebp
  8020c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8020cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 00                	push   $0x0
  8020d5:	6a 00                	push   $0x0
  8020d7:	52                   	push   %edx
  8020d8:	50                   	push   %eax
  8020d9:	6a 17                	push   $0x17
  8020db:	e8 a9 fd ff ff       	call   801e89 <syscall>
  8020e0:	83 c4 18             	add    $0x18,%esp
}
  8020e3:	c9                   	leave  
  8020e4:	c3                   	ret    

008020e5 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8020e5:	55                   	push   %ebp
  8020e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8020e8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ee:	6a 00                	push   $0x0
  8020f0:	6a 00                	push   $0x0
  8020f2:	6a 00                	push   $0x0
  8020f4:	52                   	push   %edx
  8020f5:	50                   	push   %eax
  8020f6:	6a 18                	push   $0x18
  8020f8:	e8 8c fd ff ff       	call   801e89 <syscall>
  8020fd:	83 c4 18             	add    $0x18,%esp
}
  802100:	c9                   	leave  
  802101:	c3                   	ret    

00802102 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802102:	55                   	push   %ebp
  802103:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802105:	8b 45 08             	mov    0x8(%ebp),%eax
  802108:	6a 00                	push   $0x0
  80210a:	ff 75 14             	pushl  0x14(%ebp)
  80210d:	ff 75 10             	pushl  0x10(%ebp)
  802110:	ff 75 0c             	pushl  0xc(%ebp)
  802113:	50                   	push   %eax
  802114:	6a 19                	push   $0x19
  802116:	e8 6e fd ff ff       	call   801e89 <syscall>
  80211b:	83 c4 18             	add    $0x18,%esp
}
  80211e:	c9                   	leave  
  80211f:	c3                   	ret    

00802120 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802120:	55                   	push   %ebp
  802121:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802123:	8b 45 08             	mov    0x8(%ebp),%eax
  802126:	6a 00                	push   $0x0
  802128:	6a 00                	push   $0x0
  80212a:	6a 00                	push   $0x0
  80212c:	6a 00                	push   $0x0
  80212e:	50                   	push   %eax
  80212f:	6a 1a                	push   $0x1a
  802131:	e8 53 fd ff ff       	call   801e89 <syscall>
  802136:	83 c4 18             	add    $0x18,%esp
}
  802139:	90                   	nop
  80213a:	c9                   	leave  
  80213b:	c3                   	ret    

0080213c <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80213c:	55                   	push   %ebp
  80213d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80213f:	8b 45 08             	mov    0x8(%ebp),%eax
  802142:	6a 00                	push   $0x0
  802144:	6a 00                	push   $0x0
  802146:	6a 00                	push   $0x0
  802148:	6a 00                	push   $0x0
  80214a:	50                   	push   %eax
  80214b:	6a 1b                	push   $0x1b
  80214d:	e8 37 fd ff ff       	call   801e89 <syscall>
  802152:	83 c4 18             	add    $0x18,%esp
}
  802155:	c9                   	leave  
  802156:	c3                   	ret    

00802157 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802157:	55                   	push   %ebp
  802158:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80215a:	6a 00                	push   $0x0
  80215c:	6a 00                	push   $0x0
  80215e:	6a 00                	push   $0x0
  802160:	6a 00                	push   $0x0
  802162:	6a 00                	push   $0x0
  802164:	6a 05                	push   $0x5
  802166:	e8 1e fd ff ff       	call   801e89 <syscall>
  80216b:	83 c4 18             	add    $0x18,%esp
}
  80216e:	c9                   	leave  
  80216f:	c3                   	ret    

00802170 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802170:	55                   	push   %ebp
  802171:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802173:	6a 00                	push   $0x0
  802175:	6a 00                	push   $0x0
  802177:	6a 00                	push   $0x0
  802179:	6a 00                	push   $0x0
  80217b:	6a 00                	push   $0x0
  80217d:	6a 06                	push   $0x6
  80217f:	e8 05 fd ff ff       	call   801e89 <syscall>
  802184:	83 c4 18             	add    $0x18,%esp
}
  802187:	c9                   	leave  
  802188:	c3                   	ret    

00802189 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802189:	55                   	push   %ebp
  80218a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80218c:	6a 00                	push   $0x0
  80218e:	6a 00                	push   $0x0
  802190:	6a 00                	push   $0x0
  802192:	6a 00                	push   $0x0
  802194:	6a 00                	push   $0x0
  802196:	6a 07                	push   $0x7
  802198:	e8 ec fc ff ff       	call   801e89 <syscall>
  80219d:	83 c4 18             	add    $0x18,%esp
}
  8021a0:	c9                   	leave  
  8021a1:	c3                   	ret    

008021a2 <sys_exit_env>:


void sys_exit_env(void)
{
  8021a2:	55                   	push   %ebp
  8021a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8021a5:	6a 00                	push   $0x0
  8021a7:	6a 00                	push   $0x0
  8021a9:	6a 00                	push   $0x0
  8021ab:	6a 00                	push   $0x0
  8021ad:	6a 00                	push   $0x0
  8021af:	6a 1c                	push   $0x1c
  8021b1:	e8 d3 fc ff ff       	call   801e89 <syscall>
  8021b6:	83 c4 18             	add    $0x18,%esp
}
  8021b9:	90                   	nop
  8021ba:	c9                   	leave  
  8021bb:	c3                   	ret    

008021bc <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8021bc:	55                   	push   %ebp
  8021bd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8021bf:	6a 00                	push   $0x0
  8021c1:	6a 00                	push   $0x0
  8021c3:	ff 75 10             	pushl  0x10(%ebp)
  8021c6:	ff 75 0c             	pushl  0xc(%ebp)
  8021c9:	ff 75 08             	pushl  0x8(%ebp)
  8021cc:	6a 13                	push   $0x13
  8021ce:	e8 b6 fc ff ff       	call   801e89 <syscall>
  8021d3:	83 c4 18             	add    $0x18,%esp
	return ;
  8021d6:	90                   	nop
}
  8021d7:	c9                   	leave  
  8021d8:	c3                   	ret    

008021d9 <sys_rcr2>:
uint32 sys_rcr2()
{
  8021d9:	55                   	push   %ebp
  8021da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8021dc:	6a 00                	push   $0x0
  8021de:	6a 00                	push   $0x0
  8021e0:	6a 00                	push   $0x0
  8021e2:	6a 00                	push   $0x0
  8021e4:	6a 00                	push   $0x0
  8021e6:	6a 1e                	push   $0x1e
  8021e8:	e8 9c fc ff ff       	call   801e89 <syscall>
  8021ed:	83 c4 18             	add    $0x18,%esp
}
  8021f0:	c9                   	leave  
  8021f1:	c3                   	ret    

008021f2 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8021f2:	55                   	push   %ebp
  8021f3:	89 e5                	mov    %esp,%ebp
  8021f5:	83 ec 04             	sub    $0x4,%esp
  8021f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021fb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8021fe:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802202:	6a 00                	push   $0x0
  802204:	6a 00                	push   $0x0
  802206:	6a 00                	push   $0x0
  802208:	6a 00                	push   $0x0
  80220a:	50                   	push   %eax
  80220b:	6a 1f                	push   $0x1f
  80220d:	e8 77 fc ff ff       	call   801e89 <syscall>
  802212:	83 c4 18             	add    $0x18,%esp
	return ;
  802215:	90                   	nop
}
  802216:	c9                   	leave  
  802217:	c3                   	ret    

00802218 <rsttst>:
void rsttst()
{
  802218:	55                   	push   %ebp
  802219:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80221b:	6a 00                	push   $0x0
  80221d:	6a 00                	push   $0x0
  80221f:	6a 00                	push   $0x0
  802221:	6a 00                	push   $0x0
  802223:	6a 00                	push   $0x0
  802225:	6a 21                	push   $0x21
  802227:	e8 5d fc ff ff       	call   801e89 <syscall>
  80222c:	83 c4 18             	add    $0x18,%esp
	return ;
  80222f:	90                   	nop
}
  802230:	c9                   	leave  
  802231:	c3                   	ret    

00802232 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802232:	55                   	push   %ebp
  802233:	89 e5                	mov    %esp,%ebp
  802235:	83 ec 04             	sub    $0x4,%esp
  802238:	8b 45 14             	mov    0x14(%ebp),%eax
  80223b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80223e:	8b 55 18             	mov    0x18(%ebp),%edx
  802241:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802245:	52                   	push   %edx
  802246:	50                   	push   %eax
  802247:	ff 75 10             	pushl  0x10(%ebp)
  80224a:	ff 75 0c             	pushl  0xc(%ebp)
  80224d:	ff 75 08             	pushl  0x8(%ebp)
  802250:	6a 20                	push   $0x20
  802252:	e8 32 fc ff ff       	call   801e89 <syscall>
  802257:	83 c4 18             	add    $0x18,%esp
	return ;
  80225a:	90                   	nop
}
  80225b:	c9                   	leave  
  80225c:	c3                   	ret    

0080225d <chktst>:
void chktst(uint32 n)
{
  80225d:	55                   	push   %ebp
  80225e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802260:	6a 00                	push   $0x0
  802262:	6a 00                	push   $0x0
  802264:	6a 00                	push   $0x0
  802266:	6a 00                	push   $0x0
  802268:	ff 75 08             	pushl  0x8(%ebp)
  80226b:	6a 22                	push   $0x22
  80226d:	e8 17 fc ff ff       	call   801e89 <syscall>
  802272:	83 c4 18             	add    $0x18,%esp
	return ;
  802275:	90                   	nop
}
  802276:	c9                   	leave  
  802277:	c3                   	ret    

00802278 <inctst>:

void inctst()
{
  802278:	55                   	push   %ebp
  802279:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80227b:	6a 00                	push   $0x0
  80227d:	6a 00                	push   $0x0
  80227f:	6a 00                	push   $0x0
  802281:	6a 00                	push   $0x0
  802283:	6a 00                	push   $0x0
  802285:	6a 23                	push   $0x23
  802287:	e8 fd fb ff ff       	call   801e89 <syscall>
  80228c:	83 c4 18             	add    $0x18,%esp
	return ;
  80228f:	90                   	nop
}
  802290:	c9                   	leave  
  802291:	c3                   	ret    

00802292 <gettst>:
uint32 gettst()
{
  802292:	55                   	push   %ebp
  802293:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802295:	6a 00                	push   $0x0
  802297:	6a 00                	push   $0x0
  802299:	6a 00                	push   $0x0
  80229b:	6a 00                	push   $0x0
  80229d:	6a 00                	push   $0x0
  80229f:	6a 24                	push   $0x24
  8022a1:	e8 e3 fb ff ff       	call   801e89 <syscall>
  8022a6:	83 c4 18             	add    $0x18,%esp
}
  8022a9:	c9                   	leave  
  8022aa:	c3                   	ret    

008022ab <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8022ab:	55                   	push   %ebp
  8022ac:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8022ae:	6a 00                	push   $0x0
  8022b0:	6a 00                	push   $0x0
  8022b2:	6a 00                	push   $0x0
  8022b4:	6a 00                	push   $0x0
  8022b6:	6a 00                	push   $0x0
  8022b8:	6a 25                	push   $0x25
  8022ba:	e8 ca fb ff ff       	call   801e89 <syscall>
  8022bf:	83 c4 18             	add    $0x18,%esp
  8022c2:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8022c7:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8022cc:	c9                   	leave  
  8022cd:	c3                   	ret    

008022ce <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8022ce:	55                   	push   %ebp
  8022cf:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8022d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d4:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8022d9:	6a 00                	push   $0x0
  8022db:	6a 00                	push   $0x0
  8022dd:	6a 00                	push   $0x0
  8022df:	6a 00                	push   $0x0
  8022e1:	ff 75 08             	pushl  0x8(%ebp)
  8022e4:	6a 26                	push   $0x26
  8022e6:	e8 9e fb ff ff       	call   801e89 <syscall>
  8022eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8022ee:	90                   	nop
}
  8022ef:	c9                   	leave  
  8022f0:	c3                   	ret    

008022f1 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8022f1:	55                   	push   %ebp
  8022f2:	89 e5                	mov    %esp,%ebp
  8022f4:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8022f5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022f8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802301:	6a 00                	push   $0x0
  802303:	53                   	push   %ebx
  802304:	51                   	push   %ecx
  802305:	52                   	push   %edx
  802306:	50                   	push   %eax
  802307:	6a 27                	push   $0x27
  802309:	e8 7b fb ff ff       	call   801e89 <syscall>
  80230e:	83 c4 18             	add    $0x18,%esp
}
  802311:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802314:	c9                   	leave  
  802315:	c3                   	ret    

00802316 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802316:	55                   	push   %ebp
  802317:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802319:	8b 55 0c             	mov    0xc(%ebp),%edx
  80231c:	8b 45 08             	mov    0x8(%ebp),%eax
  80231f:	6a 00                	push   $0x0
  802321:	6a 00                	push   $0x0
  802323:	6a 00                	push   $0x0
  802325:	52                   	push   %edx
  802326:	50                   	push   %eax
  802327:	6a 28                	push   $0x28
  802329:	e8 5b fb ff ff       	call   801e89 <syscall>
  80232e:	83 c4 18             	add    $0x18,%esp
}
  802331:	c9                   	leave  
  802332:	c3                   	ret    

00802333 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802333:	55                   	push   %ebp
  802334:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802336:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802339:	8b 55 0c             	mov    0xc(%ebp),%edx
  80233c:	8b 45 08             	mov    0x8(%ebp),%eax
  80233f:	6a 00                	push   $0x0
  802341:	51                   	push   %ecx
  802342:	ff 75 10             	pushl  0x10(%ebp)
  802345:	52                   	push   %edx
  802346:	50                   	push   %eax
  802347:	6a 29                	push   $0x29
  802349:	e8 3b fb ff ff       	call   801e89 <syscall>
  80234e:	83 c4 18             	add    $0x18,%esp
}
  802351:	c9                   	leave  
  802352:	c3                   	ret    

00802353 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802353:	55                   	push   %ebp
  802354:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802356:	6a 00                	push   $0x0
  802358:	6a 00                	push   $0x0
  80235a:	ff 75 10             	pushl  0x10(%ebp)
  80235d:	ff 75 0c             	pushl  0xc(%ebp)
  802360:	ff 75 08             	pushl  0x8(%ebp)
  802363:	6a 12                	push   $0x12
  802365:	e8 1f fb ff ff       	call   801e89 <syscall>
  80236a:	83 c4 18             	add    $0x18,%esp
	return ;
  80236d:	90                   	nop
}
  80236e:	c9                   	leave  
  80236f:	c3                   	ret    

00802370 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802370:	55                   	push   %ebp
  802371:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802373:	8b 55 0c             	mov    0xc(%ebp),%edx
  802376:	8b 45 08             	mov    0x8(%ebp),%eax
  802379:	6a 00                	push   $0x0
  80237b:	6a 00                	push   $0x0
  80237d:	6a 00                	push   $0x0
  80237f:	52                   	push   %edx
  802380:	50                   	push   %eax
  802381:	6a 2a                	push   $0x2a
  802383:	e8 01 fb ff ff       	call   801e89 <syscall>
  802388:	83 c4 18             	add    $0x18,%esp
	return;
  80238b:	90                   	nop
}
  80238c:	c9                   	leave  
  80238d:	c3                   	ret    

0080238e <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80238e:	55                   	push   %ebp
  80238f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802391:	6a 00                	push   $0x0
  802393:	6a 00                	push   $0x0
  802395:	6a 00                	push   $0x0
  802397:	6a 00                	push   $0x0
  802399:	6a 00                	push   $0x0
  80239b:	6a 2b                	push   $0x2b
  80239d:	e8 e7 fa ff ff       	call   801e89 <syscall>
  8023a2:	83 c4 18             	add    $0x18,%esp
}
  8023a5:	c9                   	leave  
  8023a6:	c3                   	ret    

008023a7 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8023a7:	55                   	push   %ebp
  8023a8:	89 e5                	mov    %esp,%ebp
  8023aa:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8023ad:	83 ec 04             	sub    $0x4,%esp
  8023b0:	68 3b 3a 80 00       	push   $0x803a3b
  8023b5:	68 0a 01 00 00       	push   $0x10a
  8023ba:	68 4b 3a 80 00       	push   $0x803a4b
  8023bf:	e8 d1 0b 00 00       	call   802f95 <_panic>

008023c4 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8023c4:	55                   	push   %ebp
  8023c5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8023c7:	6a 00                	push   $0x0
  8023c9:	6a 00                	push   $0x0
  8023cb:	6a 00                	push   $0x0
  8023cd:	ff 75 0c             	pushl  0xc(%ebp)
  8023d0:	ff 75 08             	pushl  0x8(%ebp)
  8023d3:	6a 33                	push   $0x33
  8023d5:	e8 af fa ff ff       	call   801e89 <syscall>
  8023da:	83 c4 18             	add    $0x18,%esp
	return;
  8023dd:	90                   	nop
}
  8023de:	c9                   	leave  
  8023df:	c3                   	ret    

008023e0 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8023e0:	55                   	push   %ebp
  8023e1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8023e3:	6a 00                	push   $0x0
  8023e5:	6a 00                	push   $0x0
  8023e7:	6a 00                	push   $0x0
  8023e9:	ff 75 0c             	pushl  0xc(%ebp)
  8023ec:	ff 75 08             	pushl  0x8(%ebp)
  8023ef:	6a 34                	push   $0x34
  8023f1:	e8 93 fa ff ff       	call   801e89 <syscall>
  8023f6:	83 c4 18             	add    $0x18,%esp
	return ;
  8023f9:	90                   	nop
}
  8023fa:	c9                   	leave  
  8023fb:	c3                   	ret    

008023fc <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8023fc:	55                   	push   %ebp
  8023fd:	89 e5                	mov    %esp,%ebp
  8023ff:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802402:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802409:	eb 36                	jmp    802441 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80240b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80240e:	c1 e0 04             	shl    $0x4,%eax
  802411:	05 60 40 80 00       	add    $0x804060,%eax
  802416:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80241c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80241f:	c1 e0 04             	shl    $0x4,%eax
  802422:	05 64 40 80 00       	add    $0x804064,%eax
  802427:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80242d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802430:	c1 e0 04             	shl    $0x4,%eax
  802433:	05 6c 40 80 00       	add    $0x80406c,%eax
  802438:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80243e:	ff 45 fc             	incl   -0x4(%ebp)
  802441:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802445:	7e c4                	jle    80240b <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802447:	90                   	nop
  802448:	c9                   	leave  
  802449:	c3                   	ret    

0080244a <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80244a:	55                   	push   %ebp
  80244b:	89 e5                	mov    %esp,%ebp
  80244d:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802450:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802457:	eb 24                	jmp    80247d <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802459:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80245c:	c1 e0 04             	shl    $0x4,%eax
  80245f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802464:	8b 00                	mov    (%eax),%eax
  802466:	83 ec 04             	sub    $0x4,%esp
  802469:	50                   	push   %eax
  80246a:	ff 75 f4             	pushl  -0xc(%ebp)
  80246d:	68 5c 3a 80 00       	push   $0x803a5c
  802472:	e8 9b e0 ff ff       	call   800512 <cprintf>
  802477:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80247a:	ff 45 f4             	incl   -0xc(%ebp)
  80247d:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802481:	7e d6                	jle    802459 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802483:	90                   	nop
  802484:	c9                   	leave  
  802485:	c3                   	ret    

00802486 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802486:	55                   	push   %ebp
  802487:	89 e5                	mov    %esp,%ebp
  802489:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80248c:	8b 45 08             	mov    0x8(%ebp),%eax
  80248f:	83 e8 0a             	sub    $0xa,%eax
  802492:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802495:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802498:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80249b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80249e:	8a 00                	mov    (%eax),%al
  8024a0:	0f b6 c0             	movzbl %al,%eax
  8024a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8024a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024a9:	ba 01 00 00 00       	mov    $0x1,%edx
  8024ae:	88 c1                	mov    %al,%cl
  8024b0:	d3 e2                	shl    %cl,%edx
  8024b2:	89 d0                	mov    %edx,%eax

}
  8024b4:	c9                   	leave  
  8024b5:	c3                   	ret    

008024b6 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8024b6:	55                   	push   %ebp
  8024b7:	89 e5                	mov    %esp,%ebp
  8024b9:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8024bc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8024c0:	75 0a                	jne    8024cc <alloc_block+0x16>
  8024c2:	b8 00 00 00 00       	mov    $0x0,%eax
  8024c7:	e9 9e 04 00 00       	jmp    80296a <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8024cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8024cf:	83 c0 0a             	add    $0xa,%eax
  8024d2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8024d5:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8024dc:	eb 1e                	jmp    8024fc <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8024de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024e1:	ba 01 00 00 00       	mov    $0x1,%edx
  8024e6:	88 c1                	mov    %al,%cl
  8024e8:	d3 e2                	shl    %cl,%edx
  8024ea:	89 d0                	mov    %edx,%eax
  8024ec:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8024ef:	72 08                	jb     8024f9 <alloc_block+0x43>
			level=i;
  8024f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024f4:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8024f7:	eb 09                	jmp    802502 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8024f9:	ff 45 f0             	incl   -0x10(%ebp)
  8024fc:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802500:	7e dc                	jle    8024de <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802502:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802509:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80250c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80250f:	eb 23                	jmp    802534 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802511:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802514:	c1 e0 04             	shl    $0x4,%eax
  802517:	05 6c 40 80 00       	add    $0x80406c,%eax
  80251c:	8b 00                	mov    (%eax),%eax
  80251e:	85 c0                	test   %eax,%eax
  802520:	74 0f                	je     802531 <alloc_block+0x7b>
			found = 1;
  802522:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802529:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80252c:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80252f:	eb 09                	jmp    80253a <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802531:	ff 45 e4             	incl   -0x1c(%ebp)
  802534:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802538:	7e d7                	jle    802511 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80253a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80253e:	0f 85 4e 03 00 00    	jne    802892 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802544:	e8 46 f2 ff ff       	call   80178f <create_buddy_space>
  802549:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80254c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802550:	75 0a                	jne    80255c <alloc_block+0xa6>
  802552:	b8 00 00 00 00       	mov    $0x0,%eax
  802557:	e9 0e 04 00 00       	jmp    80296a <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80255c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80255f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802562:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802565:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802568:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80256b:	05 00 08 00 00       	add    $0x800,%eax
  802570:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802573:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802576:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802579:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80257c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802580:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802583:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802586:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802589:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80258d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802590:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802593:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802597:	75 14                	jne    8025ad <alloc_block+0xf7>
  802599:	83 ec 04             	sub    $0x4,%esp
  80259c:	68 6c 3a 80 00       	push   $0x803a6c
  8025a1:	6a 5a                	push   $0x5a
  8025a3:	68 8f 3a 80 00       	push   $0x803a8f
  8025a8:	e8 e8 09 00 00       	call   802f95 <_panic>
  8025ad:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8025b3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025b6:	89 50 02             	mov    %edx,0x2(%eax)
  8025b9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025bc:	8b 40 02             	mov    0x2(%eax),%eax
  8025bf:	85 c0                	test   %eax,%eax
  8025c1:	74 0d                	je     8025d0 <alloc_block+0x11a>
  8025c3:	a1 10 41 80 00       	mov    0x804110,%eax
  8025c8:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8025cb:	89 50 06             	mov    %edx,0x6(%eax)
  8025ce:	eb 08                	jmp    8025d8 <alloc_block+0x122>
  8025d0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025d3:	a3 14 41 80 00       	mov    %eax,0x804114
  8025d8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025db:	a3 10 41 80 00       	mov    %eax,0x804110
  8025e0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025e3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025ea:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8025ef:	40                   	inc    %eax
  8025f0:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8025f5:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8025f9:	75 14                	jne    80260f <alloc_block+0x159>
  8025fb:	83 ec 04             	sub    $0x4,%esp
  8025fe:	68 6c 3a 80 00       	push   $0x803a6c
  802603:	6a 5b                	push   $0x5b
  802605:	68 8f 3a 80 00       	push   $0x803a8f
  80260a:	e8 86 09 00 00       	call   802f95 <_panic>
  80260f:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802615:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802618:	89 50 02             	mov    %edx,0x2(%eax)
  80261b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80261e:	8b 40 02             	mov    0x2(%eax),%eax
  802621:	85 c0                	test   %eax,%eax
  802623:	74 0d                	je     802632 <alloc_block+0x17c>
  802625:	a1 10 41 80 00       	mov    0x804110,%eax
  80262a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80262d:	89 50 06             	mov    %edx,0x6(%eax)
  802630:	eb 08                	jmp    80263a <alloc_block+0x184>
  802632:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802635:	a3 14 41 80 00       	mov    %eax,0x804114
  80263a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80263d:	a3 10 41 80 00       	mov    %eax,0x804110
  802642:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802645:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80264c:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802651:	40                   	inc    %eax
  802652:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802657:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80265e:	e9 2f 02 00 00       	jmp    802892 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802663:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802666:	c1 e0 04             	shl    $0x4,%eax
  802669:	05 60 40 80 00       	add    $0x804060,%eax
  80266e:	8b 00                	mov    (%eax),%eax
  802670:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802673:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802677:	75 14                	jne    80268d <alloc_block+0x1d7>
  802679:	83 ec 04             	sub    $0x4,%esp
  80267c:	68 a7 3a 80 00       	push   $0x803aa7
  802681:	6a 62                	push   $0x62
  802683:	68 8f 3a 80 00       	push   $0x803a8f
  802688:	e8 08 09 00 00       	call   802f95 <_panic>
  80268d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802690:	8b 40 02             	mov    0x2(%eax),%eax
  802693:	85 c0                	test   %eax,%eax
  802695:	74 11                	je     8026a8 <alloc_block+0x1f2>
  802697:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80269a:	8b 40 02             	mov    0x2(%eax),%eax
  80269d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8026a0:	8b 52 06             	mov    0x6(%edx),%edx
  8026a3:	89 50 06             	mov    %edx,0x6(%eax)
  8026a6:	eb 14                	jmp    8026bc <alloc_block+0x206>
  8026a8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026ab:	8b 40 06             	mov    0x6(%eax),%eax
  8026ae:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8026b1:	c1 e2 04             	shl    $0x4,%edx
  8026b4:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8026ba:	89 02                	mov    %eax,(%edx)
  8026bc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026bf:	8b 40 06             	mov    0x6(%eax),%eax
  8026c2:	85 c0                	test   %eax,%eax
  8026c4:	74 11                	je     8026d7 <alloc_block+0x221>
  8026c6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026c9:	8b 40 06             	mov    0x6(%eax),%eax
  8026cc:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8026cf:	8b 52 02             	mov    0x2(%edx),%edx
  8026d2:	89 50 02             	mov    %edx,0x2(%eax)
  8026d5:	eb 14                	jmp    8026eb <alloc_block+0x235>
  8026d7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026da:	8b 40 02             	mov    0x2(%eax),%eax
  8026dd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8026e0:	c1 e2 04             	shl    $0x4,%edx
  8026e3:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8026e9:	89 02                	mov    %eax,(%edx)
  8026eb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026ee:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026f5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026f8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802702:	c1 e0 04             	shl    $0x4,%eax
  802705:	05 6c 40 80 00       	add    $0x80406c,%eax
  80270a:	8b 00                	mov    (%eax),%eax
  80270c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80270f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802712:	c1 e0 04             	shl    $0x4,%eax
  802715:	05 6c 40 80 00       	add    $0x80406c,%eax
  80271a:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80271c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80271f:	48                   	dec    %eax
  802720:	ba 01 00 00 00       	mov    $0x1,%edx
  802725:	88 c1                	mov    %al,%cl
  802727:	d3 e2                	shl    %cl,%edx
  802729:	89 d0                	mov    %edx,%eax
  80272b:	89 c2                	mov    %eax,%edx
  80272d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802730:	31 d0                	xor    %edx,%eax
  802732:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802735:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802738:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80273b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80273e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802741:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802744:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802746:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802749:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80274d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802750:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802754:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802757:	8d 50 ff             	lea    -0x1(%eax),%edx
  80275a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80275d:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80275f:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802763:	75 14                	jne    802779 <alloc_block+0x2c3>
  802765:	83 ec 04             	sub    $0x4,%esp
  802768:	68 6c 3a 80 00       	push   $0x803a6c
  80276d:	6a 69                	push   $0x69
  80276f:	68 8f 3a 80 00       	push   $0x803a8f
  802774:	e8 1c 08 00 00       	call   802f95 <_panic>
  802779:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277c:	48                   	dec    %eax
  80277d:	c1 e0 04             	shl    $0x4,%eax
  802780:	05 60 40 80 00       	add    $0x804060,%eax
  802785:	8b 10                	mov    (%eax),%edx
  802787:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80278a:	89 50 02             	mov    %edx,0x2(%eax)
  80278d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802790:	8b 40 02             	mov    0x2(%eax),%eax
  802793:	85 c0                	test   %eax,%eax
  802795:	74 16                	je     8027ad <alloc_block+0x2f7>
  802797:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80279a:	48                   	dec    %eax
  80279b:	c1 e0 04             	shl    $0x4,%eax
  80279e:	05 60 40 80 00       	add    $0x804060,%eax
  8027a3:	8b 00                	mov    (%eax),%eax
  8027a5:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8027a8:	89 50 06             	mov    %edx,0x6(%eax)
  8027ab:	eb 12                	jmp    8027bf <alloc_block+0x309>
  8027ad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027b0:	48                   	dec    %eax
  8027b1:	c1 e0 04             	shl    $0x4,%eax
  8027b4:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8027ba:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027bd:	89 02                	mov    %eax,(%edx)
  8027bf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027c2:	48                   	dec    %eax
  8027c3:	c1 e0 04             	shl    $0x4,%eax
  8027c6:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8027cc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027cf:	89 02                	mov    %eax,(%edx)
  8027d1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027d4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027de:	48                   	dec    %eax
  8027df:	89 c2                	mov    %eax,%edx
  8027e1:	c1 e2 04             	shl    $0x4,%edx
  8027e4:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8027ea:	8b 12                	mov    (%edx),%edx
  8027ec:	42                   	inc    %edx
  8027ed:	c1 e0 04             	shl    $0x4,%eax
  8027f0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027f5:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8027f7:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8027fb:	75 14                	jne    802811 <alloc_block+0x35b>
  8027fd:	83 ec 04             	sub    $0x4,%esp
  802800:	68 6c 3a 80 00       	push   $0x803a6c
  802805:	6a 6a                	push   $0x6a
  802807:	68 8f 3a 80 00       	push   $0x803a8f
  80280c:	e8 84 07 00 00       	call   802f95 <_panic>
  802811:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802814:	48                   	dec    %eax
  802815:	c1 e0 04             	shl    $0x4,%eax
  802818:	05 60 40 80 00       	add    $0x804060,%eax
  80281d:	8b 10                	mov    (%eax),%edx
  80281f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802822:	89 50 02             	mov    %edx,0x2(%eax)
  802825:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802828:	8b 40 02             	mov    0x2(%eax),%eax
  80282b:	85 c0                	test   %eax,%eax
  80282d:	74 16                	je     802845 <alloc_block+0x38f>
  80282f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802832:	48                   	dec    %eax
  802833:	c1 e0 04             	shl    $0x4,%eax
  802836:	05 60 40 80 00       	add    $0x804060,%eax
  80283b:	8b 00                	mov    (%eax),%eax
  80283d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802840:	89 50 06             	mov    %edx,0x6(%eax)
  802843:	eb 12                	jmp    802857 <alloc_block+0x3a1>
  802845:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802848:	48                   	dec    %eax
  802849:	c1 e0 04             	shl    $0x4,%eax
  80284c:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802852:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802855:	89 02                	mov    %eax,(%edx)
  802857:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80285a:	48                   	dec    %eax
  80285b:	c1 e0 04             	shl    $0x4,%eax
  80285e:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802864:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802867:	89 02                	mov    %eax,(%edx)
  802869:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80286c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802873:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802876:	48                   	dec    %eax
  802877:	89 c2                	mov    %eax,%edx
  802879:	c1 e2 04             	shl    $0x4,%edx
  80287c:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802882:	8b 12                	mov    (%edx),%edx
  802884:	42                   	inc    %edx
  802885:	c1 e0 04             	shl    $0x4,%eax
  802888:	05 6c 40 80 00       	add    $0x80406c,%eax
  80288d:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80288f:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802892:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802895:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802898:	0f 87 c5 fd ff ff    	ja     802663 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80289e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a1:	c1 e0 04             	shl    $0x4,%eax
  8028a4:	05 60 40 80 00       	add    $0x804060,%eax
  8028a9:	8b 00                	mov    (%eax),%eax
  8028ab:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8028ae:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8028b2:	75 14                	jne    8028c8 <alloc_block+0x412>
  8028b4:	83 ec 04             	sub    $0x4,%esp
  8028b7:	68 a7 3a 80 00       	push   $0x803aa7
  8028bc:	6a 6e                	push   $0x6e
  8028be:	68 8f 3a 80 00       	push   $0x803a8f
  8028c3:	e8 cd 06 00 00       	call   802f95 <_panic>
  8028c8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028cb:	8b 40 02             	mov    0x2(%eax),%eax
  8028ce:	85 c0                	test   %eax,%eax
  8028d0:	74 11                	je     8028e3 <alloc_block+0x42d>
  8028d2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028d5:	8b 40 02             	mov    0x2(%eax),%eax
  8028d8:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8028db:	8b 52 06             	mov    0x6(%edx),%edx
  8028de:	89 50 06             	mov    %edx,0x6(%eax)
  8028e1:	eb 14                	jmp    8028f7 <alloc_block+0x441>
  8028e3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028e6:	8b 40 06             	mov    0x6(%eax),%eax
  8028e9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028ec:	c1 e2 04             	shl    $0x4,%edx
  8028ef:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8028f5:	89 02                	mov    %eax,(%edx)
  8028f7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028fa:	8b 40 06             	mov    0x6(%eax),%eax
  8028fd:	85 c0                	test   %eax,%eax
  8028ff:	74 11                	je     802912 <alloc_block+0x45c>
  802901:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802904:	8b 40 06             	mov    0x6(%eax),%eax
  802907:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80290a:	8b 52 02             	mov    0x2(%edx),%edx
  80290d:	89 50 02             	mov    %edx,0x2(%eax)
  802910:	eb 14                	jmp    802926 <alloc_block+0x470>
  802912:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802915:	8b 40 02             	mov    0x2(%eax),%eax
  802918:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80291b:	c1 e2 04             	shl    $0x4,%edx
  80291e:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802924:	89 02                	mov    %eax,(%edx)
  802926:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802929:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802930:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802933:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80293a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80293d:	c1 e0 04             	shl    $0x4,%eax
  802940:	05 6c 40 80 00       	add    $0x80406c,%eax
  802945:	8b 00                	mov    (%eax),%eax
  802947:	8d 50 ff             	lea    -0x1(%eax),%edx
  80294a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80294d:	c1 e0 04             	shl    $0x4,%eax
  802950:	05 6c 40 80 00       	add    $0x80406c,%eax
  802955:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802957:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80295a:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80295e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802961:	83 c0 0a             	add    $0xa,%eax
  802964:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802967:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80296a:	c9                   	leave  
  80296b:	c3                   	ret    

0080296c <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80296c:	55                   	push   %ebp
  80296d:	89 e5                	mov    %esp,%ebp
  80296f:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802972:	8b 45 08             	mov    0x8(%ebp),%eax
  802975:	83 e8 0a             	sub    $0xa,%eax
  802978:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80297b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80297e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802981:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802984:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802988:	e9 1a 01 00 00       	jmp    802aa7 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80298d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802990:	83 c0 0a             	add    $0xa,%eax
  802993:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802996:	ff 75 ec             	pushl  -0x14(%ebp)
  802999:	e8 e8 fa ff ff       	call   802486 <get_block_size>
  80299e:	83 c4 04             	add    $0x4,%esp
  8029a1:	33 45 f4             	xor    -0xc(%ebp),%eax
  8029a4:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8029a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029aa:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8029ad:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029b0:	8a 40 01             	mov    0x1(%eax),%al
  8029b3:	3c 01                	cmp    $0x1,%al
  8029b5:	0f 85 f9 00 00 00    	jne    802ab4 <free_block+0x148>
  8029bb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029be:	8a 10                	mov    (%eax),%dl
  8029c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029c3:	8a 00                	mov    (%eax),%al
  8029c5:	38 c2                	cmp    %al,%dl
  8029c7:	0f 85 e7 00 00 00    	jne    802ab4 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8029cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029d0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8029d3:	73 06                	jae    8029db <free_block+0x6f>
  8029d5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8029db:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029df:	75 17                	jne    8029f8 <free_block+0x8c>
  8029e1:	83 ec 04             	sub    $0x4,%esp
  8029e4:	68 a7 3a 80 00       	push   $0x803aa7
  8029e9:	68 83 00 00 00       	push   $0x83
  8029ee:	68 8f 3a 80 00       	push   $0x803a8f
  8029f3:	e8 9d 05 00 00       	call   802f95 <_panic>
  8029f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029fb:	8b 40 02             	mov    0x2(%eax),%eax
  8029fe:	85 c0                	test   %eax,%eax
  802a00:	74 11                	je     802a13 <free_block+0xa7>
  802a02:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a05:	8b 40 02             	mov    0x2(%eax),%eax
  802a08:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a0b:	8b 52 06             	mov    0x6(%edx),%edx
  802a0e:	89 50 06             	mov    %edx,0x6(%eax)
  802a11:	eb 19                	jmp    802a2c <free_block+0xc0>
  802a13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a16:	8a 00                	mov    (%eax),%al
  802a18:	0f b6 d0             	movzbl %al,%edx
  802a1b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a1e:	8b 40 06             	mov    0x6(%eax),%eax
  802a21:	c1 e2 04             	shl    $0x4,%edx
  802a24:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802a2a:	89 02                	mov    %eax,(%edx)
  802a2c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a2f:	8b 40 06             	mov    0x6(%eax),%eax
  802a32:	85 c0                	test   %eax,%eax
  802a34:	74 11                	je     802a47 <free_block+0xdb>
  802a36:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a39:	8b 40 06             	mov    0x6(%eax),%eax
  802a3c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a3f:	8b 52 02             	mov    0x2(%edx),%edx
  802a42:	89 50 02             	mov    %edx,0x2(%eax)
  802a45:	eb 19                	jmp    802a60 <free_block+0xf4>
  802a47:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a4a:	8a 00                	mov    (%eax),%al
  802a4c:	0f b6 d0             	movzbl %al,%edx
  802a4f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a52:	8b 40 02             	mov    0x2(%eax),%eax
  802a55:	c1 e2 04             	shl    $0x4,%edx
  802a58:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802a5e:	89 02                	mov    %eax,(%edx)
  802a60:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a63:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a6a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a6d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a74:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a77:	8a 00                	mov    (%eax),%al
  802a79:	0f b6 c0             	movzbl %al,%eax
  802a7c:	89 c2                	mov    %eax,%edx
  802a7e:	c1 e2 04             	shl    $0x4,%edx
  802a81:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a87:	8b 12                	mov    (%edx),%edx
  802a89:	4a                   	dec    %edx
  802a8a:	c1 e0 04             	shl    $0x4,%eax
  802a8d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a92:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802a94:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a97:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802a9a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a9d:	8a 00                	mov    (%eax),%al
  802a9f:	8d 50 01             	lea    0x1(%eax),%edx
  802aa2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa5:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802aa7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aaa:	8a 00                	mov    (%eax),%al
  802aac:	3c 0b                	cmp    $0xb,%al
  802aae:	0f 86 d9 fe ff ff    	jbe    80298d <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802ab4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab7:	8a 00                	mov    (%eax),%al
  802ab9:	3c 0b                	cmp    $0xb,%al
  802abb:	76 1c                	jbe    802ad9 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802abd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ac0:	83 c0 0a             	add    $0xa,%eax
  802ac3:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802ac6:	83 ec 0c             	sub    $0xc,%esp
  802ac9:	ff 75 e0             	pushl  -0x20(%ebp)
  802acc:	e8 08 ed ff ff       	call   8017d9 <delete_buddy_space>
  802ad1:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802ad4:	e9 af 00 00 00       	jmp    802b88 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802ad9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802add:	75 17                	jne    802af6 <free_block+0x18a>
  802adf:	83 ec 04             	sub    $0x4,%esp
  802ae2:	68 6c 3a 80 00       	push   $0x803a6c
  802ae7:	68 8d 00 00 00       	push   $0x8d
  802aec:	68 8f 3a 80 00       	push   $0x803a8f
  802af1:	e8 9f 04 00 00       	call   802f95 <_panic>
  802af6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af9:	8a 00                	mov    (%eax),%al
  802afb:	0f b6 c0             	movzbl %al,%eax
  802afe:	c1 e0 04             	shl    $0x4,%eax
  802b01:	05 60 40 80 00       	add    $0x804060,%eax
  802b06:	8b 10                	mov    (%eax),%edx
  802b08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b0b:	89 50 02             	mov    %edx,0x2(%eax)
  802b0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b11:	8b 40 02             	mov    0x2(%eax),%eax
  802b14:	85 c0                	test   %eax,%eax
  802b16:	74 1a                	je     802b32 <free_block+0x1c6>
  802b18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b1b:	8a 00                	mov    (%eax),%al
  802b1d:	0f b6 c0             	movzbl %al,%eax
  802b20:	c1 e0 04             	shl    $0x4,%eax
  802b23:	05 60 40 80 00       	add    $0x804060,%eax
  802b28:	8b 00                	mov    (%eax),%eax
  802b2a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b2d:	89 50 06             	mov    %edx,0x6(%eax)
  802b30:	eb 16                	jmp    802b48 <free_block+0x1dc>
  802b32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b35:	8a 00                	mov    (%eax),%al
  802b37:	0f b6 c0             	movzbl %al,%eax
  802b3a:	c1 e0 04             	shl    $0x4,%eax
  802b3d:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b46:	89 02                	mov    %eax,(%edx)
  802b48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b4b:	8a 00                	mov    (%eax),%al
  802b4d:	0f b6 c0             	movzbl %al,%eax
  802b50:	c1 e0 04             	shl    $0x4,%eax
  802b53:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b5c:	89 02                	mov    %eax,(%edx)
  802b5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b61:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b6b:	8a 00                	mov    (%eax),%al
  802b6d:	0f b6 c0             	movzbl %al,%eax
  802b70:	89 c2                	mov    %eax,%edx
  802b72:	c1 e2 04             	shl    $0x4,%edx
  802b75:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b7b:	8b 12                	mov    (%edx),%edx
  802b7d:	42                   	inc    %edx
  802b7e:	c1 e0 04             	shl    $0x4,%eax
  802b81:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b86:	89 10                	mov    %edx,(%eax)
}
  802b88:	90                   	nop
  802b89:	c9                   	leave  
  802b8a:	c3                   	ret    

00802b8b <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802b8b:	55                   	push   %ebp
  802b8c:	89 e5                	mov    %esp,%ebp
  802b8e:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802b91:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b95:	75 13                	jne    802baa <realloc_block+0x1f>
  802b97:	83 ec 0c             	sub    $0xc,%esp
  802b9a:	ff 75 0c             	pushl  0xc(%ebp)
  802b9d:	e8 14 f9 ff ff       	call   8024b6 <alloc_block>
  802ba2:	83 c4 10             	add    $0x10,%esp
  802ba5:	e9 a7 03 00 00       	jmp    802f51 <realloc_block+0x3c6>
	if(newSize==0){
  802baa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802bae:	75 18                	jne    802bc8 <realloc_block+0x3d>
		free_block(va);
  802bb0:	83 ec 0c             	sub    $0xc,%esp
  802bb3:	ff 75 08             	pushl  0x8(%ebp)
  802bb6:	e8 b1 fd ff ff       	call   80296c <free_block>
  802bbb:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802bbe:	b8 00 00 00 00       	mov    $0x0,%eax
  802bc3:	e9 89 03 00 00       	jmp    802f51 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802bc8:	8b 45 08             	mov    0x8(%ebp),%eax
  802bcb:	83 e8 0a             	sub    $0xa,%eax
  802bce:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802bd1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bd4:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802bd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bda:	83 c0 0a             	add    $0xa,%eax
  802bdd:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802be0:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802be7:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802bee:	eb 1e                	jmp    802c0e <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802bf0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bf3:	ba 01 00 00 00       	mov    $0x1,%edx
  802bf8:	88 c1                	mov    %al,%cl
  802bfa:	d3 e2                	shl    %cl,%edx
  802bfc:	89 d0                	mov    %edx,%eax
  802bfe:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802c01:	72 08                	jb     802c0b <realloc_block+0x80>
			needed_level=i;
  802c03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c06:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802c09:	eb 09                	jmp    802c14 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802c0b:	ff 45 f0             	incl   -0x10(%ebp)
  802c0e:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c12:	7e dc                	jle    802bf0 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802c14:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802c18:	75 0a                	jne    802c24 <realloc_block+0x99>
  802c1a:	b8 00 00 00 00       	mov    $0x0,%eax
  802c1f:	e9 2d 03 00 00       	jmp    802f51 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802c24:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c27:	8a 00                	mov    (%eax),%al
  802c29:	0f b6 c0             	movzbl %al,%eax
  802c2c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c2f:	0f 8c 0b 01 00 00    	jl     802d40 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802c35:	e9 ed 00 00 00       	jmp    802d27 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802c3a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c3d:	8a 00                	mov    (%eax),%al
  802c3f:	0f b6 c0             	movzbl %al,%eax
  802c42:	48                   	dec    %eax
  802c43:	ba 01 00 00 00       	mov    $0x1,%edx
  802c48:	88 c1                	mov    %al,%cl
  802c4a:	d3 e2                	shl    %cl,%edx
  802c4c:	89 d0                	mov    %edx,%eax
  802c4e:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802c51:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802c54:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c57:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802c5a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c5d:	8a 00                	mov    (%eax),%al
  802c5f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c62:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c65:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802c67:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c6a:	8a 10                	mov    (%eax),%dl
  802c6c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c6f:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802c71:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c74:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802c78:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c7c:	75 17                	jne    802c95 <realloc_block+0x10a>
  802c7e:	83 ec 04             	sub    $0x4,%esp
  802c81:	68 6c 3a 80 00       	push   $0x803a6c
  802c86:	68 b4 00 00 00       	push   $0xb4
  802c8b:	68 8f 3a 80 00       	push   $0x803a8f
  802c90:	e8 00 03 00 00       	call   802f95 <_panic>
  802c95:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c98:	8a 00                	mov    (%eax),%al
  802c9a:	0f b6 c0             	movzbl %al,%eax
  802c9d:	c1 e0 04             	shl    $0x4,%eax
  802ca0:	05 60 40 80 00       	add    $0x804060,%eax
  802ca5:	8b 10                	mov    (%eax),%edx
  802ca7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802caa:	89 50 02             	mov    %edx,0x2(%eax)
  802cad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cb0:	8b 40 02             	mov    0x2(%eax),%eax
  802cb3:	85 c0                	test   %eax,%eax
  802cb5:	74 1a                	je     802cd1 <realloc_block+0x146>
  802cb7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cba:	8a 00                	mov    (%eax),%al
  802cbc:	0f b6 c0             	movzbl %al,%eax
  802cbf:	c1 e0 04             	shl    $0x4,%eax
  802cc2:	05 60 40 80 00       	add    $0x804060,%eax
  802cc7:	8b 00                	mov    (%eax),%eax
  802cc9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ccc:	89 50 06             	mov    %edx,0x6(%eax)
  802ccf:	eb 16                	jmp    802ce7 <realloc_block+0x15c>
  802cd1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cd4:	8a 00                	mov    (%eax),%al
  802cd6:	0f b6 c0             	movzbl %al,%eax
  802cd9:	c1 e0 04             	shl    $0x4,%eax
  802cdc:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802ce2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ce5:	89 02                	mov    %eax,(%edx)
  802ce7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cea:	8a 00                	mov    (%eax),%al
  802cec:	0f b6 c0             	movzbl %al,%eax
  802cef:	c1 e0 04             	shl    $0x4,%eax
  802cf2:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802cf8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cfb:	89 02                	mov    %eax,(%edx)
  802cfd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d00:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d07:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d0a:	8a 00                	mov    (%eax),%al
  802d0c:	0f b6 c0             	movzbl %al,%eax
  802d0f:	89 c2                	mov    %eax,%edx
  802d11:	c1 e2 04             	shl    $0x4,%edx
  802d14:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d1a:	8b 12                	mov    (%edx),%edx
  802d1c:	42                   	inc    %edx
  802d1d:	c1 e0 04             	shl    $0x4,%eax
  802d20:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d25:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802d27:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d2a:	8a 00                	mov    (%eax),%al
  802d2c:	0f b6 c0             	movzbl %al,%eax
  802d2f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d32:	0f 8f 02 ff ff ff    	jg     802c3a <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802d38:	8b 45 08             	mov    0x8(%ebp),%eax
  802d3b:	e9 11 02 00 00       	jmp    802f51 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802d40:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d43:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802d46:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d49:	8a 00                	mov    (%eax),%al
  802d4b:	0f b6 c0             	movzbl %al,%eax
  802d4e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802d51:	eb 42                	jmp    802d95 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d53:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d56:	ba 01 00 00 00       	mov    $0x1,%edx
  802d5b:	88 c1                	mov    %al,%cl
  802d5d:	d3 e2                	shl    %cl,%edx
  802d5f:	89 d0                	mov    %edx,%eax
  802d61:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d64:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d67:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d6a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802d6d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d70:	8a 40 01             	mov    0x1(%eax),%al
  802d73:	3c 01                	cmp    $0x1,%al
  802d75:	75 26                	jne    802d9d <realloc_block+0x212>
  802d77:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d7a:	8a 00                	mov    (%eax),%al
  802d7c:	0f b6 c0             	movzbl %al,%eax
  802d7f:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802d82:	75 19                	jne    802d9d <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802d84:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d87:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d8a:	73 06                	jae    802d92 <realloc_block+0x207>
  802d8c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d8f:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d92:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802d95:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d98:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d9b:	7c b6                	jl     802d53 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802d9d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802da0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802da3:	0f 85 56 01 00 00    	jne    802eff <realloc_block+0x374>
		check_address=address;
  802da9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dac:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802daf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802db2:	8a 00                	mov    (%eax),%al
  802db4:	0f b6 c0             	movzbl %al,%eax
  802db7:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802dba:	e9 e4 00 00 00       	jmp    802ea3 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802dbf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802dc2:	ba 01 00 00 00       	mov    $0x1,%edx
  802dc7:	88 c1                	mov    %al,%cl
  802dc9:	d3 e2                	shl    %cl,%edx
  802dcb:	89 d0                	mov    %edx,%eax
  802dcd:	33 45 ec             	xor    -0x14(%ebp),%eax
  802dd0:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802dd3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd6:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802dd9:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802ddd:	75 17                	jne    802df6 <realloc_block+0x26b>
  802ddf:	83 ec 04             	sub    $0x4,%esp
  802de2:	68 a7 3a 80 00       	push   $0x803aa7
  802de7:	68 ca 00 00 00       	push   $0xca
  802dec:	68 8f 3a 80 00       	push   $0x803a8f
  802df1:	e8 9f 01 00 00       	call   802f95 <_panic>
  802df6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802df9:	8b 40 02             	mov    0x2(%eax),%eax
  802dfc:	85 c0                	test   %eax,%eax
  802dfe:	74 11                	je     802e11 <realloc_block+0x286>
  802e00:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e03:	8b 40 02             	mov    0x2(%eax),%eax
  802e06:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e09:	8b 52 06             	mov    0x6(%edx),%edx
  802e0c:	89 50 06             	mov    %edx,0x6(%eax)
  802e0f:	eb 19                	jmp    802e2a <realloc_block+0x29f>
  802e11:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e14:	8a 00                	mov    (%eax),%al
  802e16:	0f b6 d0             	movzbl %al,%edx
  802e19:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e1c:	8b 40 06             	mov    0x6(%eax),%eax
  802e1f:	c1 e2 04             	shl    $0x4,%edx
  802e22:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802e28:	89 02                	mov    %eax,(%edx)
  802e2a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e2d:	8b 40 06             	mov    0x6(%eax),%eax
  802e30:	85 c0                	test   %eax,%eax
  802e32:	74 11                	je     802e45 <realloc_block+0x2ba>
  802e34:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e37:	8b 40 06             	mov    0x6(%eax),%eax
  802e3a:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e3d:	8b 52 02             	mov    0x2(%edx),%edx
  802e40:	89 50 02             	mov    %edx,0x2(%eax)
  802e43:	eb 19                	jmp    802e5e <realloc_block+0x2d3>
  802e45:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e48:	8a 00                	mov    (%eax),%al
  802e4a:	0f b6 d0             	movzbl %al,%edx
  802e4d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e50:	8b 40 02             	mov    0x2(%eax),%eax
  802e53:	c1 e2 04             	shl    $0x4,%edx
  802e56:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802e5c:	89 02                	mov    %eax,(%edx)
  802e5e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e61:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e68:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e6b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e72:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e75:	8a 00                	mov    (%eax),%al
  802e77:	0f b6 c0             	movzbl %al,%eax
  802e7a:	89 c2                	mov    %eax,%edx
  802e7c:	c1 e2 04             	shl    $0x4,%edx
  802e7f:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802e85:	8b 12                	mov    (%edx),%edx
  802e87:	4a                   	dec    %edx
  802e88:	c1 e0 04             	shl    $0x4,%eax
  802e8b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e90:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802e92:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e95:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e98:	73 06                	jae    802ea0 <realloc_block+0x315>
  802e9a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e9d:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802ea0:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802ea3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ea6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ea9:	0f 8c 10 ff ff ff    	jl     802dbf <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802eaf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eb2:	83 c0 0a             	add    $0xa,%eax
  802eb5:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802eb8:	8b 45 08             	mov    0x8(%ebp),%eax
  802ebb:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802ebe:	74 23                	je     802ee3 <realloc_block+0x358>
  802ec0:	83 ec 0c             	sub    $0xc,%esp
  802ec3:	ff 75 08             	pushl  0x8(%ebp)
  802ec6:	e8 bb f5 ff ff       	call   802486 <get_block_size>
  802ecb:	83 c4 10             	add    $0x10,%esp
  802ece:	83 e8 0a             	sub    $0xa,%eax
  802ed1:	83 ec 04             	sub    $0x4,%esp
  802ed4:	50                   	push   %eax
  802ed5:	ff 75 08             	pushl  0x8(%ebp)
  802ed8:	ff 75 c0             	pushl  -0x40(%ebp)
  802edb:	e8 1c e2 ff ff       	call   8010fc <memmove>
  802ee0:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802ee3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ee6:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802ee9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eec:	88 c2                	mov    %al,%dl
  802eee:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ef1:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802ef3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ef6:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802efa:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802efd:	eb 52                	jmp    802f51 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802eff:	83 ec 0c             	sub    $0xc,%esp
  802f02:	ff 75 0c             	pushl  0xc(%ebp)
  802f05:	e8 ac f5 ff ff       	call   8024b6 <alloc_block>
  802f0a:	83 c4 10             	add    $0x10,%esp
  802f0d:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802f10:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802f14:	74 36                	je     802f4c <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802f16:	83 ec 0c             	sub    $0xc,%esp
  802f19:	ff 75 08             	pushl  0x8(%ebp)
  802f1c:	e8 65 f5 ff ff       	call   802486 <get_block_size>
  802f21:	83 c4 10             	add    $0x10,%esp
  802f24:	83 e8 0a             	sub    $0xa,%eax
  802f27:	83 ec 04             	sub    $0x4,%esp
  802f2a:	50                   	push   %eax
  802f2b:	ff 75 08             	pushl  0x8(%ebp)
  802f2e:	ff 75 b8             	pushl  -0x48(%ebp)
  802f31:	e8 4e e1 ff ff       	call   801084 <memcpy>
  802f36:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802f39:	83 ec 0c             	sub    $0xc,%esp
  802f3c:	ff 75 08             	pushl  0x8(%ebp)
  802f3f:	e8 28 fa ff ff       	call   80296c <free_block>
  802f44:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802f47:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802f4a:	eb 05                	jmp    802f51 <realloc_block+0x3c6>
	}
	return NULL;
  802f4c:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802f51:	c9                   	leave  
  802f52:	c3                   	ret    

00802f53 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802f53:	55                   	push   %ebp
  802f54:	89 e5                	mov    %esp,%ebp
  802f56:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  802f59:	8b 45 08             	mov    0x8(%ebp),%eax
  802f5c:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802f5f:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802f63:	83 ec 0c             	sub    $0xc,%esp
  802f66:	50                   	push   %eax
  802f67:	e8 d4 f0 ff ff       	call   802040 <sys_cputc>
  802f6c:	83 c4 10             	add    $0x10,%esp
}
  802f6f:	90                   	nop
  802f70:	c9                   	leave  
  802f71:	c3                   	ret    

00802f72 <getchar>:


int
getchar(void)
{
  802f72:	55                   	push   %ebp
  802f73:	89 e5                	mov    %esp,%ebp
  802f75:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  802f78:	e8 62 ef ff ff       	call   801edf <sys_cgetc>
  802f7d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f80:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802f84:	74 f2                	je     802f78 <getchar+0x6>
	return c;
  802f86:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802f89:	c9                   	leave  
  802f8a:	c3                   	ret    

00802f8b <iscons>:

int iscons(int fdnum)
{
  802f8b:	55                   	push   %ebp
  802f8c:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  802f8e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802f93:	5d                   	pop    %ebp
  802f94:	c3                   	ret    

00802f95 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802f95:	55                   	push   %ebp
  802f96:	89 e5                	mov    %esp,%ebp
  802f98:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802f9b:	8d 45 10             	lea    0x10(%ebp),%eax
  802f9e:	83 c0 04             	add    $0x4,%eax
  802fa1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802fa4:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  802fa9:	85 c0                	test   %eax,%eax
  802fab:	74 16                	je     802fc3 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802fad:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  802fb2:	83 ec 08             	sub    $0x8,%esp
  802fb5:	50                   	push   %eax
  802fb6:	68 c8 3a 80 00       	push   $0x803ac8
  802fbb:	e8 52 d5 ff ff       	call   800512 <cprintf>
  802fc0:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802fc3:	a1 04 40 80 00       	mov    0x804004,%eax
  802fc8:	83 ec 0c             	sub    $0xc,%esp
  802fcb:	ff 75 0c             	pushl  0xc(%ebp)
  802fce:	ff 75 08             	pushl  0x8(%ebp)
  802fd1:	50                   	push   %eax
  802fd2:	68 d0 3a 80 00       	push   $0x803ad0
  802fd7:	6a 74                	push   $0x74
  802fd9:	e8 61 d5 ff ff       	call   80053f <cprintf_colored>
  802fde:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802fe1:	8b 45 10             	mov    0x10(%ebp),%eax
  802fe4:	83 ec 08             	sub    $0x8,%esp
  802fe7:	ff 75 f4             	pushl  -0xc(%ebp)
  802fea:	50                   	push   %eax
  802feb:	e8 b3 d4 ff ff       	call   8004a3 <vcprintf>
  802ff0:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802ff3:	83 ec 08             	sub    $0x8,%esp
  802ff6:	6a 00                	push   $0x0
  802ff8:	68 f8 3a 80 00       	push   $0x803af8
  802ffd:	e8 a1 d4 ff ff       	call   8004a3 <vcprintf>
  803002:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  803005:	e8 1a d4 ff ff       	call   800424 <exit>

	// should not return here
	while (1) ;
  80300a:	eb fe                	jmp    80300a <_panic+0x75>

0080300c <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80300c:	55                   	push   %ebp
  80300d:	89 e5                	mov    %esp,%ebp
  80300f:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  803012:	a1 20 40 80 00       	mov    0x804020,%eax
  803017:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80301d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803020:	39 c2                	cmp    %eax,%edx
  803022:	74 14                	je     803038 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  803024:	83 ec 04             	sub    $0x4,%esp
  803027:	68 fc 3a 80 00       	push   $0x803afc
  80302c:	6a 26                	push   $0x26
  80302e:	68 48 3b 80 00       	push   $0x803b48
  803033:	e8 5d ff ff ff       	call   802f95 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  803038:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80303f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803046:	e9 c5 00 00 00       	jmp    803110 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80304b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80304e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803055:	8b 45 08             	mov    0x8(%ebp),%eax
  803058:	01 d0                	add    %edx,%eax
  80305a:	8b 00                	mov    (%eax),%eax
  80305c:	85 c0                	test   %eax,%eax
  80305e:	75 08                	jne    803068 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  803060:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803063:	e9 a5 00 00 00       	jmp    80310d <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  803068:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80306f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803076:	eb 69                	jmp    8030e1 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  803078:	a1 20 40 80 00       	mov    0x804020,%eax
  80307d:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803083:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803086:	89 d0                	mov    %edx,%eax
  803088:	01 c0                	add    %eax,%eax
  80308a:	01 d0                	add    %edx,%eax
  80308c:	c1 e0 03             	shl    $0x3,%eax
  80308f:	01 c8                	add    %ecx,%eax
  803091:	8a 40 04             	mov    0x4(%eax),%al
  803094:	84 c0                	test   %al,%al
  803096:	75 46                	jne    8030de <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803098:	a1 20 40 80 00       	mov    0x804020,%eax
  80309d:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8030a3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8030a6:	89 d0                	mov    %edx,%eax
  8030a8:	01 c0                	add    %eax,%eax
  8030aa:	01 d0                	add    %edx,%eax
  8030ac:	c1 e0 03             	shl    $0x3,%eax
  8030af:	01 c8                	add    %ecx,%eax
  8030b1:	8b 00                	mov    (%eax),%eax
  8030b3:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8030b6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030b9:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8030be:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8030c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c3:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8030ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8030cd:	01 c8                	add    %ecx,%eax
  8030cf:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8030d1:	39 c2                	cmp    %eax,%edx
  8030d3:	75 09                	jne    8030de <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8030d5:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8030dc:	eb 15                	jmp    8030f3 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030de:	ff 45 e8             	incl   -0x18(%ebp)
  8030e1:	a1 20 40 80 00       	mov    0x804020,%eax
  8030e6:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8030ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030ef:	39 c2                	cmp    %eax,%edx
  8030f1:	77 85                	ja     803078 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8030f3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8030f7:	75 14                	jne    80310d <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8030f9:	83 ec 04             	sub    $0x4,%esp
  8030fc:	68 54 3b 80 00       	push   $0x803b54
  803101:	6a 3a                	push   $0x3a
  803103:	68 48 3b 80 00       	push   $0x803b48
  803108:	e8 88 fe ff ff       	call   802f95 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80310d:	ff 45 f0             	incl   -0x10(%ebp)
  803110:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803113:	3b 45 0c             	cmp    0xc(%ebp),%eax
  803116:	0f 8c 2f ff ff ff    	jl     80304b <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80311c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803123:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80312a:	eb 26                	jmp    803152 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80312c:	a1 20 40 80 00       	mov    0x804020,%eax
  803131:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803137:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80313a:	89 d0                	mov    %edx,%eax
  80313c:	01 c0                	add    %eax,%eax
  80313e:	01 d0                	add    %edx,%eax
  803140:	c1 e0 03             	shl    $0x3,%eax
  803143:	01 c8                	add    %ecx,%eax
  803145:	8a 40 04             	mov    0x4(%eax),%al
  803148:	3c 01                	cmp    $0x1,%al
  80314a:	75 03                	jne    80314f <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80314c:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80314f:	ff 45 e0             	incl   -0x20(%ebp)
  803152:	a1 20 40 80 00       	mov    0x804020,%eax
  803157:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80315d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803160:	39 c2                	cmp    %eax,%edx
  803162:	77 c8                	ja     80312c <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803164:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803167:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80316a:	74 14                	je     803180 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80316c:	83 ec 04             	sub    $0x4,%esp
  80316f:	68 a8 3b 80 00       	push   $0x803ba8
  803174:	6a 44                	push   $0x44
  803176:	68 48 3b 80 00       	push   $0x803b48
  80317b:	e8 15 fe ff ff       	call   802f95 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803180:	90                   	nop
  803181:	c9                   	leave  
  803182:	c3                   	ret    
  803183:	90                   	nop

00803184 <__udivdi3>:
  803184:	55                   	push   %ebp
  803185:	57                   	push   %edi
  803186:	56                   	push   %esi
  803187:	53                   	push   %ebx
  803188:	83 ec 1c             	sub    $0x1c,%esp
  80318b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80318f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803193:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803197:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80319b:	89 ca                	mov    %ecx,%edx
  80319d:	89 f8                	mov    %edi,%eax
  80319f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8031a3:	85 f6                	test   %esi,%esi
  8031a5:	75 2d                	jne    8031d4 <__udivdi3+0x50>
  8031a7:	39 cf                	cmp    %ecx,%edi
  8031a9:	77 65                	ja     803210 <__udivdi3+0x8c>
  8031ab:	89 fd                	mov    %edi,%ebp
  8031ad:	85 ff                	test   %edi,%edi
  8031af:	75 0b                	jne    8031bc <__udivdi3+0x38>
  8031b1:	b8 01 00 00 00       	mov    $0x1,%eax
  8031b6:	31 d2                	xor    %edx,%edx
  8031b8:	f7 f7                	div    %edi
  8031ba:	89 c5                	mov    %eax,%ebp
  8031bc:	31 d2                	xor    %edx,%edx
  8031be:	89 c8                	mov    %ecx,%eax
  8031c0:	f7 f5                	div    %ebp
  8031c2:	89 c1                	mov    %eax,%ecx
  8031c4:	89 d8                	mov    %ebx,%eax
  8031c6:	f7 f5                	div    %ebp
  8031c8:	89 cf                	mov    %ecx,%edi
  8031ca:	89 fa                	mov    %edi,%edx
  8031cc:	83 c4 1c             	add    $0x1c,%esp
  8031cf:	5b                   	pop    %ebx
  8031d0:	5e                   	pop    %esi
  8031d1:	5f                   	pop    %edi
  8031d2:	5d                   	pop    %ebp
  8031d3:	c3                   	ret    
  8031d4:	39 ce                	cmp    %ecx,%esi
  8031d6:	77 28                	ja     803200 <__udivdi3+0x7c>
  8031d8:	0f bd fe             	bsr    %esi,%edi
  8031db:	83 f7 1f             	xor    $0x1f,%edi
  8031de:	75 40                	jne    803220 <__udivdi3+0x9c>
  8031e0:	39 ce                	cmp    %ecx,%esi
  8031e2:	72 0a                	jb     8031ee <__udivdi3+0x6a>
  8031e4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8031e8:	0f 87 9e 00 00 00    	ja     80328c <__udivdi3+0x108>
  8031ee:	b8 01 00 00 00       	mov    $0x1,%eax
  8031f3:	89 fa                	mov    %edi,%edx
  8031f5:	83 c4 1c             	add    $0x1c,%esp
  8031f8:	5b                   	pop    %ebx
  8031f9:	5e                   	pop    %esi
  8031fa:	5f                   	pop    %edi
  8031fb:	5d                   	pop    %ebp
  8031fc:	c3                   	ret    
  8031fd:	8d 76 00             	lea    0x0(%esi),%esi
  803200:	31 ff                	xor    %edi,%edi
  803202:	31 c0                	xor    %eax,%eax
  803204:	89 fa                	mov    %edi,%edx
  803206:	83 c4 1c             	add    $0x1c,%esp
  803209:	5b                   	pop    %ebx
  80320a:	5e                   	pop    %esi
  80320b:	5f                   	pop    %edi
  80320c:	5d                   	pop    %ebp
  80320d:	c3                   	ret    
  80320e:	66 90                	xchg   %ax,%ax
  803210:	89 d8                	mov    %ebx,%eax
  803212:	f7 f7                	div    %edi
  803214:	31 ff                	xor    %edi,%edi
  803216:	89 fa                	mov    %edi,%edx
  803218:	83 c4 1c             	add    $0x1c,%esp
  80321b:	5b                   	pop    %ebx
  80321c:	5e                   	pop    %esi
  80321d:	5f                   	pop    %edi
  80321e:	5d                   	pop    %ebp
  80321f:	c3                   	ret    
  803220:	bd 20 00 00 00       	mov    $0x20,%ebp
  803225:	89 eb                	mov    %ebp,%ebx
  803227:	29 fb                	sub    %edi,%ebx
  803229:	89 f9                	mov    %edi,%ecx
  80322b:	d3 e6                	shl    %cl,%esi
  80322d:	89 c5                	mov    %eax,%ebp
  80322f:	88 d9                	mov    %bl,%cl
  803231:	d3 ed                	shr    %cl,%ebp
  803233:	89 e9                	mov    %ebp,%ecx
  803235:	09 f1                	or     %esi,%ecx
  803237:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80323b:	89 f9                	mov    %edi,%ecx
  80323d:	d3 e0                	shl    %cl,%eax
  80323f:	89 c5                	mov    %eax,%ebp
  803241:	89 d6                	mov    %edx,%esi
  803243:	88 d9                	mov    %bl,%cl
  803245:	d3 ee                	shr    %cl,%esi
  803247:	89 f9                	mov    %edi,%ecx
  803249:	d3 e2                	shl    %cl,%edx
  80324b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80324f:	88 d9                	mov    %bl,%cl
  803251:	d3 e8                	shr    %cl,%eax
  803253:	09 c2                	or     %eax,%edx
  803255:	89 d0                	mov    %edx,%eax
  803257:	89 f2                	mov    %esi,%edx
  803259:	f7 74 24 0c          	divl   0xc(%esp)
  80325d:	89 d6                	mov    %edx,%esi
  80325f:	89 c3                	mov    %eax,%ebx
  803261:	f7 e5                	mul    %ebp
  803263:	39 d6                	cmp    %edx,%esi
  803265:	72 19                	jb     803280 <__udivdi3+0xfc>
  803267:	74 0b                	je     803274 <__udivdi3+0xf0>
  803269:	89 d8                	mov    %ebx,%eax
  80326b:	31 ff                	xor    %edi,%edi
  80326d:	e9 58 ff ff ff       	jmp    8031ca <__udivdi3+0x46>
  803272:	66 90                	xchg   %ax,%ax
  803274:	8b 54 24 08          	mov    0x8(%esp),%edx
  803278:	89 f9                	mov    %edi,%ecx
  80327a:	d3 e2                	shl    %cl,%edx
  80327c:	39 c2                	cmp    %eax,%edx
  80327e:	73 e9                	jae    803269 <__udivdi3+0xe5>
  803280:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803283:	31 ff                	xor    %edi,%edi
  803285:	e9 40 ff ff ff       	jmp    8031ca <__udivdi3+0x46>
  80328a:	66 90                	xchg   %ax,%ax
  80328c:	31 c0                	xor    %eax,%eax
  80328e:	e9 37 ff ff ff       	jmp    8031ca <__udivdi3+0x46>
  803293:	90                   	nop

00803294 <__umoddi3>:
  803294:	55                   	push   %ebp
  803295:	57                   	push   %edi
  803296:	56                   	push   %esi
  803297:	53                   	push   %ebx
  803298:	83 ec 1c             	sub    $0x1c,%esp
  80329b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80329f:	8b 74 24 34          	mov    0x34(%esp),%esi
  8032a3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8032a7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8032ab:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8032af:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8032b3:	89 f3                	mov    %esi,%ebx
  8032b5:	89 fa                	mov    %edi,%edx
  8032b7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8032bb:	89 34 24             	mov    %esi,(%esp)
  8032be:	85 c0                	test   %eax,%eax
  8032c0:	75 1a                	jne    8032dc <__umoddi3+0x48>
  8032c2:	39 f7                	cmp    %esi,%edi
  8032c4:	0f 86 a2 00 00 00    	jbe    80336c <__umoddi3+0xd8>
  8032ca:	89 c8                	mov    %ecx,%eax
  8032cc:	89 f2                	mov    %esi,%edx
  8032ce:	f7 f7                	div    %edi
  8032d0:	89 d0                	mov    %edx,%eax
  8032d2:	31 d2                	xor    %edx,%edx
  8032d4:	83 c4 1c             	add    $0x1c,%esp
  8032d7:	5b                   	pop    %ebx
  8032d8:	5e                   	pop    %esi
  8032d9:	5f                   	pop    %edi
  8032da:	5d                   	pop    %ebp
  8032db:	c3                   	ret    
  8032dc:	39 f0                	cmp    %esi,%eax
  8032de:	0f 87 ac 00 00 00    	ja     803390 <__umoddi3+0xfc>
  8032e4:	0f bd e8             	bsr    %eax,%ebp
  8032e7:	83 f5 1f             	xor    $0x1f,%ebp
  8032ea:	0f 84 ac 00 00 00    	je     80339c <__umoddi3+0x108>
  8032f0:	bf 20 00 00 00       	mov    $0x20,%edi
  8032f5:	29 ef                	sub    %ebp,%edi
  8032f7:	89 fe                	mov    %edi,%esi
  8032f9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8032fd:	89 e9                	mov    %ebp,%ecx
  8032ff:	d3 e0                	shl    %cl,%eax
  803301:	89 d7                	mov    %edx,%edi
  803303:	89 f1                	mov    %esi,%ecx
  803305:	d3 ef                	shr    %cl,%edi
  803307:	09 c7                	or     %eax,%edi
  803309:	89 e9                	mov    %ebp,%ecx
  80330b:	d3 e2                	shl    %cl,%edx
  80330d:	89 14 24             	mov    %edx,(%esp)
  803310:	89 d8                	mov    %ebx,%eax
  803312:	d3 e0                	shl    %cl,%eax
  803314:	89 c2                	mov    %eax,%edx
  803316:	8b 44 24 08          	mov    0x8(%esp),%eax
  80331a:	d3 e0                	shl    %cl,%eax
  80331c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803320:	8b 44 24 08          	mov    0x8(%esp),%eax
  803324:	89 f1                	mov    %esi,%ecx
  803326:	d3 e8                	shr    %cl,%eax
  803328:	09 d0                	or     %edx,%eax
  80332a:	d3 eb                	shr    %cl,%ebx
  80332c:	89 da                	mov    %ebx,%edx
  80332e:	f7 f7                	div    %edi
  803330:	89 d3                	mov    %edx,%ebx
  803332:	f7 24 24             	mull   (%esp)
  803335:	89 c6                	mov    %eax,%esi
  803337:	89 d1                	mov    %edx,%ecx
  803339:	39 d3                	cmp    %edx,%ebx
  80333b:	0f 82 87 00 00 00    	jb     8033c8 <__umoddi3+0x134>
  803341:	0f 84 91 00 00 00    	je     8033d8 <__umoddi3+0x144>
  803347:	8b 54 24 04          	mov    0x4(%esp),%edx
  80334b:	29 f2                	sub    %esi,%edx
  80334d:	19 cb                	sbb    %ecx,%ebx
  80334f:	89 d8                	mov    %ebx,%eax
  803351:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803355:	d3 e0                	shl    %cl,%eax
  803357:	89 e9                	mov    %ebp,%ecx
  803359:	d3 ea                	shr    %cl,%edx
  80335b:	09 d0                	or     %edx,%eax
  80335d:	89 e9                	mov    %ebp,%ecx
  80335f:	d3 eb                	shr    %cl,%ebx
  803361:	89 da                	mov    %ebx,%edx
  803363:	83 c4 1c             	add    $0x1c,%esp
  803366:	5b                   	pop    %ebx
  803367:	5e                   	pop    %esi
  803368:	5f                   	pop    %edi
  803369:	5d                   	pop    %ebp
  80336a:	c3                   	ret    
  80336b:	90                   	nop
  80336c:	89 fd                	mov    %edi,%ebp
  80336e:	85 ff                	test   %edi,%edi
  803370:	75 0b                	jne    80337d <__umoddi3+0xe9>
  803372:	b8 01 00 00 00       	mov    $0x1,%eax
  803377:	31 d2                	xor    %edx,%edx
  803379:	f7 f7                	div    %edi
  80337b:	89 c5                	mov    %eax,%ebp
  80337d:	89 f0                	mov    %esi,%eax
  80337f:	31 d2                	xor    %edx,%edx
  803381:	f7 f5                	div    %ebp
  803383:	89 c8                	mov    %ecx,%eax
  803385:	f7 f5                	div    %ebp
  803387:	89 d0                	mov    %edx,%eax
  803389:	e9 44 ff ff ff       	jmp    8032d2 <__umoddi3+0x3e>
  80338e:	66 90                	xchg   %ax,%ax
  803390:	89 c8                	mov    %ecx,%eax
  803392:	89 f2                	mov    %esi,%edx
  803394:	83 c4 1c             	add    $0x1c,%esp
  803397:	5b                   	pop    %ebx
  803398:	5e                   	pop    %esi
  803399:	5f                   	pop    %edi
  80339a:	5d                   	pop    %ebp
  80339b:	c3                   	ret    
  80339c:	3b 04 24             	cmp    (%esp),%eax
  80339f:	72 06                	jb     8033a7 <__umoddi3+0x113>
  8033a1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8033a5:	77 0f                	ja     8033b6 <__umoddi3+0x122>
  8033a7:	89 f2                	mov    %esi,%edx
  8033a9:	29 f9                	sub    %edi,%ecx
  8033ab:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8033af:	89 14 24             	mov    %edx,(%esp)
  8033b2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8033b6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8033ba:	8b 14 24             	mov    (%esp),%edx
  8033bd:	83 c4 1c             	add    $0x1c,%esp
  8033c0:	5b                   	pop    %ebx
  8033c1:	5e                   	pop    %esi
  8033c2:	5f                   	pop    %edi
  8033c3:	5d                   	pop    %ebp
  8033c4:	c3                   	ret    
  8033c5:	8d 76 00             	lea    0x0(%esi),%esi
  8033c8:	2b 04 24             	sub    (%esp),%eax
  8033cb:	19 fa                	sbb    %edi,%edx
  8033cd:	89 d1                	mov    %edx,%ecx
  8033cf:	89 c6                	mov    %eax,%esi
  8033d1:	e9 71 ff ff ff       	jmp    803347 <__umoddi3+0xb3>
  8033d6:	66 90                	xchg   %ax,%ax
  8033d8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8033dc:	72 ea                	jb     8033c8 <__umoddi3+0x134>
  8033de:	89 d9                	mov    %ebx,%ecx
  8033e0:	e9 62 ff ff ff       	jmp    803347 <__umoddi3+0xb3>
