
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
  80005b:	68 00 1d 80 00       	push   $0x801d00
  800060:	6a 0b                	push   $0xb
  800062:	68 1c 1d 80 00       	push   $0x801d1c
  800067:	e8 03 03 00 00       	call   80036f <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	int numOfSlaves = 3;
  80006c:	c7 45 f0 03 00 00 00 	movl   $0x3,-0x10(%ebp)
	rsttst();
  800073:	e8 39 18 00 00       	call   8018b1 <rsttst>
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
  8000a5:	68 32 1d 80 00       	push   $0x801d32
  8000aa:	e8 ec 16 00 00       	call   80179b <sys_create_env>
  8000af:	83 c4 10             	add    $0x10,%esp
  8000b2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		sys_run_env(envId);
  8000b5:	83 ec 0c             	sub    $0xc,%esp
  8000b8:	ff 75 ec             	pushl  -0x14(%ebp)
  8000bb:	e8 f9 16 00 00       	call   8017b9 <sys_run_env>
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
  8000cf:	e8 57 18 00 00       	call   80192b <gettst>
  8000d4:	89 c2                	mov    %eax,%edx
  8000d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000d9:	39 c2                	cmp    %eax,%edx
  8000db:	75 f2                	jne    8000cf <_main+0x97>

	cprintf_colored(TEXT_light_green, "%~\nCongratulations... test protection is run successfully\n");
  8000dd:	83 ec 08             	sub    $0x8,%esp
  8000e0:	68 44 1d 80 00       	push   $0x801d44
  8000e5:	6a 0a                	push   $0xa
  8000e7:	e8 7e 05 00 00       	call   80066a <cprintf_colored>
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
  8000fe:	e8 06 17 00 00       	call   801809 <sys_getenvindex>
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
  800163:	0f 84 d4 01 00 00    	je     80033d <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800169:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80016f:	bb fb 1e 80 00       	mov    $0x801efb,%ebx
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
  8001a7:	e8 5d 18 00 00       	call   801a09 <sys_utilities>
  8001ac:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001af:	e8 dd 13 00 00       	call   801591 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001b4:	83 ec 0c             	sub    $0xc,%esp
  8001b7:	68 98 1d 80 00       	push   $0x801d98
  8001bc:	e8 7c 04 00 00       	call   80063d <cprintf>
  8001c1:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001c4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001c7:	85 c0                	test   %eax,%eax
  8001c9:	74 58                	je     800223 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001cb:	e8 57 18 00 00       	call   801a27 <sys_get_optimal_num_faults>
  8001d0:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001d3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001d9:	bb 5f 1f 80 00       	mov    $0x801f5f,%ebx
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
  800206:	e8 fe 17 00 00       	call   801a09 <sys_utilities>
  80020b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80020e:	83 ec 08             	sub    $0x8,%esp
  800211:	ff 75 dc             	pushl  -0x24(%ebp)
  800214:	68 c0 1d 80 00       	push   $0x801dc0
  800219:	e8 1f 04 00 00       	call   80063d <cprintf>
  80021e:	83 c4 10             	add    $0x10,%esp
  800221:	eb 59                	jmp    80027c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800223:	a1 20 30 80 00       	mov    0x803020,%eax
  800228:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80022e:	a1 20 30 80 00       	mov    0x803020,%eax
  800233:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800239:	83 ec 04             	sub    $0x4,%esp
  80023c:	52                   	push   %edx
  80023d:	50                   	push   %eax
  80023e:	68 e4 1d 80 00       	push   $0x801de4
  800243:	e8 f5 03 00 00       	call   80063d <cprintf>
  800248:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80024b:	a1 20 30 80 00       	mov    0x803020,%eax
  800250:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800256:	a1 20 30 80 00       	mov    0x803020,%eax
  80025b:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800261:	a1 20 30 80 00       	mov    0x803020,%eax
  800266:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80026c:	51                   	push   %ecx
  80026d:	52                   	push   %edx
  80026e:	50                   	push   %eax
  80026f:	68 10 1e 80 00       	push   $0x801e10
  800274:	e8 c4 03 00 00       	call   80063d <cprintf>
  800279:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80027c:	a1 20 30 80 00       	mov    0x803020,%eax
  800281:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800287:	83 ec 08             	sub    $0x8,%esp
  80028a:	50                   	push   %eax
  80028b:	68 6d 1e 80 00       	push   $0x801e6d
  800290:	e8 a8 03 00 00       	call   80063d <cprintf>
  800295:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800298:	83 ec 0c             	sub    $0xc,%esp
  80029b:	68 86 1e 80 00       	push   $0x801e86
  8002a0:	e8 98 03 00 00       	call   80063d <cprintf>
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
  8002ca:	68 a2 1e 80 00       	push   $0x801ea2
  8002cf:	e8 69 03 00 00       	call   80063d <cprintf>
  8002d4:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002d7:	ff 45 e4             	incl   -0x1c(%ebp)
  8002da:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002de:	7e d1                	jle    8002b1 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002e0:	83 ec 0c             	sub    $0xc,%esp
  8002e3:	68 b1 1e 80 00       	push   $0x801eb1
  8002e8:	e8 50 03 00 00       	call   80063d <cprintf>
  8002ed:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002f0:	a1 20 30 80 00       	mov    0x803020,%eax
  8002f5:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002fb:	83 ec 08             	sub    $0x8,%esp
  8002fe:	50                   	push   %eax
  8002ff:	68 b8 1e 80 00       	push   $0x801eb8
  800304:	e8 34 03 00 00       	call   80063d <cprintf>
  800309:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80030c:	a1 20 30 80 00       	mov    0x803020,%eax
  800311:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800317:	83 ec 08             	sub    $0x8,%esp
  80031a:	50                   	push   %eax
  80031b:	68 d8 1e 80 00       	push   $0x801ed8
  800320:	e8 18 03 00 00       	call   80063d <cprintf>
  800325:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800328:	83 ec 0c             	sub    $0xc,%esp
  80032b:	68 98 1d 80 00       	push   $0x801d98
  800330:	e8 08 03 00 00       	call   80063d <cprintf>
  800335:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800338:	e8 6e 12 00 00       	call   8015ab <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80033d:	e8 1f 00 00 00       	call   800361 <exit>
}
  800342:	90                   	nop
  800343:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800346:	5b                   	pop    %ebx
  800347:	5e                   	pop    %esi
  800348:	5f                   	pop    %edi
  800349:	5d                   	pop    %ebp
  80034a:	c3                   	ret    

0080034b <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80034b:	55                   	push   %ebp
  80034c:	89 e5                	mov    %esp,%ebp
  80034e:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800351:	83 ec 0c             	sub    $0xc,%esp
  800354:	6a 00                	push   $0x0
  800356:	e8 7a 14 00 00       	call   8017d5 <sys_destroy_env>
  80035b:	83 c4 10             	add    $0x10,%esp
}
  80035e:	90                   	nop
  80035f:	c9                   	leave  
  800360:	c3                   	ret    

00800361 <exit>:

void
exit(void)
{
  800361:	55                   	push   %ebp
  800362:	89 e5                	mov    %esp,%ebp
  800364:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800367:	e8 cf 14 00 00       	call   80183b <sys_exit_env>
}
  80036c:	90                   	nop
  80036d:	c9                   	leave  
  80036e:	c3                   	ret    

0080036f <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80036f:	55                   	push   %ebp
  800370:	89 e5                	mov    %esp,%ebp
  800372:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800375:	8d 45 10             	lea    0x10(%ebp),%eax
  800378:	83 c0 04             	add    $0x4,%eax
  80037b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80037e:	a1 28 31 80 00       	mov    0x803128,%eax
  800383:	85 c0                	test   %eax,%eax
  800385:	74 16                	je     80039d <_panic+0x2e>
		cprintf("%s: ", argv0);
  800387:	a1 28 31 80 00       	mov    0x803128,%eax
  80038c:	83 ec 08             	sub    $0x8,%esp
  80038f:	50                   	push   %eax
  800390:	68 c4 1f 80 00       	push   $0x801fc4
  800395:	e8 a3 02 00 00       	call   80063d <cprintf>
  80039a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80039d:	a1 04 30 80 00       	mov    0x803004,%eax
  8003a2:	83 ec 0c             	sub    $0xc,%esp
  8003a5:	ff 75 0c             	pushl  0xc(%ebp)
  8003a8:	ff 75 08             	pushl  0x8(%ebp)
  8003ab:	50                   	push   %eax
  8003ac:	68 cc 1f 80 00       	push   $0x801fcc
  8003b1:	6a 74                	push   $0x74
  8003b3:	e8 b2 02 00 00       	call   80066a <cprintf_colored>
  8003b8:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8003be:	83 ec 08             	sub    $0x8,%esp
  8003c1:	ff 75 f4             	pushl  -0xc(%ebp)
  8003c4:	50                   	push   %eax
  8003c5:	e8 04 02 00 00       	call   8005ce <vcprintf>
  8003ca:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8003cd:	83 ec 08             	sub    $0x8,%esp
  8003d0:	6a 00                	push   $0x0
  8003d2:	68 f4 1f 80 00       	push   $0x801ff4
  8003d7:	e8 f2 01 00 00       	call   8005ce <vcprintf>
  8003dc:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8003df:	e8 7d ff ff ff       	call   800361 <exit>

	// should not return here
	while (1) ;
  8003e4:	eb fe                	jmp    8003e4 <_panic+0x75>

008003e6 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8003e6:	55                   	push   %ebp
  8003e7:	89 e5                	mov    %esp,%ebp
  8003e9:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8003ec:	a1 20 30 80 00       	mov    0x803020,%eax
  8003f1:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8003f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003fa:	39 c2                	cmp    %eax,%edx
  8003fc:	74 14                	je     800412 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8003fe:	83 ec 04             	sub    $0x4,%esp
  800401:	68 f8 1f 80 00       	push   $0x801ff8
  800406:	6a 26                	push   $0x26
  800408:	68 44 20 80 00       	push   $0x802044
  80040d:	e8 5d ff ff ff       	call   80036f <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800412:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800419:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800420:	e9 c5 00 00 00       	jmp    8004ea <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800425:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800428:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80042f:	8b 45 08             	mov    0x8(%ebp),%eax
  800432:	01 d0                	add    %edx,%eax
  800434:	8b 00                	mov    (%eax),%eax
  800436:	85 c0                	test   %eax,%eax
  800438:	75 08                	jne    800442 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80043a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80043d:	e9 a5 00 00 00       	jmp    8004e7 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800442:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800449:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800450:	eb 69                	jmp    8004bb <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800452:	a1 20 30 80 00       	mov    0x803020,%eax
  800457:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80045d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800460:	89 d0                	mov    %edx,%eax
  800462:	01 c0                	add    %eax,%eax
  800464:	01 d0                	add    %edx,%eax
  800466:	c1 e0 03             	shl    $0x3,%eax
  800469:	01 c8                	add    %ecx,%eax
  80046b:	8a 40 04             	mov    0x4(%eax),%al
  80046e:	84 c0                	test   %al,%al
  800470:	75 46                	jne    8004b8 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800472:	a1 20 30 80 00       	mov    0x803020,%eax
  800477:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80047d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800480:	89 d0                	mov    %edx,%eax
  800482:	01 c0                	add    %eax,%eax
  800484:	01 d0                	add    %edx,%eax
  800486:	c1 e0 03             	shl    $0x3,%eax
  800489:	01 c8                	add    %ecx,%eax
  80048b:	8b 00                	mov    (%eax),%eax
  80048d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800490:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800493:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800498:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80049a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80049d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a7:	01 c8                	add    %ecx,%eax
  8004a9:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004ab:	39 c2                	cmp    %eax,%edx
  8004ad:	75 09                	jne    8004b8 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004af:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8004b6:	eb 15                	jmp    8004cd <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004b8:	ff 45 e8             	incl   -0x18(%ebp)
  8004bb:	a1 20 30 80 00       	mov    0x803020,%eax
  8004c0:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8004c6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8004c9:	39 c2                	cmp    %eax,%edx
  8004cb:	77 85                	ja     800452 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8004cd:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8004d1:	75 14                	jne    8004e7 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8004d3:	83 ec 04             	sub    $0x4,%esp
  8004d6:	68 50 20 80 00       	push   $0x802050
  8004db:	6a 3a                	push   $0x3a
  8004dd:	68 44 20 80 00       	push   $0x802044
  8004e2:	e8 88 fe ff ff       	call   80036f <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8004e7:	ff 45 f0             	incl   -0x10(%ebp)
  8004ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004ed:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004f0:	0f 8c 2f ff ff ff    	jl     800425 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8004f6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004fd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800504:	eb 26                	jmp    80052c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800506:	a1 20 30 80 00       	mov    0x803020,%eax
  80050b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800511:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800514:	89 d0                	mov    %edx,%eax
  800516:	01 c0                	add    %eax,%eax
  800518:	01 d0                	add    %edx,%eax
  80051a:	c1 e0 03             	shl    $0x3,%eax
  80051d:	01 c8                	add    %ecx,%eax
  80051f:	8a 40 04             	mov    0x4(%eax),%al
  800522:	3c 01                	cmp    $0x1,%al
  800524:	75 03                	jne    800529 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800526:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800529:	ff 45 e0             	incl   -0x20(%ebp)
  80052c:	a1 20 30 80 00       	mov    0x803020,%eax
  800531:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800537:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80053a:	39 c2                	cmp    %eax,%edx
  80053c:	77 c8                	ja     800506 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80053e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800541:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800544:	74 14                	je     80055a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800546:	83 ec 04             	sub    $0x4,%esp
  800549:	68 a4 20 80 00       	push   $0x8020a4
  80054e:	6a 44                	push   $0x44
  800550:	68 44 20 80 00       	push   $0x802044
  800555:	e8 15 fe ff ff       	call   80036f <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80055a:	90                   	nop
  80055b:	c9                   	leave  
  80055c:	c3                   	ret    

0080055d <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80055d:	55                   	push   %ebp
  80055e:	89 e5                	mov    %esp,%ebp
  800560:	53                   	push   %ebx
  800561:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800564:	8b 45 0c             	mov    0xc(%ebp),%eax
  800567:	8b 00                	mov    (%eax),%eax
  800569:	8d 48 01             	lea    0x1(%eax),%ecx
  80056c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80056f:	89 0a                	mov    %ecx,(%edx)
  800571:	8b 55 08             	mov    0x8(%ebp),%edx
  800574:	88 d1                	mov    %dl,%cl
  800576:	8b 55 0c             	mov    0xc(%ebp),%edx
  800579:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80057d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800580:	8b 00                	mov    (%eax),%eax
  800582:	3d ff 00 00 00       	cmp    $0xff,%eax
  800587:	75 30                	jne    8005b9 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800589:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80058f:	a0 40 30 80 00       	mov    0x803040,%al
  800594:	0f b6 c0             	movzbl %al,%eax
  800597:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80059a:	8b 09                	mov    (%ecx),%ecx
  80059c:	89 cb                	mov    %ecx,%ebx
  80059e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005a1:	83 c1 08             	add    $0x8,%ecx
  8005a4:	52                   	push   %edx
  8005a5:	50                   	push   %eax
  8005a6:	53                   	push   %ebx
  8005a7:	51                   	push   %ecx
  8005a8:	e8 a0 0f 00 00       	call   80154d <sys_cputs>
  8005ad:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005b3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005bc:	8b 40 04             	mov    0x4(%eax),%eax
  8005bf:	8d 50 01             	lea    0x1(%eax),%edx
  8005c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005c5:	89 50 04             	mov    %edx,0x4(%eax)
}
  8005c8:	90                   	nop
  8005c9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005cc:	c9                   	leave  
  8005cd:	c3                   	ret    

