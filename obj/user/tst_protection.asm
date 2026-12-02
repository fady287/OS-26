
obj/user/tst_protection:     file format elf32-i386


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
  800031:	e8 bc 00 00 00       	call   8000f2 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  80003e:	a1 20 30 80 00       	mov    0x803020,%eax
  800043:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  800049:	a1 20 30 80 00       	mov    0x803020,%eax
  80004e:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  800054:	39 c2                	cmp    %eax,%edx
  800056:	72 14                	jb     80006c <_main+0x34>
			panic("Please increase the WS size");
  800058:	83 ec 04             	sub    $0x4,%esp
  80005b:	68 e0 1c 80 00       	push   $0x801ce0
  800060:	6a 0b                	push   $0xb
  800062:	68 fc 1c 80 00       	push   $0x801cfc
  800067:	e8 e7 02 00 00       	call   800353 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	int numOfSlaves = 3;
  80006c:	c7 45 f0 03 00 00 00 	movl   $0x3,-0x10(%ebp)
	rsttst();
  800073:	e8 1d 18 00 00       	call   801895 <rsttst>
	//[1] Run programs that allocate many shared variables
	for (int i = 0; i < numOfSlaves; ++i) {
  800078:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80007f:	eb 45                	jmp    8000c6 <_main+0x8e>
		int32 envId = sys_create_env("protection_slave1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  800081:	a1 20 30 80 00       	mov    0x803020,%eax
  800086:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  80008c:	a1 20 30 80 00       	mov    0x803020,%eax
  800091:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  800097:	a1 20 30 80 00       	mov    0x803020,%eax
  80009c:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  8000a2:	51                   	push   %ecx
  8000a3:	52                   	push   %edx
  8000a4:	50                   	push   %eax
  8000a5:	68 12 1d 80 00       	push   $0x801d12
  8000aa:	e8 d0 16 00 00       	call   80177f <sys_create_env>
  8000af:	83 c4 10             	add    $0x10,%esp
  8000b2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		sys_run_env(envId);
  8000b5:	83 ec 0c             	sub    $0xc,%esp
  8000b8:	ff 75 ec             	pushl  -0x14(%ebp)
  8000bb:	e8 dd 16 00 00       	call   80179d <sys_run_env>
  8000c0:	83 c4 10             	add    $0x10,%esp
	/*=================================================*/

	int numOfSlaves = 3;
	rsttst();
	//[1] Run programs that allocate many shared variables
	for (int i = 0; i < numOfSlaves; ++i) {
  8000c3:	ff 45 f4             	incl   -0xc(%ebp)
  8000c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000c9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8000cc:	7c b3                	jl     800081 <_main+0x49>
		int32 envId = sys_create_env("protection_slave1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
		sys_run_env(envId);
	}

	while (gettst() != numOfSlaves) ;
  8000ce:	90                   	nop
  8000cf:	e8 3b 18 00 00       	call   80190f <gettst>
  8000d4:	89 c2                	mov    %eax,%edx
  8000d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000d9:	39 c2                	cmp    %eax,%edx
  8000db:	75 f2                	jne    8000cf <_main+0x97>

	cprintf_colored(TEXT_light_green, "%~\nCongratulations... test protection is run successfully\n");
  8000dd:	83 ec 08             	sub    $0x8,%esp
  8000e0:	68 24 1d 80 00       	push   $0x801d24
  8000e5:	6a 0a                	push   $0xa
  8000e7:	e8 62 05 00 00       	call   80064e <cprintf_colored>
  8000ec:	83 c4 10             	add    $0x10,%esp

}
  8000ef:	90                   	nop
  8000f0:	c9                   	leave  
  8000f1:	c3                   	ret    

008000f2 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000f2:	55                   	push   %ebp
  8000f3:	89 e5                	mov    %esp,%ebp
  8000f5:	57                   	push   %edi
  8000f6:	56                   	push   %esi
  8000f7:	53                   	push   %ebx
  8000f8:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000fe:	e8 ea 16 00 00       	call   8017ed <sys_getenvindex>
  800103:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800106:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800109:	89 d0                	mov    %edx,%eax
  80010b:	c1 e0 03             	shl    $0x3,%eax
  80010e:	01 d0                	add    %edx,%eax
  800110:	c1 e0 07             	shl    $0x7,%eax
  800113:	01 d0                	add    %edx,%eax
  800115:	c1 e0 02             	shl    $0x2,%eax
  800118:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80011d:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800122:	a1 20 30 80 00       	mov    0x803020,%eax
  800127:	8a 40 18             	mov    0x18(%eax),%al
  80012a:	84 c0                	test   %al,%al
  80012c:	74 0d                	je     80013b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80012e:	a1 20 30 80 00       	mov    0x803020,%eax
  800133:	83 c0 18             	add    $0x18,%eax
  800136:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80013b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80013f:	7e 0a                	jle    80014b <libmain+0x59>
		binaryname = argv[0];
  800141:	8b 45 0c             	mov    0xc(%ebp),%eax
  800144:	8b 00                	mov    (%eax),%eax
  800146:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80014b:	83 ec 08             	sub    $0x8,%esp
  80014e:	ff 75 0c             	pushl  0xc(%ebp)
  800151:	ff 75 08             	pushl  0x8(%ebp)
  800154:	e8 df fe ff ff       	call   800038 <_main>
  800159:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80015c:	a1 00 30 80 00       	mov    0x803000,%eax
  800161:	85 c0                	test   %eax,%eax
  800163:	0f 84 b8 01 00 00    	je     800321 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800169:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80016f:	bb 9c 1e 80 00       	mov    $0x801e9c,%ebx
  800174:	ba 0e 00 00 00       	mov    $0xe,%edx
  800179:	89 c7                	mov    %eax,%edi
  80017b:	89 de                	mov    %ebx,%esi
  80017d:	89 d1                	mov    %edx,%ecx
  80017f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800181:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800187:	b9 56 00 00 00       	mov    $0x56,%ecx
  80018c:	b0 00                	mov    $0x0,%al
  80018e:	89 d7                	mov    %edx,%edi
  800190:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800192:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800199:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80019c:	83 ec 08             	sub    $0x8,%esp
  80019f:	50                   	push   %eax
  8001a0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001a6:	50                   	push   %eax
  8001a7:	e8 41 18 00 00       	call   8019ed <sys_utilities>
  8001ac:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001af:	e8 c1 13 00 00       	call   801575 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001b4:	83 ec 0c             	sub    $0xc,%esp
  8001b7:	68 78 1d 80 00       	push   $0x801d78
  8001bc:	e8 60 04 00 00       	call   800621 <cprintf>
  8001c1:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001c4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001c7:	85 c0                	test   %eax,%eax
  8001c9:	74 58                	je     800223 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001cb:	e8 3b 18 00 00       	call   801a0b <sys_get_optimal_num_faults>
  8001d0:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001d3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001d9:	bb 00 1f 80 00       	mov    $0x801f00,%ebx
  8001de:	ba 11 00 00 00       	mov    $0x11,%edx
  8001e3:	89 c7                	mov    %eax,%edi
  8001e5:	89 de                	mov    %ebx,%esi
  8001e7:	89 d1                	mov    %edx,%ecx
  8001e9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001eb:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001ee:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001f3:	b0 00                	mov    $0x0,%al
  8001f5:	89 d7                	mov    %edx,%edi
  8001f7:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001f9:	83 ec 08             	sub    $0x8,%esp
  8001fc:	ff 75 dc             	pushl  -0x24(%ebp)
  8001ff:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800205:	50                   	push   %eax
  800206:	e8 e2 17 00 00       	call   8019ed <sys_utilities>
  80020b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80020e:	83 ec 08             	sub    $0x8,%esp
  800211:	ff 75 dc             	pushl  -0x24(%ebp)
  800214:	68 a0 1d 80 00       	push   $0x801da0
  800219:	e8 03 04 00 00       	call   800621 <cprintf>
  80021e:	83 c4 10             	add    $0x10,%esp
  800221:	eb 59                	jmp    80027c <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800223:	a1 20 30 80 00       	mov    0x803020,%eax
  800228:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80022e:	a1 20 30 80 00       	mov    0x803020,%eax
  800233:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800239:	83 ec 04             	sub    $0x4,%esp
  80023c:	52                   	push   %edx
  80023d:	50                   	push   %eax
  80023e:	68 c4 1d 80 00       	push   $0x801dc4
  800243:	e8 d9 03 00 00       	call   800621 <cprintf>
  800248:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80024b:	a1 20 30 80 00       	mov    0x803020,%eax
  800250:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800256:	a1 20 30 80 00       	mov    0x803020,%eax
  80025b:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800261:	a1 20 30 80 00       	mov    0x803020,%eax
  800266:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80026c:	51                   	push   %ecx
  80026d:	52                   	push   %edx
  80026e:	50                   	push   %eax
  80026f:	68 ec 1d 80 00       	push   $0x801dec
  800274:	e8 a8 03 00 00       	call   800621 <cprintf>
  800279:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80027c:	a1 20 30 80 00       	mov    0x803020,%eax
  800281:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800287:	83 ec 08             	sub    $0x8,%esp
  80028a:	50                   	push   %eax
  80028b:	68 44 1e 80 00       	push   $0x801e44
  800290:	e8 8c 03 00 00       	call   800621 <cprintf>
  800295:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800298:	83 ec 0c             	sub    $0xc,%esp
  80029b:	68 58 1e 80 00       	push   $0x801e58
  8002a0:	e8 7c 03 00 00       	call   800621 <cprintf>
  8002a5:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002a8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002af:	eb 29                	jmp    8002da <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002b1:	a1 20 30 80 00       	mov    0x803020,%eax
  8002b6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002b9:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002bf:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8002c3:	83 ec 04             	sub    $0x4,%esp
  8002c6:	50                   	push   %eax
  8002c7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002ca:	68 6f 1e 80 00       	push   $0x801e6f
  8002cf:	e8 4d 03 00 00       	call   800621 <cprintf>
  8002d4:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002d7:	ff 45 e4             	incl   -0x1c(%ebp)
  8002da:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002de:	7e d1                	jle    8002b1 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002e0:	83 ec 0c             	sub    $0xc,%esp
  8002e3:	68 7e 1e 80 00       	push   $0x801e7e
  8002e8:	e8 34 03 00 00       	call   800621 <cprintf>
  8002ed:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8002f0:	a1 20 30 80 00       	mov    0x803020,%eax
  8002f5:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002fb:	83 ec 08             	sub    $0x8,%esp
  8002fe:	50                   	push   %eax
  8002ff:	68 82 1e 80 00       	push   $0x801e82
  800304:	e8 18 03 00 00       	call   800621 <cprintf>
  800309:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80030c:	83 ec 0c             	sub    $0xc,%esp
  80030f:	68 78 1d 80 00       	push   $0x801d78
  800314:	e8 08 03 00 00       	call   800621 <cprintf>
  800319:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80031c:	e8 6e 12 00 00       	call   80158f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800321:	e8 1f 00 00 00       	call   800345 <exit>
}
  800326:	90                   	nop
  800327:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80032a:	5b                   	pop    %ebx
  80032b:	5e                   	pop    %esi
  80032c:	5f                   	pop    %edi
  80032d:	5d                   	pop    %ebp
  80032e:	c3                   	ret    

0080032f <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80032f:	55                   	push   %ebp
  800330:	89 e5                	mov    %esp,%ebp
  800332:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800335:	83 ec 0c             	sub    $0xc,%esp
  800338:	6a 00                	push   $0x0
  80033a:	e8 7a 14 00 00       	call   8017b9 <sys_destroy_env>
  80033f:	83 c4 10             	add    $0x10,%esp
}
  800342:	90                   	nop
  800343:	c9                   	leave  
  800344:	c3                   	ret    

00800345 <exit>:

void
exit(void)
{
  800345:	55                   	push   %ebp
  800346:	89 e5                	mov    %esp,%ebp
  800348:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80034b:	e8 cf 14 00 00       	call   80181f <sys_exit_env>
}
  800350:	90                   	nop
  800351:	c9                   	leave  
  800352:	c3                   	ret    

00800353 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800353:	55                   	push   %ebp
  800354:	89 e5                	mov    %esp,%ebp
  800356:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800359:	8d 45 10             	lea    0x10(%ebp),%eax
  80035c:	83 c0 04             	add    $0x4,%eax
  80035f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800362:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  800367:	85 c0                	test   %eax,%eax
  800369:	74 16                	je     800381 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80036b:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  800370:	83 ec 08             	sub    $0x8,%esp
  800373:	50                   	push   %eax
  800374:	68 64 1f 80 00       	push   $0x801f64
  800379:	e8 a3 02 00 00       	call   800621 <cprintf>
  80037e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800381:	a1 04 30 80 00       	mov    0x803004,%eax
  800386:	83 ec 0c             	sub    $0xc,%esp
  800389:	ff 75 0c             	pushl  0xc(%ebp)
  80038c:	ff 75 08             	pushl  0x8(%ebp)
  80038f:	50                   	push   %eax
  800390:	68 6c 1f 80 00       	push   $0x801f6c
  800395:	6a 74                	push   $0x74
  800397:	e8 b2 02 00 00       	call   80064e <cprintf_colored>
  80039c:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80039f:	8b 45 10             	mov    0x10(%ebp),%eax
  8003a2:	83 ec 08             	sub    $0x8,%esp
  8003a5:	ff 75 f4             	pushl  -0xc(%ebp)
  8003a8:	50                   	push   %eax
  8003a9:	e8 04 02 00 00       	call   8005b2 <vcprintf>
  8003ae:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8003b1:	83 ec 08             	sub    $0x8,%esp
  8003b4:	6a 00                	push   $0x0
  8003b6:	68 94 1f 80 00       	push   $0x801f94
  8003bb:	e8 f2 01 00 00       	call   8005b2 <vcprintf>
  8003c0:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8003c3:	e8 7d ff ff ff       	call   800345 <exit>

	// should not return here
	while (1) ;
  8003c8:	eb fe                	jmp    8003c8 <_panic+0x75>