008005ce <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8005ce:	55                   	push   %ebp
  8005cf:	89 e5                	mov    %esp,%ebp
  8005d1:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8005d7:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8005de:	00 00 00 
	b.cnt = 0;
  8005e1:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005e8:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005eb:	ff 75 0c             	pushl  0xc(%ebp)
  8005ee:	ff 75 08             	pushl  0x8(%ebp)
  8005f1:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005f7:	50                   	push   %eax
  8005f8:	68 5d 05 80 00       	push   $0x80055d
  8005fd:	e8 5a 02 00 00       	call   80085c <vprintfmt>
  800602:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800605:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80060b:	a0 40 30 80 00       	mov    0x803040,%al
  800610:	0f b6 c0             	movzbl %al,%eax
  800613:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800619:	52                   	push   %edx
  80061a:	50                   	push   %eax
  80061b:	51                   	push   %ecx
  80061c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800622:	83 c0 08             	add    $0x8,%eax
  800625:	50                   	push   %eax
  800626:	e8 22 0f 00 00       	call   80154d <sys_cputs>
  80062b:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80062e:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800635:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80063b:	c9                   	leave  
  80063c:	c3                   	ret    

0080063d <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80063d:	55                   	push   %ebp
  80063e:	89 e5                	mov    %esp,%ebp
  800640:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800643:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80064a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80064d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800650:	8b 45 08             	mov    0x8(%ebp),%eax
  800653:	83 ec 08             	sub    $0x8,%esp
  800656:	ff 75 f4             	pushl  -0xc(%ebp)
  800659:	50                   	push   %eax
  80065a:	e8 6f ff ff ff       	call   8005ce <vcprintf>
  80065f:	83 c4 10             	add    $0x10,%esp
  800662:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800665:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800668:	c9                   	leave  
  800669:	c3                   	ret    

0080066a <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80066a:	55                   	push   %ebp
  80066b:	89 e5                	mov    %esp,%ebp
  80066d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800670:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800677:	8b 45 08             	mov    0x8(%ebp),%eax
  80067a:	c1 e0 08             	shl    $0x8,%eax
  80067d:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  800682:	8d 45 0c             	lea    0xc(%ebp),%eax
  800685:	83 c0 04             	add    $0x4,%eax
  800688:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80068b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80068e:	83 ec 08             	sub    $0x8,%esp
  800691:	ff 75 f4             	pushl  -0xc(%ebp)
  800694:	50                   	push   %eax
  800695:	e8 34 ff ff ff       	call   8005ce <vcprintf>
  80069a:	83 c4 10             	add    $0x10,%esp
  80069d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006a0:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8006a7:	07 00 00 

	return cnt;
  8006aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006ad:	c9                   	leave  
  8006ae:	c3                   	ret    

008006af <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006af:	55                   	push   %ebp
  8006b0:	89 e5                	mov    %esp,%ebp
  8006b2:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006b5:	e8 d7 0e 00 00       	call   801591 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006ba:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006bd:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c3:	83 ec 08             	sub    $0x8,%esp
  8006c6:	ff 75 f4             	pushl  -0xc(%ebp)
  8006c9:	50                   	push   %eax
  8006ca:	e8 ff fe ff ff       	call   8005ce <vcprintf>
  8006cf:	83 c4 10             	add    $0x10,%esp
  8006d2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8006d5:	e8 d1 0e 00 00       	call   8015ab <sys_unlock_cons>
	return cnt;
  8006da:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006dd:	c9                   	leave  
  8006de:	c3                   	ret    

008006df <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8006df:	55                   	push   %ebp
  8006e0:	89 e5                	mov    %esp,%ebp
  8006e2:	53                   	push   %ebx
  8006e3:	83 ec 14             	sub    $0x14,%esp
  8006e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8006e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ef:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006f2:	8b 45 18             	mov    0x18(%ebp),%eax
  8006f5:	ba 00 00 00 00       	mov    $0x0,%edx
  8006fa:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006fd:	77 55                	ja     800754 <printnum+0x75>
  8006ff:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800702:	72 05                	jb     800709 <printnum+0x2a>
  800704:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800707:	77 4b                	ja     800754 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800709:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80070c:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80070f:	8b 45 18             	mov    0x18(%ebp),%eax
  800712:	ba 00 00 00 00       	mov    $0x0,%edx
  800717:	52                   	push   %edx
  800718:	50                   	push   %eax
  800719:	ff 75 f4             	pushl  -0xc(%ebp)
  80071c:	ff 75 f0             	pushl  -0x10(%ebp)
  80071f:	e8 74 13 00 00       	call   801a98 <__udivdi3>
  800724:	83 c4 10             	add    $0x10,%esp
  800727:	83 ec 04             	sub    $0x4,%esp
  80072a:	ff 75 20             	pushl  0x20(%ebp)
  80072d:	53                   	push   %ebx
  80072e:	ff 75 18             	pushl  0x18(%ebp)
  800731:	52                   	push   %edx
  800732:	50                   	push   %eax
  800733:	ff 75 0c             	pushl  0xc(%ebp)
  800736:	ff 75 08             	pushl  0x8(%ebp)
  800739:	e8 a1 ff ff ff       	call   8006df <printnum>
  80073e:	83 c4 20             	add    $0x20,%esp
  800741:	eb 1a                	jmp    80075d <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800743:	83 ec 08             	sub    $0x8,%esp
  800746:	ff 75 0c             	pushl  0xc(%ebp)
  800749:	ff 75 20             	pushl  0x20(%ebp)
  80074c:	8b 45 08             	mov    0x8(%ebp),%eax
  80074f:	ff d0                	call   *%eax
  800751:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800754:	ff 4d 1c             	decl   0x1c(%ebp)
  800757:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80075b:	7f e6                	jg     800743 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80075d:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800760:	bb 00 00 00 00       	mov    $0x0,%ebx
  800765:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800768:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80076b:	53                   	push   %ebx
  80076c:	51                   	push   %ecx
  80076d:	52                   	push   %edx
  80076e:	50                   	push   %eax
  80076f:	e8 34 14 00 00       	call   801ba8 <__umoddi3>
  800774:	83 c4 10             	add    $0x10,%esp
  800777:	05 14 23 80 00       	add    $0x802314,%eax
  80077c:	8a 00                	mov    (%eax),%al
  80077e:	0f be c0             	movsbl %al,%eax
  800781:	83 ec 08             	sub    $0x8,%esp
  800784:	ff 75 0c             	pushl  0xc(%ebp)
  800787:	50                   	push   %eax
  800788:	8b 45 08             	mov    0x8(%ebp),%eax
  80078b:	ff d0                	call   *%eax
  80078d:	83 c4 10             	add    $0x10,%esp
}
  800790:	90                   	nop
  800791:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800794:	c9                   	leave  
  800795:	c3                   	ret    

00800796 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800796:	55                   	push   %ebp
  800797:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800799:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80079d:	7e 1c                	jle    8007bb <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80079f:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a2:	8b 00                	mov    (%eax),%eax
  8007a4:	8d 50 08             	lea    0x8(%eax),%edx
  8007a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007aa:	89 10                	mov    %edx,(%eax)
  8007ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8007af:	8b 00                	mov    (%eax),%eax
  8007b1:	83 e8 08             	sub    $0x8,%eax
  8007b4:	8b 50 04             	mov    0x4(%eax),%edx
  8007b7:	8b 00                	mov    (%eax),%eax
  8007b9:	eb 40                	jmp    8007fb <getuint+0x65>
	else if (lflag)
  8007bb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007bf:	74 1e                	je     8007df <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c4:	8b 00                	mov    (%eax),%eax
  8007c6:	8d 50 04             	lea    0x4(%eax),%edx
  8007c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cc:	89 10                	mov    %edx,(%eax)
  8007ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d1:	8b 00                	mov    (%eax),%eax
  8007d3:	83 e8 04             	sub    $0x4,%eax
  8007d6:	8b 00                	mov    (%eax),%eax
  8007d8:	ba 00 00 00 00       	mov    $0x0,%edx
  8007dd:	eb 1c                	jmp    8007fb <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8007df:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e2:	8b 00                	mov    (%eax),%eax
  8007e4:	8d 50 04             	lea    0x4(%eax),%edx
  8007e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ea:	89 10                	mov    %edx,(%eax)
  8007ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ef:	8b 00                	mov    (%eax),%eax
  8007f1:	83 e8 04             	sub    $0x4,%eax
  8007f4:	8b 00                	mov    (%eax),%eax
  8007f6:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007fb:	5d                   	pop    %ebp
  8007fc:	c3                   	ret    

008007fd <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007fd:	55                   	push   %ebp
  8007fe:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800800:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800804:	7e 1c                	jle    800822 <getint+0x25>
		return va_arg(*ap, long long);
  800806:	8b 45 08             	mov    0x8(%ebp),%eax
  800809:	8b 00                	mov    (%eax),%eax
  80080b:	8d 50 08             	lea    0x8(%eax),%edx
  80080e:	8b 45 08             	mov    0x8(%ebp),%eax
  800811:	89 10                	mov    %edx,(%eax)
  800813:	8b 45 08             	mov    0x8(%ebp),%eax
  800816:	8b 00                	mov    (%eax),%eax
  800818:	83 e8 08             	sub    $0x8,%eax
  80081b:	8b 50 04             	mov    0x4(%eax),%edx
  80081e:	8b 00                	mov    (%eax),%eax
  800820:	eb 38                	jmp    80085a <getint+0x5d>
	else if (lflag)
  800822:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800826:	74 1a                	je     800842 <getint+0x45>
		return va_arg(*ap, long);
  800828:	8b 45 08             	mov    0x8(%ebp),%eax
  80082b:	8b 00                	mov    (%eax),%eax
  80082d:	8d 50 04             	lea    0x4(%eax),%edx
  800830:	8b 45 08             	mov    0x8(%ebp),%eax
  800833:	89 10                	mov    %edx,(%eax)
  800835:	8b 45 08             	mov    0x8(%ebp),%eax
  800838:	8b 00                	mov    (%eax),%eax
  80083a:	83 e8 04             	sub    $0x4,%eax
  80083d:	8b 00                	mov    (%eax),%eax
  80083f:	99                   	cltd   
  800840:	eb 18                	jmp    80085a <getint+0x5d>
	else
		return va_arg(*ap, int);
  800842:	8b 45 08             	mov    0x8(%ebp),%eax
  800845:	8b 00                	mov    (%eax),%eax
  800847:	8d 50 04             	lea    0x4(%eax),%edx
  80084a:	8b 45 08             	mov    0x8(%ebp),%eax
  80084d:	89 10                	mov    %edx,(%eax)
  80084f:	8b 45 08             	mov    0x8(%ebp),%eax
  800852:	8b 00                	mov    (%eax),%eax
  800854:	83 e8 04             	sub    $0x4,%eax
  800857:	8b 00                	mov    (%eax),%eax
  800859:	99                   	cltd   
}
  80085a:	5d                   	pop    %ebp
  80085b:	c3                   	ret    

0080085c <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80085c:	55                   	push   %ebp
  80085d:	89 e5                	mov    %esp,%ebp
  80085f:	56                   	push   %esi
  800860:	53                   	push   %ebx
  800861:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800864:	eb 17                	jmp    80087d <vprintfmt+0x21>
			if (ch == '\0')
  800866:	85 db                	test   %ebx,%ebx
  800868:	0f 84 c1 03 00 00    	je     800c2f <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80086e:	83 ec 08             	sub    $0x8,%esp
  800871:	ff 75 0c             	pushl  0xc(%ebp)
  800874:	53                   	push   %ebx
  800875:	8b 45 08             	mov    0x8(%ebp),%eax
  800878:	ff d0                	call   *%eax
  80087a:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80087d:	8b 45 10             	mov    0x10(%ebp),%eax
  800880:	8d 50 01             	lea    0x1(%eax),%edx
  800883:	89 55 10             	mov    %edx,0x10(%ebp)
  800886:	8a 00                	mov    (%eax),%al
  800888:	0f b6 d8             	movzbl %al,%ebx
  80088b:	83 fb 25             	cmp    $0x25,%ebx
  80088e:	75 d6                	jne    800866 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800890:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800894:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80089b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008a2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008a9:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b3:	8d 50 01             	lea    0x1(%eax),%edx
  8008b6:	89 55 10             	mov    %edx,0x10(%ebp)
  8008b9:	8a 00                	mov    (%eax),%al
  8008bb:	0f b6 d8             	movzbl %al,%ebx
  8008be:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008c1:	83 f8 5b             	cmp    $0x5b,%eax
  8008c4:	0f 87 3d 03 00 00    	ja     800c07 <vprintfmt+0x3ab>
  8008ca:	8b 04 85 38 23 80 00 	mov    0x802338(,%eax,4),%eax
  8008d1:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8008d3:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8008d7:	eb d7                	jmp    8008b0 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8008d9:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8008dd:	eb d1                	jmp    8008b0 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008df:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8008e6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008e9:	89 d0                	mov    %edx,%eax
  8008eb:	c1 e0 02             	shl    $0x2,%eax
  8008ee:	01 d0                	add    %edx,%eax
  8008f0:	01 c0                	add    %eax,%eax
  8008f2:	01 d8                	add    %ebx,%eax
  8008f4:	83 e8 30             	sub    $0x30,%eax
  8008f7:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008fa:	8b 45 10             	mov    0x10(%ebp),%eax
  8008fd:	8a 00                	mov    (%eax),%al
  8008ff:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800902:	83 fb 2f             	cmp    $0x2f,%ebx
  800905:	7e 3e                	jle    800945 <vprintfmt+0xe9>
  800907:	83 fb 39             	cmp    $0x39,%ebx
  80090a:	7f 39                	jg     800945 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80090c:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80090f:	eb d5                	jmp    8008e6 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800911:	8b 45 14             	mov    0x14(%ebp),%eax
  800914:	83 c0 04             	add    $0x4,%eax
  800917:	89 45 14             	mov    %eax,0x14(%ebp)
  80091a:	8b 45 14             	mov    0x14(%ebp),%eax
  80091d:	83 e8 04             	sub    $0x4,%eax
  800920:	8b 00                	mov    (%eax),%eax
  800922:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800925:	eb 1f                	jmp    800946 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800927:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80092b:	79 83                	jns    8008b0 <vprintfmt+0x54>
				width = 0;
  80092d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800934:	e9 77 ff ff ff       	jmp    8008b0 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800939:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800940:	e9 6b ff ff ff       	jmp    8008b0 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800945:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800946:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80094a:	0f 89 60 ff ff ff    	jns    8008b0 <vprintfmt+0x54>
				width = precision, precision = -1;
  800950:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800953:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800956:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80095d:	e9 4e ff ff ff       	jmp    8008b0 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800962:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800965:	e9 46 ff ff ff       	jmp    8008b0 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80096a:	8b 45 14             	mov    0x14(%ebp),%eax
  80096d:	83 c0 04             	add    $0x4,%eax
  800970:	89 45 14             	mov    %eax,0x14(%ebp)
  800973:	8b 45 14             	mov    0x14(%ebp),%eax
  800976:	83 e8 04             	sub    $0x4,%eax
  800979:	8b 00                	mov    (%eax),%eax
  80097b:	83 ec 08             	sub    $0x8,%esp
  80097e:	ff 75 0c             	pushl  0xc(%ebp)
  800981:	50                   	push   %eax
  800982:	8b 45 08             	mov    0x8(%ebp),%eax
  800985:	ff d0                	call   *%eax
  800987:	83 c4 10             	add    $0x10,%esp
			break;
  80098a:	e9 9b 02 00 00       	jmp    800c2a <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80098f:	8b 45 14             	mov    0x14(%ebp),%eax
  800992:	83 c0 04             	add    $0x4,%eax
  800995:	89 45 14             	mov    %eax,0x14(%ebp)
  800998:	8b 45 14             	mov    0x14(%ebp),%eax
  80099b:	83 e8 04             	sub    $0x4,%eax
  80099e:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009a0:	85 db                	test   %ebx,%ebx
  8009a2:	79 02                	jns    8009a6 <vprintfmt+0x14a>
				err = -err;
  8009a4:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009a6:	83 fb 64             	cmp    $0x64,%ebx
  8009a9:	7f 0b                	jg     8009b6 <vprintfmt+0x15a>
  8009ab:	8b 34 9d 80 21 80 00 	mov    0x802180(,%ebx,4),%esi
  8009b2:	85 f6                	test   %esi,%esi
  8009b4:	75 19                	jne    8009cf <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009b6:	53                   	push   %ebx
  8009b7:	68 25 23 80 00       	push   $0x802325
  8009bc:	ff 75 0c             	pushl  0xc(%ebp)
  8009bf:	ff 75 08             	pushl  0x8(%ebp)
  8009c2:	e8 70 02 00 00       	call   800c37 <printfmt>
  8009c7:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8009ca:	e9 5b 02 00 00       	jmp    800c2a <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8009cf:	56                   	push   %esi
  8009d0:	68 2e 23 80 00       	push   $0x80232e
  8009d5:	ff 75 0c             	pushl  0xc(%ebp)
  8009d8:	ff 75 08             	pushl  0x8(%ebp)
  8009db:	e8 57 02 00 00       	call   800c37 <printfmt>
  8009e0:	83 c4 10             	add    $0x10,%esp
			break;
  8009e3:	e9 42 02 00 00       	jmp    800c2a <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009e8:	8b 45 14             	mov    0x14(%ebp),%eax
  8009eb:	83 c0 04             	add    $0x4,%eax
  8009ee:	89 45 14             	mov    %eax,0x14(%ebp)
  8009f1:	8b 45 14             	mov    0x14(%ebp),%eax
  8009f4:	83 e8 04             	sub    $0x4,%eax
  8009f7:	8b 30                	mov    (%eax),%esi
  8009f9:	85 f6                	test   %esi,%esi
  8009fb:	75 05                	jne    800a02 <vprintfmt+0x1a6>
				p = "(null)";
  8009fd:	be 31 23 80 00       	mov    $0x802331,%esi
			if (width > 0 && padc != '-')
  800a02:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a06:	7e 6d                	jle    800a75 <vprintfmt+0x219>
  800a08:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a0c:	74 67                	je     800a75 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a0e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a11:	83 ec 08             	sub    $0x8,%esp
  800a14:	50                   	push   %eax
  800a15:	56                   	push   %esi
  800a16:	e8 1e 03 00 00       	call   800d39 <strnlen>
  800a1b:	83 c4 10             	add    $0x10,%esp
  800a1e:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a21:	eb 16                	jmp    800a39 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a23:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a27:	83 ec 08             	sub    $0x8,%esp
  800a2a:	ff 75 0c             	pushl  0xc(%ebp)
  800a2d:	50                   	push   %eax
  800a2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a31:	ff d0                	call   *%eax
  800a33:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a36:	ff 4d e4             	decl   -0x1c(%ebp)
  800a39:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a3d:	7f e4                	jg     800a23 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a3f:	eb 34                	jmp    800a75 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a41:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a45:	74 1c                	je     800a63 <vprintfmt+0x207>
  800a47:	83 fb 1f             	cmp    $0x1f,%ebx
  800a4a:	7e 05                	jle    800a51 <vprintfmt+0x1f5>
  800a4c:	83 fb 7e             	cmp    $0x7e,%ebx
  800a4f:	7e 12                	jle    800a63 <vprintfmt+0x207>
					putch('?', putdat);
  800a51:	83 ec 08             	sub    $0x8,%esp
  800a54:	ff 75 0c             	pushl  0xc(%ebp)
  800a57:	6a 3f                	push   $0x3f
  800a59:	8b 45 08             	mov    0x8(%ebp),%eax
  800a5c:	ff d0                	call   *%eax
  800a5e:	83 c4 10             	add    $0x10,%esp
  800a61:	eb 0f                	jmp    800a72 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a63:	83 ec 08             	sub    $0x8,%esp
  800a66:	ff 75 0c             	pushl  0xc(%ebp)
  800a69:	53                   	push   %ebx
  800a6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a6d:	ff d0                	call   *%eax
  800a6f:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a72:	ff 4d e4             	decl   -0x1c(%ebp)
  800a75:	89 f0                	mov    %esi,%eax
  800a77:	8d 70 01             	lea    0x1(%eax),%esi
  800a7a:	8a 00                	mov    (%eax),%al
  800a7c:	0f be d8             	movsbl %al,%ebx
  800a7f:	85 db                	test   %ebx,%ebx
  800a81:	74 24                	je     800aa7 <vprintfmt+0x24b>
  800a83:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a87:	78 b8                	js     800a41 <vprintfmt+0x1e5>
  800a89:	ff 4d e0             	decl   -0x20(%ebp)
  800a8c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a90:	79 af                	jns    800a41 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a92:	eb 13                	jmp    800aa7 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a94:	83 ec 08             	sub    $0x8,%esp
  800a97:	ff 75 0c             	pushl  0xc(%ebp)
  800a9a:	6a 20                	push   $0x20
  800a9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9f:	ff d0                	call   *%eax
  800aa1:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800aa4:	ff 4d e4             	decl   -0x1c(%ebp)
  800aa7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aab:	7f e7                	jg     800a94 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800aad:	e9 78 01 00 00       	jmp    800c2a <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800ab2:	83 ec 08             	sub    $0x8,%esp
  800ab5:	ff 75 e8             	pushl  -0x18(%ebp)
  800ab8:	8d 45 14             	lea    0x14(%ebp),%eax
  800abb:	50                   	push   %eax
  800abc:	e8 3c fd ff ff       	call   8007fd <getint>
  800ac1:	83 c4 10             	add    $0x10,%esp
  800ac4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ac7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800aca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800acd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ad0:	85 d2                	test   %edx,%edx
  800ad2:	79 23                	jns    800af7 <vprintfmt+0x29b>
				putch('-', putdat);
  800ad4:	83 ec 08             	sub    $0x8,%esp
  800ad7:	ff 75 0c             	pushl  0xc(%ebp)
  800ada:	6a 2d                	push   $0x2d
  800adc:	8b 45 08             	mov    0x8(%ebp),%eax
  800adf:	ff d0                	call   *%eax
  800ae1:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800ae4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800aea:	f7 d8                	neg    %eax
  800aec:	83 d2 00             	adc    $0x0,%edx
  800aef:	f7 da                	neg    %edx
  800af1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800af4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800af7:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800afe:	e9 bc 00 00 00       	jmp    800bbf <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b03:	83 ec 08             	sub    $0x8,%esp
  800b06:	ff 75 e8             	pushl  -0x18(%ebp)
  800b09:	8d 45 14             	lea    0x14(%ebp),%eax
  800b0c:	50                   	push   %eax
  800b0d:	e8 84 fc ff ff       	call   800796 <getuint>
  800b12:	83 c4 10             	add    $0x10,%esp
  800b15:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b18:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b1b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b22:	e9 98 00 00 00       	jmp    800bbf <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b27:	83 ec 08             	sub    $0x8,%esp
  800b2a:	ff 75 0c             	pushl  0xc(%ebp)
  800b2d:	6a 58                	push   $0x58
  800b2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b32:	ff d0                	call   *%eax
  800b34:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b37:	83 ec 08             	sub    $0x8,%esp
  800b3a:	ff 75 0c             	pushl  0xc(%ebp)
  800b3d:	6a 58                	push   $0x58
  800b3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b42:	ff d0                	call   *%eax
  800b44:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b47:	83 ec 08             	sub    $0x8,%esp
  800b4a:	ff 75 0c             	pushl  0xc(%ebp)
  800b4d:	6a 58                	push   $0x58
  800b4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b52:	ff d0                	call   *%eax
  800b54:	83 c4 10             	add    $0x10,%esp
			break;
  800b57:	e9 ce 00 00 00       	jmp    800c2a <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b5c:	83 ec 08             	sub    $0x8,%esp
  800b5f:	ff 75 0c             	pushl  0xc(%ebp)
  800b62:	6a 30                	push   $0x30
  800b64:	8b 45 08             	mov    0x8(%ebp),%eax
  800b67:	ff d0                	call   *%eax
  800b69:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b6c:	83 ec 08             	sub    $0x8,%esp
  800b6f:	ff 75 0c             	pushl  0xc(%ebp)
  800b72:	6a 78                	push   $0x78
  800b74:	8b 45 08             	mov    0x8(%ebp),%eax
  800b77:	ff d0                	call   *%eax
  800b79:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b7c:	8b 45 14             	mov    0x14(%ebp),%eax
  800b7f:	83 c0 04             	add    $0x4,%eax
  800b82:	89 45 14             	mov    %eax,0x14(%ebp)
  800b85:	8b 45 14             	mov    0x14(%ebp),%eax
  800b88:	83 e8 04             	sub    $0x4,%eax
  800b8b:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b8d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b90:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b97:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b9e:	eb 1f                	jmp    800bbf <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800ba0:	83 ec 08             	sub    $0x8,%esp
  800ba3:	ff 75 e8             	pushl  -0x18(%ebp)
  800ba6:	8d 45 14             	lea    0x14(%ebp),%eax
  800ba9:	50                   	push   %eax
  800baa:	e8 e7 fb ff ff       	call   800796 <getuint>
  800baf:	83 c4 10             	add    $0x10,%esp
  800bb2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bb5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bb8:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bbf:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bc3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bc6:	83 ec 04             	sub    $0x4,%esp
  800bc9:	52                   	push   %edx
  800bca:	ff 75 e4             	pushl  -0x1c(%ebp)
  800bcd:	50                   	push   %eax
  800bce:	ff 75 f4             	pushl  -0xc(%ebp)
  800bd1:	ff 75 f0             	pushl  -0x10(%ebp)
  800bd4:	ff 75 0c             	pushl  0xc(%ebp)
  800bd7:	ff 75 08             	pushl  0x8(%ebp)
  800bda:	e8 00 fb ff ff       	call   8006df <printnum>
  800bdf:	83 c4 20             	add    $0x20,%esp
			break;
  800be2:	eb 46                	jmp    800c2a <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800be4:	83 ec 08             	sub    $0x8,%esp
  800be7:	ff 75 0c             	pushl  0xc(%ebp)
  800bea:	53                   	push   %ebx
  800beb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bee:	ff d0                	call   *%eax
  800bf0:	83 c4 10             	add    $0x10,%esp
			break;
  800bf3:	eb 35                	jmp    800c2a <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bf5:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800bfc:	eb 2c                	jmp    800c2a <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bfe:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c05:	eb 23                	jmp    800c2a <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c07:	83 ec 08             	sub    $0x8,%esp
  800c0a:	ff 75 0c             	pushl  0xc(%ebp)
  800c0d:	6a 25                	push   $0x25
  800c0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c12:	ff d0                	call   *%eax
  800c14:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c17:	ff 4d 10             	decl   0x10(%ebp)
  800c1a:	eb 03                	jmp    800c1f <vprintfmt+0x3c3>
  800c1c:	ff 4d 10             	decl   0x10(%ebp)
  800c1f:	8b 45 10             	mov    0x10(%ebp),%eax
  800c22:	48                   	dec    %eax
  800c23:	8a 00                	mov    (%eax),%al
  800c25:	3c 25                	cmp    $0x25,%al
  800c27:	75 f3                	jne    800c1c <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c29:	90                   	nop
		}
	}
  800c2a:	e9 35 fc ff ff       	jmp    800864 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c2f:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c30:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c33:	5b                   	pop    %ebx
  800c34:	5e                   	pop    %esi
  800c35:	5d                   	pop    %ebp
  800c36:	c3                   	ret    

00800c37 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c37:	55                   	push   %ebp
  800c38:	89 e5                	mov    %esp,%ebp
  800c3a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c3d:	8d 45 10             	lea    0x10(%ebp),%eax
  800c40:	83 c0 04             	add    $0x4,%eax
  800c43:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c46:	8b 45 10             	mov    0x10(%ebp),%eax
  800c49:	ff 75 f4             	pushl  -0xc(%ebp)
  800c4c:	50                   	push   %eax
  800c4d:	ff 75 0c             	pushl  0xc(%ebp)
  800c50:	ff 75 08             	pushl  0x8(%ebp)
  800c53:	e8 04 fc ff ff       	call   80085c <vprintfmt>
  800c58:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c5b:	90                   	nop
  800c5c:	c9                   	leave  
  800c5d:	c3                   	ret    

00800c5e <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c5e:	55                   	push   %ebp
  800c5f:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c64:	8b 40 08             	mov    0x8(%eax),%eax
  800c67:	8d 50 01             	lea    0x1(%eax),%edx
  800c6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6d:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c73:	8b 10                	mov    (%eax),%edx
  800c75:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c78:	8b 40 04             	mov    0x4(%eax),%eax
  800c7b:	39 c2                	cmp    %eax,%edx
  800c7d:	73 12                	jae    800c91 <sprintputch+0x33>
		*b->buf++ = ch;
  800c7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c82:	8b 00                	mov    (%eax),%eax
  800c84:	8d 48 01             	lea    0x1(%eax),%ecx
  800c87:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c8a:	89 0a                	mov    %ecx,(%edx)
  800c8c:	8b 55 08             	mov    0x8(%ebp),%edx
  800c8f:	88 10                	mov    %dl,(%eax)
}
  800c91:	90                   	nop
  800c92:	5d                   	pop    %ebp
  800c93:	c3                   	ret    