008003ca <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8003ca:	55                   	push   %ebp
  8003cb:	89 e5                	mov    %esp,%ebp
  8003cd:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8003d0:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d5:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8003db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003de:	39 c2                	cmp    %eax,%edx
  8003e0:	74 14                	je     8003f6 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8003e2:	83 ec 04             	sub    $0x4,%esp
  8003e5:	68 98 1f 80 00       	push   $0x801f98
  8003ea:	6a 26                	push   $0x26
  8003ec:	68 e4 1f 80 00       	push   $0x801fe4
  8003f1:	e8 5d ff ff ff       	call   800353 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8003f6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8003fd:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800404:	e9 c5 00 00 00       	jmp    8004ce <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800409:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80040c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800413:	8b 45 08             	mov    0x8(%ebp),%eax
  800416:	01 d0                	add    %edx,%eax
  800418:	8b 00                	mov    (%eax),%eax
  80041a:	85 c0                	test   %eax,%eax
  80041c:	75 08                	jne    800426 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80041e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800421:	e9 a5 00 00 00       	jmp    8004cb <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800426:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80042d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800434:	eb 69                	jmp    80049f <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800436:	a1 20 30 80 00       	mov    0x803020,%eax
  80043b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800441:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800444:	89 d0                	mov    %edx,%eax
  800446:	01 c0                	add    %eax,%eax
  800448:	01 d0                	add    %edx,%eax
  80044a:	c1 e0 03             	shl    $0x3,%eax
  80044d:	01 c8                	add    %ecx,%eax
  80044f:	8a 40 04             	mov    0x4(%eax),%al
  800452:	84 c0                	test   %al,%al
  800454:	75 46                	jne    80049c <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800456:	a1 20 30 80 00       	mov    0x803020,%eax
  80045b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800461:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800464:	89 d0                	mov    %edx,%eax
  800466:	01 c0                	add    %eax,%eax
  800468:	01 d0                	add    %edx,%eax
  80046a:	c1 e0 03             	shl    $0x3,%eax
  80046d:	01 c8                	add    %ecx,%eax
  80046f:	8b 00                	mov    (%eax),%eax
  800471:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800474:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800477:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80047c:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80047e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800481:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800488:	8b 45 08             	mov    0x8(%ebp),%eax
  80048b:	01 c8                	add    %ecx,%eax
  80048d:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80048f:	39 c2                	cmp    %eax,%edx
  800491:	75 09                	jne    80049c <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800493:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80049a:	eb 15                	jmp    8004b1 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80049c:	ff 45 e8             	incl   -0x18(%ebp)
  80049f:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a4:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8004aa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8004ad:	39 c2                	cmp    %eax,%edx
  8004af:	77 85                	ja     800436 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8004b1:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8004b5:	75 14                	jne    8004cb <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8004b7:	83 ec 04             	sub    $0x4,%esp
  8004ba:	68 f0 1f 80 00       	push   $0x801ff0
  8004bf:	6a 3a                	push   $0x3a
  8004c1:	68 e4 1f 80 00       	push   $0x801fe4
  8004c6:	e8 88 fe ff ff       	call   800353 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8004cb:	ff 45 f0             	incl   -0x10(%ebp)
  8004ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004d1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004d4:	0f 8c 2f ff ff ff    	jl     800409 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8004da:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004e1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8004e8:	eb 26                	jmp    800510 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8004ea:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ef:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004f5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8004f8:	89 d0                	mov    %edx,%eax
  8004fa:	01 c0                	add    %eax,%eax
  8004fc:	01 d0                	add    %edx,%eax
  8004fe:	c1 e0 03             	shl    $0x3,%eax
  800501:	01 c8                	add    %ecx,%eax
  800503:	8a 40 04             	mov    0x4(%eax),%al
  800506:	3c 01                	cmp    $0x1,%al
  800508:	75 03                	jne    80050d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80050a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80050d:	ff 45 e0             	incl   -0x20(%ebp)
  800510:	a1 20 30 80 00       	mov    0x803020,%eax
  800515:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80051b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80051e:	39 c2                	cmp    %eax,%edx
  800520:	77 c8                	ja     8004ea <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800522:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800525:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800528:	74 14                	je     80053e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80052a:	83 ec 04             	sub    $0x4,%esp
  80052d:	68 44 20 80 00       	push   $0x802044
  800532:	6a 44                	push   $0x44
  800534:	68 e4 1f 80 00       	push   $0x801fe4
  800539:	e8 15 fe ff ff       	call   800353 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80053e:	90                   	nop
  80053f:	c9                   	leave  
  800540:	c3                   	ret    

00800541 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800541:	55                   	push   %ebp
  800542:	89 e5                	mov    %esp,%ebp
  800544:	53                   	push   %ebx
  800545:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800548:	8b 45 0c             	mov    0xc(%ebp),%eax
  80054b:	8b 00                	mov    (%eax),%eax
  80054d:	8d 48 01             	lea    0x1(%eax),%ecx
  800550:	8b 55 0c             	mov    0xc(%ebp),%edx
  800553:	89 0a                	mov    %ecx,(%edx)
  800555:	8b 55 08             	mov    0x8(%ebp),%edx
  800558:	88 d1                	mov    %dl,%cl
  80055a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80055d:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800561:	8b 45 0c             	mov    0xc(%ebp),%eax
  800564:	8b 00                	mov    (%eax),%eax
  800566:	3d ff 00 00 00       	cmp    $0xff,%eax
  80056b:	75 30                	jne    80059d <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80056d:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  800573:	a0 40 30 80 00       	mov    0x803040,%al
  800578:	0f b6 c0             	movzbl %al,%eax
  80057b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80057e:	8b 09                	mov    (%ecx),%ecx
  800580:	89 cb                	mov    %ecx,%ebx
  800582:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800585:	83 c1 08             	add    $0x8,%ecx
  800588:	52                   	push   %edx
  800589:	50                   	push   %eax
  80058a:	53                   	push   %ebx
  80058b:	51                   	push   %ecx
  80058c:	e8 a0 0f 00 00       	call   801531 <sys_cputs>
  800591:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800594:	8b 45 0c             	mov    0xc(%ebp),%eax
  800597:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80059d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a0:	8b 40 04             	mov    0x4(%eax),%eax
  8005a3:	8d 50 01             	lea    0x1(%eax),%edx
  8005a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a9:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005ac:	90                   	nop
  8005ad:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005b0:	c9                   	leave  
  8005b1:	c3                   	ret    

008005b2 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8005b2:	55                   	push   %ebp
  8005b3:	89 e5                	mov    %esp,%ebp
  8005b5:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8005bb:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005c2:	00 00 00 
	b.cnt = 0;
  8005c5:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005cc:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005cf:	ff 75 0c             	pushl  0xc(%ebp)
  8005d2:	ff 75 08             	pushl  0x8(%ebp)
  8005d5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005db:	50                   	push   %eax
  8005dc:	68 41 05 80 00       	push   $0x800541
  8005e1:	e8 5a 02 00 00       	call   800840 <vprintfmt>
  8005e6:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005e9:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  8005ef:	a0 40 30 80 00       	mov    0x803040,%al
  8005f4:	0f b6 c0             	movzbl %al,%eax
  8005f7:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005fd:	52                   	push   %edx
  8005fe:	50                   	push   %eax
  8005ff:	51                   	push   %ecx
  800600:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800606:	83 c0 08             	add    $0x8,%eax
  800609:	50                   	push   %eax
  80060a:	e8 22 0f 00 00       	call   801531 <sys_cputs>
  80060f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800612:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800619:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80061f:	c9                   	leave  
  800620:	c3                   	ret    

00800621 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800621:	55                   	push   %ebp
  800622:	89 e5                	mov    %esp,%ebp
  800624:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800627:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80062e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800631:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800634:	8b 45 08             	mov    0x8(%ebp),%eax
  800637:	83 ec 08             	sub    $0x8,%esp
  80063a:	ff 75 f4             	pushl  -0xc(%ebp)
  80063d:	50                   	push   %eax
  80063e:	e8 6f ff ff ff       	call   8005b2 <vcprintf>
  800643:	83 c4 10             	add    $0x10,%esp
  800646:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800649:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80064c:	c9                   	leave  
  80064d:	c3                   	ret    

0080064e <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80064e:	55                   	push   %ebp
  80064f:	89 e5                	mov    %esp,%ebp
  800651:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800654:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80065b:	8b 45 08             	mov    0x8(%ebp),%eax
  80065e:	c1 e0 08             	shl    $0x8,%eax
  800661:	a3 ac 31 a0 00       	mov    %eax,0xa031ac
	va_start(ap, fmt);
  800666:	8d 45 0c             	lea    0xc(%ebp),%eax
  800669:	83 c0 04             	add    $0x4,%eax
  80066c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80066f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800672:	83 ec 08             	sub    $0x8,%esp
  800675:	ff 75 f4             	pushl  -0xc(%ebp)
  800678:	50                   	push   %eax
  800679:	e8 34 ff ff ff       	call   8005b2 <vcprintf>
  80067e:	83 c4 10             	add    $0x10,%esp
  800681:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800684:	c7 05 ac 31 a0 00 00 	movl   $0x700,0xa031ac
  80068b:	07 00 00 

	return cnt;
  80068e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800691:	c9                   	leave  
  800692:	c3                   	ret    

00800693 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800693:	55                   	push   %ebp
  800694:	89 e5                	mov    %esp,%ebp
  800696:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800699:	e8 d7 0e 00 00       	call   801575 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80069e:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006a1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a7:	83 ec 08             	sub    $0x8,%esp
  8006aa:	ff 75 f4             	pushl  -0xc(%ebp)
  8006ad:	50                   	push   %eax
  8006ae:	e8 ff fe ff ff       	call   8005b2 <vcprintf>
  8006b3:	83 c4 10             	add    $0x10,%esp
  8006b6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8006b9:	e8 d1 0e 00 00       	call   80158f <sys_unlock_cons>
	return cnt;
  8006be:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006c1:	c9                   	leave  
  8006c2:	c3                   	ret    

008006c3 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006c3:	55                   	push   %ebp
  8006c4:	89 e5                	mov    %esp,%ebp
  8006c6:	53                   	push   %ebx
  8006c7:	83 ec 14             	sub    $0x14,%esp
  8006ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8006cd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8006d3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006d6:	8b 45 18             	mov    0x18(%ebp),%eax
  8006d9:	ba 00 00 00 00       	mov    $0x0,%edx
  8006de:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006e1:	77 55                	ja     800738 <printnum+0x75>
  8006e3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006e6:	72 05                	jb     8006ed <printnum+0x2a>
  8006e8:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006eb:	77 4b                	ja     800738 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006ed:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006f0:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006f3:	8b 45 18             	mov    0x18(%ebp),%eax
  8006f6:	ba 00 00 00 00       	mov    $0x0,%edx
  8006fb:	52                   	push   %edx
  8006fc:	50                   	push   %eax
  8006fd:	ff 75 f4             	pushl  -0xc(%ebp)
  800700:	ff 75 f0             	pushl  -0x10(%ebp)
  800703:	e8 74 13 00 00       	call   801a7c <__udivdi3>
  800708:	83 c4 10             	add    $0x10,%esp
  80070b:	83 ec 04             	sub    $0x4,%esp
  80070e:	ff 75 20             	pushl  0x20(%ebp)
  800711:	53                   	push   %ebx
  800712:	ff 75 18             	pushl  0x18(%ebp)
  800715:	52                   	push   %edx
  800716:	50                   	push   %eax
  800717:	ff 75 0c             	pushl  0xc(%ebp)
  80071a:	ff 75 08             	pushl  0x8(%ebp)
  80071d:	e8 a1 ff ff ff       	call   8006c3 <printnum>
  800722:	83 c4 20             	add    $0x20,%esp
  800725:	eb 1a                	jmp    800741 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800727:	83 ec 08             	sub    $0x8,%esp
  80072a:	ff 75 0c             	pushl  0xc(%ebp)
  80072d:	ff 75 20             	pushl  0x20(%ebp)
  800730:	8b 45 08             	mov    0x8(%ebp),%eax
  800733:	ff d0                	call   *%eax
  800735:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800738:	ff 4d 1c             	decl   0x1c(%ebp)
  80073b:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80073f:	7f e6                	jg     800727 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800741:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800744:	bb 00 00 00 00       	mov    $0x0,%ebx
  800749:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80074c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80074f:	53                   	push   %ebx
  800750:	51                   	push   %ecx
  800751:	52                   	push   %edx
  800752:	50                   	push   %eax
  800753:	e8 34 14 00 00       	call   801b8c <__umoddi3>
  800758:	83 c4 10             	add    $0x10,%esp
  80075b:	05 b4 22 80 00       	add    $0x8022b4,%eax
  800760:	8a 00                	mov    (%eax),%al
  800762:	0f be c0             	movsbl %al,%eax
  800765:	83 ec 08             	sub    $0x8,%esp
  800768:	ff 75 0c             	pushl  0xc(%ebp)
  80076b:	50                   	push   %eax
  80076c:	8b 45 08             	mov    0x8(%ebp),%eax
  80076f:	ff d0                	call   *%eax
  800771:	83 c4 10             	add    $0x10,%esp
}
  800774:	90                   	nop
  800775:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800778:	c9                   	leave  
  800779:	c3                   	ret    

0080077a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80077a:	55                   	push   %ebp
  80077b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80077d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800781:	7e 1c                	jle    80079f <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800783:	8b 45 08             	mov    0x8(%ebp),%eax
  800786:	8b 00                	mov    (%eax),%eax
  800788:	8d 50 08             	lea    0x8(%eax),%edx
  80078b:	8b 45 08             	mov    0x8(%ebp),%eax
  80078e:	89 10                	mov    %edx,(%eax)
  800790:	8b 45 08             	mov    0x8(%ebp),%eax
  800793:	8b 00                	mov    (%eax),%eax
  800795:	83 e8 08             	sub    $0x8,%eax
  800798:	8b 50 04             	mov    0x4(%eax),%edx
  80079b:	8b 00                	mov    (%eax),%eax
  80079d:	eb 40                	jmp    8007df <getuint+0x65>
	else if (lflag)
  80079f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007a3:	74 1e                	je     8007c3 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a8:	8b 00                	mov    (%eax),%eax
  8007aa:	8d 50 04             	lea    0x4(%eax),%edx
  8007ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b0:	89 10                	mov    %edx,(%eax)
  8007b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b5:	8b 00                	mov    (%eax),%eax
  8007b7:	83 e8 04             	sub    $0x4,%eax
  8007ba:	8b 00                	mov    (%eax),%eax
  8007bc:	ba 00 00 00 00       	mov    $0x0,%edx
  8007c1:	eb 1c                	jmp    8007df <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c6:	8b 00                	mov    (%eax),%eax
  8007c8:	8d 50 04             	lea    0x4(%eax),%edx
  8007cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ce:	89 10                	mov    %edx,(%eax)
  8007d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d3:	8b 00                	mov    (%eax),%eax
  8007d5:	83 e8 04             	sub    $0x4,%eax
  8007d8:	8b 00                	mov    (%eax),%eax
  8007da:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007df:	5d                   	pop    %ebp
  8007e0:	c3                   	ret    

008007e1 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007e1:	55                   	push   %ebp
  8007e2:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007e4:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007e8:	7e 1c                	jle    800806 <getint+0x25>
		return va_arg(*ap, long long);
  8007ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ed:	8b 00                	mov    (%eax),%eax
  8007ef:	8d 50 08             	lea    0x8(%eax),%edx
  8007f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f5:	89 10                	mov    %edx,(%eax)
  8007f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fa:	8b 00                	mov    (%eax),%eax
  8007fc:	83 e8 08             	sub    $0x8,%eax
  8007ff:	8b 50 04             	mov    0x4(%eax),%edx
  800802:	8b 00                	mov    (%eax),%eax
  800804:	eb 38                	jmp    80083e <getint+0x5d>
	else if (lflag)
  800806:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80080a:	74 1a                	je     800826 <getint+0x45>
		return va_arg(*ap, long);
  80080c:	8b 45 08             	mov    0x8(%ebp),%eax
  80080f:	8b 00                	mov    (%eax),%eax
  800811:	8d 50 04             	lea    0x4(%eax),%edx
  800814:	8b 45 08             	mov    0x8(%ebp),%eax
  800817:	89 10                	mov    %edx,(%eax)
  800819:	8b 45 08             	mov    0x8(%ebp),%eax
  80081c:	8b 00                	mov    (%eax),%eax
  80081e:	83 e8 04             	sub    $0x4,%eax
  800821:	8b 00                	mov    (%eax),%eax
  800823:	99                   	cltd   
  800824:	eb 18                	jmp    80083e <getint+0x5d>
	else
		return va_arg(*ap, int);
  800826:	8b 45 08             	mov    0x8(%ebp),%eax
  800829:	8b 00                	mov    (%eax),%eax
  80082b:	8d 50 04             	lea    0x4(%eax),%edx
  80082e:	8b 45 08             	mov    0x8(%ebp),%eax
  800831:	89 10                	mov    %edx,(%eax)
  800833:	8b 45 08             	mov    0x8(%ebp),%eax
  800836:	8b 00                	mov    (%eax),%eax
  800838:	83 e8 04             	sub    $0x4,%eax
  80083b:	8b 00                	mov    (%eax),%eax
  80083d:	99                   	cltd   
}
  80083e:	5d                   	pop    %ebp
  80083f:	c3                   	ret    