00800c94 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c94:	55                   	push   %ebp
  800c95:	89 e5                	mov    %esp,%ebp
  800c97:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9d:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ca0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca3:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca9:	01 d0                	add    %edx,%eax
  800cab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cae:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800cb5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cb9:	74 06                	je     800cc1 <vsnprintf+0x2d>
  800cbb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cbf:	7f 07                	jg     800cc8 <vsnprintf+0x34>
		return -E_INVAL;
  800cc1:	b8 03 00 00 00       	mov    $0x3,%eax
  800cc6:	eb 20                	jmp    800ce8 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800cc8:	ff 75 14             	pushl  0x14(%ebp)
  800ccb:	ff 75 10             	pushl  0x10(%ebp)
  800cce:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800cd1:	50                   	push   %eax
  800cd2:	68 5e 0c 80 00       	push   $0x800c5e
  800cd7:	e8 80 fb ff ff       	call   80085c <vprintfmt>
  800cdc:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800cdf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ce2:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ce5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ce8:	c9                   	leave  
  800ce9:	c3                   	ret    

00800cea <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800cea:	55                   	push   %ebp
  800ceb:	89 e5                	mov    %esp,%ebp
  800ced:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800cf0:	8d 45 10             	lea    0x10(%ebp),%eax
  800cf3:	83 c0 04             	add    $0x4,%eax
  800cf6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cf9:	8b 45 10             	mov    0x10(%ebp),%eax
  800cfc:	ff 75 f4             	pushl  -0xc(%ebp)
  800cff:	50                   	push   %eax
  800d00:	ff 75 0c             	pushl  0xc(%ebp)
  800d03:	ff 75 08             	pushl  0x8(%ebp)
  800d06:	e8 89 ff ff ff       	call   800c94 <vsnprintf>
  800d0b:	83 c4 10             	add    $0x10,%esp
  800d0e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d11:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d14:	c9                   	leave  
  800d15:	c3                   	ret    

00800d16 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d16:	55                   	push   %ebp
  800d17:	89 e5                	mov    %esp,%ebp
  800d19:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d1c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d23:	eb 06                	jmp    800d2b <strlen+0x15>
		n++;
  800d25:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d28:	ff 45 08             	incl   0x8(%ebp)
  800d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2e:	8a 00                	mov    (%eax),%al
  800d30:	84 c0                	test   %al,%al
  800d32:	75 f1                	jne    800d25 <strlen+0xf>
		n++;
	return n;
  800d34:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d37:	c9                   	leave  
  800d38:	c3                   	ret    

00800d39 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d39:	55                   	push   %ebp
  800d3a:	89 e5                	mov    %esp,%ebp
  800d3c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d3f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d46:	eb 09                	jmp    800d51 <strnlen+0x18>
		n++;
  800d48:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d4b:	ff 45 08             	incl   0x8(%ebp)
  800d4e:	ff 4d 0c             	decl   0xc(%ebp)
  800d51:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d55:	74 09                	je     800d60 <strnlen+0x27>
  800d57:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5a:	8a 00                	mov    (%eax),%al
  800d5c:	84 c0                	test   %al,%al
  800d5e:	75 e8                	jne    800d48 <strnlen+0xf>
		n++;
	return n;
  800d60:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d63:	c9                   	leave  
  800d64:	c3                   	ret    

00800d65 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d65:	55                   	push   %ebp
  800d66:	89 e5                	mov    %esp,%ebp
  800d68:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d71:	90                   	nop
  800d72:	8b 45 08             	mov    0x8(%ebp),%eax
  800d75:	8d 50 01             	lea    0x1(%eax),%edx
  800d78:	89 55 08             	mov    %edx,0x8(%ebp)
  800d7b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d7e:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d81:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d84:	8a 12                	mov    (%edx),%dl
  800d86:	88 10                	mov    %dl,(%eax)
  800d88:	8a 00                	mov    (%eax),%al
  800d8a:	84 c0                	test   %al,%al
  800d8c:	75 e4                	jne    800d72 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d8e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d91:	c9                   	leave  
  800d92:	c3                   	ret    

00800d93 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d93:	55                   	push   %ebp
  800d94:	89 e5                	mov    %esp,%ebp
  800d96:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d99:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d9f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800da6:	eb 1f                	jmp    800dc7 <strncpy+0x34>
		*dst++ = *src;
  800da8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dab:	8d 50 01             	lea    0x1(%eax),%edx
  800dae:	89 55 08             	mov    %edx,0x8(%ebp)
  800db1:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db4:	8a 12                	mov    (%edx),%dl
  800db6:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800db8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dbb:	8a 00                	mov    (%eax),%al
  800dbd:	84 c0                	test   %al,%al
  800dbf:	74 03                	je     800dc4 <strncpy+0x31>
			src++;
  800dc1:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800dc4:	ff 45 fc             	incl   -0x4(%ebp)
  800dc7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dca:	3b 45 10             	cmp    0x10(%ebp),%eax
  800dcd:	72 d9                	jb     800da8 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800dcf:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800dd2:	c9                   	leave  
  800dd3:	c3                   	ret    

00800dd4 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800dd4:	55                   	push   %ebp
  800dd5:	89 e5                	mov    %esp,%ebp
  800dd7:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800dda:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800de0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800de4:	74 30                	je     800e16 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800de6:	eb 16                	jmp    800dfe <strlcpy+0x2a>
			*dst++ = *src++;
  800de8:	8b 45 08             	mov    0x8(%ebp),%eax
  800deb:	8d 50 01             	lea    0x1(%eax),%edx
  800dee:	89 55 08             	mov    %edx,0x8(%ebp)
  800df1:	8b 55 0c             	mov    0xc(%ebp),%edx
  800df4:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df7:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dfa:	8a 12                	mov    (%edx),%dl
  800dfc:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800dfe:	ff 4d 10             	decl   0x10(%ebp)
  800e01:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e05:	74 09                	je     800e10 <strlcpy+0x3c>
  800e07:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e0a:	8a 00                	mov    (%eax),%al
  800e0c:	84 c0                	test   %al,%al
  800e0e:	75 d8                	jne    800de8 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e10:	8b 45 08             	mov    0x8(%ebp),%eax
  800e13:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e16:	8b 55 08             	mov    0x8(%ebp),%edx
  800e19:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e1c:	29 c2                	sub    %eax,%edx
  800e1e:	89 d0                	mov    %edx,%eax
}
  800e20:	c9                   	leave  
  800e21:	c3                   	ret    

00800e22 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e22:	55                   	push   %ebp
  800e23:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e25:	eb 06                	jmp    800e2d <strcmp+0xb>
		p++, q++;
  800e27:	ff 45 08             	incl   0x8(%ebp)
  800e2a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e30:	8a 00                	mov    (%eax),%al
  800e32:	84 c0                	test   %al,%al
  800e34:	74 0e                	je     800e44 <strcmp+0x22>
  800e36:	8b 45 08             	mov    0x8(%ebp),%eax
  800e39:	8a 10                	mov    (%eax),%dl
  800e3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3e:	8a 00                	mov    (%eax),%al
  800e40:	38 c2                	cmp    %al,%dl
  800e42:	74 e3                	je     800e27 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e44:	8b 45 08             	mov    0x8(%ebp),%eax
  800e47:	8a 00                	mov    (%eax),%al
  800e49:	0f b6 d0             	movzbl %al,%edx
  800e4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4f:	8a 00                	mov    (%eax),%al
  800e51:	0f b6 c0             	movzbl %al,%eax
  800e54:	29 c2                	sub    %eax,%edx
  800e56:	89 d0                	mov    %edx,%eax
}
  800e58:	5d                   	pop    %ebp
  800e59:	c3                   	ret    

00800e5a <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e5a:	55                   	push   %ebp
  800e5b:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e5d:	eb 09                	jmp    800e68 <strncmp+0xe>
		n--, p++, q++;
  800e5f:	ff 4d 10             	decl   0x10(%ebp)
  800e62:	ff 45 08             	incl   0x8(%ebp)
  800e65:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e68:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e6c:	74 17                	je     800e85 <strncmp+0x2b>
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	8a 00                	mov    (%eax),%al
  800e73:	84 c0                	test   %al,%al
  800e75:	74 0e                	je     800e85 <strncmp+0x2b>
  800e77:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7a:	8a 10                	mov    (%eax),%dl
  800e7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7f:	8a 00                	mov    (%eax),%al
  800e81:	38 c2                	cmp    %al,%dl
  800e83:	74 da                	je     800e5f <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e85:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e89:	75 07                	jne    800e92 <strncmp+0x38>
		return 0;
  800e8b:	b8 00 00 00 00       	mov    $0x0,%eax
  800e90:	eb 14                	jmp    800ea6 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e92:	8b 45 08             	mov    0x8(%ebp),%eax
  800e95:	8a 00                	mov    (%eax),%al
  800e97:	0f b6 d0             	movzbl %al,%edx
  800e9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9d:	8a 00                	mov    (%eax),%al
  800e9f:	0f b6 c0             	movzbl %al,%eax
  800ea2:	29 c2                	sub    %eax,%edx
  800ea4:	89 d0                	mov    %edx,%eax
}
  800ea6:	5d                   	pop    %ebp
  800ea7:	c3                   	ret    

00800ea8 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ea8:	55                   	push   %ebp
  800ea9:	89 e5                	mov    %esp,%ebp
  800eab:	83 ec 04             	sub    $0x4,%esp
  800eae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb1:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800eb4:	eb 12                	jmp    800ec8 <strchr+0x20>
		if (*s == c)
  800eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb9:	8a 00                	mov    (%eax),%al
  800ebb:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ebe:	75 05                	jne    800ec5 <strchr+0x1d>
			return (char *) s;
  800ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec3:	eb 11                	jmp    800ed6 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ec5:	ff 45 08             	incl   0x8(%ebp)
  800ec8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecb:	8a 00                	mov    (%eax),%al
  800ecd:	84 c0                	test   %al,%al
  800ecf:	75 e5                	jne    800eb6 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800ed1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ed6:	c9                   	leave  
  800ed7:	c3                   	ret    

00800ed8 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ed8:	55                   	push   %ebp
  800ed9:	89 e5                	mov    %esp,%ebp
  800edb:	83 ec 04             	sub    $0x4,%esp
  800ede:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee1:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ee4:	eb 0d                	jmp    800ef3 <strfind+0x1b>
		if (*s == c)
  800ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee9:	8a 00                	mov    (%eax),%al
  800eeb:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eee:	74 0e                	je     800efe <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800ef0:	ff 45 08             	incl   0x8(%ebp)
  800ef3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef6:	8a 00                	mov    (%eax),%al
  800ef8:	84 c0                	test   %al,%al
  800efa:	75 ea                	jne    800ee6 <strfind+0xe>
  800efc:	eb 01                	jmp    800eff <strfind+0x27>
		if (*s == c)
			break;
  800efe:	90                   	nop
	return (char *) s;
  800eff:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f02:	c9                   	leave  
  800f03:	c3                   	ret    

00800f04 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f04:	55                   	push   %ebp
  800f05:	89 e5                	mov    %esp,%ebp
  800f07:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f10:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f14:	76 63                	jbe    800f79 <memset+0x75>
		uint64 data_block = c;
  800f16:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f19:	99                   	cltd   
  800f1a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f1d:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f23:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f26:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f2a:	c1 e0 08             	shl    $0x8,%eax
  800f2d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f30:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f36:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f39:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f3d:	c1 e0 10             	shl    $0x10,%eax
  800f40:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f43:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f46:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f49:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f4c:	89 c2                	mov    %eax,%edx
  800f4e:	b8 00 00 00 00       	mov    $0x0,%eax
  800f53:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f56:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f59:	eb 18                	jmp    800f73 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f5b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f5e:	8d 41 08             	lea    0x8(%ecx),%eax
  800f61:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f67:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f6a:	89 01                	mov    %eax,(%ecx)
  800f6c:	89 51 04             	mov    %edx,0x4(%ecx)
  800f6f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f73:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f77:	77 e2                	ja     800f5b <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f79:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f7d:	74 23                	je     800fa2 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f7f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f82:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f85:	eb 0e                	jmp    800f95 <memset+0x91>
			*p8++ = (uint8)c;
  800f87:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f8a:	8d 50 01             	lea    0x1(%eax),%edx
  800f8d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f90:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f93:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f95:	8b 45 10             	mov    0x10(%ebp),%eax
  800f98:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f9b:	89 55 10             	mov    %edx,0x10(%ebp)
  800f9e:	85 c0                	test   %eax,%eax
  800fa0:	75 e5                	jne    800f87 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fa2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fa5:	c9                   	leave  
  800fa6:	c3                   	ret    