00800840 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800840:	55                   	push   %ebp
  800841:	89 e5                	mov    %esp,%ebp
  800843:	56                   	push   %esi
  800844:	53                   	push   %ebx
  800845:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800848:	eb 17                	jmp    800861 <vprintfmt+0x21>
			if (ch == '\0')
  80084a:	85 db                	test   %ebx,%ebx
  80084c:	0f 84 c1 03 00 00    	je     800c13 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800852:	83 ec 08             	sub    $0x8,%esp
  800855:	ff 75 0c             	pushl  0xc(%ebp)
  800858:	53                   	push   %ebx
  800859:	8b 45 08             	mov    0x8(%ebp),%eax
  80085c:	ff d0                	call   *%eax
  80085e:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800861:	8b 45 10             	mov    0x10(%ebp),%eax
  800864:	8d 50 01             	lea    0x1(%eax),%edx
  800867:	89 55 10             	mov    %edx,0x10(%ebp)
  80086a:	8a 00                	mov    (%eax),%al
  80086c:	0f b6 d8             	movzbl %al,%ebx
  80086f:	83 fb 25             	cmp    $0x25,%ebx
  800872:	75 d6                	jne    80084a <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800874:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800878:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80087f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800886:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80088d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800894:	8b 45 10             	mov    0x10(%ebp),%eax
  800897:	8d 50 01             	lea    0x1(%eax),%edx
  80089a:	89 55 10             	mov    %edx,0x10(%ebp)
  80089d:	8a 00                	mov    (%eax),%al
  80089f:	0f b6 d8             	movzbl %al,%ebx
  8008a2:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008a5:	83 f8 5b             	cmp    $0x5b,%eax
  8008a8:	0f 87 3d 03 00 00    	ja     800beb <vprintfmt+0x3ab>
  8008ae:	8b 04 85 d8 22 80 00 	mov    0x8022d8(,%eax,4),%eax
  8008b5:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8008b7:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8008bb:	eb d7                	jmp    800894 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8008bd:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8008c1:	eb d1                	jmp    800894 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008c3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008ca:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008cd:	89 d0                	mov    %edx,%eax
  8008cf:	c1 e0 02             	shl    $0x2,%eax
  8008d2:	01 d0                	add    %edx,%eax
  8008d4:	01 c0                	add    %eax,%eax
  8008d6:	01 d8                	add    %ebx,%eax
  8008d8:	83 e8 30             	sub    $0x30,%eax
  8008db:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008de:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e1:	8a 00                	mov    (%eax),%al
  8008e3:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008e6:	83 fb 2f             	cmp    $0x2f,%ebx
  8008e9:	7e 3e                	jle    800929 <vprintfmt+0xe9>
  8008eb:	83 fb 39             	cmp    $0x39,%ebx
  8008ee:	7f 39                	jg     800929 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008f0:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008f3:	eb d5                	jmp    8008ca <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f8:	83 c0 04             	add    $0x4,%eax
  8008fb:	89 45 14             	mov    %eax,0x14(%ebp)
  8008fe:	8b 45 14             	mov    0x14(%ebp),%eax
  800901:	83 e8 04             	sub    $0x4,%eax
  800904:	8b 00                	mov    (%eax),%eax
  800906:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800909:	eb 1f                	jmp    80092a <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80090b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80090f:	79 83                	jns    800894 <vprintfmt+0x54>
				width = 0;
  800911:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800918:	e9 77 ff ff ff       	jmp    800894 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80091d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800924:	e9 6b ff ff ff       	jmp    800894 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800929:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80092a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80092e:	0f 89 60 ff ff ff    	jns    800894 <vprintfmt+0x54>
				width = precision, precision = -1;
  800934:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800937:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80093a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800941:	e9 4e ff ff ff       	jmp    800894 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800946:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800949:	e9 46 ff ff ff       	jmp    800894 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80094e:	8b 45 14             	mov    0x14(%ebp),%eax
  800951:	83 c0 04             	add    $0x4,%eax
  800954:	89 45 14             	mov    %eax,0x14(%ebp)
  800957:	8b 45 14             	mov    0x14(%ebp),%eax
  80095a:	83 e8 04             	sub    $0x4,%eax
  80095d:	8b 00                	mov    (%eax),%eax
  80095f:	83 ec 08             	sub    $0x8,%esp
  800962:	ff 75 0c             	pushl  0xc(%ebp)
  800965:	50                   	push   %eax
  800966:	8b 45 08             	mov    0x8(%ebp),%eax
  800969:	ff d0                	call   *%eax
  80096b:	83 c4 10             	add    $0x10,%esp
			break;
  80096e:	e9 9b 02 00 00       	jmp    800c0e <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800973:	8b 45 14             	mov    0x14(%ebp),%eax
  800976:	83 c0 04             	add    $0x4,%eax
  800979:	89 45 14             	mov    %eax,0x14(%ebp)
  80097c:	8b 45 14             	mov    0x14(%ebp),%eax
  80097f:	83 e8 04             	sub    $0x4,%eax
  800982:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800984:	85 db                	test   %ebx,%ebx
  800986:	79 02                	jns    80098a <vprintfmt+0x14a>
				err = -err;
  800988:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80098a:	83 fb 64             	cmp    $0x64,%ebx
  80098d:	7f 0b                	jg     80099a <vprintfmt+0x15a>
  80098f:	8b 34 9d 20 21 80 00 	mov    0x802120(,%ebx,4),%esi
  800996:	85 f6                	test   %esi,%esi
  800998:	75 19                	jne    8009b3 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80099a:	53                   	push   %ebx
  80099b:	68 c5 22 80 00       	push   $0x8022c5
  8009a0:	ff 75 0c             	pushl  0xc(%ebp)
  8009a3:	ff 75 08             	pushl  0x8(%ebp)
  8009a6:	e8 70 02 00 00       	call   800c1b <printfmt>
  8009ab:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009ae:	e9 5b 02 00 00       	jmp    800c0e <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8009b3:	56                   	push   %esi
  8009b4:	68 ce 22 80 00       	push   $0x8022ce
  8009b9:	ff 75 0c             	pushl  0xc(%ebp)
  8009bc:	ff 75 08             	pushl  0x8(%ebp)
  8009bf:	e8 57 02 00 00       	call   800c1b <printfmt>
  8009c4:	83 c4 10             	add    $0x10,%esp
			break;
  8009c7:	e9 42 02 00 00       	jmp    800c0e <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8009cf:	83 c0 04             	add    $0x4,%eax
  8009d2:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d5:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d8:	83 e8 04             	sub    $0x4,%eax
  8009db:	8b 30                	mov    (%eax),%esi
  8009dd:	85 f6                	test   %esi,%esi
  8009df:	75 05                	jne    8009e6 <vprintfmt+0x1a6>
				p = "(null)";
  8009e1:	be d1 22 80 00       	mov    $0x8022d1,%esi
			if (width > 0 && padc != '-')
  8009e6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009ea:	7e 6d                	jle    800a59 <vprintfmt+0x219>
  8009ec:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009f0:	74 67                	je     800a59 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009f2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009f5:	83 ec 08             	sub    $0x8,%esp
  8009f8:	50                   	push   %eax
  8009f9:	56                   	push   %esi
  8009fa:	e8 1e 03 00 00       	call   800d1d <strnlen>
  8009ff:	83 c4 10             	add    $0x10,%esp
  800a02:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a05:	eb 16                	jmp    800a1d <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a07:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a0b:	83 ec 08             	sub    $0x8,%esp
  800a0e:	ff 75 0c             	pushl  0xc(%ebp)
  800a11:	50                   	push   %eax
  800a12:	8b 45 08             	mov    0x8(%ebp),%eax
  800a15:	ff d0                	call   *%eax
  800a17:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a1a:	ff 4d e4             	decl   -0x1c(%ebp)
  800a1d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a21:	7f e4                	jg     800a07 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a23:	eb 34                	jmp    800a59 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a25:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a29:	74 1c                	je     800a47 <vprintfmt+0x207>
  800a2b:	83 fb 1f             	cmp    $0x1f,%ebx
  800a2e:	7e 05                	jle    800a35 <vprintfmt+0x1f5>
  800a30:	83 fb 7e             	cmp    $0x7e,%ebx
  800a33:	7e 12                	jle    800a47 <vprintfmt+0x207>
					putch('?', putdat);
  800a35:	83 ec 08             	sub    $0x8,%esp
  800a38:	ff 75 0c             	pushl  0xc(%ebp)
  800a3b:	6a 3f                	push   $0x3f
  800a3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a40:	ff d0                	call   *%eax
  800a42:	83 c4 10             	add    $0x10,%esp
  800a45:	eb 0f                	jmp    800a56 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a47:	83 ec 08             	sub    $0x8,%esp
  800a4a:	ff 75 0c             	pushl  0xc(%ebp)
  800a4d:	53                   	push   %ebx
  800a4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a51:	ff d0                	call   *%eax
  800a53:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a56:	ff 4d e4             	decl   -0x1c(%ebp)
  800a59:	89 f0                	mov    %esi,%eax
  800a5b:	8d 70 01             	lea    0x1(%eax),%esi
  800a5e:	8a 00                	mov    (%eax),%al
  800a60:	0f be d8             	movsbl %al,%ebx
  800a63:	85 db                	test   %ebx,%ebx
  800a65:	74 24                	je     800a8b <vprintfmt+0x24b>
  800a67:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a6b:	78 b8                	js     800a25 <vprintfmt+0x1e5>
  800a6d:	ff 4d e0             	decl   -0x20(%ebp)
  800a70:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a74:	79 af                	jns    800a25 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a76:	eb 13                	jmp    800a8b <vprintfmt+0x24b>
				putch(' ', putdat);
  800a78:	83 ec 08             	sub    $0x8,%esp
  800a7b:	ff 75 0c             	pushl  0xc(%ebp)
  800a7e:	6a 20                	push   $0x20
  800a80:	8b 45 08             	mov    0x8(%ebp),%eax
  800a83:	ff d0                	call   *%eax
  800a85:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a88:	ff 4d e4             	decl   -0x1c(%ebp)
  800a8b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a8f:	7f e7                	jg     800a78 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a91:	e9 78 01 00 00       	jmp    800c0e <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a96:	83 ec 08             	sub    $0x8,%esp
  800a99:	ff 75 e8             	pushl  -0x18(%ebp)
  800a9c:	8d 45 14             	lea    0x14(%ebp),%eax
  800a9f:	50                   	push   %eax
  800aa0:	e8 3c fd ff ff       	call   8007e1 <getint>
  800aa5:	83 c4 10             	add    $0x10,%esp
  800aa8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aab:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800aae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ab1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ab4:	85 d2                	test   %edx,%edx
  800ab6:	79 23                	jns    800adb <vprintfmt+0x29b>
				putch('-', putdat);
  800ab8:	83 ec 08             	sub    $0x8,%esp
  800abb:	ff 75 0c             	pushl  0xc(%ebp)
  800abe:	6a 2d                	push   $0x2d
  800ac0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac3:	ff d0                	call   *%eax
  800ac5:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800ac8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800acb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ace:	f7 d8                	neg    %eax
  800ad0:	83 d2 00             	adc    $0x0,%edx
  800ad3:	f7 da                	neg    %edx
  800ad5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ad8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800adb:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ae2:	e9 bc 00 00 00       	jmp    800ba3 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ae7:	83 ec 08             	sub    $0x8,%esp
  800aea:	ff 75 e8             	pushl  -0x18(%ebp)
  800aed:	8d 45 14             	lea    0x14(%ebp),%eax
  800af0:	50                   	push   %eax
  800af1:	e8 84 fc ff ff       	call   80077a <getuint>
  800af6:	83 c4 10             	add    $0x10,%esp
  800af9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800afc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800aff:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b06:	e9 98 00 00 00       	jmp    800ba3 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b0b:	83 ec 08             	sub    $0x8,%esp
  800b0e:	ff 75 0c             	pushl  0xc(%ebp)
  800b11:	6a 58                	push   $0x58
  800b13:	8b 45 08             	mov    0x8(%ebp),%eax
  800b16:	ff d0                	call   *%eax
  800b18:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b1b:	83 ec 08             	sub    $0x8,%esp
  800b1e:	ff 75 0c             	pushl  0xc(%ebp)
  800b21:	6a 58                	push   $0x58
  800b23:	8b 45 08             	mov    0x8(%ebp),%eax
  800b26:	ff d0                	call   *%eax
  800b28:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b2b:	83 ec 08             	sub    $0x8,%esp
  800b2e:	ff 75 0c             	pushl  0xc(%ebp)
  800b31:	6a 58                	push   $0x58
  800b33:	8b 45 08             	mov    0x8(%ebp),%eax
  800b36:	ff d0                	call   *%eax
  800b38:	83 c4 10             	add    $0x10,%esp
			break;
  800b3b:	e9 ce 00 00 00       	jmp    800c0e <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b40:	83 ec 08             	sub    $0x8,%esp
  800b43:	ff 75 0c             	pushl  0xc(%ebp)
  800b46:	6a 30                	push   $0x30
  800b48:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4b:	ff d0                	call   *%eax
  800b4d:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b50:	83 ec 08             	sub    $0x8,%esp
  800b53:	ff 75 0c             	pushl  0xc(%ebp)
  800b56:	6a 78                	push   $0x78
  800b58:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5b:	ff d0                	call   *%eax
  800b5d:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b60:	8b 45 14             	mov    0x14(%ebp),%eax
  800b63:	83 c0 04             	add    $0x4,%eax
  800b66:	89 45 14             	mov    %eax,0x14(%ebp)
  800b69:	8b 45 14             	mov    0x14(%ebp),%eax
  800b6c:	83 e8 04             	sub    $0x4,%eax
  800b6f:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b71:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b74:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b7b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b82:	eb 1f                	jmp    800ba3 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b84:	83 ec 08             	sub    $0x8,%esp
  800b87:	ff 75 e8             	pushl  -0x18(%ebp)
  800b8a:	8d 45 14             	lea    0x14(%ebp),%eax
  800b8d:	50                   	push   %eax
  800b8e:	e8 e7 fb ff ff       	call   80077a <getuint>
  800b93:	83 c4 10             	add    $0x10,%esp
  800b96:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b99:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b9c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800ba3:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800ba7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800baa:	83 ec 04             	sub    $0x4,%esp
  800bad:	52                   	push   %edx
  800bae:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bb1:	50                   	push   %eax
  800bb2:	ff 75 f4             	pushl  -0xc(%ebp)
  800bb5:	ff 75 f0             	pushl  -0x10(%ebp)
  800bb8:	ff 75 0c             	pushl  0xc(%ebp)
  800bbb:	ff 75 08             	pushl  0x8(%ebp)
  800bbe:	e8 00 fb ff ff       	call   8006c3 <printnum>
  800bc3:	83 c4 20             	add    $0x20,%esp
			break;
  800bc6:	eb 46                	jmp    800c0e <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800bc8:	83 ec 08             	sub    $0x8,%esp
  800bcb:	ff 75 0c             	pushl  0xc(%ebp)
  800bce:	53                   	push   %ebx
  800bcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd2:	ff d0                	call   *%eax
  800bd4:	83 c4 10             	add    $0x10,%esp
			break;
  800bd7:	eb 35                	jmp    800c0e <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bd9:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800be0:	eb 2c                	jmp    800c0e <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800be2:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800be9:	eb 23                	jmp    800c0e <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800beb:	83 ec 08             	sub    $0x8,%esp
  800bee:	ff 75 0c             	pushl  0xc(%ebp)
  800bf1:	6a 25                	push   $0x25
  800bf3:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf6:	ff d0                	call   *%eax
  800bf8:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bfb:	ff 4d 10             	decl   0x10(%ebp)
  800bfe:	eb 03                	jmp    800c03 <vprintfmt+0x3c3>
  800c00:	ff 4d 10             	decl   0x10(%ebp)
  800c03:	8b 45 10             	mov    0x10(%ebp),%eax
  800c06:	48                   	dec    %eax
  800c07:	8a 00                	mov    (%eax),%al
  800c09:	3c 25                	cmp    $0x25,%al
  800c0b:	75 f3                	jne    800c00 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c0d:	90                   	nop
		}
	}
  800c0e:	e9 35 fc ff ff       	jmp    800848 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c13:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c14:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c17:	5b                   	pop    %ebx
  800c18:	5e                   	pop    %esi
  800c19:	5d                   	pop    %ebp
  800c1a:	c3                   	ret    

00800c1b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c1b:	55                   	push   %ebp
  800c1c:	89 e5                	mov    %esp,%ebp
  800c1e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c21:	8d 45 10             	lea    0x10(%ebp),%eax
  800c24:	83 c0 04             	add    $0x4,%eax
  800c27:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c2a:	8b 45 10             	mov    0x10(%ebp),%eax
  800c2d:	ff 75 f4             	pushl  -0xc(%ebp)
  800c30:	50                   	push   %eax
  800c31:	ff 75 0c             	pushl  0xc(%ebp)
  800c34:	ff 75 08             	pushl  0x8(%ebp)
  800c37:	e8 04 fc ff ff       	call   800840 <vprintfmt>
  800c3c:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c3f:	90                   	nop
  800c40:	c9                   	leave  
  800c41:	c3                   	ret    

00800c42 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c42:	55                   	push   %ebp
  800c43:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c45:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c48:	8b 40 08             	mov    0x8(%eax),%eax
  800c4b:	8d 50 01             	lea    0x1(%eax),%edx
  800c4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c51:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c57:	8b 10                	mov    (%eax),%edx
  800c59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c5c:	8b 40 04             	mov    0x4(%eax),%eax
  800c5f:	39 c2                	cmp    %eax,%edx
  800c61:	73 12                	jae    800c75 <sprintputch+0x33>
		*b->buf++ = ch;
  800c63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c66:	8b 00                	mov    (%eax),%eax
  800c68:	8d 48 01             	lea    0x1(%eax),%ecx
  800c6b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c6e:	89 0a                	mov    %ecx,(%edx)
  800c70:	8b 55 08             	mov    0x8(%ebp),%edx
  800c73:	88 10                	mov    %dl,(%eax)
}
  800c75:	90                   	nop
  800c76:	5d                   	pop    %ebp
  800c77:	c3                   	ret    

00800c78 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c78:	55                   	push   %ebp
  800c79:	89 e5                	mov    %esp,%ebp
  800c7b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c81:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c84:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c87:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8d:	01 d0                	add    %edx,%eax
  800c8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c92:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c99:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c9d:	74 06                	je     800ca5 <vsnprintf+0x2d>
  800c9f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ca3:	7f 07                	jg     800cac <vsnprintf+0x34>
		return -E_INVAL;
  800ca5:	b8 03 00 00 00       	mov    $0x3,%eax
  800caa:	eb 20                	jmp    800ccc <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800cac:	ff 75 14             	pushl  0x14(%ebp)
  800caf:	ff 75 10             	pushl  0x10(%ebp)
  800cb2:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800cb5:	50                   	push   %eax
  800cb6:	68 42 0c 80 00       	push   $0x800c42
  800cbb:	e8 80 fb ff ff       	call   800840 <vprintfmt>
  800cc0:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800cc3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cc6:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800cc9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ccc:	c9                   	leave  
  800ccd:	c3                   	ret    

00800cce <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800cce:	55                   	push   %ebp
  800ccf:	89 e5                	mov    %esp,%ebp
  800cd1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cd4:	8d 45 10             	lea    0x10(%ebp),%eax
  800cd7:	83 c0 04             	add    $0x4,%eax
  800cda:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cdd:	8b 45 10             	mov    0x10(%ebp),%eax
  800ce0:	ff 75 f4             	pushl  -0xc(%ebp)
  800ce3:	50                   	push   %eax
  800ce4:	ff 75 0c             	pushl  0xc(%ebp)
  800ce7:	ff 75 08             	pushl  0x8(%ebp)
  800cea:	e8 89 ff ff ff       	call   800c78 <vsnprintf>
  800cef:	83 c4 10             	add    $0x10,%esp
  800cf2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cf5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cf8:	c9                   	leave  
  800cf9:	c3                   	ret    

00800cfa <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cfa:	55                   	push   %ebp
  800cfb:	89 e5                	mov    %esp,%ebp
  800cfd:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d00:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d07:	eb 06                	jmp    800d0f <strlen+0x15>
		n++;
  800d09:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d0c:	ff 45 08             	incl   0x8(%ebp)
  800d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d12:	8a 00                	mov    (%eax),%al
  800d14:	84 c0                	test   %al,%al
  800d16:	75 f1                	jne    800d09 <strlen+0xf>
		n++;
	return n;
  800d18:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d1b:	c9                   	leave  
  800d1c:	c3                   	ret    

00800d1d <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d1d:	55                   	push   %ebp
  800d1e:	89 e5                	mov    %esp,%ebp
  800d20:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d23:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d2a:	eb 09                	jmp    800d35 <strnlen+0x18>
		n++;
  800d2c:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d2f:	ff 45 08             	incl   0x8(%ebp)
  800d32:	ff 4d 0c             	decl   0xc(%ebp)
  800d35:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d39:	74 09                	je     800d44 <strnlen+0x27>
  800d3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3e:	8a 00                	mov    (%eax),%al
  800d40:	84 c0                	test   %al,%al
  800d42:	75 e8                	jne    800d2c <strnlen+0xf>
		n++;
	return n;
  800d44:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d47:	c9                   	leave  
  800d48:	c3                   	ret    

00800d49 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d49:	55                   	push   %ebp
  800d4a:	89 e5                	mov    %esp,%ebp
  800d4c:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d52:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d55:	90                   	nop
  800d56:	8b 45 08             	mov    0x8(%ebp),%eax
  800d59:	8d 50 01             	lea    0x1(%eax),%edx
  800d5c:	89 55 08             	mov    %edx,0x8(%ebp)
  800d5f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d62:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d65:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d68:	8a 12                	mov    (%edx),%dl
  800d6a:	88 10                	mov    %dl,(%eax)
  800d6c:	8a 00                	mov    (%eax),%al
  800d6e:	84 c0                	test   %al,%al
  800d70:	75 e4                	jne    800d56 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d72:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d75:	c9                   	leave  
  800d76:	c3                   	ret    

00800d77 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d77:	55                   	push   %ebp
  800d78:	89 e5                	mov    %esp,%ebp
  800d7a:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d80:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d83:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d8a:	eb 1f                	jmp    800dab <strncpy+0x34>
		*dst++ = *src;
  800d8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8f:	8d 50 01             	lea    0x1(%eax),%edx
  800d92:	89 55 08             	mov    %edx,0x8(%ebp)
  800d95:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d98:	8a 12                	mov    (%edx),%dl
  800d9a:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9f:	8a 00                	mov    (%eax),%al
  800da1:	84 c0                	test   %al,%al
  800da3:	74 03                	je     800da8 <strncpy+0x31>
			src++;
  800da5:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800da8:	ff 45 fc             	incl   -0x4(%ebp)
  800dab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dae:	3b 45 10             	cmp    0x10(%ebp),%eax
  800db1:	72 d9                	jb     800d8c <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800db3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800db6:	c9                   	leave  
  800db7:	c3                   	ret    

00800db8 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800db8:	55                   	push   %ebp
  800db9:	89 e5                	mov    %esp,%ebp
  800dbb:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800dc4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dc8:	74 30                	je     800dfa <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800dca:	eb 16                	jmp    800de2 <strlcpy+0x2a>
			*dst++ = *src++;
  800dcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcf:	8d 50 01             	lea    0x1(%eax),%edx
  800dd2:	89 55 08             	mov    %edx,0x8(%ebp)
  800dd5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dd8:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ddb:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dde:	8a 12                	mov    (%edx),%dl
  800de0:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800de2:	ff 4d 10             	decl   0x10(%ebp)
  800de5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800de9:	74 09                	je     800df4 <strlcpy+0x3c>
  800deb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dee:	8a 00                	mov    (%eax),%al
  800df0:	84 c0                	test   %al,%al
  800df2:	75 d8                	jne    800dcc <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800df4:	8b 45 08             	mov    0x8(%ebp),%eax
  800df7:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dfa:	8b 55 08             	mov    0x8(%ebp),%edx
  800dfd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e00:	29 c2                	sub    %eax,%edx
  800e02:	89 d0                	mov    %edx,%eax
}
  800e04:	c9                   	leave  
  800e05:	c3                   	ret    

00800e06 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e06:	55                   	push   %ebp
  800e07:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e09:	eb 06                	jmp    800e11 <strcmp+0xb>
		p++, q++;
  800e0b:	ff 45 08             	incl   0x8(%ebp)
  800e0e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e11:	8b 45 08             	mov    0x8(%ebp),%eax
  800e14:	8a 00                	mov    (%eax),%al
  800e16:	84 c0                	test   %al,%al
  800e18:	74 0e                	je     800e28 <strcmp+0x22>
  800e1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1d:	8a 10                	mov    (%eax),%dl
  800e1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e22:	8a 00                	mov    (%eax),%al
  800e24:	38 c2                	cmp    %al,%dl
  800e26:	74 e3                	je     800e0b <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e28:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2b:	8a 00                	mov    (%eax),%al
  800e2d:	0f b6 d0             	movzbl %al,%edx
  800e30:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e33:	8a 00                	mov    (%eax),%al
  800e35:	0f b6 c0             	movzbl %al,%eax
  800e38:	29 c2                	sub    %eax,%edx
  800e3a:	89 d0                	mov    %edx,%eax
}
  800e3c:	5d                   	pop    %ebp
  800e3d:	c3                   	ret    

00800e3e <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e3e:	55                   	push   %ebp
  800e3f:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e41:	eb 09                	jmp    800e4c <strncmp+0xe>
		n--, p++, q++;
  800e43:	ff 4d 10             	decl   0x10(%ebp)
  800e46:	ff 45 08             	incl   0x8(%ebp)
  800e49:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e4c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e50:	74 17                	je     800e69 <strncmp+0x2b>
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	8a 00                	mov    (%eax),%al
  800e57:	84 c0                	test   %al,%al
  800e59:	74 0e                	je     800e69 <strncmp+0x2b>
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	8a 10                	mov    (%eax),%dl
  800e60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e63:	8a 00                	mov    (%eax),%al
  800e65:	38 c2                	cmp    %al,%dl
  800e67:	74 da                	je     800e43 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e69:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e6d:	75 07                	jne    800e76 <strncmp+0x38>
		return 0;
  800e6f:	b8 00 00 00 00       	mov    $0x0,%eax
  800e74:	eb 14                	jmp    800e8a <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e76:	8b 45 08             	mov    0x8(%ebp),%eax
  800e79:	8a 00                	mov    (%eax),%al
  800e7b:	0f b6 d0             	movzbl %al,%edx
  800e7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e81:	8a 00                	mov    (%eax),%al
  800e83:	0f b6 c0             	movzbl %al,%eax
  800e86:	29 c2                	sub    %eax,%edx
  800e88:	89 d0                	mov    %edx,%eax
}
  800e8a:	5d                   	pop    %ebp
  800e8b:	c3                   	ret    

00800e8c <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e8c:	55                   	push   %ebp
  800e8d:	89 e5                	mov    %esp,%ebp
  800e8f:	83 ec 04             	sub    $0x4,%esp
  800e92:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e95:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e98:	eb 12                	jmp    800eac <strchr+0x20>
		if (*s == c)
  800e9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9d:	8a 00                	mov    (%eax),%al
  800e9f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ea2:	75 05                	jne    800ea9 <strchr+0x1d>
			return (char *) s;
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	eb 11                	jmp    800eba <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ea9:	ff 45 08             	incl   0x8(%ebp)
  800eac:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaf:	8a 00                	mov    (%eax),%al
  800eb1:	84 c0                	test   %al,%al
  800eb3:	75 e5                	jne    800e9a <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800eb5:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800eba:	c9                   	leave  
  800ebb:	c3                   	ret    

00800ebc <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ebc:	55                   	push   %ebp
  800ebd:	89 e5                	mov    %esp,%ebp
  800ebf:	83 ec 04             	sub    $0x4,%esp
  800ec2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec5:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ec8:	eb 0d                	jmp    800ed7 <strfind+0x1b>
		if (*s == c)
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	8a 00                	mov    (%eax),%al
  800ecf:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ed2:	74 0e                	je     800ee2 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800ed4:	ff 45 08             	incl   0x8(%ebp)
  800ed7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eda:	8a 00                	mov    (%eax),%al
  800edc:	84 c0                	test   %al,%al
  800ede:	75 ea                	jne    800eca <strfind+0xe>
  800ee0:	eb 01                	jmp    800ee3 <strfind+0x27>
		if (*s == c)
			break;
  800ee2:	90                   	nop
	return (char *) s;
  800ee3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ee6:	c9                   	leave  
  800ee7:	c3                   	ret    

00800ee8 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ee8:	55                   	push   %ebp
  800ee9:	89 e5                	mov    %esp,%ebp
  800eeb:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800eee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ef4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ef8:	76 63                	jbe    800f5d <memset+0x75>
		uint64 data_block = c;
  800efa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efd:	99                   	cltd   
  800efe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f01:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f07:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f0a:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f0e:	c1 e0 08             	shl    $0x8,%eax
  800f11:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f14:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f1a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f1d:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f21:	c1 e0 10             	shl    $0x10,%eax
  800f24:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f27:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f2a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f2d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f30:	89 c2                	mov    %eax,%edx
  800f32:	b8 00 00 00 00       	mov    $0x0,%eax
  800f37:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f3a:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f3d:	eb 18                	jmp    800f57 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f3f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f42:	8d 41 08             	lea    0x8(%ecx),%eax
  800f45:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f4b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f4e:	89 01                	mov    %eax,(%ecx)
  800f50:	89 51 04             	mov    %edx,0x4(%ecx)
  800f53:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f57:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f5b:	77 e2                	ja     800f3f <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f5d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f61:	74 23                	je     800f86 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f63:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f66:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f69:	eb 0e                	jmp    800f79 <memset+0x91>
			*p8++ = (uint8)c;
  800f6b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f6e:	8d 50 01             	lea    0x1(%eax),%edx
  800f71:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f74:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f77:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f79:	8b 45 10             	mov    0x10(%ebp),%eax
  800f7c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f7f:	89 55 10             	mov    %edx,0x10(%ebp)
  800f82:	85 c0                	test   %eax,%eax
  800f84:	75 e5                	jne    800f6b <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f86:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f89:	c9                   	leave  
  800f8a:	c3                   	ret    