00800fa7 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fa7:	55                   	push   %ebp
  800fa8:	89 e5                	mov    %esp,%ebp
  800faa:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fad:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fb9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fbd:	76 24                	jbe    800fe3 <memcpy+0x3c>
		while(n >= 8){
  800fbf:	eb 1c                	jmp    800fdd <memcpy+0x36>
			*d64 = *s64;
  800fc1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fc4:	8b 50 04             	mov    0x4(%eax),%edx
  800fc7:	8b 00                	mov    (%eax),%eax
  800fc9:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fcc:	89 01                	mov    %eax,(%ecx)
  800fce:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fd1:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fd5:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fd9:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fdd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fe1:	77 de                	ja     800fc1 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fe3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe7:	74 31                	je     80101a <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fe9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fec:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ff2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800ff5:	eb 16                	jmp    80100d <memcpy+0x66>
			*d8++ = *s8++;
  800ff7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ffa:	8d 50 01             	lea    0x1(%eax),%edx
  800ffd:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801000:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801003:	8d 4a 01             	lea    0x1(%edx),%ecx
  801006:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801009:	8a 12                	mov    (%edx),%dl
  80100b:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80100d:	8b 45 10             	mov    0x10(%ebp),%eax
  801010:	8d 50 ff             	lea    -0x1(%eax),%edx
  801013:	89 55 10             	mov    %edx,0x10(%ebp)
  801016:	85 c0                	test   %eax,%eax
  801018:	75 dd                	jne    800ff7 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80101a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80101d:	c9                   	leave  
  80101e:	c3                   	ret    

0080101f <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80101f:	55                   	push   %ebp
  801020:	89 e5                	mov    %esp,%ebp
  801022:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801025:	8b 45 0c             	mov    0xc(%ebp),%eax
  801028:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80102b:	8b 45 08             	mov    0x8(%ebp),%eax
  80102e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801031:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801034:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801037:	73 50                	jae    801089 <memmove+0x6a>
  801039:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80103c:	8b 45 10             	mov    0x10(%ebp),%eax
  80103f:	01 d0                	add    %edx,%eax
  801041:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801044:	76 43                	jbe    801089 <memmove+0x6a>
		s += n;
  801046:	8b 45 10             	mov    0x10(%ebp),%eax
  801049:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80104c:	8b 45 10             	mov    0x10(%ebp),%eax
  80104f:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801052:	eb 10                	jmp    801064 <memmove+0x45>
			*--d = *--s;
  801054:	ff 4d f8             	decl   -0x8(%ebp)
  801057:	ff 4d fc             	decl   -0x4(%ebp)
  80105a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80105d:	8a 10                	mov    (%eax),%dl
  80105f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801062:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801064:	8b 45 10             	mov    0x10(%ebp),%eax
  801067:	8d 50 ff             	lea    -0x1(%eax),%edx
  80106a:	89 55 10             	mov    %edx,0x10(%ebp)
  80106d:	85 c0                	test   %eax,%eax
  80106f:	75 e3                	jne    801054 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801071:	eb 23                	jmp    801096 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801073:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801076:	8d 50 01             	lea    0x1(%eax),%edx
  801079:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80107c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80107f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801082:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801085:	8a 12                	mov    (%edx),%dl
  801087:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801089:	8b 45 10             	mov    0x10(%ebp),%eax
  80108c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80108f:	89 55 10             	mov    %edx,0x10(%ebp)
  801092:	85 c0                	test   %eax,%eax
  801094:	75 dd                	jne    801073 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801096:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801099:	c9                   	leave  
  80109a:	c3                   	ret    

0080109b <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80109b:	55                   	push   %ebp
  80109c:	89 e5                	mov    %esp,%ebp
  80109e:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010aa:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010ad:	eb 2a                	jmp    8010d9 <memcmp+0x3e>
		if (*s1 != *s2)
  8010af:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010b2:	8a 10                	mov    (%eax),%dl
  8010b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b7:	8a 00                	mov    (%eax),%al
  8010b9:	38 c2                	cmp    %al,%dl
  8010bb:	74 16                	je     8010d3 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010c0:	8a 00                	mov    (%eax),%al
  8010c2:	0f b6 d0             	movzbl %al,%edx
  8010c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010c8:	8a 00                	mov    (%eax),%al
  8010ca:	0f b6 c0             	movzbl %al,%eax
  8010cd:	29 c2                	sub    %eax,%edx
  8010cf:	89 d0                	mov    %edx,%eax
  8010d1:	eb 18                	jmp    8010eb <memcmp+0x50>
		s1++, s2++;
  8010d3:	ff 45 fc             	incl   -0x4(%ebp)
  8010d6:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010dc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010df:	89 55 10             	mov    %edx,0x10(%ebp)
  8010e2:	85 c0                	test   %eax,%eax
  8010e4:	75 c9                	jne    8010af <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010e6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010eb:	c9                   	leave  
  8010ec:	c3                   	ret    

008010ed <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010ed:	55                   	push   %ebp
  8010ee:	89 e5                	mov    %esp,%ebp
  8010f0:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010f3:	8b 55 08             	mov    0x8(%ebp),%edx
  8010f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f9:	01 d0                	add    %edx,%eax
  8010fb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010fe:	eb 15                	jmp    801115 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801100:	8b 45 08             	mov    0x8(%ebp),%eax
  801103:	8a 00                	mov    (%eax),%al
  801105:	0f b6 d0             	movzbl %al,%edx
  801108:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110b:	0f b6 c0             	movzbl %al,%eax
  80110e:	39 c2                	cmp    %eax,%edx
  801110:	74 0d                	je     80111f <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801112:	ff 45 08             	incl   0x8(%ebp)
  801115:	8b 45 08             	mov    0x8(%ebp),%eax
  801118:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80111b:	72 e3                	jb     801100 <memfind+0x13>
  80111d:	eb 01                	jmp    801120 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80111f:	90                   	nop
	return (void *) s;
  801120:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801123:	c9                   	leave  
  801124:	c3                   	ret    

00801125 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801125:	55                   	push   %ebp
  801126:	89 e5                	mov    %esp,%ebp
  801128:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80112b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801132:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801139:	eb 03                	jmp    80113e <strtol+0x19>
		s++;
  80113b:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80113e:	8b 45 08             	mov    0x8(%ebp),%eax
  801141:	8a 00                	mov    (%eax),%al
  801143:	3c 20                	cmp    $0x20,%al
  801145:	74 f4                	je     80113b <strtol+0x16>
  801147:	8b 45 08             	mov    0x8(%ebp),%eax
  80114a:	8a 00                	mov    (%eax),%al
  80114c:	3c 09                	cmp    $0x9,%al
  80114e:	74 eb                	je     80113b <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801150:	8b 45 08             	mov    0x8(%ebp),%eax
  801153:	8a 00                	mov    (%eax),%al
  801155:	3c 2b                	cmp    $0x2b,%al
  801157:	75 05                	jne    80115e <strtol+0x39>
		s++;
  801159:	ff 45 08             	incl   0x8(%ebp)
  80115c:	eb 13                	jmp    801171 <strtol+0x4c>
	else if (*s == '-')
  80115e:	8b 45 08             	mov    0x8(%ebp),%eax
  801161:	8a 00                	mov    (%eax),%al
  801163:	3c 2d                	cmp    $0x2d,%al
  801165:	75 0a                	jne    801171 <strtol+0x4c>
		s++, neg = 1;
  801167:	ff 45 08             	incl   0x8(%ebp)
  80116a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801171:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801175:	74 06                	je     80117d <strtol+0x58>
  801177:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80117b:	75 20                	jne    80119d <strtol+0x78>
  80117d:	8b 45 08             	mov    0x8(%ebp),%eax
  801180:	8a 00                	mov    (%eax),%al
  801182:	3c 30                	cmp    $0x30,%al
  801184:	75 17                	jne    80119d <strtol+0x78>
  801186:	8b 45 08             	mov    0x8(%ebp),%eax
  801189:	40                   	inc    %eax
  80118a:	8a 00                	mov    (%eax),%al
  80118c:	3c 78                	cmp    $0x78,%al
  80118e:	75 0d                	jne    80119d <strtol+0x78>
		s += 2, base = 16;
  801190:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801194:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80119b:	eb 28                	jmp    8011c5 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80119d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a1:	75 15                	jne    8011b8 <strtol+0x93>
  8011a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a6:	8a 00                	mov    (%eax),%al
  8011a8:	3c 30                	cmp    $0x30,%al
  8011aa:	75 0c                	jne    8011b8 <strtol+0x93>
		s++, base = 8;
  8011ac:	ff 45 08             	incl   0x8(%ebp)
  8011af:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011b6:	eb 0d                	jmp    8011c5 <strtol+0xa0>
	else if (base == 0)
  8011b8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011bc:	75 07                	jne    8011c5 <strtol+0xa0>
		base = 10;
  8011be:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c8:	8a 00                	mov    (%eax),%al
  8011ca:	3c 2f                	cmp    $0x2f,%al
  8011cc:	7e 19                	jle    8011e7 <strtol+0xc2>
  8011ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d1:	8a 00                	mov    (%eax),%al
  8011d3:	3c 39                	cmp    $0x39,%al
  8011d5:	7f 10                	jg     8011e7 <strtol+0xc2>
			dig = *s - '0';
  8011d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011da:	8a 00                	mov    (%eax),%al
  8011dc:	0f be c0             	movsbl %al,%eax
  8011df:	83 e8 30             	sub    $0x30,%eax
  8011e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011e5:	eb 42                	jmp    801229 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ea:	8a 00                	mov    (%eax),%al
  8011ec:	3c 60                	cmp    $0x60,%al
  8011ee:	7e 19                	jle    801209 <strtol+0xe4>
  8011f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f3:	8a 00                	mov    (%eax),%al
  8011f5:	3c 7a                	cmp    $0x7a,%al
  8011f7:	7f 10                	jg     801209 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fc:	8a 00                	mov    (%eax),%al
  8011fe:	0f be c0             	movsbl %al,%eax
  801201:	83 e8 57             	sub    $0x57,%eax
  801204:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801207:	eb 20                	jmp    801229 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801209:	8b 45 08             	mov    0x8(%ebp),%eax
  80120c:	8a 00                	mov    (%eax),%al
  80120e:	3c 40                	cmp    $0x40,%al
  801210:	7e 39                	jle    80124b <strtol+0x126>
  801212:	8b 45 08             	mov    0x8(%ebp),%eax
  801215:	8a 00                	mov    (%eax),%al
  801217:	3c 5a                	cmp    $0x5a,%al
  801219:	7f 30                	jg     80124b <strtol+0x126>
			dig = *s - 'A' + 10;
  80121b:	8b 45 08             	mov    0x8(%ebp),%eax
  80121e:	8a 00                	mov    (%eax),%al
  801220:	0f be c0             	movsbl %al,%eax
  801223:	83 e8 37             	sub    $0x37,%eax
  801226:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801229:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80122c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80122f:	7d 19                	jge    80124a <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801231:	ff 45 08             	incl   0x8(%ebp)
  801234:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801237:	0f af 45 10          	imul   0x10(%ebp),%eax
  80123b:	89 c2                	mov    %eax,%edx
  80123d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801240:	01 d0                	add    %edx,%eax
  801242:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801245:	e9 7b ff ff ff       	jmp    8011c5 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80124a:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80124b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80124f:	74 08                	je     801259 <strtol+0x134>
		*endptr = (char *) s;
  801251:	8b 45 0c             	mov    0xc(%ebp),%eax
  801254:	8b 55 08             	mov    0x8(%ebp),%edx
  801257:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801259:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80125d:	74 07                	je     801266 <strtol+0x141>
  80125f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801262:	f7 d8                	neg    %eax
  801264:	eb 03                	jmp    801269 <strtol+0x144>
  801266:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801269:	c9                   	leave  
  80126a:	c3                   	ret    

0080126b <ltostr>:

void
ltostr(long value, char *str)
{
  80126b:	55                   	push   %ebp
  80126c:	89 e5                	mov    %esp,%ebp
  80126e:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801271:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801278:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80127f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801283:	79 13                	jns    801298 <ltostr+0x2d>
	{
		neg = 1;
  801285:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80128c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128f:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801292:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801295:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801298:	8b 45 08             	mov    0x8(%ebp),%eax
  80129b:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012a0:	99                   	cltd   
  8012a1:	f7 f9                	idiv   %ecx
  8012a3:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a9:	8d 50 01             	lea    0x1(%eax),%edx
  8012ac:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012af:	89 c2                	mov    %eax,%edx
  8012b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b4:	01 d0                	add    %edx,%eax
  8012b6:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012b9:	83 c2 30             	add    $0x30,%edx
  8012bc:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012be:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012c1:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012c6:	f7 e9                	imul   %ecx
  8012c8:	c1 fa 02             	sar    $0x2,%edx
  8012cb:	89 c8                	mov    %ecx,%eax
  8012cd:	c1 f8 1f             	sar    $0x1f,%eax
  8012d0:	29 c2                	sub    %eax,%edx
  8012d2:	89 d0                	mov    %edx,%eax
  8012d4:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012d7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012db:	75 bb                	jne    801298 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012dd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012e7:	48                   	dec    %eax
  8012e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012eb:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012ef:	74 3d                	je     80132e <ltostr+0xc3>
		start = 1 ;
  8012f1:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012f8:	eb 34                	jmp    80132e <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012fa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801300:	01 d0                	add    %edx,%eax
  801302:	8a 00                	mov    (%eax),%al
  801304:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801307:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80130a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130d:	01 c2                	add    %eax,%edx
  80130f:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801312:	8b 45 0c             	mov    0xc(%ebp),%eax
  801315:	01 c8                	add    %ecx,%eax
  801317:	8a 00                	mov    (%eax),%al
  801319:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80131b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80131e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801321:	01 c2                	add    %eax,%edx
  801323:	8a 45 eb             	mov    -0x15(%ebp),%al
  801326:	88 02                	mov    %al,(%edx)
		start++ ;
  801328:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80132b:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80132e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801331:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801334:	7c c4                	jl     8012fa <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801336:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801339:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133c:	01 d0                	add    %edx,%eax
  80133e:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801341:	90                   	nop
  801342:	c9                   	leave  
  801343:	c3                   	ret    

00801344 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801344:	55                   	push   %ebp
  801345:	89 e5                	mov    %esp,%ebp
  801347:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80134a:	ff 75 08             	pushl  0x8(%ebp)
  80134d:	e8 c4 f9 ff ff       	call   800d16 <strlen>
  801352:	83 c4 04             	add    $0x4,%esp
  801355:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801358:	ff 75 0c             	pushl  0xc(%ebp)
  80135b:	e8 b6 f9 ff ff       	call   800d16 <strlen>
  801360:	83 c4 04             	add    $0x4,%esp
  801363:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801366:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80136d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801374:	eb 17                	jmp    80138d <strcconcat+0x49>
		final[s] = str1[s] ;
  801376:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801379:	8b 45 10             	mov    0x10(%ebp),%eax
  80137c:	01 c2                	add    %eax,%edx
  80137e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801381:	8b 45 08             	mov    0x8(%ebp),%eax
  801384:	01 c8                	add    %ecx,%eax
  801386:	8a 00                	mov    (%eax),%al
  801388:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80138a:	ff 45 fc             	incl   -0x4(%ebp)
  80138d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801390:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801393:	7c e1                	jl     801376 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801395:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80139c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013a3:	eb 1f                	jmp    8013c4 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013a8:	8d 50 01             	lea    0x1(%eax),%edx
  8013ab:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013ae:	89 c2                	mov    %eax,%edx
  8013b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b3:	01 c2                	add    %eax,%edx
  8013b5:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013bb:	01 c8                	add    %ecx,%eax
  8013bd:	8a 00                	mov    (%eax),%al
  8013bf:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013c1:	ff 45 f8             	incl   -0x8(%ebp)
  8013c4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c7:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013ca:	7c d9                	jl     8013a5 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013cc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8013d2:	01 d0                	add    %edx,%eax
  8013d4:	c6 00 00             	movb   $0x0,(%eax)
}
  8013d7:	90                   	nop
  8013d8:	c9                   	leave  
  8013d9:	c3                   	ret    

008013da <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013da:	55                   	push   %ebp
  8013db:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8013e0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8013e9:	8b 00                	mov    (%eax),%eax
  8013eb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f5:	01 d0                	add    %edx,%eax
  8013f7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013fd:	eb 0c                	jmp    80140b <strsplit+0x31>
			*string++ = 0;
  8013ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801402:	8d 50 01             	lea    0x1(%eax),%edx
  801405:	89 55 08             	mov    %edx,0x8(%ebp)
  801408:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80140b:	8b 45 08             	mov    0x8(%ebp),%eax
  80140e:	8a 00                	mov    (%eax),%al
  801410:	84 c0                	test   %al,%al
  801412:	74 18                	je     80142c <strsplit+0x52>
  801414:	8b 45 08             	mov    0x8(%ebp),%eax
  801417:	8a 00                	mov    (%eax),%al
  801419:	0f be c0             	movsbl %al,%eax
  80141c:	50                   	push   %eax
  80141d:	ff 75 0c             	pushl  0xc(%ebp)
  801420:	e8 83 fa ff ff       	call   800ea8 <strchr>
  801425:	83 c4 08             	add    $0x8,%esp
  801428:	85 c0                	test   %eax,%eax
  80142a:	75 d3                	jne    8013ff <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80142c:	8b 45 08             	mov    0x8(%ebp),%eax
  80142f:	8a 00                	mov    (%eax),%al
  801431:	84 c0                	test   %al,%al
  801433:	74 5a                	je     80148f <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801435:	8b 45 14             	mov    0x14(%ebp),%eax
  801438:	8b 00                	mov    (%eax),%eax
  80143a:	83 f8 0f             	cmp    $0xf,%eax
  80143d:	75 07                	jne    801446 <strsplit+0x6c>
		{
			return 0;
  80143f:	b8 00 00 00 00       	mov    $0x0,%eax
  801444:	eb 66                	jmp    8014ac <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801446:	8b 45 14             	mov    0x14(%ebp),%eax
  801449:	8b 00                	mov    (%eax),%eax
  80144b:	8d 48 01             	lea    0x1(%eax),%ecx
  80144e:	8b 55 14             	mov    0x14(%ebp),%edx
  801451:	89 0a                	mov    %ecx,(%edx)
  801453:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80145a:	8b 45 10             	mov    0x10(%ebp),%eax
  80145d:	01 c2                	add    %eax,%edx
  80145f:	8b 45 08             	mov    0x8(%ebp),%eax
  801462:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801464:	eb 03                	jmp    801469 <strsplit+0x8f>
			string++;
  801466:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801469:	8b 45 08             	mov    0x8(%ebp),%eax
  80146c:	8a 00                	mov    (%eax),%al
  80146e:	84 c0                	test   %al,%al
  801470:	74 8b                	je     8013fd <strsplit+0x23>
  801472:	8b 45 08             	mov    0x8(%ebp),%eax
  801475:	8a 00                	mov    (%eax),%al
  801477:	0f be c0             	movsbl %al,%eax
  80147a:	50                   	push   %eax
  80147b:	ff 75 0c             	pushl  0xc(%ebp)
  80147e:	e8 25 fa ff ff       	call   800ea8 <strchr>
  801483:	83 c4 08             	add    $0x8,%esp
  801486:	85 c0                	test   %eax,%eax
  801488:	74 dc                	je     801466 <strsplit+0x8c>
			string++;
	}
  80148a:	e9 6e ff ff ff       	jmp    8013fd <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80148f:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801490:	8b 45 14             	mov    0x14(%ebp),%eax
  801493:	8b 00                	mov    (%eax),%eax
  801495:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80149c:	8b 45 10             	mov    0x10(%ebp),%eax
  80149f:	01 d0                	add    %edx,%eax
  8014a1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014a7:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014ac:	c9                   	leave  
  8014ad:	c3                   	ret    

008014ae <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014ae:	55                   	push   %ebp
  8014af:	89 e5                	mov    %esp,%ebp
  8014b1:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014ba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014c1:	eb 4a                	jmp    80150d <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014c3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c9:	01 c2                	add    %eax,%edx
  8014cb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d1:	01 c8                	add    %ecx,%eax
  8014d3:	8a 00                	mov    (%eax),%al
  8014d5:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014d7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014dd:	01 d0                	add    %edx,%eax
  8014df:	8a 00                	mov    (%eax),%al
  8014e1:	3c 40                	cmp    $0x40,%al
  8014e3:	7e 25                	jle    80150a <str2lower+0x5c>
  8014e5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014eb:	01 d0                	add    %edx,%eax
  8014ed:	8a 00                	mov    (%eax),%al
  8014ef:	3c 5a                	cmp    $0x5a,%al
  8014f1:	7f 17                	jg     80150a <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014f3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f9:	01 d0                	add    %edx,%eax
  8014fb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014fe:	8b 55 08             	mov    0x8(%ebp),%edx
  801501:	01 ca                	add    %ecx,%edx
  801503:	8a 12                	mov    (%edx),%dl
  801505:	83 c2 20             	add    $0x20,%edx
  801508:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80150a:	ff 45 fc             	incl   -0x4(%ebp)
  80150d:	ff 75 0c             	pushl  0xc(%ebp)
  801510:	e8 01 f8 ff ff       	call   800d16 <strlen>
  801515:	83 c4 04             	add    $0x4,%esp
  801518:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80151b:	7f a6                	jg     8014c3 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80151d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801520:	c9                   	leave  
  801521:	c3                   	ret    

00801522 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801522:	55                   	push   %ebp
  801523:	89 e5                	mov    %esp,%ebp
  801525:	57                   	push   %edi
  801526:	56                   	push   %esi
  801527:	53                   	push   %ebx
  801528:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80152b:	8b 45 08             	mov    0x8(%ebp),%eax
  80152e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801531:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801534:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801537:	8b 7d 18             	mov    0x18(%ebp),%edi
  80153a:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80153d:	cd 30                	int    $0x30
  80153f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801542:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801545:	83 c4 10             	add    $0x10,%esp
  801548:	5b                   	pop    %ebx
  801549:	5e                   	pop    %esi
  80154a:	5f                   	pop    %edi
  80154b:	5d                   	pop    %ebp
  80154c:	c3                   	ret    

0080154d <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80154d:	55                   	push   %ebp
  80154e:	89 e5                	mov    %esp,%ebp
  801550:	83 ec 04             	sub    $0x4,%esp
  801553:	8b 45 10             	mov    0x10(%ebp),%eax
  801556:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801559:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80155c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801560:	8b 45 08             	mov    0x8(%ebp),%eax
  801563:	6a 00                	push   $0x0
  801565:	51                   	push   %ecx
  801566:	52                   	push   %edx
  801567:	ff 75 0c             	pushl  0xc(%ebp)
  80156a:	50                   	push   %eax
  80156b:	6a 00                	push   $0x0
  80156d:	e8 b0 ff ff ff       	call   801522 <syscall>
  801572:	83 c4 18             	add    $0x18,%esp
}
  801575:	90                   	nop
  801576:	c9                   	leave  
  801577:	c3                   	ret    

00801578 <sys_cgetc>:

int
sys_cgetc(void)
{
  801578:	55                   	push   %ebp
  801579:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80157b:	6a 00                	push   $0x0
  80157d:	6a 00                	push   $0x0
  80157f:	6a 00                	push   $0x0
  801581:	6a 00                	push   $0x0
  801583:	6a 00                	push   $0x0
  801585:	6a 02                	push   $0x2
  801587:	e8 96 ff ff ff       	call   801522 <syscall>
  80158c:	83 c4 18             	add    $0x18,%esp
}
  80158f:	c9                   	leave  
  801590:	c3                   	ret    

00801591 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801591:	55                   	push   %ebp
  801592:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801594:	6a 00                	push   $0x0
  801596:	6a 00                	push   $0x0
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 00                	push   $0x0
  80159e:	6a 03                	push   $0x3
  8015a0:	e8 7d ff ff ff       	call   801522 <syscall>
  8015a5:	83 c4 18             	add    $0x18,%esp
}
  8015a8:	90                   	nop
  8015a9:	c9                   	leave  
  8015aa:	c3                   	ret    