00800f8b <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f8b:	55                   	push   %ebp
  800f8c:	89 e5                	mov    %esp,%ebp
  800f8e:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f94:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f97:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f9d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fa1:	76 24                	jbe    800fc7 <memcpy+0x3c>
		while(n >= 8){
  800fa3:	eb 1c                	jmp    800fc1 <memcpy+0x36>
			*d64 = *s64;
  800fa5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fa8:	8b 50 04             	mov    0x4(%eax),%edx
  800fab:	8b 00                	mov    (%eax),%eax
  800fad:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fb0:	89 01                	mov    %eax,(%ecx)
  800fb2:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fb5:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fb9:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fbd:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fc1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fc5:	77 de                	ja     800fa5 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fc7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fcb:	74 31                	je     800ffe <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fcd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fd0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fd3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fd9:	eb 16                	jmp    800ff1 <memcpy+0x66>
			*d8++ = *s8++;
  800fdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fde:	8d 50 01             	lea    0x1(%eax),%edx
  800fe1:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fe4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fea:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fed:	8a 12                	mov    (%edx),%dl
  800fef:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800ff1:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff4:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ff7:	89 55 10             	mov    %edx,0x10(%ebp)
  800ffa:	85 c0                	test   %eax,%eax
  800ffc:	75 dd                	jne    800fdb <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800ffe:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801001:	c9                   	leave  
  801002:	c3                   	ret    

00801003 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801003:	55                   	push   %ebp
  801004:	89 e5                	mov    %esp,%ebp
  801006:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801009:	8b 45 0c             	mov    0xc(%ebp),%eax
  80100c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80100f:	8b 45 08             	mov    0x8(%ebp),%eax
  801012:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801015:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801018:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80101b:	73 50                	jae    80106d <memmove+0x6a>
  80101d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801020:	8b 45 10             	mov    0x10(%ebp),%eax
  801023:	01 d0                	add    %edx,%eax
  801025:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801028:	76 43                	jbe    80106d <memmove+0x6a>
		s += n;
  80102a:	8b 45 10             	mov    0x10(%ebp),%eax
  80102d:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801030:	8b 45 10             	mov    0x10(%ebp),%eax
  801033:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801036:	eb 10                	jmp    801048 <memmove+0x45>
			*--d = *--s;
  801038:	ff 4d f8             	decl   -0x8(%ebp)
  80103b:	ff 4d fc             	decl   -0x4(%ebp)
  80103e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801041:	8a 10                	mov    (%eax),%dl
  801043:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801046:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801048:	8b 45 10             	mov    0x10(%ebp),%eax
  80104b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80104e:	89 55 10             	mov    %edx,0x10(%ebp)
  801051:	85 c0                	test   %eax,%eax
  801053:	75 e3                	jne    801038 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801055:	eb 23                	jmp    80107a <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801057:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105a:	8d 50 01             	lea    0x1(%eax),%edx
  80105d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801060:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801063:	8d 4a 01             	lea    0x1(%edx),%ecx
  801066:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801069:	8a 12                	mov    (%edx),%dl
  80106b:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80106d:	8b 45 10             	mov    0x10(%ebp),%eax
  801070:	8d 50 ff             	lea    -0x1(%eax),%edx
  801073:	89 55 10             	mov    %edx,0x10(%ebp)
  801076:	85 c0                	test   %eax,%eax
  801078:	75 dd                	jne    801057 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80107a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80107d:	c9                   	leave  
  80107e:	c3                   	ret    

0080107f <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80107f:	55                   	push   %ebp
  801080:	89 e5                	mov    %esp,%ebp
  801082:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801085:	8b 45 08             	mov    0x8(%ebp),%eax
  801088:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80108b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108e:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801091:	eb 2a                	jmp    8010bd <memcmp+0x3e>
		if (*s1 != *s2)
  801093:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801096:	8a 10                	mov    (%eax),%dl
  801098:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80109b:	8a 00                	mov    (%eax),%al
  80109d:	38 c2                	cmp    %al,%dl
  80109f:	74 16                	je     8010b7 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010a1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a4:	8a 00                	mov    (%eax),%al
  8010a6:	0f b6 d0             	movzbl %al,%edx
  8010a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ac:	8a 00                	mov    (%eax),%al
  8010ae:	0f b6 c0             	movzbl %al,%eax
  8010b1:	29 c2                	sub    %eax,%edx
  8010b3:	89 d0                	mov    %edx,%eax
  8010b5:	eb 18                	jmp    8010cf <memcmp+0x50>
		s1++, s2++;
  8010b7:	ff 45 fc             	incl   -0x4(%ebp)
  8010ba:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010c3:	89 55 10             	mov    %edx,0x10(%ebp)
  8010c6:	85 c0                	test   %eax,%eax
  8010c8:	75 c9                	jne    801093 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010ca:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010cf:	c9                   	leave  
  8010d0:	c3                   	ret    

008010d1 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010d1:	55                   	push   %ebp
  8010d2:	89 e5                	mov    %esp,%ebp
  8010d4:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010d7:	8b 55 08             	mov    0x8(%ebp),%edx
  8010da:	8b 45 10             	mov    0x10(%ebp),%eax
  8010dd:	01 d0                	add    %edx,%eax
  8010df:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010e2:	eb 15                	jmp    8010f9 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e7:	8a 00                	mov    (%eax),%al
  8010e9:	0f b6 d0             	movzbl %al,%edx
  8010ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ef:	0f b6 c0             	movzbl %al,%eax
  8010f2:	39 c2                	cmp    %eax,%edx
  8010f4:	74 0d                	je     801103 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010f6:	ff 45 08             	incl   0x8(%ebp)
  8010f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fc:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010ff:	72 e3                	jb     8010e4 <memfind+0x13>
  801101:	eb 01                	jmp    801104 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801103:	90                   	nop
	return (void *) s;
  801104:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801107:	c9                   	leave  
  801108:	c3                   	ret    

00801109 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801109:	55                   	push   %ebp
  80110a:	89 e5                	mov    %esp,%ebp
  80110c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80110f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801116:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80111d:	eb 03                	jmp    801122 <strtol+0x19>
		s++;
  80111f:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801122:	8b 45 08             	mov    0x8(%ebp),%eax
  801125:	8a 00                	mov    (%eax),%al
  801127:	3c 20                	cmp    $0x20,%al
  801129:	74 f4                	je     80111f <strtol+0x16>
  80112b:	8b 45 08             	mov    0x8(%ebp),%eax
  80112e:	8a 00                	mov    (%eax),%al
  801130:	3c 09                	cmp    $0x9,%al
  801132:	74 eb                	je     80111f <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801134:	8b 45 08             	mov    0x8(%ebp),%eax
  801137:	8a 00                	mov    (%eax),%al
  801139:	3c 2b                	cmp    $0x2b,%al
  80113b:	75 05                	jne    801142 <strtol+0x39>
		s++;
  80113d:	ff 45 08             	incl   0x8(%ebp)
  801140:	eb 13                	jmp    801155 <strtol+0x4c>
	else if (*s == '-')
  801142:	8b 45 08             	mov    0x8(%ebp),%eax
  801145:	8a 00                	mov    (%eax),%al
  801147:	3c 2d                	cmp    $0x2d,%al
  801149:	75 0a                	jne    801155 <strtol+0x4c>
		s++, neg = 1;
  80114b:	ff 45 08             	incl   0x8(%ebp)
  80114e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801155:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801159:	74 06                	je     801161 <strtol+0x58>
  80115b:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80115f:	75 20                	jne    801181 <strtol+0x78>
  801161:	8b 45 08             	mov    0x8(%ebp),%eax
  801164:	8a 00                	mov    (%eax),%al
  801166:	3c 30                	cmp    $0x30,%al
  801168:	75 17                	jne    801181 <strtol+0x78>
  80116a:	8b 45 08             	mov    0x8(%ebp),%eax
  80116d:	40                   	inc    %eax
  80116e:	8a 00                	mov    (%eax),%al
  801170:	3c 78                	cmp    $0x78,%al
  801172:	75 0d                	jne    801181 <strtol+0x78>
		s += 2, base = 16;
  801174:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801178:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80117f:	eb 28                	jmp    8011a9 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801181:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801185:	75 15                	jne    80119c <strtol+0x93>
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	8a 00                	mov    (%eax),%al
  80118c:	3c 30                	cmp    $0x30,%al
  80118e:	75 0c                	jne    80119c <strtol+0x93>
		s++, base = 8;
  801190:	ff 45 08             	incl   0x8(%ebp)
  801193:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80119a:	eb 0d                	jmp    8011a9 <strtol+0xa0>
	else if (base == 0)
  80119c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a0:	75 07                	jne    8011a9 <strtol+0xa0>
		base = 10;
  8011a2:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ac:	8a 00                	mov    (%eax),%al
  8011ae:	3c 2f                	cmp    $0x2f,%al
  8011b0:	7e 19                	jle    8011cb <strtol+0xc2>
  8011b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b5:	8a 00                	mov    (%eax),%al
  8011b7:	3c 39                	cmp    $0x39,%al
  8011b9:	7f 10                	jg     8011cb <strtol+0xc2>
			dig = *s - '0';
  8011bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011be:	8a 00                	mov    (%eax),%al
  8011c0:	0f be c0             	movsbl %al,%eax
  8011c3:	83 e8 30             	sub    $0x30,%eax
  8011c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011c9:	eb 42                	jmp    80120d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ce:	8a 00                	mov    (%eax),%al
  8011d0:	3c 60                	cmp    $0x60,%al
  8011d2:	7e 19                	jle    8011ed <strtol+0xe4>
  8011d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d7:	8a 00                	mov    (%eax),%al
  8011d9:	3c 7a                	cmp    $0x7a,%al
  8011db:	7f 10                	jg     8011ed <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	8a 00                	mov    (%eax),%al
  8011e2:	0f be c0             	movsbl %al,%eax
  8011e5:	83 e8 57             	sub    $0x57,%eax
  8011e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011eb:	eb 20                	jmp    80120d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f0:	8a 00                	mov    (%eax),%al
  8011f2:	3c 40                	cmp    $0x40,%al
  8011f4:	7e 39                	jle    80122f <strtol+0x126>
  8011f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f9:	8a 00                	mov    (%eax),%al
  8011fb:	3c 5a                	cmp    $0x5a,%al
  8011fd:	7f 30                	jg     80122f <strtol+0x126>
			dig = *s - 'A' + 10;
  8011ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801202:	8a 00                	mov    (%eax),%al
  801204:	0f be c0             	movsbl %al,%eax
  801207:	83 e8 37             	sub    $0x37,%eax
  80120a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80120d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801210:	3b 45 10             	cmp    0x10(%ebp),%eax
  801213:	7d 19                	jge    80122e <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801215:	ff 45 08             	incl   0x8(%ebp)
  801218:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121b:	0f af 45 10          	imul   0x10(%ebp),%eax
  80121f:	89 c2                	mov    %eax,%edx
  801221:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801224:	01 d0                	add    %edx,%eax
  801226:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801229:	e9 7b ff ff ff       	jmp    8011a9 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80122e:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80122f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801233:	74 08                	je     80123d <strtol+0x134>
		*endptr = (char *) s;
  801235:	8b 45 0c             	mov    0xc(%ebp),%eax
  801238:	8b 55 08             	mov    0x8(%ebp),%edx
  80123b:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80123d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801241:	74 07                	je     80124a <strtol+0x141>
  801243:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801246:	f7 d8                	neg    %eax
  801248:	eb 03                	jmp    80124d <strtol+0x144>
  80124a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80124d:	c9                   	leave  
  80124e:	c3                   	ret    

0080124f <ltostr>:

void
ltostr(long value, char *str)
{
  80124f:	55                   	push   %ebp
  801250:	89 e5                	mov    %esp,%ebp
  801252:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801255:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80125c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801263:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801267:	79 13                	jns    80127c <ltostr+0x2d>
	{
		neg = 1;
  801269:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801270:	8b 45 0c             	mov    0xc(%ebp),%eax
  801273:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801276:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801279:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80127c:	8b 45 08             	mov    0x8(%ebp),%eax
  80127f:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801284:	99                   	cltd   
  801285:	f7 f9                	idiv   %ecx
  801287:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80128a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80128d:	8d 50 01             	lea    0x1(%eax),%edx
  801290:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801293:	89 c2                	mov    %eax,%edx
  801295:	8b 45 0c             	mov    0xc(%ebp),%eax
  801298:	01 d0                	add    %edx,%eax
  80129a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80129d:	83 c2 30             	add    $0x30,%edx
  8012a0:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012a2:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012a5:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012aa:	f7 e9                	imul   %ecx
  8012ac:	c1 fa 02             	sar    $0x2,%edx
  8012af:	89 c8                	mov    %ecx,%eax
  8012b1:	c1 f8 1f             	sar    $0x1f,%eax
  8012b4:	29 c2                	sub    %eax,%edx
  8012b6:	89 d0                	mov    %edx,%eax
  8012b8:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012bb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012bf:	75 bb                	jne    80127c <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012c1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012cb:	48                   	dec    %eax
  8012cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012cf:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012d3:	74 3d                	je     801312 <ltostr+0xc3>
		start = 1 ;
  8012d5:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012dc:	eb 34                	jmp    801312 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012de:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e4:	01 d0                	add    %edx,%eax
  8012e6:	8a 00                	mov    (%eax),%al
  8012e8:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012eb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f1:	01 c2                	add    %eax,%edx
  8012f3:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f9:	01 c8                	add    %ecx,%eax
  8012fb:	8a 00                	mov    (%eax),%al
  8012fd:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012ff:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801302:	8b 45 0c             	mov    0xc(%ebp),%eax
  801305:	01 c2                	add    %eax,%edx
  801307:	8a 45 eb             	mov    -0x15(%ebp),%al
  80130a:	88 02                	mov    %al,(%edx)
		start++ ;
  80130c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80130f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801312:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801315:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801318:	7c c4                	jl     8012de <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80131a:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80131d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801320:	01 d0                	add    %edx,%eax
  801322:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801325:	90                   	nop
  801326:	c9                   	leave  
  801327:	c3                   	ret    

00801328 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801328:	55                   	push   %ebp
  801329:	89 e5                	mov    %esp,%ebp
  80132b:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80132e:	ff 75 08             	pushl  0x8(%ebp)
  801331:	e8 c4 f9 ff ff       	call   800cfa <strlen>
  801336:	83 c4 04             	add    $0x4,%esp
  801339:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80133c:	ff 75 0c             	pushl  0xc(%ebp)
  80133f:	e8 b6 f9 ff ff       	call   800cfa <strlen>
  801344:	83 c4 04             	add    $0x4,%esp
  801347:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80134a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801351:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801358:	eb 17                	jmp    801371 <strcconcat+0x49>
		final[s] = str1[s] ;
  80135a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80135d:	8b 45 10             	mov    0x10(%ebp),%eax
  801360:	01 c2                	add    %eax,%edx
  801362:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801365:	8b 45 08             	mov    0x8(%ebp),%eax
  801368:	01 c8                	add    %ecx,%eax
  80136a:	8a 00                	mov    (%eax),%al
  80136c:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80136e:	ff 45 fc             	incl   -0x4(%ebp)
  801371:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801374:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801377:	7c e1                	jl     80135a <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801379:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801380:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801387:	eb 1f                	jmp    8013a8 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801389:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80138c:	8d 50 01             	lea    0x1(%eax),%edx
  80138f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801392:	89 c2                	mov    %eax,%edx
  801394:	8b 45 10             	mov    0x10(%ebp),%eax
  801397:	01 c2                	add    %eax,%edx
  801399:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80139c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139f:	01 c8                	add    %ecx,%eax
  8013a1:	8a 00                	mov    (%eax),%al
  8013a3:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013a5:	ff 45 f8             	incl   -0x8(%ebp)
  8013a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013ab:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013ae:	7c d9                	jl     801389 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b6:	01 d0                	add    %edx,%eax
  8013b8:	c6 00 00             	movb   $0x0,(%eax)
}
  8013bb:	90                   	nop
  8013bc:	c9                   	leave  
  8013bd:	c3                   	ret    

008013be <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013be:	55                   	push   %ebp
  8013bf:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013c1:	8b 45 14             	mov    0x14(%ebp),%eax
  8013c4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8013cd:	8b 00                	mov    (%eax),%eax
  8013cf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8013d9:	01 d0                	add    %edx,%eax
  8013db:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013e1:	eb 0c                	jmp    8013ef <strsplit+0x31>
			*string++ = 0;
  8013e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e6:	8d 50 01             	lea    0x1(%eax),%edx
  8013e9:	89 55 08             	mov    %edx,0x8(%ebp)
  8013ec:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f2:	8a 00                	mov    (%eax),%al
  8013f4:	84 c0                	test   %al,%al
  8013f6:	74 18                	je     801410 <strsplit+0x52>
  8013f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fb:	8a 00                	mov    (%eax),%al
  8013fd:	0f be c0             	movsbl %al,%eax
  801400:	50                   	push   %eax
  801401:	ff 75 0c             	pushl  0xc(%ebp)
  801404:	e8 83 fa ff ff       	call   800e8c <strchr>
  801409:	83 c4 08             	add    $0x8,%esp
  80140c:	85 c0                	test   %eax,%eax
  80140e:	75 d3                	jne    8013e3 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801410:	8b 45 08             	mov    0x8(%ebp),%eax
  801413:	8a 00                	mov    (%eax),%al
  801415:	84 c0                	test   %al,%al
  801417:	74 5a                	je     801473 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801419:	8b 45 14             	mov    0x14(%ebp),%eax
  80141c:	8b 00                	mov    (%eax),%eax
  80141e:	83 f8 0f             	cmp    $0xf,%eax
  801421:	75 07                	jne    80142a <strsplit+0x6c>
		{
			return 0;
  801423:	b8 00 00 00 00       	mov    $0x0,%eax
  801428:	eb 66                	jmp    801490 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80142a:	8b 45 14             	mov    0x14(%ebp),%eax
  80142d:	8b 00                	mov    (%eax),%eax
  80142f:	8d 48 01             	lea    0x1(%eax),%ecx
  801432:	8b 55 14             	mov    0x14(%ebp),%edx
  801435:	89 0a                	mov    %ecx,(%edx)
  801437:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80143e:	8b 45 10             	mov    0x10(%ebp),%eax
  801441:	01 c2                	add    %eax,%edx
  801443:	8b 45 08             	mov    0x8(%ebp),%eax
  801446:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801448:	eb 03                	jmp    80144d <strsplit+0x8f>
			string++;
  80144a:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80144d:	8b 45 08             	mov    0x8(%ebp),%eax
  801450:	8a 00                	mov    (%eax),%al
  801452:	84 c0                	test   %al,%al
  801454:	74 8b                	je     8013e1 <strsplit+0x23>
  801456:	8b 45 08             	mov    0x8(%ebp),%eax
  801459:	8a 00                	mov    (%eax),%al
  80145b:	0f be c0             	movsbl %al,%eax
  80145e:	50                   	push   %eax
  80145f:	ff 75 0c             	pushl  0xc(%ebp)
  801462:	e8 25 fa ff ff       	call   800e8c <strchr>
  801467:	83 c4 08             	add    $0x8,%esp
  80146a:	85 c0                	test   %eax,%eax
  80146c:	74 dc                	je     80144a <strsplit+0x8c>
			string++;
	}
  80146e:	e9 6e ff ff ff       	jmp    8013e1 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801473:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801474:	8b 45 14             	mov    0x14(%ebp),%eax
  801477:	8b 00                	mov    (%eax),%eax
  801479:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801480:	8b 45 10             	mov    0x10(%ebp),%eax
  801483:	01 d0                	add    %edx,%eax
  801485:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80148b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801490:	c9                   	leave  
  801491:	c3                   	ret    

00801492 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801492:	55                   	push   %ebp
  801493:	89 e5                	mov    %esp,%ebp
  801495:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801498:	8b 45 08             	mov    0x8(%ebp),%eax
  80149b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80149e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014a5:	eb 4a                	jmp    8014f1 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014a7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ad:	01 c2                	add    %eax,%edx
  8014af:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b5:	01 c8                	add    %ecx,%eax
  8014b7:	8a 00                	mov    (%eax),%al
  8014b9:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014bb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c1:	01 d0                	add    %edx,%eax
  8014c3:	8a 00                	mov    (%eax),%al
  8014c5:	3c 40                	cmp    $0x40,%al
  8014c7:	7e 25                	jle    8014ee <str2lower+0x5c>
  8014c9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014cf:	01 d0                	add    %edx,%eax
  8014d1:	8a 00                	mov    (%eax),%al
  8014d3:	3c 5a                	cmp    $0x5a,%al
  8014d5:	7f 17                	jg     8014ee <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014d7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014da:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dd:	01 d0                	add    %edx,%eax
  8014df:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014e2:	8b 55 08             	mov    0x8(%ebp),%edx
  8014e5:	01 ca                	add    %ecx,%edx
  8014e7:	8a 12                	mov    (%edx),%dl
  8014e9:	83 c2 20             	add    $0x20,%edx
  8014ec:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014ee:	ff 45 fc             	incl   -0x4(%ebp)
  8014f1:	ff 75 0c             	pushl  0xc(%ebp)
  8014f4:	e8 01 f8 ff ff       	call   800cfa <strlen>
  8014f9:	83 c4 04             	add    $0x4,%esp
  8014fc:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014ff:	7f a6                	jg     8014a7 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801501:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801504:	c9                   	leave  
  801505:	c3                   	ret    

00801506 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801506:	55                   	push   %ebp
  801507:	89 e5                	mov    %esp,%ebp
  801509:	57                   	push   %edi
  80150a:	56                   	push   %esi
  80150b:	53                   	push   %ebx
  80150c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80150f:	8b 45 08             	mov    0x8(%ebp),%eax
  801512:	8b 55 0c             	mov    0xc(%ebp),%edx
  801515:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801518:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80151b:	8b 7d 18             	mov    0x18(%ebp),%edi
  80151e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801521:	cd 30                	int    $0x30
  801523:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801526:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801529:	83 c4 10             	add    $0x10,%esp
  80152c:	5b                   	pop    %ebx
  80152d:	5e                   	pop    %esi
  80152e:	5f                   	pop    %edi
  80152f:	5d                   	pop    %ebp
  801530:	c3                   	ret    

00801531 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801531:	55                   	push   %ebp
  801532:	89 e5                	mov    %esp,%ebp
  801534:	83 ec 04             	sub    $0x4,%esp
  801537:	8b 45 10             	mov    0x10(%ebp),%eax
  80153a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80153d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801540:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801544:	8b 45 08             	mov    0x8(%ebp),%eax
  801547:	6a 00                	push   $0x0
  801549:	51                   	push   %ecx
  80154a:	52                   	push   %edx
  80154b:	ff 75 0c             	pushl  0xc(%ebp)
  80154e:	50                   	push   %eax
  80154f:	6a 00                	push   $0x0
  801551:	e8 b0 ff ff ff       	call   801506 <syscall>
  801556:	83 c4 18             	add    $0x18,%esp
}
  801559:	90                   	nop
  80155a:	c9                   	leave  
  80155b:	c3                   	ret    

0080155c <sys_cgetc>:

int
sys_cgetc(void)
{
  80155c:	55                   	push   %ebp
  80155d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80155f:	6a 00                	push   $0x0
  801561:	6a 00                	push   $0x0
  801563:	6a 00                	push   $0x0
  801565:	6a 00                	push   $0x0
  801567:	6a 00                	push   $0x0
  801569:	6a 02                	push   $0x2
  80156b:	e8 96 ff ff ff       	call   801506 <syscall>
  801570:	83 c4 18             	add    $0x18,%esp
}
  801573:	c9                   	leave  
  801574:	c3                   	ret    

00801575 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801575:	55                   	push   %ebp
  801576:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801578:	6a 00                	push   $0x0
  80157a:	6a 00                	push   $0x0
  80157c:	6a 00                	push   $0x0
  80157e:	6a 00                	push   $0x0
  801580:	6a 00                	push   $0x0
  801582:	6a 03                	push   $0x3
  801584:	e8 7d ff ff ff       	call   801506 <syscall>
  801589:	83 c4 18             	add    $0x18,%esp
}
  80158c:	90                   	nop
  80158d:	c9                   	leave  
  80158e:	c3                   	ret    

0080158f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80158f:	55                   	push   %ebp
  801590:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801592:	6a 00                	push   $0x0
  801594:	6a 00                	push   $0x0
  801596:	6a 00                	push   $0x0
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 04                	push   $0x4
  80159e:	e8 63 ff ff ff       	call   801506 <syscall>
  8015a3:	83 c4 18             	add    $0x18,%esp
}
  8015a6:	90                   	nop
  8015a7:	c9                   	leave  
  8015a8:	c3                   	ret    

008015a9 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015a9:	55                   	push   %ebp
  8015aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015af:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b2:	6a 00                	push   $0x0
  8015b4:	6a 00                	push   $0x0
  8015b6:	6a 00                	push   $0x0
  8015b8:	52                   	push   %edx
  8015b9:	50                   	push   %eax
  8015ba:	6a 08                	push   $0x8
  8015bc:	e8 45 ff ff ff       	call   801506 <syscall>
  8015c1:	83 c4 18             	add    $0x18,%esp
}
  8015c4:	c9                   	leave  
  8015c5:	c3                   	ret    

008015c6 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015c6:	55                   	push   %ebp
  8015c7:	89 e5                	mov    %esp,%ebp
  8015c9:	56                   	push   %esi
  8015ca:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015cb:	8b 75 18             	mov    0x18(%ebp),%esi
  8015ce:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015d1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015da:	56                   	push   %esi
  8015db:	53                   	push   %ebx
  8015dc:	51                   	push   %ecx
  8015dd:	52                   	push   %edx
  8015de:	50                   	push   %eax
  8015df:	6a 09                	push   $0x9
  8015e1:	e8 20 ff ff ff       	call   801506 <syscall>
  8015e6:	83 c4 18             	add    $0x18,%esp
}
  8015e9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015ec:	5b                   	pop    %ebx
  8015ed:	5e                   	pop    %esi
  8015ee:	5d                   	pop    %ebp
  8015ef:	c3                   	ret    

008015f0 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8015f0:	55                   	push   %ebp
  8015f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8015f3:	6a 00                	push   $0x0
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	ff 75 08             	pushl  0x8(%ebp)
  8015fe:	6a 0a                	push   $0xa
  801600:	e8 01 ff ff ff       	call   801506 <syscall>
  801605:	83 c4 18             	add    $0x18,%esp
}
  801608:	c9                   	leave  
  801609:	c3                   	ret    

0080160a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80160a:	55                   	push   %ebp
  80160b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80160d:	6a 00                	push   $0x0
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	ff 75 0c             	pushl  0xc(%ebp)
  801616:	ff 75 08             	pushl  0x8(%ebp)
  801619:	6a 0b                	push   $0xb
  80161b:	e8 e6 fe ff ff       	call   801506 <syscall>
  801620:	83 c4 18             	add    $0x18,%esp
}
  801623:	c9                   	leave  
  801624:	c3                   	ret    

00801625 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801625:	55                   	push   %ebp
  801626:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801628:	6a 00                	push   $0x0
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 00                	push   $0x0
  801632:	6a 0c                	push   $0xc
  801634:	e8 cd fe ff ff       	call   801506 <syscall>
  801639:	83 c4 18             	add    $0x18,%esp
}
  80163c:	c9                   	leave  
  80163d:	c3                   	ret    

0080163e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80163e:	55                   	push   %ebp
  80163f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801641:	6a 00                	push   $0x0
  801643:	6a 00                	push   $0x0
  801645:	6a 00                	push   $0x0
  801647:	6a 00                	push   $0x0
  801649:	6a 00                	push   $0x0
  80164b:	6a 0d                	push   $0xd
  80164d:	e8 b4 fe ff ff       	call   801506 <syscall>
  801652:	83 c4 18             	add    $0x18,%esp
}
  801655:	c9                   	leave  
  801656:	c3                   	ret    

00801657 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801657:	55                   	push   %ebp
  801658:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80165a:	6a 00                	push   $0x0
  80165c:	6a 00                	push   $0x0
  80165e:	6a 00                	push   $0x0
  801660:	6a 00                	push   $0x0
  801662:	6a 00                	push   $0x0
  801664:	6a 0e                	push   $0xe
  801666:	e8 9b fe ff ff       	call   801506 <syscall>
  80166b:	83 c4 18             	add    $0x18,%esp
}
  80166e:	c9                   	leave  
  80166f:	c3                   	ret    

00801670 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801670:	55                   	push   %ebp
  801671:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801673:	6a 00                	push   $0x0
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	6a 00                	push   $0x0
  80167d:	6a 0f                	push   $0xf
  80167f:	e8 82 fe ff ff       	call   801506 <syscall>
  801684:	83 c4 18             	add    $0x18,%esp
}
  801687:	c9                   	leave  
  801688:	c3                   	ret    

00801689 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801689:	55                   	push   %ebp
  80168a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	ff 75 08             	pushl  0x8(%ebp)
  801697:	6a 10                	push   $0x10
  801699:	e8 68 fe ff ff       	call   801506 <syscall>
  80169e:	83 c4 18             	add    $0x18,%esp
}
  8016a1:	c9                   	leave  
  8016a2:	c3                   	ret    

008016a3 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016a3:	55                   	push   %ebp
  8016a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 00                	push   $0x0
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 00                	push   $0x0
  8016b0:	6a 11                	push   $0x11
  8016b2:	e8 4f fe ff ff       	call   801506 <syscall>
  8016b7:	83 c4 18             	add    $0x18,%esp
}
  8016ba:	90                   	nop
  8016bb:	c9                   	leave  
  8016bc:	c3                   	ret    

008016bd <sys_cputc>:

void
sys_cputc(const char c)
{
  8016bd:	55                   	push   %ebp
  8016be:	89 e5                	mov    %esp,%ebp
  8016c0:	83 ec 04             	sub    $0x4,%esp
  8016c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016c9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016cd:	6a 00                	push   $0x0
  8016cf:	6a 00                	push   $0x0
  8016d1:	6a 00                	push   $0x0
  8016d3:	6a 00                	push   $0x0
  8016d5:	50                   	push   %eax
  8016d6:	6a 01                	push   $0x1
  8016d8:	e8 29 fe ff ff       	call   801506 <syscall>
  8016dd:	83 c4 18             	add    $0x18,%esp
}
  8016e0:	90                   	nop
  8016e1:	c9                   	leave  
  8016e2:	c3                   	ret    

008016e3 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016e3:	55                   	push   %ebp
  8016e4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 00                	push   $0x0
  8016ea:	6a 00                	push   $0x0
  8016ec:	6a 00                	push   $0x0
  8016ee:	6a 00                	push   $0x0
  8016f0:	6a 14                	push   $0x14
  8016f2:	e8 0f fe ff ff       	call   801506 <syscall>
  8016f7:	83 c4 18             	add    $0x18,%esp
}
  8016fa:	90                   	nop
  8016fb:	c9                   	leave  
  8016fc:	c3                   	ret    

008016fd <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8016fd:	55                   	push   %ebp
  8016fe:	89 e5                	mov    %esp,%ebp
  801700:	83 ec 04             	sub    $0x4,%esp
  801703:	8b 45 10             	mov    0x10(%ebp),%eax
  801706:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801709:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80170c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801710:	8b 45 08             	mov    0x8(%ebp),%eax
  801713:	6a 00                	push   $0x0
  801715:	51                   	push   %ecx
  801716:	52                   	push   %edx
  801717:	ff 75 0c             	pushl  0xc(%ebp)
  80171a:	50                   	push   %eax
  80171b:	6a 15                	push   $0x15
  80171d:	e8 e4 fd ff ff       	call   801506 <syscall>
  801722:	83 c4 18             	add    $0x18,%esp
}
  801725:	c9                   	leave  
  801726:	c3                   	ret    