008015ab <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015ab:	55                   	push   %ebp
  8015ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015ae:	6a 00                	push   $0x0
  8015b0:	6a 00                	push   $0x0
  8015b2:	6a 00                	push   $0x0
  8015b4:	6a 00                	push   $0x0
  8015b6:	6a 00                	push   $0x0
  8015b8:	6a 04                	push   $0x4
  8015ba:	e8 63 ff ff ff       	call   801522 <syscall>
  8015bf:	83 c4 18             	add    $0x18,%esp
}
  8015c2:	90                   	nop
  8015c3:	c9                   	leave  
  8015c4:	c3                   	ret    

008015c5 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015c5:	55                   	push   %ebp
  8015c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015c8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ce:	6a 00                	push   $0x0
  8015d0:	6a 00                	push   $0x0
  8015d2:	6a 00                	push   $0x0
  8015d4:	52                   	push   %edx
  8015d5:	50                   	push   %eax
  8015d6:	6a 08                	push   $0x8
  8015d8:	e8 45 ff ff ff       	call   801522 <syscall>
  8015dd:	83 c4 18             	add    $0x18,%esp
}
  8015e0:	c9                   	leave  
  8015e1:	c3                   	ret    

008015e2 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015e2:	55                   	push   %ebp
  8015e3:	89 e5                	mov    %esp,%ebp
  8015e5:	56                   	push   %esi
  8015e6:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015e7:	8b 75 18             	mov    0x18(%ebp),%esi
  8015ea:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015ed:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f6:	56                   	push   %esi
  8015f7:	53                   	push   %ebx
  8015f8:	51                   	push   %ecx
  8015f9:	52                   	push   %edx
  8015fa:	50                   	push   %eax
  8015fb:	6a 09                	push   $0x9
  8015fd:	e8 20 ff ff ff       	call   801522 <syscall>
  801602:	83 c4 18             	add    $0x18,%esp
}
  801605:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801608:	5b                   	pop    %ebx
  801609:	5e                   	pop    %esi
  80160a:	5d                   	pop    %ebp
  80160b:	c3                   	ret    

0080160c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80160c:	55                   	push   %ebp
  80160d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	ff 75 08             	pushl  0x8(%ebp)
  80161a:	6a 0a                	push   $0xa
  80161c:	e8 01 ff ff ff       	call   801522 <syscall>
  801621:	83 c4 18             	add    $0x18,%esp
}
  801624:	c9                   	leave  
  801625:	c3                   	ret    

00801626 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801626:	55                   	push   %ebp
  801627:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	ff 75 0c             	pushl  0xc(%ebp)
  801632:	ff 75 08             	pushl  0x8(%ebp)
  801635:	6a 0b                	push   $0xb
  801637:	e8 e6 fe ff ff       	call   801522 <syscall>
  80163c:	83 c4 18             	add    $0x18,%esp
}
  80163f:	c9                   	leave  
  801640:	c3                   	ret    

00801641 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801641:	55                   	push   %ebp
  801642:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801644:	6a 00                	push   $0x0
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	6a 00                	push   $0x0
  80164c:	6a 00                	push   $0x0
  80164e:	6a 0c                	push   $0xc
  801650:	e8 cd fe ff ff       	call   801522 <syscall>
  801655:	83 c4 18             	add    $0x18,%esp
}
  801658:	c9                   	leave  
  801659:	c3                   	ret    

0080165a <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80165a:	55                   	push   %ebp
  80165b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80165d:	6a 00                	push   $0x0
  80165f:	6a 00                	push   $0x0
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 00                	push   $0x0
  801667:	6a 0d                	push   $0xd
  801669:	e8 b4 fe ff ff       	call   801522 <syscall>
  80166e:	83 c4 18             	add    $0x18,%esp
}
  801671:	c9                   	leave  
  801672:	c3                   	ret    

00801673 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801673:	55                   	push   %ebp
  801674:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801676:	6a 00                	push   $0x0
  801678:	6a 00                	push   $0x0
  80167a:	6a 00                	push   $0x0
  80167c:	6a 00                	push   $0x0
  80167e:	6a 00                	push   $0x0
  801680:	6a 0e                	push   $0xe
  801682:	e8 9b fe ff ff       	call   801522 <syscall>
  801687:	83 c4 18             	add    $0x18,%esp
}
  80168a:	c9                   	leave  
  80168b:	c3                   	ret    

0080168c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80168c:	55                   	push   %ebp
  80168d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80168f:	6a 00                	push   $0x0
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	6a 00                	push   $0x0
  801697:	6a 00                	push   $0x0
  801699:	6a 0f                	push   $0xf
  80169b:	e8 82 fe ff ff       	call   801522 <syscall>
  8016a0:	83 c4 18             	add    $0x18,%esp
}
  8016a3:	c9                   	leave  
  8016a4:	c3                   	ret    

008016a5 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016a5:	55                   	push   %ebp
  8016a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016a8:	6a 00                	push   $0x0
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 00                	push   $0x0
  8016b0:	ff 75 08             	pushl  0x8(%ebp)
  8016b3:	6a 10                	push   $0x10
  8016b5:	e8 68 fe ff ff       	call   801522 <syscall>
  8016ba:	83 c4 18             	add    $0x18,%esp
}
  8016bd:	c9                   	leave  
  8016be:	c3                   	ret    

008016bf <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016bf:	55                   	push   %ebp
  8016c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 00                	push   $0x0
  8016c6:	6a 00                	push   $0x0
  8016c8:	6a 00                	push   $0x0
  8016ca:	6a 00                	push   $0x0
  8016cc:	6a 11                	push   $0x11
  8016ce:	e8 4f fe ff ff       	call   801522 <syscall>
  8016d3:	83 c4 18             	add    $0x18,%esp
}
  8016d6:	90                   	nop
  8016d7:	c9                   	leave  
  8016d8:	c3                   	ret    

008016d9 <sys_cputc>:

void
sys_cputc(const char c)
{
  8016d9:	55                   	push   %ebp
  8016da:	89 e5                	mov    %esp,%ebp
  8016dc:	83 ec 04             	sub    $0x4,%esp
  8016df:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016e5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	6a 00                	push   $0x0
  8016f1:	50                   	push   %eax
  8016f2:	6a 01                	push   $0x1
  8016f4:	e8 29 fe ff ff       	call   801522 <syscall>
  8016f9:	83 c4 18             	add    $0x18,%esp
}
  8016fc:	90                   	nop
  8016fd:	c9                   	leave  
  8016fe:	c3                   	ret    

008016ff <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016ff:	55                   	push   %ebp
  801700:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801702:	6a 00                	push   $0x0
  801704:	6a 00                	push   $0x0
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	6a 00                	push   $0x0
  80170c:	6a 14                	push   $0x14
  80170e:	e8 0f fe ff ff       	call   801522 <syscall>
  801713:	83 c4 18             	add    $0x18,%esp
}
  801716:	90                   	nop
  801717:	c9                   	leave  
  801718:	c3                   	ret    

00801719 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801719:	55                   	push   %ebp
  80171a:	89 e5                	mov    %esp,%ebp
  80171c:	83 ec 04             	sub    $0x4,%esp
  80171f:	8b 45 10             	mov    0x10(%ebp),%eax
  801722:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801725:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801728:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80172c:	8b 45 08             	mov    0x8(%ebp),%eax
  80172f:	6a 00                	push   $0x0
  801731:	51                   	push   %ecx
  801732:	52                   	push   %edx
  801733:	ff 75 0c             	pushl  0xc(%ebp)
  801736:	50                   	push   %eax
  801737:	6a 15                	push   $0x15
  801739:	e8 e4 fd ff ff       	call   801522 <syscall>
  80173e:	83 c4 18             	add    $0x18,%esp
}
  801741:	c9                   	leave  
  801742:	c3                   	ret    

00801743 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801743:	55                   	push   %ebp
  801744:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801746:	8b 55 10             	mov    0x10(%ebp),%edx
  801749:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174c:	6a 00                	push   $0x0
  80174e:	6a 00                	push   $0x0
  801750:	52                   	push   %edx
  801751:	50                   	push   %eax
  801752:	ff 75 08             	pushl  0x8(%ebp)
  801755:	6a 16                	push   $0x16
  801757:	e8 c6 fd ff ff       	call   801522 <syscall>
  80175c:	83 c4 18             	add    $0x18,%esp
}
  80175f:	c9                   	leave  
  801760:	c3                   	ret    

00801761 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801761:	55                   	push   %ebp
  801762:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801764:	8b 55 0c             	mov    0xc(%ebp),%edx
  801767:	8b 45 08             	mov    0x8(%ebp),%eax
  80176a:	6a 00                	push   $0x0
  80176c:	6a 00                	push   $0x0
  80176e:	6a 00                	push   $0x0
  801770:	52                   	push   %edx
  801771:	50                   	push   %eax
  801772:	6a 17                	push   $0x17
  801774:	e8 a9 fd ff ff       	call   801522 <syscall>
  801779:	83 c4 18             	add    $0x18,%esp
}
  80177c:	c9                   	leave  
  80177d:	c3                   	ret    