00801727 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801727:	55                   	push   %ebp
  801728:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80172a:	8b 55 10             	mov    0x10(%ebp),%edx
  80172d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	52                   	push   %edx
  801735:	50                   	push   %eax
  801736:	ff 75 08             	pushl  0x8(%ebp)
  801739:	6a 16                	push   $0x16
  80173b:	e8 c6 fd ff ff       	call   801506 <syscall>
  801740:	83 c4 18             	add    $0x18,%esp
}
  801743:	c9                   	leave  
  801744:	c3                   	ret    

00801745 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801745:	55                   	push   %ebp
  801746:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801748:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174b:	8b 45 08             	mov    0x8(%ebp),%eax
  80174e:	6a 00                	push   $0x0
  801750:	6a 00                	push   $0x0
  801752:	6a 00                	push   $0x0
  801754:	52                   	push   %edx
  801755:	50                   	push   %eax
  801756:	6a 17                	push   $0x17
  801758:	e8 a9 fd ff ff       	call   801506 <syscall>
  80175d:	83 c4 18             	add    $0x18,%esp
}
  801760:	c9                   	leave  
  801761:	c3                   	ret    

00801762 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801762:	55                   	push   %ebp
  801763:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801765:	8b 55 0c             	mov    0xc(%ebp),%edx
  801768:	8b 45 08             	mov    0x8(%ebp),%eax
  80176b:	6a 00                	push   $0x0
  80176d:	6a 00                	push   $0x0
  80176f:	6a 00                	push   $0x0
  801771:	52                   	push   %edx
  801772:	50                   	push   %eax
  801773:	6a 18                	push   $0x18
  801775:	e8 8c fd ff ff       	call   801506 <syscall>
  80177a:	83 c4 18             	add    $0x18,%esp
}
  80177d:	c9                   	leave  
  80177e:	c3                   	ret    

0080177f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80177f:	55                   	push   %ebp
  801780:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801782:	8b 45 08             	mov    0x8(%ebp),%eax
  801785:	6a 00                	push   $0x0
  801787:	ff 75 14             	pushl  0x14(%ebp)
  80178a:	ff 75 10             	pushl  0x10(%ebp)
  80178d:	ff 75 0c             	pushl  0xc(%ebp)
  801790:	50                   	push   %eax
  801791:	6a 19                	push   $0x19
  801793:	e8 6e fd ff ff       	call   801506 <syscall>
  801798:	83 c4 18             	add    $0x18,%esp
}
  80179b:	c9                   	leave  
  80179c:	c3                   	ret    

0080179d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80179d:	55                   	push   %ebp
  80179e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 00                	push   $0x0
  8017ab:	50                   	push   %eax
  8017ac:	6a 1a                	push   $0x1a
  8017ae:	e8 53 fd ff ff       	call   801506 <syscall>
  8017b3:	83 c4 18             	add    $0x18,%esp
}
  8017b6:	90                   	nop
  8017b7:	c9                   	leave  
  8017b8:	c3                   	ret    

008017b9 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017b9:	55                   	push   %ebp
  8017ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 00                	push   $0x0
  8017c7:	50                   	push   %eax
  8017c8:	6a 1b                	push   $0x1b
  8017ca:	e8 37 fd ff ff       	call   801506 <syscall>
  8017cf:	83 c4 18             	add    $0x18,%esp
}
  8017d2:	c9                   	leave  
  8017d3:	c3                   	ret    

008017d4 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017d4:	55                   	push   %ebp
  8017d5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 05                	push   $0x5
  8017e3:	e8 1e fd ff ff       	call   801506 <syscall>
  8017e8:	83 c4 18             	add    $0x18,%esp
}
  8017eb:	c9                   	leave  
  8017ec:	c3                   	ret    

008017ed <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8017ed:	55                   	push   %ebp
  8017ee:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 06                	push   $0x6
  8017fc:	e8 05 fd ff ff       	call   801506 <syscall>
  801801:	83 c4 18             	add    $0x18,%esp
}
  801804:	c9                   	leave  
  801805:	c3                   	ret    

00801806 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801806:	55                   	push   %ebp
  801807:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801809:	6a 00                	push   $0x0
  80180b:	6a 00                	push   $0x0
  80180d:	6a 00                	push   $0x0
  80180f:	6a 00                	push   $0x0
  801811:	6a 00                	push   $0x0
  801813:	6a 07                	push   $0x7
  801815:	e8 ec fc ff ff       	call   801506 <syscall>
  80181a:	83 c4 18             	add    $0x18,%esp
}
  80181d:	c9                   	leave  
  80181e:	c3                   	ret    

0080181f <sys_exit_env>:


void sys_exit_env(void)
{
  80181f:	55                   	push   %ebp
  801820:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801822:	6a 00                	push   $0x0
  801824:	6a 00                	push   $0x0
  801826:	6a 00                	push   $0x0
  801828:	6a 00                	push   $0x0
  80182a:	6a 00                	push   $0x0
  80182c:	6a 1c                	push   $0x1c
  80182e:	e8 d3 fc ff ff       	call   801506 <syscall>
  801833:	83 c4 18             	add    $0x18,%esp
}
  801836:	90                   	nop
  801837:	c9                   	leave  
  801838:	c3                   	ret    

00801839 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801839:	55                   	push   %ebp
  80183a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80183c:	6a 00                	push   $0x0
  80183e:	6a 00                	push   $0x0
  801840:	ff 75 10             	pushl  0x10(%ebp)
  801843:	ff 75 0c             	pushl  0xc(%ebp)
  801846:	ff 75 08             	pushl  0x8(%ebp)
  801849:	6a 13                	push   $0x13
  80184b:	e8 b6 fc ff ff       	call   801506 <syscall>
  801850:	83 c4 18             	add    $0x18,%esp
	return ;
  801853:	90                   	nop
}
  801854:	c9                   	leave  
  801855:	c3                   	ret    

00801856 <sys_rcr2>:
uint32 sys_rcr2()
{
  801856:	55                   	push   %ebp
  801857:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801859:	6a 00                	push   $0x0
  80185b:	6a 00                	push   $0x0
  80185d:	6a 00                	push   $0x0
  80185f:	6a 00                	push   $0x0
  801861:	6a 00                	push   $0x0
  801863:	6a 1e                	push   $0x1e
  801865:	e8 9c fc ff ff       	call   801506 <syscall>
  80186a:	83 c4 18             	add    $0x18,%esp
}
  80186d:	c9                   	leave  
  80186e:	c3                   	ret    

0080186f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80186f:	55                   	push   %ebp
  801870:	89 e5                	mov    %esp,%ebp
  801872:	83 ec 04             	sub    $0x4,%esp
  801875:	8b 45 08             	mov    0x8(%ebp),%eax
  801878:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80187b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80187f:	6a 00                	push   $0x0
  801881:	6a 00                	push   $0x0
  801883:	6a 00                	push   $0x0
  801885:	6a 00                	push   $0x0
  801887:	50                   	push   %eax
  801888:	6a 1f                	push   $0x1f
  80188a:	e8 77 fc ff ff       	call   801506 <syscall>
  80188f:	83 c4 18             	add    $0x18,%esp
	return ;
  801892:	90                   	nop
}
  801893:	c9                   	leave  
  801894:	c3                   	ret    

00801895 <rsttst>:
void rsttst()
{
  801895:	55                   	push   %ebp
  801896:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801898:	6a 00                	push   $0x0
  80189a:	6a 00                	push   $0x0
  80189c:	6a 00                	push   $0x0
  80189e:	6a 00                	push   $0x0
  8018a0:	6a 00                	push   $0x0
  8018a2:	6a 21                	push   $0x21
  8018a4:	e8 5d fc ff ff       	call   801506 <syscall>
  8018a9:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ac:	90                   	nop
}
  8018ad:	c9                   	leave  
  8018ae:	c3                   	ret    

008018af <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018af:	55                   	push   %ebp
  8018b0:	89 e5                	mov    %esp,%ebp
  8018b2:	83 ec 04             	sub    $0x4,%esp
  8018b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8018b8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018bb:	8b 55 18             	mov    0x18(%ebp),%edx
  8018be:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018c2:	52                   	push   %edx
  8018c3:	50                   	push   %eax
  8018c4:	ff 75 10             	pushl  0x10(%ebp)
  8018c7:	ff 75 0c             	pushl  0xc(%ebp)
  8018ca:	ff 75 08             	pushl  0x8(%ebp)
  8018cd:	6a 20                	push   $0x20
  8018cf:	e8 32 fc ff ff       	call   801506 <syscall>
  8018d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8018d7:	90                   	nop
}
  8018d8:	c9                   	leave  
  8018d9:	c3                   	ret    

008018da <chktst>:
void chktst(uint32 n)
{
  8018da:	55                   	push   %ebp
  8018db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018dd:	6a 00                	push   $0x0
  8018df:	6a 00                	push   $0x0
  8018e1:	6a 00                	push   $0x0
  8018e3:	6a 00                	push   $0x0
  8018e5:	ff 75 08             	pushl  0x8(%ebp)
  8018e8:	6a 22                	push   $0x22
  8018ea:	e8 17 fc ff ff       	call   801506 <syscall>
  8018ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f2:	90                   	nop
}
  8018f3:	c9                   	leave  
  8018f4:	c3                   	ret    

008018f5 <inctst>:

void inctst()
{
  8018f5:	55                   	push   %ebp
  8018f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8018f8:	6a 00                	push   $0x0
  8018fa:	6a 00                	push   $0x0
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	6a 00                	push   $0x0
  801902:	6a 23                	push   $0x23
  801904:	e8 fd fb ff ff       	call   801506 <syscall>
  801909:	83 c4 18             	add    $0x18,%esp
	return ;
  80190c:	90                   	nop
}
  80190d:	c9                   	leave  
  80190e:	c3                   	ret    

0080190f <gettst>:
uint32 gettst()
{
  80190f:	55                   	push   %ebp
  801910:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801912:	6a 00                	push   $0x0
  801914:	6a 00                	push   $0x0
  801916:	6a 00                	push   $0x0
  801918:	6a 00                	push   $0x0
  80191a:	6a 00                	push   $0x0
  80191c:	6a 24                	push   $0x24
  80191e:	e8 e3 fb ff ff       	call   801506 <syscall>
  801923:	83 c4 18             	add    $0x18,%esp
}
  801926:	c9                   	leave  
  801927:	c3                   	ret    

00801928 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801928:	55                   	push   %ebp
  801929:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80192b:	6a 00                	push   $0x0
  80192d:	6a 00                	push   $0x0
  80192f:	6a 00                	push   $0x0
  801931:	6a 00                	push   $0x0
  801933:	6a 00                	push   $0x0
  801935:	6a 25                	push   $0x25
  801937:	e8 ca fb ff ff       	call   801506 <syscall>
  80193c:	83 c4 18             	add    $0x18,%esp
  80193f:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  801944:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801949:	c9                   	leave  
  80194a:	c3                   	ret    

0080194b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80194b:	55                   	push   %ebp
  80194c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80194e:	8b 45 08             	mov    0x8(%ebp),%eax
  801951:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801956:	6a 00                	push   $0x0
  801958:	6a 00                	push   $0x0
  80195a:	6a 00                	push   $0x0
  80195c:	6a 00                	push   $0x0
  80195e:	ff 75 08             	pushl  0x8(%ebp)
  801961:	6a 26                	push   $0x26
  801963:	e8 9e fb ff ff       	call   801506 <syscall>
  801968:	83 c4 18             	add    $0x18,%esp
	return ;
  80196b:	90                   	nop
}
  80196c:	c9                   	leave  
  80196d:	c3                   	ret    

0080196e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80196e:	55                   	push   %ebp
  80196f:	89 e5                	mov    %esp,%ebp
  801971:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801972:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801975:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801978:	8b 55 0c             	mov    0xc(%ebp),%edx
  80197b:	8b 45 08             	mov    0x8(%ebp),%eax
  80197e:	6a 00                	push   $0x0
  801980:	53                   	push   %ebx
  801981:	51                   	push   %ecx
  801982:	52                   	push   %edx
  801983:	50                   	push   %eax
  801984:	6a 27                	push   $0x27
  801986:	e8 7b fb ff ff       	call   801506 <syscall>
  80198b:	83 c4 18             	add    $0x18,%esp
}
  80198e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801991:	c9                   	leave  
  801992:	c3                   	ret    

00801993 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801993:	55                   	push   %ebp
  801994:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801996:	8b 55 0c             	mov    0xc(%ebp),%edx
  801999:	8b 45 08             	mov    0x8(%ebp),%eax
  80199c:	6a 00                	push   $0x0
  80199e:	6a 00                	push   $0x0
  8019a0:	6a 00                	push   $0x0
  8019a2:	52                   	push   %edx
  8019a3:	50                   	push   %eax
  8019a4:	6a 28                	push   $0x28
  8019a6:	e8 5b fb ff ff       	call   801506 <syscall>
  8019ab:	83 c4 18             	add    $0x18,%esp
}
  8019ae:	c9                   	leave  
  8019af:	c3                   	ret    

008019b0 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019b0:	55                   	push   %ebp
  8019b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019b3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019bc:	6a 00                	push   $0x0
  8019be:	51                   	push   %ecx
  8019bf:	ff 75 10             	pushl  0x10(%ebp)
  8019c2:	52                   	push   %edx
  8019c3:	50                   	push   %eax
  8019c4:	6a 29                	push   $0x29
  8019c6:	e8 3b fb ff ff       	call   801506 <syscall>
  8019cb:	83 c4 18             	add    $0x18,%esp
}
  8019ce:	c9                   	leave  
  8019cf:	c3                   	ret    

008019d0 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019d0:	55                   	push   %ebp
  8019d1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019d3:	6a 00                	push   $0x0
  8019d5:	6a 00                	push   $0x0
  8019d7:	ff 75 10             	pushl  0x10(%ebp)
  8019da:	ff 75 0c             	pushl  0xc(%ebp)
  8019dd:	ff 75 08             	pushl  0x8(%ebp)
  8019e0:	6a 12                	push   $0x12
  8019e2:	e8 1f fb ff ff       	call   801506 <syscall>
  8019e7:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ea:	90                   	nop
}
  8019eb:	c9                   	leave  
  8019ec:	c3                   	ret    

008019ed <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8019ed:	55                   	push   %ebp
  8019ee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8019f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f6:	6a 00                	push   $0x0
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	52                   	push   %edx
  8019fd:	50                   	push   %eax
  8019fe:	6a 2a                	push   $0x2a
  801a00:	e8 01 fb ff ff       	call   801506 <syscall>
  801a05:	83 c4 18             	add    $0x18,%esp
	return;
  801a08:	90                   	nop
}
  801a09:	c9                   	leave  
  801a0a:	c3                   	ret    

00801a0b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a0b:	55                   	push   %ebp
  801a0c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a0e:	6a 00                	push   $0x0
  801a10:	6a 00                	push   $0x0
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 2b                	push   $0x2b
  801a1a:	e8 e7 fa ff ff       	call   801506 <syscall>
  801a1f:	83 c4 18             	add    $0x18,%esp
}
  801a22:	c9                   	leave  
  801a23:	c3                   	ret    

00801a24 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a24:	55                   	push   %ebp
  801a25:	89 e5                	mov    %esp,%ebp
  801a27:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a2a:	83 ec 04             	sub    $0x4,%esp
  801a2d:	68 48 24 80 00       	push   $0x802448
  801a32:	68 0a 01 00 00       	push   $0x10a
  801a37:	68 58 24 80 00       	push   $0x802458
  801a3c:	e8 12 e9 ff ff       	call   800353 <_panic>