0080177e <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80177e:	55                   	push   %ebp
  80177f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801781:	8b 55 0c             	mov    0xc(%ebp),%edx
  801784:	8b 45 08             	mov    0x8(%ebp),%eax
  801787:	6a 00                	push   $0x0
  801789:	6a 00                	push   $0x0
  80178b:	6a 00                	push   $0x0
  80178d:	52                   	push   %edx
  80178e:	50                   	push   %eax
  80178f:	6a 18                	push   $0x18
  801791:	e8 8c fd ff ff       	call   801522 <syscall>
  801796:	83 c4 18             	add    $0x18,%esp
}
  801799:	c9                   	leave  
  80179a:	c3                   	ret    

0080179b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80179b:	55                   	push   %ebp
  80179c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80179e:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a1:	6a 00                	push   $0x0
  8017a3:	ff 75 14             	pushl  0x14(%ebp)
  8017a6:	ff 75 10             	pushl  0x10(%ebp)
  8017a9:	ff 75 0c             	pushl  0xc(%ebp)
  8017ac:	50                   	push   %eax
  8017ad:	6a 19                	push   $0x19
  8017af:	e8 6e fd ff ff       	call   801522 <syscall>
  8017b4:	83 c4 18             	add    $0x18,%esp
}
  8017b7:	c9                   	leave  
  8017b8:	c3                   	ret    

008017b9 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017b9:	55                   	push   %ebp
  8017ba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 00                	push   $0x0
  8017c7:	50                   	push   %eax
  8017c8:	6a 1a                	push   $0x1a
  8017ca:	e8 53 fd ff ff       	call   801522 <syscall>
  8017cf:	83 c4 18             	add    $0x18,%esp
}
  8017d2:	90                   	nop
  8017d3:	c9                   	leave  
  8017d4:	c3                   	ret    

008017d5 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017d5:	55                   	push   %ebp
  8017d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 00                	push   $0x0
  8017e3:	50                   	push   %eax
  8017e4:	6a 1b                	push   $0x1b
  8017e6:	e8 37 fd ff ff       	call   801522 <syscall>
  8017eb:	83 c4 18             	add    $0x18,%esp
}
  8017ee:	c9                   	leave  
  8017ef:	c3                   	ret    

008017f0 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017f0:	55                   	push   %ebp
  8017f1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017f3:	6a 00                	push   $0x0
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 05                	push   $0x5
  8017ff:	e8 1e fd ff ff       	call   801522 <syscall>
  801804:	83 c4 18             	add    $0x18,%esp
}
  801807:	c9                   	leave  
  801808:	c3                   	ret    

00801809 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801809:	55                   	push   %ebp
  80180a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 06                	push   $0x6
  801818:	e8 05 fd ff ff       	call   801522 <syscall>
  80181d:	83 c4 18             	add    $0x18,%esp
}
  801820:	c9                   	leave  
  801821:	c3                   	ret    

00801822 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801822:	55                   	push   %ebp
  801823:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801825:	6a 00                	push   $0x0
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 07                	push   $0x7
  801831:	e8 ec fc ff ff       	call   801522 <syscall>
  801836:	83 c4 18             	add    $0x18,%esp
}
  801839:	c9                   	leave  
  80183a:	c3                   	ret    

0080183b <sys_exit_env>:


void sys_exit_env(void)
{
  80183b:	55                   	push   %ebp
  80183c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80183e:	6a 00                	push   $0x0
  801840:	6a 00                	push   $0x0
  801842:	6a 00                	push   $0x0
  801844:	6a 00                	push   $0x0
  801846:	6a 00                	push   $0x0
  801848:	6a 1c                	push   $0x1c
  80184a:	e8 d3 fc ff ff       	call   801522 <syscall>
  80184f:	83 c4 18             	add    $0x18,%esp
}
  801852:	90                   	nop
  801853:	c9                   	leave  
  801854:	c3                   	ret    

00801855 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801855:	55                   	push   %ebp
  801856:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	ff 75 10             	pushl  0x10(%ebp)
  80185f:	ff 75 0c             	pushl  0xc(%ebp)
  801862:	ff 75 08             	pushl  0x8(%ebp)
  801865:	6a 13                	push   $0x13
  801867:	e8 b6 fc ff ff       	call   801522 <syscall>
  80186c:	83 c4 18             	add    $0x18,%esp
	return ;
  80186f:	90                   	nop
}
  801870:	c9                   	leave  
  801871:	c3                   	ret    

00801872 <sys_rcr2>:
uint32 sys_rcr2()
{
  801872:	55                   	push   %ebp
  801873:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801875:	6a 00                	push   $0x0
  801877:	6a 00                	push   $0x0
  801879:	6a 00                	push   $0x0
  80187b:	6a 00                	push   $0x0
  80187d:	6a 00                	push   $0x0
  80187f:	6a 1e                	push   $0x1e
  801881:	e8 9c fc ff ff       	call   801522 <syscall>
  801886:	83 c4 18             	add    $0x18,%esp
}
  801889:	c9                   	leave  
  80188a:	c3                   	ret    

0080188b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80188b:	55                   	push   %ebp
  80188c:	89 e5                	mov    %esp,%ebp
  80188e:	83 ec 04             	sub    $0x4,%esp
  801891:	8b 45 08             	mov    0x8(%ebp),%eax
  801894:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801897:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80189b:	6a 00                	push   $0x0
  80189d:	6a 00                	push   $0x0
  80189f:	6a 00                	push   $0x0
  8018a1:	6a 00                	push   $0x0
  8018a3:	50                   	push   %eax
  8018a4:	6a 1f                	push   $0x1f
  8018a6:	e8 77 fc ff ff       	call   801522 <syscall>
  8018ab:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ae:	90                   	nop
}
  8018af:	c9                   	leave  
  8018b0:	c3                   	ret    

008018b1 <rsttst>:
void rsttst()
{
  8018b1:	55                   	push   %ebp
  8018b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018b4:	6a 00                	push   $0x0
  8018b6:	6a 00                	push   $0x0
  8018b8:	6a 00                	push   $0x0
  8018ba:	6a 00                	push   $0x0
  8018bc:	6a 00                	push   $0x0
  8018be:	6a 21                	push   $0x21
  8018c0:	e8 5d fc ff ff       	call   801522 <syscall>
  8018c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8018c8:	90                   	nop
}
  8018c9:	c9                   	leave  
  8018ca:	c3                   	ret    

008018cb <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018cb:	55                   	push   %ebp
  8018cc:	89 e5                	mov    %esp,%ebp
  8018ce:	83 ec 04             	sub    $0x4,%esp
  8018d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8018d4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018d7:	8b 55 18             	mov    0x18(%ebp),%edx
  8018da:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018de:	52                   	push   %edx
  8018df:	50                   	push   %eax
  8018e0:	ff 75 10             	pushl  0x10(%ebp)
  8018e3:	ff 75 0c             	pushl  0xc(%ebp)
  8018e6:	ff 75 08             	pushl  0x8(%ebp)
  8018e9:	6a 20                	push   $0x20
  8018eb:	e8 32 fc ff ff       	call   801522 <syscall>
  8018f0:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f3:	90                   	nop
}
  8018f4:	c9                   	leave  
  8018f5:	c3                   	ret    

008018f6 <chktst>:
void chktst(uint32 n)
{
  8018f6:	55                   	push   %ebp
  8018f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018f9:	6a 00                	push   $0x0
  8018fb:	6a 00                	push   $0x0
  8018fd:	6a 00                	push   $0x0
  8018ff:	6a 00                	push   $0x0
  801901:	ff 75 08             	pushl  0x8(%ebp)
  801904:	6a 22                	push   $0x22
  801906:	e8 17 fc ff ff       	call   801522 <syscall>
  80190b:	83 c4 18             	add    $0x18,%esp
	return ;
  80190e:	90                   	nop
}
  80190f:	c9                   	leave  
  801910:	c3                   	ret    

00801911 <inctst>:

void inctst()
{
  801911:	55                   	push   %ebp
  801912:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801914:	6a 00                	push   $0x0
  801916:	6a 00                	push   $0x0
  801918:	6a 00                	push   $0x0
  80191a:	6a 00                	push   $0x0
  80191c:	6a 00                	push   $0x0
  80191e:	6a 23                	push   $0x23
  801920:	e8 fd fb ff ff       	call   801522 <syscall>
  801925:	83 c4 18             	add    $0x18,%esp
	return ;
  801928:	90                   	nop
}
  801929:	c9                   	leave  
  80192a:	c3                   	ret    

0080192b <gettst>:
uint32 gettst()
{
  80192b:	55                   	push   %ebp
  80192c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80192e:	6a 00                	push   $0x0
  801930:	6a 00                	push   $0x0
  801932:	6a 00                	push   $0x0
  801934:	6a 00                	push   $0x0
  801936:	6a 00                	push   $0x0
  801938:	6a 24                	push   $0x24
  80193a:	e8 e3 fb ff ff       	call   801522 <syscall>
  80193f:	83 c4 18             	add    $0x18,%esp
}
  801942:	c9                   	leave  
  801943:	c3                   	ret    

00801944 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801944:	55                   	push   %ebp
  801945:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801947:	6a 00                	push   $0x0
  801949:	6a 00                	push   $0x0
  80194b:	6a 00                	push   $0x0
  80194d:	6a 00                	push   $0x0
  80194f:	6a 00                	push   $0x0
  801951:	6a 25                	push   $0x25
  801953:	e8 ca fb ff ff       	call   801522 <syscall>
  801958:	83 c4 18             	add    $0x18,%esp
  80195b:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801960:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801965:	c9                   	leave  
  801966:	c3                   	ret    

00801967 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801967:	55                   	push   %ebp
  801968:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80196a:	8b 45 08             	mov    0x8(%ebp),%eax
  80196d:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	6a 00                	push   $0x0
  801978:	6a 00                	push   $0x0
  80197a:	ff 75 08             	pushl  0x8(%ebp)
  80197d:	6a 26                	push   $0x26
  80197f:	e8 9e fb ff ff       	call   801522 <syscall>
  801984:	83 c4 18             	add    $0x18,%esp
	return ;
  801987:	90                   	nop
}
  801988:	c9                   	leave  
  801989:	c3                   	ret    

0080198a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80198a:	55                   	push   %ebp
  80198b:	89 e5                	mov    %esp,%ebp
  80198d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80198e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801991:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801994:	8b 55 0c             	mov    0xc(%ebp),%edx
  801997:	8b 45 08             	mov    0x8(%ebp),%eax
  80199a:	6a 00                	push   $0x0
  80199c:	53                   	push   %ebx
  80199d:	51                   	push   %ecx
  80199e:	52                   	push   %edx
  80199f:	50                   	push   %eax
  8019a0:	6a 27                	push   $0x27
  8019a2:	e8 7b fb ff ff       	call   801522 <syscall>
  8019a7:	83 c4 18             	add    $0x18,%esp
}
  8019aa:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019ad:	c9                   	leave  
  8019ae:	c3                   	ret    

008019af <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019af:	55                   	push   %ebp
  8019b0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b8:	6a 00                	push   $0x0
  8019ba:	6a 00                	push   $0x0
  8019bc:	6a 00                	push   $0x0
  8019be:	52                   	push   %edx
  8019bf:	50                   	push   %eax
  8019c0:	6a 28                	push   $0x28
  8019c2:	e8 5b fb ff ff       	call   801522 <syscall>
  8019c7:	83 c4 18             	add    $0x18,%esp
}
  8019ca:	c9                   	leave  
  8019cb:	c3                   	ret    

008019cc <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019cc:	55                   	push   %ebp
  8019cd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019cf:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019d2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d8:	6a 00                	push   $0x0
  8019da:	51                   	push   %ecx
  8019db:	ff 75 10             	pushl  0x10(%ebp)
  8019de:	52                   	push   %edx
  8019df:	50                   	push   %eax
  8019e0:	6a 29                	push   $0x29
  8019e2:	e8 3b fb ff ff       	call   801522 <syscall>
  8019e7:	83 c4 18             	add    $0x18,%esp
}
  8019ea:	c9                   	leave  
  8019eb:	c3                   	ret    

008019ec <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019ec:	55                   	push   %ebp
  8019ed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019ef:	6a 00                	push   $0x0
  8019f1:	6a 00                	push   $0x0
  8019f3:	ff 75 10             	pushl  0x10(%ebp)
  8019f6:	ff 75 0c             	pushl  0xc(%ebp)
  8019f9:	ff 75 08             	pushl  0x8(%ebp)
  8019fc:	6a 12                	push   $0x12
  8019fe:	e8 1f fb ff ff       	call   801522 <syscall>
  801a03:	83 c4 18             	add    $0x18,%esp
	return ;
  801a06:	90                   	nop
}
  801a07:	c9                   	leave  
  801a08:	c3                   	ret    

00801a09 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a09:	55                   	push   %ebp
  801a0a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a0c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	52                   	push   %edx
  801a19:	50                   	push   %eax
  801a1a:	6a 2a                	push   $0x2a
  801a1c:	e8 01 fb ff ff       	call   801522 <syscall>
  801a21:	83 c4 18             	add    $0x18,%esp
	return;
  801a24:	90                   	nop
}
  801a25:	c9                   	leave  
  801a26:	c3                   	ret    

00801a27 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a27:	55                   	push   %ebp
  801a28:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a2a:	6a 00                	push   $0x0
  801a2c:	6a 00                	push   $0x0
  801a2e:	6a 00                	push   $0x0
  801a30:	6a 00                	push   $0x0
  801a32:	6a 00                	push   $0x0
  801a34:	6a 2b                	push   $0x2b
  801a36:	e8 e7 fa ff ff       	call   801522 <syscall>
  801a3b:	83 c4 18             	add    $0x18,%esp
}
  801a3e:	c9                   	leave  
  801a3f:	c3                   	ret    

00801a40 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a40:	55                   	push   %ebp
  801a41:	89 e5                	mov    %esp,%ebp
  801a43:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a46:	83 ec 04             	sub    $0x4,%esp
  801a49:	68 a8 24 80 00       	push   $0x8024a8
  801a4e:	68 0a 01 00 00       	push   $0x10a
  801a53:	68 b8 24 80 00       	push   $0x8024b8
  801a58:	e8 12 e9 ff ff       	call   80036f <_panic>

00801a5d <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a5d:	55                   	push   %ebp
  801a5e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a60:	6a 00                	push   $0x0
  801a62:	6a 00                	push   $0x0
  801a64:	6a 00                	push   $0x0
  801a66:	ff 75 0c             	pushl  0xc(%ebp)
  801a69:	ff 75 08             	pushl  0x8(%ebp)
  801a6c:	6a 33                	push   $0x33
  801a6e:	e8 af fa ff ff       	call   801522 <syscall>
  801a73:	83 c4 18             	add    $0x18,%esp
	return;
  801a76:	90                   	nop
}
  801a77:	c9                   	leave  
  801a78:	c3                   	ret    

00801a79 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a79:	55                   	push   %ebp
  801a7a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a7c:	6a 00                	push   $0x0
  801a7e:	6a 00                	push   $0x0
  801a80:	6a 00                	push   $0x0
  801a82:	ff 75 0c             	pushl  0xc(%ebp)
  801a85:	ff 75 08             	pushl  0x8(%ebp)
  801a88:	6a 34                	push   $0x34
  801a8a:	e8 93 fa ff ff       	call   801522 <syscall>
  801a8f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a92:	90                   	nop
}
  801a93:	c9                   	leave  
  801a94:	c3                   	ret    
  801a95:	66 90                	xchg   %ax,%ax
  801a97:	90                   	nop

00801a98 <__udivdi3>:
  801a98:	55                   	push   %ebp
  801a99:	57                   	push   %edi
  801a9a:	56                   	push   %esi
  801a9b:	53                   	push   %ebx
  801a9c:	83 ec 1c             	sub    $0x1c,%esp
  801a9f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801aa3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801aa7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801aab:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801aaf:	89 ca                	mov    %ecx,%edx
  801ab1:	89 f8                	mov    %edi,%eax
  801ab3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801ab7:	85 f6                	test   %esi,%esi
  801ab9:	75 2d                	jne    801ae8 <__udivdi3+0x50>
  801abb:	39 cf                	cmp    %ecx,%edi
  801abd:	77 65                	ja     801b24 <__udivdi3+0x8c>
  801abf:	89 fd                	mov    %edi,%ebp
  801ac1:	85 ff                	test   %edi,%edi
  801ac3:	75 0b                	jne    801ad0 <__udivdi3+0x38>
  801ac5:	b8 01 00 00 00       	mov    $0x1,%eax
  801aca:	31 d2                	xor    %edx,%edx
  801acc:	f7 f7                	div    %edi
  801ace:	89 c5                	mov    %eax,%ebp
  801ad0:	31 d2                	xor    %edx,%edx
  801ad2:	89 c8                	mov    %ecx,%eax
  801ad4:	f7 f5                	div    %ebp
  801ad6:	89 c1                	mov    %eax,%ecx
  801ad8:	89 d8                	mov    %ebx,%eax
  801ada:	f7 f5                	div    %ebp
  801adc:	89 cf                	mov    %ecx,%edi
  801ade:	89 fa                	mov    %edi,%edx
  801ae0:	83 c4 1c             	add    $0x1c,%esp
  801ae3:	5b                   	pop    %ebx
  801ae4:	5e                   	pop    %esi
  801ae5:	5f                   	pop    %edi
  801ae6:	5d                   	pop    %ebp
  801ae7:	c3                   	ret    
  801ae8:	39 ce                	cmp    %ecx,%esi
  801aea:	77 28                	ja     801b14 <__udivdi3+0x7c>
  801aec:	0f bd fe             	bsr    %esi,%edi
  801aef:	83 f7 1f             	xor    $0x1f,%edi
  801af2:	75 40                	jne    801b34 <__udivdi3+0x9c>
  801af4:	39 ce                	cmp    %ecx,%esi
  801af6:	72 0a                	jb     801b02 <__udivdi3+0x6a>
  801af8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801afc:	0f 87 9e 00 00 00    	ja     801ba0 <__udivdi3+0x108>
  801b02:	b8 01 00 00 00       	mov    $0x1,%eax
  801b07:	89 fa                	mov    %edi,%edx
  801b09:	83 c4 1c             	add    $0x1c,%esp
  801b0c:	5b                   	pop    %ebx
  801b0d:	5e                   	pop    %esi
  801b0e:	5f                   	pop    %edi
  801b0f:	5d                   	pop    %ebp
  801b10:	c3                   	ret    
  801b11:	8d 76 00             	lea    0x0(%esi),%esi
  801b14:	31 ff                	xor    %edi,%edi
  801b16:	31 c0                	xor    %eax,%eax
  801b18:	89 fa                	mov    %edi,%edx
  801b1a:	83 c4 1c             	add    $0x1c,%esp
  801b1d:	5b                   	pop    %ebx
  801b1e:	5e                   	pop    %esi
  801b1f:	5f                   	pop    %edi
  801b20:	5d                   	pop    %ebp
  801b21:	c3                   	ret    
  801b22:	66 90                	xchg   %ax,%ax
  801b24:	89 d8                	mov    %ebx,%eax
  801b26:	f7 f7                	div    %edi
  801b28:	31 ff                	xor    %edi,%edi
  801b2a:	89 fa                	mov    %edi,%edx
  801b2c:	83 c4 1c             	add    $0x1c,%esp
  801b2f:	5b                   	pop    %ebx
  801b30:	5e                   	pop    %esi
  801b31:	5f                   	pop    %edi
  801b32:	5d                   	pop    %ebp
  801b33:	c3                   	ret    
  801b34:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b39:	89 eb                	mov    %ebp,%ebx
  801b3b:	29 fb                	sub    %edi,%ebx
  801b3d:	89 f9                	mov    %edi,%ecx
  801b3f:	d3 e6                	shl    %cl,%esi
  801b41:	89 c5                	mov    %eax,%ebp
  801b43:	88 d9                	mov    %bl,%cl
  801b45:	d3 ed                	shr    %cl,%ebp
  801b47:	89 e9                	mov    %ebp,%ecx
  801b49:	09 f1                	or     %esi,%ecx
  801b4b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b4f:	89 f9                	mov    %edi,%ecx
  801b51:	d3 e0                	shl    %cl,%eax
  801b53:	89 c5                	mov    %eax,%ebp
  801b55:	89 d6                	mov    %edx,%esi
  801b57:	88 d9                	mov    %bl,%cl
  801b59:	d3 ee                	shr    %cl,%esi
  801b5b:	89 f9                	mov    %edi,%ecx
  801b5d:	d3 e2                	shl    %cl,%edx
  801b5f:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b63:	88 d9                	mov    %bl,%cl
  801b65:	d3 e8                	shr    %cl,%eax
  801b67:	09 c2                	or     %eax,%edx
  801b69:	89 d0                	mov    %edx,%eax
  801b6b:	89 f2                	mov    %esi,%edx
  801b6d:	f7 74 24 0c          	divl   0xc(%esp)
  801b71:	89 d6                	mov    %edx,%esi
  801b73:	89 c3                	mov    %eax,%ebx
  801b75:	f7 e5                	mul    %ebp
  801b77:	39 d6                	cmp    %edx,%esi
  801b79:	72 19                	jb     801b94 <__udivdi3+0xfc>
  801b7b:	74 0b                	je     801b88 <__udivdi3+0xf0>
  801b7d:	89 d8                	mov    %ebx,%eax
  801b7f:	31 ff                	xor    %edi,%edi
  801b81:	e9 58 ff ff ff       	jmp    801ade <__udivdi3+0x46>
  801b86:	66 90                	xchg   %ax,%ax
  801b88:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b8c:	89 f9                	mov    %edi,%ecx
  801b8e:	d3 e2                	shl    %cl,%edx
  801b90:	39 c2                	cmp    %eax,%edx
  801b92:	73 e9                	jae    801b7d <__udivdi3+0xe5>
  801b94:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b97:	31 ff                	xor    %edi,%edi
  801b99:	e9 40 ff ff ff       	jmp    801ade <__udivdi3+0x46>
  801b9e:	66 90                	xchg   %ax,%ax
  801ba0:	31 c0                	xor    %eax,%eax
  801ba2:	e9 37 ff ff ff       	jmp    801ade <__udivdi3+0x46>
  801ba7:	90                   	nop

00801ba8 <__umoddi3>:
  801ba8:	55                   	push   %ebp
  801ba9:	57                   	push   %edi
  801baa:	56                   	push   %esi
  801bab:	53                   	push   %ebx
  801bac:	83 ec 1c             	sub    $0x1c,%esp
  801baf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801bb3:	8b 74 24 34          	mov    0x34(%esp),%esi
  801bb7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801bbb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801bbf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801bc3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801bc7:	89 f3                	mov    %esi,%ebx
  801bc9:	89 fa                	mov    %edi,%edx
  801bcb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801bcf:	89 34 24             	mov    %esi,(%esp)
  801bd2:	85 c0                	test   %eax,%eax
  801bd4:	75 1a                	jne    801bf0 <__umoddi3+0x48>
  801bd6:	39 f7                	cmp    %esi,%edi
  801bd8:	0f 86 a2 00 00 00    	jbe    801c80 <__umoddi3+0xd8>
  801bde:	89 c8                	mov    %ecx,%eax
  801be0:	89 f2                	mov    %esi,%edx
  801be2:	f7 f7                	div    %edi
  801be4:	89 d0                	mov    %edx,%eax
  801be6:	31 d2                	xor    %edx,%edx
  801be8:	83 c4 1c             	add    $0x1c,%esp
  801beb:	5b                   	pop    %ebx
  801bec:	5e                   	pop    %esi
  801bed:	5f                   	pop    %edi
  801bee:	5d                   	pop    %ebp
  801bef:	c3                   	ret    
  801bf0:	39 f0                	cmp    %esi,%eax
  801bf2:	0f 87 ac 00 00 00    	ja     801ca4 <__umoddi3+0xfc>
  801bf8:	0f bd e8             	bsr    %eax,%ebp
  801bfb:	83 f5 1f             	xor    $0x1f,%ebp
  801bfe:	0f 84 ac 00 00 00    	je     801cb0 <__umoddi3+0x108>
  801c04:	bf 20 00 00 00       	mov    $0x20,%edi
  801c09:	29 ef                	sub    %ebp,%edi
  801c0b:	89 fe                	mov    %edi,%esi
  801c0d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c11:	89 e9                	mov    %ebp,%ecx
  801c13:	d3 e0                	shl    %cl,%eax
  801c15:	89 d7                	mov    %edx,%edi
  801c17:	89 f1                	mov    %esi,%ecx
  801c19:	d3 ef                	shr    %cl,%edi
  801c1b:	09 c7                	or     %eax,%edi
  801c1d:	89 e9                	mov    %ebp,%ecx
  801c1f:	d3 e2                	shl    %cl,%edx
  801c21:	89 14 24             	mov    %edx,(%esp)
  801c24:	89 d8                	mov    %ebx,%eax
  801c26:	d3 e0                	shl    %cl,%eax
  801c28:	89 c2                	mov    %eax,%edx
  801c2a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c2e:	d3 e0                	shl    %cl,%eax
  801c30:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c34:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c38:	89 f1                	mov    %esi,%ecx
  801c3a:	d3 e8                	shr    %cl,%eax
  801c3c:	09 d0                	or     %edx,%eax
  801c3e:	d3 eb                	shr    %cl,%ebx
  801c40:	89 da                	mov    %ebx,%edx
  801c42:	f7 f7                	div    %edi
  801c44:	89 d3                	mov    %edx,%ebx
  801c46:	f7 24 24             	mull   (%esp)
  801c49:	89 c6                	mov    %eax,%esi
  801c4b:	89 d1                	mov    %edx,%ecx
  801c4d:	39 d3                	cmp    %edx,%ebx
  801c4f:	0f 82 87 00 00 00    	jb     801cdc <__umoddi3+0x134>
  801c55:	0f 84 91 00 00 00    	je     801cec <__umoddi3+0x144>
  801c5b:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c5f:	29 f2                	sub    %esi,%edx
  801c61:	19 cb                	sbb    %ecx,%ebx
  801c63:	89 d8                	mov    %ebx,%eax
  801c65:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c69:	d3 e0                	shl    %cl,%eax
  801c6b:	89 e9                	mov    %ebp,%ecx
  801c6d:	d3 ea                	shr    %cl,%edx
  801c6f:	09 d0                	or     %edx,%eax
  801c71:	89 e9                	mov    %ebp,%ecx
  801c73:	d3 eb                	shr    %cl,%ebx
  801c75:	89 da                	mov    %ebx,%edx
  801c77:	83 c4 1c             	add    $0x1c,%esp
  801c7a:	5b                   	pop    %ebx
  801c7b:	5e                   	pop    %esi
  801c7c:	5f                   	pop    %edi
  801c7d:	5d                   	pop    %ebp
  801c7e:	c3                   	ret    
  801c7f:	90                   	nop
  801c80:	89 fd                	mov    %edi,%ebp
  801c82:	85 ff                	test   %edi,%edi
  801c84:	75 0b                	jne    801c91 <__umoddi3+0xe9>
  801c86:	b8 01 00 00 00       	mov    $0x1,%eax
  801c8b:	31 d2                	xor    %edx,%edx
  801c8d:	f7 f7                	div    %edi
  801c8f:	89 c5                	mov    %eax,%ebp
  801c91:	89 f0                	mov    %esi,%eax
  801c93:	31 d2                	xor    %edx,%edx
  801c95:	f7 f5                	div    %ebp
  801c97:	89 c8                	mov    %ecx,%eax
  801c99:	f7 f5                	div    %ebp
  801c9b:	89 d0                	mov    %edx,%eax
  801c9d:	e9 44 ff ff ff       	jmp    801be6 <__umoddi3+0x3e>
  801ca2:	66 90                	xchg   %ax,%ax
  801ca4:	89 c8                	mov    %ecx,%eax
  801ca6:	89 f2                	mov    %esi,%edx
  801ca8:	83 c4 1c             	add    $0x1c,%esp
  801cab:	5b                   	pop    %ebx
  801cac:	5e                   	pop    %esi
  801cad:	5f                   	pop    %edi
  801cae:	5d                   	pop    %ebp
  801caf:	c3                   	ret    
  801cb0:	3b 04 24             	cmp    (%esp),%eax
  801cb3:	72 06                	jb     801cbb <__umoddi3+0x113>
  801cb5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801cb9:	77 0f                	ja     801cca <__umoddi3+0x122>
  801cbb:	89 f2                	mov    %esi,%edx
  801cbd:	29 f9                	sub    %edi,%ecx
  801cbf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801cc3:	89 14 24             	mov    %edx,(%esp)
  801cc6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801cca:	8b 44 24 04          	mov    0x4(%esp),%eax
  801cce:	8b 14 24             	mov    (%esp),%edx
  801cd1:	83 c4 1c             	add    $0x1c,%esp
  801cd4:	5b                   	pop    %ebx
  801cd5:	5e                   	pop    %esi
  801cd6:	5f                   	pop    %edi
  801cd7:	5d                   	pop    %ebp
  801cd8:	c3                   	ret    
  801cd9:	8d 76 00             	lea    0x0(%esi),%esi
  801cdc:	2b 04 24             	sub    (%esp),%eax
  801cdf:	19 fa                	sbb    %edi,%edx
  801ce1:	89 d1                	mov    %edx,%ecx
  801ce3:	89 c6                	mov    %eax,%esi
  801ce5:	e9 71 ff ff ff       	jmp    801c5b <__umoddi3+0xb3>
  801cea:	66 90                	xchg   %ax,%ax
  801cec:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801cf0:	72 ea                	jb     801cdc <__umoddi3+0x134>
  801cf2:	89 d9                	mov    %ebx,%ecx
  801cf4:	e9 62 ff ff ff       	jmp    801c5b <__umoddi3+0xb3>