00801a41 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a41:	55                   	push   %ebp
  801a42:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a44:	6a 00                	push   $0x0
  801a46:	6a 00                	push   $0x0
  801a48:	6a 00                	push   $0x0
  801a4a:	ff 75 0c             	pushl  0xc(%ebp)
  801a4d:	ff 75 08             	pushl  0x8(%ebp)
  801a50:	6a 33                	push   $0x33
  801a52:	e8 af fa ff ff       	call   801506 <syscall>
  801a57:	83 c4 18             	add    $0x18,%esp
	return;
  801a5a:	90                   	nop
}
  801a5b:	c9                   	leave  
  801a5c:	c3                   	ret    

00801a5d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a5d:	55                   	push   %ebp
  801a5e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a60:	6a 00                	push   $0x0
  801a62:	6a 00                	push   $0x0
  801a64:	6a 00                	push   $0x0
  801a66:	ff 75 0c             	pushl  0xc(%ebp)
  801a69:	ff 75 08             	pushl  0x8(%ebp)
  801a6c:	6a 34                	push   $0x34
  801a6e:	e8 93 fa ff ff       	call   801506 <syscall>
  801a73:	83 c4 18             	add    $0x18,%esp
	return ;
  801a76:	90                   	nop
}
  801a77:	c9                   	leave  
  801a78:	c3                   	ret    
  801a79:	66 90                	xchg   %ax,%ax
  801a7b:	90                   	nop

00801a7c <__udivdi3>:
  801a7c:	55                   	push   %ebp
  801a7d:	57                   	push   %edi
  801a7e:	56                   	push   %esi
  801a7f:	53                   	push   %ebx
  801a80:	83 ec 1c             	sub    $0x1c,%esp
  801a83:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a87:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a8b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a8f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a93:	89 ca                	mov    %ecx,%edx
  801a95:	89 f8                	mov    %edi,%eax
  801a97:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a9b:	85 f6                	test   %esi,%esi
  801a9d:	75 2d                	jne    801acc <__udivdi3+0x50>
  801a9f:	39 cf                	cmp    %ecx,%edi
  801aa1:	77 65                	ja     801b08 <__udivdi3+0x8c>
  801aa3:	89 fd                	mov    %edi,%ebp
  801aa5:	85 ff                	test   %edi,%edi
  801aa7:	75 0b                	jne    801ab4 <__udivdi3+0x38>
  801aa9:	b8 01 00 00 00       	mov    $0x1,%eax
  801aae:	31 d2                	xor    %edx,%edx
  801ab0:	f7 f7                	div    %edi
  801ab2:	89 c5                	mov    %eax,%ebp
  801ab4:	31 d2                	xor    %edx,%edx
  801ab6:	89 c8                	mov    %ecx,%eax
  801ab8:	f7 f5                	div    %ebp
  801aba:	89 c1                	mov    %eax,%ecx
  801abc:	89 d8                	mov    %ebx,%eax
  801abe:	f7 f5                	div    %ebp
  801ac0:	89 cf                	mov    %ecx,%edi
  801ac2:	89 fa                	mov    %edi,%edx
  801ac4:	83 c4 1c             	add    $0x1c,%esp
  801ac7:	5b                   	pop    %ebx
  801ac8:	5e                   	pop    %esi
  801ac9:	5f                   	pop    %edi
  801aca:	5d                   	pop    %ebp
  801acb:	c3                   	ret    
  801acc:	39 ce                	cmp    %ecx,%esi
  801ace:	77 28                	ja     801af8 <__udivdi3+0x7c>
  801ad0:	0f bd fe             	bsr    %esi,%edi
  801ad3:	83 f7 1f             	xor    $0x1f,%edi
  801ad6:	75 40                	jne    801b18 <__udivdi3+0x9c>
  801ad8:	39 ce                	cmp    %ecx,%esi
  801ada:	72 0a                	jb     801ae6 <__udivdi3+0x6a>
  801adc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801ae0:	0f 87 9e 00 00 00    	ja     801b84 <__udivdi3+0x108>
  801ae6:	b8 01 00 00 00       	mov    $0x1,%eax
  801aeb:	89 fa                	mov    %edi,%edx
  801aed:	83 c4 1c             	add    $0x1c,%esp
  801af0:	5b                   	pop    %ebx
  801af1:	5e                   	pop    %esi
  801af2:	5f                   	pop    %edi
  801af3:	5d                   	pop    %ebp
  801af4:	c3                   	ret    
  801af5:	8d 76 00             	lea    0x0(%esi),%esi
  801af8:	31 ff                	xor    %edi,%edi
  801afa:	31 c0                	xor    %eax,%eax
  801afc:	89 fa                	mov    %edi,%edx
  801afe:	83 c4 1c             	add    $0x1c,%esp
  801b01:	5b                   	pop    %ebx
  801b02:	5e                   	pop    %esi
  801b03:	5f                   	pop    %edi
  801b04:	5d                   	pop    %ebp
  801b05:	c3                   	ret    
  801b06:	66 90                	xchg   %ax,%ax
  801b08:	89 d8                	mov    %ebx,%eax
  801b0a:	f7 f7                	div    %edi
  801b0c:	31 ff                	xor    %edi,%edi
  801b0e:	89 fa                	mov    %edi,%edx
  801b10:	83 c4 1c             	add    $0x1c,%esp
  801b13:	5b                   	pop    %ebx
  801b14:	5e                   	pop    %esi
  801b15:	5f                   	pop    %edi
  801b16:	5d                   	pop    %ebp
  801b17:	c3                   	ret    
  801b18:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b1d:	89 eb                	mov    %ebp,%ebx
  801b1f:	29 fb                	sub    %edi,%ebx
  801b21:	89 f9                	mov    %edi,%ecx
  801b23:	d3 e6                	shl    %cl,%esi
  801b25:	89 c5                	mov    %eax,%ebp
  801b27:	88 d9                	mov    %bl,%cl
  801b29:	d3 ed                	shr    %cl,%ebp
  801b2b:	89 e9                	mov    %ebp,%ecx
  801b2d:	09 f1                	or     %esi,%ecx
  801b2f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b33:	89 f9                	mov    %edi,%ecx
  801b35:	d3 e0                	shl    %cl,%eax
  801b37:	89 c5                	mov    %eax,%ebp
  801b39:	89 d6                	mov    %edx,%esi
  801b3b:	88 d9                	mov    %bl,%cl
  801b3d:	d3 ee                	shr    %cl,%esi
  801b3f:	89 f9                	mov    %edi,%ecx
  801b41:	d3 e2                	shl    %cl,%edx
  801b43:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b47:	88 d9                	mov    %bl,%cl
  801b49:	d3 e8                	shr    %cl,%eax
  801b4b:	09 c2                	or     %eax,%edx
  801b4d:	89 d0                	mov    %edx,%eax
  801b4f:	89 f2                	mov    %esi,%edx
  801b51:	f7 74 24 0c          	divl   0xc(%esp)
  801b55:	89 d6                	mov    %edx,%esi
  801b57:	89 c3                	mov    %eax,%ebx
  801b59:	f7 e5                	mul    %ebp
  801b5b:	39 d6                	cmp    %edx,%esi
  801b5d:	72 19                	jb     801b78 <__udivdi3+0xfc>
  801b5f:	74 0b                	je     801b6c <__udivdi3+0xf0>
  801b61:	89 d8                	mov    %ebx,%eax
  801b63:	31 ff                	xor    %edi,%edi
  801b65:	e9 58 ff ff ff       	jmp    801ac2 <__udivdi3+0x46>
  801b6a:	66 90                	xchg   %ax,%ax
  801b6c:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b70:	89 f9                	mov    %edi,%ecx
  801b72:	d3 e2                	shl    %cl,%edx
  801b74:	39 c2                	cmp    %eax,%edx
  801b76:	73 e9                	jae    801b61 <__udivdi3+0xe5>
  801b78:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b7b:	31 ff                	xor    %edi,%edi
  801b7d:	e9 40 ff ff ff       	jmp    801ac2 <__udivdi3+0x46>
  801b82:	66 90                	xchg   %ax,%ax
  801b84:	31 c0                	xor    %eax,%eax
  801b86:	e9 37 ff ff ff       	jmp    801ac2 <__udivdi3+0x46>
  801b8b:	90                   	nop

00801b8c <__umoddi3>:
  801b8c:	55                   	push   %ebp
  801b8d:	57                   	push   %edi
  801b8e:	56                   	push   %esi
  801b8f:	53                   	push   %ebx
  801b90:	83 ec 1c             	sub    $0x1c,%esp
  801b93:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b97:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b9b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b9f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801ba3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801ba7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801bab:	89 f3                	mov    %esi,%ebx
  801bad:	89 fa                	mov    %edi,%edx
  801baf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801bb3:	89 34 24             	mov    %esi,(%esp)
  801bb6:	85 c0                	test   %eax,%eax
  801bb8:	75 1a                	jne    801bd4 <__umoddi3+0x48>
  801bba:	39 f7                	cmp    %esi,%edi
  801bbc:	0f 86 a2 00 00 00    	jbe    801c64 <__umoddi3+0xd8>
  801bc2:	89 c8                	mov    %ecx,%eax
  801bc4:	89 f2                	mov    %esi,%edx
  801bc6:	f7 f7                	div    %edi
  801bc8:	89 d0                	mov    %edx,%eax
  801bca:	31 d2                	xor    %edx,%edx
  801bcc:	83 c4 1c             	add    $0x1c,%esp
  801bcf:	5b                   	pop    %ebx
  801bd0:	5e                   	pop    %esi
  801bd1:	5f                   	pop    %edi
  801bd2:	5d                   	pop    %ebp
  801bd3:	c3                   	ret    
  801bd4:	39 f0                	cmp    %esi,%eax
  801bd6:	0f 87 ac 00 00 00    	ja     801c88 <__umoddi3+0xfc>
  801bdc:	0f bd e8             	bsr    %eax,%ebp
  801bdf:	83 f5 1f             	xor    $0x1f,%ebp
  801be2:	0f 84 ac 00 00 00    	je     801c94 <__umoddi3+0x108>
  801be8:	bf 20 00 00 00       	mov    $0x20,%edi
  801bed:	29 ef                	sub    %ebp,%edi
  801bef:	89 fe                	mov    %edi,%esi
  801bf1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801bf5:	89 e9                	mov    %ebp,%ecx
  801bf7:	d3 e0                	shl    %cl,%eax
  801bf9:	89 d7                	mov    %edx,%edi
  801bfb:	89 f1                	mov    %esi,%ecx
  801bfd:	d3 ef                	shr    %cl,%edi
  801bff:	09 c7                	or     %eax,%edi
  801c01:	89 e9                	mov    %ebp,%ecx
  801c03:	d3 e2                	shl    %cl,%edx
  801c05:	89 14 24             	mov    %edx,(%esp)
  801c08:	89 d8                	mov    %ebx,%eax
  801c0a:	d3 e0                	shl    %cl,%eax
  801c0c:	89 c2                	mov    %eax,%edx
  801c0e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c12:	d3 e0                	shl    %cl,%eax
  801c14:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c18:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c1c:	89 f1                	mov    %esi,%ecx
  801c1e:	d3 e8                	shr    %cl,%eax
  801c20:	09 d0                	or     %edx,%eax
  801c22:	d3 eb                	shr    %cl,%ebx
  801c24:	89 da                	mov    %ebx,%edx
  801c26:	f7 f7                	div    %edi
  801c28:	89 d3                	mov    %edx,%ebx
  801c2a:	f7 24 24             	mull   (%esp)
  801c2d:	89 c6                	mov    %eax,%esi
  801c2f:	89 d1                	mov    %edx,%ecx
  801c31:	39 d3                	cmp    %edx,%ebx
  801c33:	0f 82 87 00 00 00    	jb     801cc0 <__umoddi3+0x134>
  801c39:	0f 84 91 00 00 00    	je     801cd0 <__umoddi3+0x144>
  801c3f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c43:	29 f2                	sub    %esi,%edx
  801c45:	19 cb                	sbb    %ecx,%ebx
  801c47:	89 d8                	mov    %ebx,%eax
  801c49:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c4d:	d3 e0                	shl    %cl,%eax
  801c4f:	89 e9                	mov    %ebp,%ecx
  801c51:	d3 ea                	shr    %cl,%edx
  801c53:	09 d0                	or     %edx,%eax
  801c55:	89 e9                	mov    %ebp,%ecx
  801c57:	d3 eb                	shr    %cl,%ebx
  801c59:	89 da                	mov    %ebx,%edx
  801c5b:	83 c4 1c             	add    $0x1c,%esp
  801c5e:	5b                   	pop    %ebx
  801c5f:	5e                   	pop    %esi
  801c60:	5f                   	pop    %edi
  801c61:	5d                   	pop    %ebp
  801c62:	c3                   	ret    
  801c63:	90                   	nop
  801c64:	89 fd                	mov    %edi,%ebp
  801c66:	85 ff                	test   %edi,%edi
  801c68:	75 0b                	jne    801c75 <__umoddi3+0xe9>
  801c6a:	b8 01 00 00 00       	mov    $0x1,%eax
  801c6f:	31 d2                	xor    %edx,%edx
  801c71:	f7 f7                	div    %edi
  801c73:	89 c5                	mov    %eax,%ebp
  801c75:	89 f0                	mov    %esi,%eax
  801c77:	31 d2                	xor    %edx,%edx
  801c79:	f7 f5                	div    %ebp
  801c7b:	89 c8                	mov    %ecx,%eax
  801c7d:	f7 f5                	div    %ebp
  801c7f:	89 d0                	mov    %edx,%eax
  801c81:	e9 44 ff ff ff       	jmp    801bca <__umoddi3+0x3e>
  801c86:	66 90                	xchg   %ax,%ax
  801c88:	89 c8                	mov    %ecx,%eax
  801c8a:	89 f2                	mov    %esi,%edx
  801c8c:	83 c4 1c             	add    $0x1c,%esp
  801c8f:	5b                   	pop    %ebx
  801c90:	5e                   	pop    %esi
  801c91:	5f                   	pop    %edi
  801c92:	5d                   	pop    %ebp
  801c93:	c3                   	ret    
  801c94:	3b 04 24             	cmp    (%esp),%eax
  801c97:	72 06                	jb     801c9f <__umoddi3+0x113>
  801c99:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c9d:	77 0f                	ja     801cae <__umoddi3+0x122>
  801c9f:	89 f2                	mov    %esi,%edx
  801ca1:	29 f9                	sub    %edi,%ecx
  801ca3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801ca7:	89 14 24             	mov    %edx,(%esp)
  801caa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801cae:	8b 44 24 04          	mov    0x4(%esp),%eax
  801cb2:	8b 14 24             	mov    (%esp),%edx
  801cb5:	83 c4 1c             	add    $0x1c,%esp
  801cb8:	5b                   	pop    %ebx
  801cb9:	5e                   	pop    %esi
  801cba:	5f                   	pop    %edi
  801cbb:	5d                   	pop    %ebp
  801cbc:	c3                   	ret    
  801cbd:	8d 76 00             	lea    0x0(%esi),%esi
  801cc0:	2b 04 24             	sub    (%esp),%eax
  801cc3:	19 fa                	sbb    %edi,%edx
  801cc5:	89 d1                	mov    %edx,%ecx
  801cc7:	89 c6                	mov    %eax,%esi
  801cc9:	e9 71 ff ff ff       	jmp    801c3f <__umoddi3+0xb3>
  801cce:	66 90                	xchg   %ax,%ax
  801cd0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801cd4:	72 ea                	jb     801cc0 <__umoddi3+0x134>
  801cd6:	89 d9                	mov    %ebx,%ecx
  801cd8:	e9 62 ff ff ff       	jmp    801c3f <__umoddi3+0xb3>
