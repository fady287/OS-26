
obj/user/tst_chan_one_slave:     file format elf32-i386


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
  800031:	e8 b7 01 00 00       	call   8001ed <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>
extern volatile bool printStats ;

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	81 ec 2c 01 00 00    	sub    $0x12c,%esp
	int envID = sys_getenvid();
  800044:	e8 a2 18 00 00       	call   8018eb <sys_getenvid>
  800049:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Sleep on the channel
	char cmd0[64] = "__Sleep__";
  80004c:	8d 45 98             	lea    -0x68(%ebp),%eax
  80004f:	bb 41 1f 80 00       	mov    $0x801f41,%ebx
  800054:	ba 0a 00 00 00       	mov    $0xa,%edx
  800059:	89 c7                	mov    %eax,%edi
  80005b:	89 de                	mov    %ebx,%esi
  80005d:	89 d1                	mov    %edx,%ecx
  80005f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800061:	8d 55 a2             	lea    -0x5e(%ebp),%edx
  800064:	b9 36 00 00 00       	mov    $0x36,%ecx
  800069:	b0 00                	mov    $0x0,%al
  80006b:	89 d7                	mov    %edx,%edi
  80006d:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd0, 0);
  80006f:	83 ec 08             	sub    $0x8,%esp
  800072:	6a 00                	push   $0x0
  800074:	8d 45 98             	lea    -0x68(%ebp),%eax
  800077:	50                   	push   %eax
  800078:	e8 87 1a 00 00       	call   801b04 <sys_utilities>
  80007d:	83 c4 10             	add    $0x10,%esp
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800080:	0f 31                	rdtsc  
  800082:	89 85 c8 fe ff ff    	mov    %eax,-0x138(%ebp)
  800088:	89 95 cc fe ff ff    	mov    %edx,-0x134(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  80008e:	8b 85 c8 fe ff ff    	mov    -0x138(%ebp),%eax
  800094:	8b 95 cc fe ff ff    	mov    -0x134(%ebp),%edx
  80009a:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80009d:	89 55 dc             	mov    %edx,-0x24(%ebp)

	//wait for a while
	env_sleep(RAND(1000, 5000));
  8000a0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8000a3:	b9 a0 0f 00 00       	mov    $0xfa0,%ecx
  8000a8:	ba 00 00 00 00       	mov    $0x0,%edx
  8000ad:	f7 f1                	div    %ecx
  8000af:	89 d0                	mov    %edx,%eax
  8000b1:	05 e8 03 00 00       	add    $0x3e8,%eax
  8000b6:	83 ec 0c             	sub    $0xc,%esp
  8000b9:	50                   	push   %eax
  8000ba:	e8 d1 1a 00 00       	call   801b90 <env_sleep>
  8000bf:	83 c4 10             	add    $0x10,%esp

	//Validate the number of blocked processes till now
	int numOfBlockedProcesses = 0;
  8000c2:	c7 45 94 00 00 00 00 	movl   $0x0,-0x6c(%ebp)
	char cmd1[64] = "__GetChanQueueSize__";
  8000c9:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
  8000cf:	bb 81 1f 80 00       	mov    $0x801f81,%ebx
  8000d4:	ba 15 00 00 00       	mov    $0x15,%edx
  8000d9:	89 c7                	mov    %eax,%edi
  8000db:	89 de                	mov    %ebx,%esi
  8000dd:	89 d1                	mov    %edx,%ecx
  8000df:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e1:	8d 95 69 ff ff ff    	lea    -0x97(%ebp),%edx
  8000e7:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  8000ec:	b0 00                	mov    $0x0,%al
  8000ee:	89 d7                	mov    %edx,%edi
  8000f0:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd1, (uint32)(&numOfBlockedProcesses));
  8000f2:	8d 45 94             	lea    -0x6c(%ebp),%eax
  8000f5:	83 ec 08             	sub    $0x8,%esp
  8000f8:	50                   	push   %eax
  8000f9:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
  8000ff:	50                   	push   %eax
  800100:	e8 ff 19 00 00       	call   801b04 <sys_utilities>
  800105:	83 c4 10             	add    $0x10,%esp
	int numOfWakenupProcesses = gettst() ;
  800108:	e8 19 19 00 00       	call   801a26 <gettst>
  80010d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	int numOfSlaves = 0;
  800110:	c7 85 50 ff ff ff 00 	movl   $0x0,-0xb0(%ebp)
  800117:	00 00 00 
	char cmd2[64] = "__NumOfSlaves@Get";
  80011a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800120:	bb c1 1f 80 00       	mov    $0x801fc1,%ebx
  800125:	ba 12 00 00 00       	mov    $0x12,%edx
  80012a:	89 c7                	mov    %eax,%edi
  80012c:	89 de                	mov    %ebx,%esi
  80012e:	89 d1                	mov    %edx,%ecx
  800130:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800132:	8d 95 22 ff ff ff    	lea    -0xde(%ebp),%edx
  800138:	b9 2e 00 00 00       	mov    $0x2e,%ecx
  80013d:	b0 00                	mov    $0x0,%al
  80013f:	89 d7                	mov    %edx,%edi
  800141:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd2, (uint32)(&numOfSlaves));
  800143:	8d 85 50 ff ff ff    	lea    -0xb0(%ebp),%eax
  800149:	83 ec 08             	sub    $0x8,%esp
  80014c:	50                   	push   %eax
  80014d:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800153:	50                   	push   %eax
  800154:	e8 ab 19 00 00       	call   801b04 <sys_utilities>
  800159:	83 c4 10             	add    $0x10,%esp

	if (numOfWakenupProcesses + numOfBlockedProcesses != numOfSlaves - 1 /*Except this process since it not indicating wakeup yet*/)
  80015c:	8b 55 94             	mov    -0x6c(%ebp),%edx
  80015f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800162:	01 c2                	add    %eax,%edx
  800164:	8b 85 50 ff ff ff    	mov    -0xb0(%ebp),%eax
  80016a:	48                   	dec    %eax
  80016b:	39 c2                	cmp    %eax,%edx
  80016d:	74 14                	je     800183 <_main+0x14b>
	{
		panic("%~test channels failed! inconsistent number of blocked & waken-up processes.");
  80016f:	83 ec 04             	sub    $0x4,%esp
  800172:	68 c0 1e 80 00       	push   $0x801ec0
  800177:	6a 1d                	push   $0x1d
  800179:	68 0d 1f 80 00       	push   $0x801f0d
  80017e:	e8 e7 02 00 00       	call   80046a <_panic>
	}

	//indicates wakenup
	inctst();
  800183:	e8 84 18 00 00       	call   801a0c <inctst>

	//wakeup another one
	char cmd3[64] = "__WakeupOne__";
  800188:	8d 85 d0 fe ff ff    	lea    -0x130(%ebp),%eax
  80018e:	bb 01 20 80 00       	mov    $0x802001,%ebx
  800193:	ba 0e 00 00 00       	mov    $0xe,%edx
  800198:	89 c7                	mov    %eax,%edi
  80019a:	89 de                	mov    %ebx,%esi
  80019c:	89 d1                	mov    %edx,%ecx
  80019e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001a0:	8d 95 de fe ff ff    	lea    -0x122(%ebp),%edx
  8001a6:	b9 32 00 00 00       	mov    $0x32,%ecx
  8001ab:	b0 00                	mov    $0x0,%al
  8001ad:	89 d7                	mov    %edx,%edi
  8001af:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd3, 0);
  8001b1:	83 ec 08             	sub    $0x8,%esp
  8001b4:	6a 00                	push   $0x0
  8001b6:	8d 85 d0 fe ff ff    	lea    -0x130(%ebp),%eax
  8001bc:	50                   	push   %eax
  8001bd:	e8 42 19 00 00       	call   801b04 <sys_utilities>
  8001c2:	83 c4 10             	add    $0x10,%esp

	cprintf_colored(TEXT_light_magenta, ">>> Slave %d is Finished\n", envID);
  8001c5:	83 ec 04             	sub    $0x4,%esp
  8001c8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8001cb:	68 27 1f 80 00       	push   $0x801f27
  8001d0:	6a 0d                	push   $0xd
  8001d2:	e8 8e 05 00 00       	call   800765 <cprintf_colored>
  8001d7:	83 c4 10             	add    $0x10,%esp
	printStats = 0;
  8001da:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  8001e1:	00 00 00 
	return;
  8001e4:	90                   	nop
}
  8001e5:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8001e8:	5b                   	pop    %ebx
  8001e9:	5e                   	pop    %esi
  8001ea:	5f                   	pop    %edi
  8001eb:	5d                   	pop    %ebp
  8001ec:	c3                   	ret    

008001ed <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8001ed:	55                   	push   %ebp
  8001ee:	89 e5                	mov    %esp,%ebp
  8001f0:	57                   	push   %edi
  8001f1:	56                   	push   %esi
  8001f2:	53                   	push   %ebx
  8001f3:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8001f9:	e8 06 17 00 00       	call   801904 <sys_getenvindex>
  8001fe:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800201:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800204:	89 d0                	mov    %edx,%eax
  800206:	c1 e0 03             	shl    $0x3,%eax
  800209:	01 d0                	add    %edx,%eax
  80020b:	c1 e0 05             	shl    $0x5,%eax
  80020e:	01 d0                	add    %edx,%eax
  800210:	c1 e0 04             	shl    $0x4,%eax
  800213:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800218:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80021d:	a1 20 30 80 00       	mov    0x803020,%eax
  800222:	8a 40 18             	mov    0x18(%eax),%al
  800225:	84 c0                	test   %al,%al
  800227:	74 0d                	je     800236 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800229:	a1 20 30 80 00       	mov    0x803020,%eax
  80022e:	83 c0 18             	add    $0x18,%eax
  800231:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800236:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80023a:	7e 0a                	jle    800246 <libmain+0x59>
		binaryname = argv[0];
  80023c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80023f:	8b 00                	mov    (%eax),%eax
  800241:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800246:	83 ec 08             	sub    $0x8,%esp
  800249:	ff 75 0c             	pushl  0xc(%ebp)
  80024c:	ff 75 08             	pushl  0x8(%ebp)
  80024f:	e8 e4 fd ff ff       	call   800038 <_main>
  800254:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800257:	a1 00 30 80 00       	mov    0x803000,%eax
  80025c:	85 c0                	test   %eax,%eax
  80025e:	0f 84 d4 01 00 00    	je     800438 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800264:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80026a:	bb bf 21 80 00       	mov    $0x8021bf,%ebx
  80026f:	ba 0e 00 00 00       	mov    $0xe,%edx
  800274:	89 c7                	mov    %eax,%edi
  800276:	89 de                	mov    %ebx,%esi
  800278:	89 d1                	mov    %edx,%ecx
  80027a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80027c:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800282:	b9 56 00 00 00       	mov    $0x56,%ecx
  800287:	b0 00                	mov    $0x0,%al
  800289:	89 d7                	mov    %edx,%edi
  80028b:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80028d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800294:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800297:	83 ec 08             	sub    $0x8,%esp
  80029a:	50                   	push   %eax
  80029b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8002a1:	50                   	push   %eax
  8002a2:	e8 5d 18 00 00       	call   801b04 <sys_utilities>
  8002a7:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8002aa:	e8 dd 13 00 00       	call   80168c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8002af:	83 ec 0c             	sub    $0xc,%esp
  8002b2:	68 5c 20 80 00       	push   $0x80205c
  8002b7:	e8 7c 04 00 00       	call   800738 <cprintf>
  8002bc:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8002bf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8002c2:	85 c0                	test   %eax,%eax
  8002c4:	74 58                	je     80031e <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8002c6:	e8 57 18 00 00       	call   801b22 <sys_get_optimal_num_faults>
  8002cb:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8002ce:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8002d4:	bb 23 22 80 00       	mov    $0x802223,%ebx
  8002d9:	ba 11 00 00 00       	mov    $0x11,%edx
  8002de:	89 c7                	mov    %eax,%edi
  8002e0:	89 de                	mov    %ebx,%esi
  8002e2:	89 d1                	mov    %edx,%ecx
  8002e4:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002e6:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8002e9:	b9 53 00 00 00       	mov    $0x53,%ecx
  8002ee:	b0 00                	mov    $0x0,%al
  8002f0:	89 d7                	mov    %edx,%edi
  8002f2:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8002f4:	83 ec 08             	sub    $0x8,%esp
  8002f7:	ff 75 dc             	pushl  -0x24(%ebp)
  8002fa:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800300:	50                   	push   %eax
  800301:	e8 fe 17 00 00       	call   801b04 <sys_utilities>
  800306:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800309:	83 ec 08             	sub    $0x8,%esp
  80030c:	ff 75 dc             	pushl  -0x24(%ebp)
  80030f:	68 84 20 80 00       	push   $0x802084
  800314:	e8 1f 04 00 00       	call   800738 <cprintf>
  800319:	83 c4 10             	add    $0x10,%esp
  80031c:	eb 59                	jmp    800377 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80031e:	a1 20 30 80 00       	mov    0x803020,%eax
  800323:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  800329:	a1 20 30 80 00       	mov    0x803020,%eax
  80032e:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  800334:	83 ec 04             	sub    $0x4,%esp
  800337:	52                   	push   %edx
  800338:	50                   	push   %eax
  800339:	68 a8 20 80 00       	push   $0x8020a8
  80033e:	e8 f5 03 00 00       	call   800738 <cprintf>
  800343:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800346:	a1 20 30 80 00       	mov    0x803020,%eax
  80034b:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  800351:	a1 20 30 80 00       	mov    0x803020,%eax
  800356:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  80035c:	a1 20 30 80 00       	mov    0x803020,%eax
  800361:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  800367:	51                   	push   %ecx
  800368:	52                   	push   %edx
  800369:	50                   	push   %eax
  80036a:	68 d4 20 80 00       	push   $0x8020d4
  80036f:	e8 c4 03 00 00       	call   800738 <cprintf>
  800374:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800377:	a1 20 30 80 00       	mov    0x803020,%eax
  80037c:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800382:	83 ec 08             	sub    $0x8,%esp
  800385:	50                   	push   %eax
  800386:	68 31 21 80 00       	push   $0x802131
  80038b:	e8 a8 03 00 00       	call   800738 <cprintf>
  800390:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800393:	83 ec 0c             	sub    $0xc,%esp
  800396:	68 4a 21 80 00       	push   $0x80214a
  80039b:	e8 98 03 00 00       	call   800738 <cprintf>
  8003a0:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8003a3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8003aa:	eb 29                	jmp    8003d5 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8003ac:	a1 20 30 80 00       	mov    0x803020,%eax
  8003b1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8003b4:	81 c2 74 04 00 00    	add    $0x474,%edx
  8003ba:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8003be:	83 ec 04             	sub    $0x4,%esp
  8003c1:	50                   	push   %eax
  8003c2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8003c5:	68 66 21 80 00       	push   $0x802166
  8003ca:	e8 69 03 00 00       	call   800738 <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8003d2:	ff 45 e4             	incl   -0x1c(%ebp)
  8003d5:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8003d9:	7e d1                	jle    8003ac <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8003db:	83 ec 0c             	sub    $0xc,%esp
  8003de:	68 75 21 80 00       	push   $0x802175
  8003e3:	e8 50 03 00 00       	call   800738 <cprintf>
  8003e8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003eb:	a1 20 30 80 00       	mov    0x803020,%eax
  8003f0:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8003f6:	83 ec 08             	sub    $0x8,%esp
  8003f9:	50                   	push   %eax
  8003fa:	68 7c 21 80 00       	push   $0x80217c
  8003ff:	e8 34 03 00 00       	call   800738 <cprintf>
  800404:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800407:	a1 20 30 80 00       	mov    0x803020,%eax
  80040c:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800412:	83 ec 08             	sub    $0x8,%esp
  800415:	50                   	push   %eax
  800416:	68 9c 21 80 00       	push   $0x80219c
  80041b:	e8 18 03 00 00       	call   800738 <cprintf>
  800420:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	68 5c 20 80 00       	push   $0x80205c
  80042b:	e8 08 03 00 00       	call   800738 <cprintf>
  800430:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800433:	e8 6e 12 00 00       	call   8016a6 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800438:	e8 1f 00 00 00       	call   80045c <exit>
}
  80043d:	90                   	nop
  80043e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800441:	5b                   	pop    %ebx
  800442:	5e                   	pop    %esi
  800443:	5f                   	pop    %edi
  800444:	5d                   	pop    %ebp
  800445:	c3                   	ret    

00800446 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800446:	55                   	push   %ebp
  800447:	89 e5                	mov    %esp,%ebp
  800449:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80044c:	83 ec 0c             	sub    $0xc,%esp
  80044f:	6a 00                	push   $0x0
  800451:	e8 7a 14 00 00       	call   8018d0 <sys_destroy_env>
  800456:	83 c4 10             	add    $0x10,%esp
}
  800459:	90                   	nop
  80045a:	c9                   	leave  
  80045b:	c3                   	ret    

0080045c <exit>:

void
exit(void)
{
  80045c:	55                   	push   %ebp
  80045d:	89 e5                	mov    %esp,%ebp
  80045f:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800462:	e8 cf 14 00 00       	call   801936 <sys_exit_env>
}
  800467:	90                   	nop
  800468:	c9                   	leave  
  800469:	c3                   	ret    

0080046a <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80046a:	55                   	push   %ebp
  80046b:	89 e5                	mov    %esp,%ebp
  80046d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800470:	8d 45 10             	lea    0x10(%ebp),%eax
  800473:	83 c0 04             	add    $0x4,%eax
  800476:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800479:	a1 28 31 80 00       	mov    0x803128,%eax
  80047e:	85 c0                	test   %eax,%eax
  800480:	74 16                	je     800498 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800482:	a1 28 31 80 00       	mov    0x803128,%eax
  800487:	83 ec 08             	sub    $0x8,%esp
  80048a:	50                   	push   %eax
  80048b:	68 88 22 80 00       	push   $0x802288
  800490:	e8 a3 02 00 00       	call   800738 <cprintf>
  800495:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800498:	a1 04 30 80 00       	mov    0x803004,%eax
  80049d:	83 ec 0c             	sub    $0xc,%esp
  8004a0:	ff 75 0c             	pushl  0xc(%ebp)
  8004a3:	ff 75 08             	pushl  0x8(%ebp)
  8004a6:	50                   	push   %eax
  8004a7:	68 90 22 80 00       	push   $0x802290
  8004ac:	6a 74                	push   $0x74
  8004ae:	e8 b2 02 00 00       	call   800765 <cprintf_colored>
  8004b3:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8004b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8004b9:	83 ec 08             	sub    $0x8,%esp
  8004bc:	ff 75 f4             	pushl  -0xc(%ebp)
  8004bf:	50                   	push   %eax
  8004c0:	e8 04 02 00 00       	call   8006c9 <vcprintf>
  8004c5:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8004c8:	83 ec 08             	sub    $0x8,%esp
  8004cb:	6a 00                	push   $0x0
  8004cd:	68 b8 22 80 00       	push   $0x8022b8
  8004d2:	e8 f2 01 00 00       	call   8006c9 <vcprintf>
  8004d7:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8004da:	e8 7d ff ff ff       	call   80045c <exit>

	// should not return here
	while (1) ;
  8004df:	eb fe                	jmp    8004df <_panic+0x75>

008004e1 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8004e1:	55                   	push   %ebp
  8004e2:	89 e5                	mov    %esp,%ebp
  8004e4:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8004e7:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ec:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8004f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004f5:	39 c2                	cmp    %eax,%edx
  8004f7:	74 14                	je     80050d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8004f9:	83 ec 04             	sub    $0x4,%esp
  8004fc:	68 bc 22 80 00       	push   $0x8022bc
  800501:	6a 26                	push   $0x26
  800503:	68 08 23 80 00       	push   $0x802308
  800508:	e8 5d ff ff ff       	call   80046a <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80050d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800514:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80051b:	e9 c5 00 00 00       	jmp    8005e5 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800520:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800523:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80052a:	8b 45 08             	mov    0x8(%ebp),%eax
  80052d:	01 d0                	add    %edx,%eax
  80052f:	8b 00                	mov    (%eax),%eax
  800531:	85 c0                	test   %eax,%eax
  800533:	75 08                	jne    80053d <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800535:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800538:	e9 a5 00 00 00       	jmp    8005e2 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80053d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800544:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80054b:	eb 69                	jmp    8005b6 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80054d:	a1 20 30 80 00       	mov    0x803020,%eax
  800552:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800558:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80055b:	89 d0                	mov    %edx,%eax
  80055d:	01 c0                	add    %eax,%eax
  80055f:	01 d0                	add    %edx,%eax
  800561:	c1 e0 03             	shl    $0x3,%eax
  800564:	01 c8                	add    %ecx,%eax
  800566:	8a 40 04             	mov    0x4(%eax),%al
  800569:	84 c0                	test   %al,%al
  80056b:	75 46                	jne    8005b3 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80056d:	a1 20 30 80 00       	mov    0x803020,%eax
  800572:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800578:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80057b:	89 d0                	mov    %edx,%eax
  80057d:	01 c0                	add    %eax,%eax
  80057f:	01 d0                	add    %edx,%eax
  800581:	c1 e0 03             	shl    $0x3,%eax
  800584:	01 c8                	add    %ecx,%eax
  800586:	8b 00                	mov    (%eax),%eax
  800588:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80058b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80058e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800593:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800595:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800598:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80059f:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a2:	01 c8                	add    %ecx,%eax
  8005a4:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005a6:	39 c2                	cmp    %eax,%edx
  8005a8:	75 09                	jne    8005b3 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8005aa:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8005b1:	eb 15                	jmp    8005c8 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005b3:	ff 45 e8             	incl   -0x18(%ebp)
  8005b6:	a1 20 30 80 00       	mov    0x803020,%eax
  8005bb:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005c1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005c4:	39 c2                	cmp    %eax,%edx
  8005c6:	77 85                	ja     80054d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8005c8:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8005cc:	75 14                	jne    8005e2 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8005ce:	83 ec 04             	sub    $0x4,%esp
  8005d1:	68 14 23 80 00       	push   $0x802314
  8005d6:	6a 3a                	push   $0x3a
  8005d8:	68 08 23 80 00       	push   $0x802308
  8005dd:	e8 88 fe ff ff       	call   80046a <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8005e2:	ff 45 f0             	incl   -0x10(%ebp)
  8005e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005e8:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8005eb:	0f 8c 2f ff ff ff    	jl     800520 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8005f1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005f8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8005ff:	eb 26                	jmp    800627 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800601:	a1 20 30 80 00       	mov    0x803020,%eax
  800606:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80060c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80060f:	89 d0                	mov    %edx,%eax
  800611:	01 c0                	add    %eax,%eax
  800613:	01 d0                	add    %edx,%eax
  800615:	c1 e0 03             	shl    $0x3,%eax
  800618:	01 c8                	add    %ecx,%eax
  80061a:	8a 40 04             	mov    0x4(%eax),%al
  80061d:	3c 01                	cmp    $0x1,%al
  80061f:	75 03                	jne    800624 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800621:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800624:	ff 45 e0             	incl   -0x20(%ebp)
  800627:	a1 20 30 80 00       	mov    0x803020,%eax
  80062c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800632:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800635:	39 c2                	cmp    %eax,%edx
  800637:	77 c8                	ja     800601 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800639:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80063c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80063f:	74 14                	je     800655 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800641:	83 ec 04             	sub    $0x4,%esp
  800644:	68 68 23 80 00       	push   $0x802368
  800649:	6a 44                	push   $0x44
  80064b:	68 08 23 80 00       	push   $0x802308
  800650:	e8 15 fe ff ff       	call   80046a <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800655:	90                   	nop
  800656:	c9                   	leave  
  800657:	c3                   	ret    

00800658 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800658:	55                   	push   %ebp
  800659:	89 e5                	mov    %esp,%ebp
  80065b:	53                   	push   %ebx
  80065c:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80065f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800662:	8b 00                	mov    (%eax),%eax
  800664:	8d 48 01             	lea    0x1(%eax),%ecx
  800667:	8b 55 0c             	mov    0xc(%ebp),%edx
  80066a:	89 0a                	mov    %ecx,(%edx)
  80066c:	8b 55 08             	mov    0x8(%ebp),%edx
  80066f:	88 d1                	mov    %dl,%cl
  800671:	8b 55 0c             	mov    0xc(%ebp),%edx
  800674:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800678:	8b 45 0c             	mov    0xc(%ebp),%eax
  80067b:	8b 00                	mov    (%eax),%eax
  80067d:	3d ff 00 00 00       	cmp    $0xff,%eax
  800682:	75 30                	jne    8006b4 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800684:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80068a:	a0 40 30 80 00       	mov    0x803040,%al
  80068f:	0f b6 c0             	movzbl %al,%eax
  800692:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800695:	8b 09                	mov    (%ecx),%ecx
  800697:	89 cb                	mov    %ecx,%ebx
  800699:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80069c:	83 c1 08             	add    $0x8,%ecx
  80069f:	52                   	push   %edx
  8006a0:	50                   	push   %eax
  8006a1:	53                   	push   %ebx
  8006a2:	51                   	push   %ecx
  8006a3:	e8 a0 0f 00 00       	call   801648 <sys_cputs>
  8006a8:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8006ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006ae:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8006b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006b7:	8b 40 04             	mov    0x4(%eax),%eax
  8006ba:	8d 50 01             	lea    0x1(%eax),%edx
  8006bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006c0:	89 50 04             	mov    %edx,0x4(%eax)
}
  8006c3:	90                   	nop
  8006c4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006c7:	c9                   	leave  
  8006c8:	c3                   	ret    

008006c9 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8006c9:	55                   	push   %ebp
  8006ca:	89 e5                	mov    %esp,%ebp
  8006cc:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8006d2:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8006d9:	00 00 00 
	b.cnt = 0;
  8006dc:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8006e3:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8006e6:	ff 75 0c             	pushl  0xc(%ebp)
  8006e9:	ff 75 08             	pushl  0x8(%ebp)
  8006ec:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006f2:	50                   	push   %eax
  8006f3:	68 58 06 80 00       	push   $0x800658
  8006f8:	e8 5a 02 00 00       	call   800957 <vprintfmt>
  8006fd:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800700:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800706:	a0 40 30 80 00       	mov    0x803040,%al
  80070b:	0f b6 c0             	movzbl %al,%eax
  80070e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800714:	52                   	push   %edx
  800715:	50                   	push   %eax
  800716:	51                   	push   %ecx
  800717:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80071d:	83 c0 08             	add    $0x8,%eax
  800720:	50                   	push   %eax
  800721:	e8 22 0f 00 00       	call   801648 <sys_cputs>
  800726:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800729:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800730:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800736:	c9                   	leave  
  800737:	c3                   	ret    

00800738 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800738:	55                   	push   %ebp
  800739:	89 e5                	mov    %esp,%ebp
  80073b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80073e:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800745:	8d 45 0c             	lea    0xc(%ebp),%eax
  800748:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80074b:	8b 45 08             	mov    0x8(%ebp),%eax
  80074e:	83 ec 08             	sub    $0x8,%esp
  800751:	ff 75 f4             	pushl  -0xc(%ebp)
  800754:	50                   	push   %eax
  800755:	e8 6f ff ff ff       	call   8006c9 <vcprintf>
  80075a:	83 c4 10             	add    $0x10,%esp
  80075d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800760:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800763:	c9                   	leave  
  800764:	c3                   	ret    

00800765 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800765:	55                   	push   %ebp
  800766:	89 e5                	mov    %esp,%ebp
  800768:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80076b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800772:	8b 45 08             	mov    0x8(%ebp),%eax
  800775:	c1 e0 08             	shl    $0x8,%eax
  800778:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  80077d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800780:	83 c0 04             	add    $0x4,%eax
  800783:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800786:	8b 45 0c             	mov    0xc(%ebp),%eax
  800789:	83 ec 08             	sub    $0x8,%esp
  80078c:	ff 75 f4             	pushl  -0xc(%ebp)
  80078f:	50                   	push   %eax
  800790:	e8 34 ff ff ff       	call   8006c9 <vcprintf>
  800795:	83 c4 10             	add    $0x10,%esp
  800798:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80079b:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8007a2:	07 00 00 

	return cnt;
  8007a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007a8:	c9                   	leave  
  8007a9:	c3                   	ret    

008007aa <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8007aa:	55                   	push   %ebp
  8007ab:	89 e5                	mov    %esp,%ebp
  8007ad:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8007b0:	e8 d7 0e 00 00       	call   80168c <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8007b5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8007bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007be:	83 ec 08             	sub    $0x8,%esp
  8007c1:	ff 75 f4             	pushl  -0xc(%ebp)
  8007c4:	50                   	push   %eax
  8007c5:	e8 ff fe ff ff       	call   8006c9 <vcprintf>
  8007ca:	83 c4 10             	add    $0x10,%esp
  8007cd:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8007d0:	e8 d1 0e 00 00       	call   8016a6 <sys_unlock_cons>
	return cnt;
  8007d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007d8:	c9                   	leave  
  8007d9:	c3                   	ret    

008007da <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8007da:	55                   	push   %ebp
  8007db:	89 e5                	mov    %esp,%ebp
  8007dd:	53                   	push   %ebx
  8007de:	83 ec 14             	sub    $0x14,%esp
  8007e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8007e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8007e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8007ed:	8b 45 18             	mov    0x18(%ebp),%eax
  8007f0:	ba 00 00 00 00       	mov    $0x0,%edx
  8007f5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007f8:	77 55                	ja     80084f <printnum+0x75>
  8007fa:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007fd:	72 05                	jb     800804 <printnum+0x2a>
  8007ff:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800802:	77 4b                	ja     80084f <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800804:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800807:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80080a:	8b 45 18             	mov    0x18(%ebp),%eax
  80080d:	ba 00 00 00 00       	mov    $0x0,%edx
  800812:	52                   	push   %edx
  800813:	50                   	push   %eax
  800814:	ff 75 f4             	pushl  -0xc(%ebp)
  800817:	ff 75 f0             	pushl  -0x10(%ebp)
  80081a:	e8 31 14 00 00       	call   801c50 <__udivdi3>
  80081f:	83 c4 10             	add    $0x10,%esp
  800822:	83 ec 04             	sub    $0x4,%esp
  800825:	ff 75 20             	pushl  0x20(%ebp)
  800828:	53                   	push   %ebx
  800829:	ff 75 18             	pushl  0x18(%ebp)
  80082c:	52                   	push   %edx
  80082d:	50                   	push   %eax
  80082e:	ff 75 0c             	pushl  0xc(%ebp)
  800831:	ff 75 08             	pushl  0x8(%ebp)
  800834:	e8 a1 ff ff ff       	call   8007da <printnum>
  800839:	83 c4 20             	add    $0x20,%esp
  80083c:	eb 1a                	jmp    800858 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80083e:	83 ec 08             	sub    $0x8,%esp
  800841:	ff 75 0c             	pushl  0xc(%ebp)
  800844:	ff 75 20             	pushl  0x20(%ebp)
  800847:	8b 45 08             	mov    0x8(%ebp),%eax
  80084a:	ff d0                	call   *%eax
  80084c:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80084f:	ff 4d 1c             	decl   0x1c(%ebp)
  800852:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800856:	7f e6                	jg     80083e <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800858:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80085b:	bb 00 00 00 00       	mov    $0x0,%ebx
  800860:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800863:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800866:	53                   	push   %ebx
  800867:	51                   	push   %ecx
  800868:	52                   	push   %edx
  800869:	50                   	push   %eax
  80086a:	e8 f1 14 00 00       	call   801d60 <__umoddi3>
  80086f:	83 c4 10             	add    $0x10,%esp
  800872:	05 d4 25 80 00       	add    $0x8025d4,%eax
  800877:	8a 00                	mov    (%eax),%al
  800879:	0f be c0             	movsbl %al,%eax
  80087c:	83 ec 08             	sub    $0x8,%esp
  80087f:	ff 75 0c             	pushl  0xc(%ebp)
  800882:	50                   	push   %eax
  800883:	8b 45 08             	mov    0x8(%ebp),%eax
  800886:	ff d0                	call   *%eax
  800888:	83 c4 10             	add    $0x10,%esp
}
  80088b:	90                   	nop
  80088c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80088f:	c9                   	leave  
  800890:	c3                   	ret    

00800891 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800891:	55                   	push   %ebp
  800892:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800894:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800898:	7e 1c                	jle    8008b6 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80089a:	8b 45 08             	mov    0x8(%ebp),%eax
  80089d:	8b 00                	mov    (%eax),%eax
  80089f:	8d 50 08             	lea    0x8(%eax),%edx
  8008a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a5:	89 10                	mov    %edx,(%eax)
  8008a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008aa:	8b 00                	mov    (%eax),%eax
  8008ac:	83 e8 08             	sub    $0x8,%eax
  8008af:	8b 50 04             	mov    0x4(%eax),%edx
  8008b2:	8b 00                	mov    (%eax),%eax
  8008b4:	eb 40                	jmp    8008f6 <getuint+0x65>
	else if (lflag)
  8008b6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008ba:	74 1e                	je     8008da <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8008bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bf:	8b 00                	mov    (%eax),%eax
  8008c1:	8d 50 04             	lea    0x4(%eax),%edx
  8008c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c7:	89 10                	mov    %edx,(%eax)
  8008c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cc:	8b 00                	mov    (%eax),%eax
  8008ce:	83 e8 04             	sub    $0x4,%eax
  8008d1:	8b 00                	mov    (%eax),%eax
  8008d3:	ba 00 00 00 00       	mov    $0x0,%edx
  8008d8:	eb 1c                	jmp    8008f6 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8008da:	8b 45 08             	mov    0x8(%ebp),%eax
  8008dd:	8b 00                	mov    (%eax),%eax
  8008df:	8d 50 04             	lea    0x4(%eax),%edx
  8008e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e5:	89 10                	mov    %edx,(%eax)
  8008e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ea:	8b 00                	mov    (%eax),%eax
  8008ec:	83 e8 04             	sub    $0x4,%eax
  8008ef:	8b 00                	mov    (%eax),%eax
  8008f1:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8008f6:	5d                   	pop    %ebp
  8008f7:	c3                   	ret    

008008f8 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8008f8:	55                   	push   %ebp
  8008f9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008fb:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008ff:	7e 1c                	jle    80091d <getint+0x25>
		return va_arg(*ap, long long);
  800901:	8b 45 08             	mov    0x8(%ebp),%eax
  800904:	8b 00                	mov    (%eax),%eax
  800906:	8d 50 08             	lea    0x8(%eax),%edx
  800909:	8b 45 08             	mov    0x8(%ebp),%eax
  80090c:	89 10                	mov    %edx,(%eax)
  80090e:	8b 45 08             	mov    0x8(%ebp),%eax
  800911:	8b 00                	mov    (%eax),%eax
  800913:	83 e8 08             	sub    $0x8,%eax
  800916:	8b 50 04             	mov    0x4(%eax),%edx
  800919:	8b 00                	mov    (%eax),%eax
  80091b:	eb 38                	jmp    800955 <getint+0x5d>
	else if (lflag)
  80091d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800921:	74 1a                	je     80093d <getint+0x45>
		return va_arg(*ap, long);
  800923:	8b 45 08             	mov    0x8(%ebp),%eax
  800926:	8b 00                	mov    (%eax),%eax
  800928:	8d 50 04             	lea    0x4(%eax),%edx
  80092b:	8b 45 08             	mov    0x8(%ebp),%eax
  80092e:	89 10                	mov    %edx,(%eax)
  800930:	8b 45 08             	mov    0x8(%ebp),%eax
  800933:	8b 00                	mov    (%eax),%eax
  800935:	83 e8 04             	sub    $0x4,%eax
  800938:	8b 00                	mov    (%eax),%eax
  80093a:	99                   	cltd   
  80093b:	eb 18                	jmp    800955 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80093d:	8b 45 08             	mov    0x8(%ebp),%eax
  800940:	8b 00                	mov    (%eax),%eax
  800942:	8d 50 04             	lea    0x4(%eax),%edx
  800945:	8b 45 08             	mov    0x8(%ebp),%eax
  800948:	89 10                	mov    %edx,(%eax)
  80094a:	8b 45 08             	mov    0x8(%ebp),%eax
  80094d:	8b 00                	mov    (%eax),%eax
  80094f:	83 e8 04             	sub    $0x4,%eax
  800952:	8b 00                	mov    (%eax),%eax
  800954:	99                   	cltd   
}
  800955:	5d                   	pop    %ebp
  800956:	c3                   	ret    

00800957 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800957:	55                   	push   %ebp
  800958:	89 e5                	mov    %esp,%ebp
  80095a:	56                   	push   %esi
  80095b:	53                   	push   %ebx
  80095c:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80095f:	eb 17                	jmp    800978 <vprintfmt+0x21>
			if (ch == '\0')
  800961:	85 db                	test   %ebx,%ebx
  800963:	0f 84 c1 03 00 00    	je     800d2a <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800969:	83 ec 08             	sub    $0x8,%esp
  80096c:	ff 75 0c             	pushl  0xc(%ebp)
  80096f:	53                   	push   %ebx
  800970:	8b 45 08             	mov    0x8(%ebp),%eax
  800973:	ff d0                	call   *%eax
  800975:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800978:	8b 45 10             	mov    0x10(%ebp),%eax
  80097b:	8d 50 01             	lea    0x1(%eax),%edx
  80097e:	89 55 10             	mov    %edx,0x10(%ebp)
  800981:	8a 00                	mov    (%eax),%al
  800983:	0f b6 d8             	movzbl %al,%ebx
  800986:	83 fb 25             	cmp    $0x25,%ebx
  800989:	75 d6                	jne    800961 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80098b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80098f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800996:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80099d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8009a4:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8009ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ae:	8d 50 01             	lea    0x1(%eax),%edx
  8009b1:	89 55 10             	mov    %edx,0x10(%ebp)
  8009b4:	8a 00                	mov    (%eax),%al
  8009b6:	0f b6 d8             	movzbl %al,%ebx
  8009b9:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8009bc:	83 f8 5b             	cmp    $0x5b,%eax
  8009bf:	0f 87 3d 03 00 00    	ja     800d02 <vprintfmt+0x3ab>
  8009c5:	8b 04 85 f8 25 80 00 	mov    0x8025f8(,%eax,4),%eax
  8009cc:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8009ce:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8009d2:	eb d7                	jmp    8009ab <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8009d4:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8009d8:	eb d1                	jmp    8009ab <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8009da:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8009e1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009e4:	89 d0                	mov    %edx,%eax
  8009e6:	c1 e0 02             	shl    $0x2,%eax
  8009e9:	01 d0                	add    %edx,%eax
  8009eb:	01 c0                	add    %eax,%eax
  8009ed:	01 d8                	add    %ebx,%eax
  8009ef:	83 e8 30             	sub    $0x30,%eax
  8009f2:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8009f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8009f8:	8a 00                	mov    (%eax),%al
  8009fa:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8009fd:	83 fb 2f             	cmp    $0x2f,%ebx
  800a00:	7e 3e                	jle    800a40 <vprintfmt+0xe9>
  800a02:	83 fb 39             	cmp    $0x39,%ebx
  800a05:	7f 39                	jg     800a40 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a07:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a0a:	eb d5                	jmp    8009e1 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a0c:	8b 45 14             	mov    0x14(%ebp),%eax
  800a0f:	83 c0 04             	add    $0x4,%eax
  800a12:	89 45 14             	mov    %eax,0x14(%ebp)
  800a15:	8b 45 14             	mov    0x14(%ebp),%eax
  800a18:	83 e8 04             	sub    $0x4,%eax
  800a1b:	8b 00                	mov    (%eax),%eax
  800a1d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a20:	eb 1f                	jmp    800a41 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a22:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a26:	79 83                	jns    8009ab <vprintfmt+0x54>
				width = 0;
  800a28:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a2f:	e9 77 ff ff ff       	jmp    8009ab <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a34:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800a3b:	e9 6b ff ff ff       	jmp    8009ab <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800a40:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800a41:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a45:	0f 89 60 ff ff ff    	jns    8009ab <vprintfmt+0x54>
				width = precision, precision = -1;
  800a4b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a4e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800a51:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800a58:	e9 4e ff ff ff       	jmp    8009ab <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800a5d:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800a60:	e9 46 ff ff ff       	jmp    8009ab <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800a65:	8b 45 14             	mov    0x14(%ebp),%eax
  800a68:	83 c0 04             	add    $0x4,%eax
  800a6b:	89 45 14             	mov    %eax,0x14(%ebp)
  800a6e:	8b 45 14             	mov    0x14(%ebp),%eax
  800a71:	83 e8 04             	sub    $0x4,%eax
  800a74:	8b 00                	mov    (%eax),%eax
  800a76:	83 ec 08             	sub    $0x8,%esp
  800a79:	ff 75 0c             	pushl  0xc(%ebp)
  800a7c:	50                   	push   %eax
  800a7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a80:	ff d0                	call   *%eax
  800a82:	83 c4 10             	add    $0x10,%esp
			break;
  800a85:	e9 9b 02 00 00       	jmp    800d25 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a8a:	8b 45 14             	mov    0x14(%ebp),%eax
  800a8d:	83 c0 04             	add    $0x4,%eax
  800a90:	89 45 14             	mov    %eax,0x14(%ebp)
  800a93:	8b 45 14             	mov    0x14(%ebp),%eax
  800a96:	83 e8 04             	sub    $0x4,%eax
  800a99:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a9b:	85 db                	test   %ebx,%ebx
  800a9d:	79 02                	jns    800aa1 <vprintfmt+0x14a>
				err = -err;
  800a9f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800aa1:	83 fb 64             	cmp    $0x64,%ebx
  800aa4:	7f 0b                	jg     800ab1 <vprintfmt+0x15a>
  800aa6:	8b 34 9d 40 24 80 00 	mov    0x802440(,%ebx,4),%esi
  800aad:	85 f6                	test   %esi,%esi
  800aaf:	75 19                	jne    800aca <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ab1:	53                   	push   %ebx
  800ab2:	68 e5 25 80 00       	push   $0x8025e5
  800ab7:	ff 75 0c             	pushl  0xc(%ebp)
  800aba:	ff 75 08             	pushl  0x8(%ebp)
  800abd:	e8 70 02 00 00       	call   800d32 <printfmt>
  800ac2:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ac5:	e9 5b 02 00 00       	jmp    800d25 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800aca:	56                   	push   %esi
  800acb:	68 ee 25 80 00       	push   $0x8025ee
  800ad0:	ff 75 0c             	pushl  0xc(%ebp)
  800ad3:	ff 75 08             	pushl  0x8(%ebp)
  800ad6:	e8 57 02 00 00       	call   800d32 <printfmt>
  800adb:	83 c4 10             	add    $0x10,%esp
			break;
  800ade:	e9 42 02 00 00       	jmp    800d25 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ae3:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae6:	83 c0 04             	add    $0x4,%eax
  800ae9:	89 45 14             	mov    %eax,0x14(%ebp)
  800aec:	8b 45 14             	mov    0x14(%ebp),%eax
  800aef:	83 e8 04             	sub    $0x4,%eax
  800af2:	8b 30                	mov    (%eax),%esi
  800af4:	85 f6                	test   %esi,%esi
  800af6:	75 05                	jne    800afd <vprintfmt+0x1a6>
				p = "(null)";
  800af8:	be f1 25 80 00       	mov    $0x8025f1,%esi
			if (width > 0 && padc != '-')
  800afd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b01:	7e 6d                	jle    800b70 <vprintfmt+0x219>
  800b03:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b07:	74 67                	je     800b70 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b09:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b0c:	83 ec 08             	sub    $0x8,%esp
  800b0f:	50                   	push   %eax
  800b10:	56                   	push   %esi
  800b11:	e8 1e 03 00 00       	call   800e34 <strnlen>
  800b16:	83 c4 10             	add    $0x10,%esp
  800b19:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b1c:	eb 16                	jmp    800b34 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b1e:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b22:	83 ec 08             	sub    $0x8,%esp
  800b25:	ff 75 0c             	pushl  0xc(%ebp)
  800b28:	50                   	push   %eax
  800b29:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2c:	ff d0                	call   *%eax
  800b2e:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b31:	ff 4d e4             	decl   -0x1c(%ebp)
  800b34:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b38:	7f e4                	jg     800b1e <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b3a:	eb 34                	jmp    800b70 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800b3c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800b40:	74 1c                	je     800b5e <vprintfmt+0x207>
  800b42:	83 fb 1f             	cmp    $0x1f,%ebx
  800b45:	7e 05                	jle    800b4c <vprintfmt+0x1f5>
  800b47:	83 fb 7e             	cmp    $0x7e,%ebx
  800b4a:	7e 12                	jle    800b5e <vprintfmt+0x207>
					putch('?', putdat);
  800b4c:	83 ec 08             	sub    $0x8,%esp
  800b4f:	ff 75 0c             	pushl  0xc(%ebp)
  800b52:	6a 3f                	push   $0x3f
  800b54:	8b 45 08             	mov    0x8(%ebp),%eax
  800b57:	ff d0                	call   *%eax
  800b59:	83 c4 10             	add    $0x10,%esp
  800b5c:	eb 0f                	jmp    800b6d <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800b5e:	83 ec 08             	sub    $0x8,%esp
  800b61:	ff 75 0c             	pushl  0xc(%ebp)
  800b64:	53                   	push   %ebx
  800b65:	8b 45 08             	mov    0x8(%ebp),%eax
  800b68:	ff d0                	call   *%eax
  800b6a:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b6d:	ff 4d e4             	decl   -0x1c(%ebp)
  800b70:	89 f0                	mov    %esi,%eax
  800b72:	8d 70 01             	lea    0x1(%eax),%esi
  800b75:	8a 00                	mov    (%eax),%al
  800b77:	0f be d8             	movsbl %al,%ebx
  800b7a:	85 db                	test   %ebx,%ebx
  800b7c:	74 24                	je     800ba2 <vprintfmt+0x24b>
  800b7e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b82:	78 b8                	js     800b3c <vprintfmt+0x1e5>
  800b84:	ff 4d e0             	decl   -0x20(%ebp)
  800b87:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b8b:	79 af                	jns    800b3c <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b8d:	eb 13                	jmp    800ba2 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b8f:	83 ec 08             	sub    $0x8,%esp
  800b92:	ff 75 0c             	pushl  0xc(%ebp)
  800b95:	6a 20                	push   $0x20
  800b97:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9a:	ff d0                	call   *%eax
  800b9c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b9f:	ff 4d e4             	decl   -0x1c(%ebp)
  800ba2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ba6:	7f e7                	jg     800b8f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ba8:	e9 78 01 00 00       	jmp    800d25 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800bad:	83 ec 08             	sub    $0x8,%esp
  800bb0:	ff 75 e8             	pushl  -0x18(%ebp)
  800bb3:	8d 45 14             	lea    0x14(%ebp),%eax
  800bb6:	50                   	push   %eax
  800bb7:	e8 3c fd ff ff       	call   8008f8 <getint>
  800bbc:	83 c4 10             	add    $0x10,%esp
  800bbf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bc2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800bc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800bc8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800bcb:	85 d2                	test   %edx,%edx
  800bcd:	79 23                	jns    800bf2 <vprintfmt+0x29b>
				putch('-', putdat);
  800bcf:	83 ec 08             	sub    $0x8,%esp
  800bd2:	ff 75 0c             	pushl  0xc(%ebp)
  800bd5:	6a 2d                	push   $0x2d
  800bd7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bda:	ff d0                	call   *%eax
  800bdc:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800bdf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800be2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800be5:	f7 d8                	neg    %eax
  800be7:	83 d2 00             	adc    $0x0,%edx
  800bea:	f7 da                	neg    %edx
  800bec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bef:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800bf2:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800bf9:	e9 bc 00 00 00       	jmp    800cba <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800bfe:	83 ec 08             	sub    $0x8,%esp
  800c01:	ff 75 e8             	pushl  -0x18(%ebp)
  800c04:	8d 45 14             	lea    0x14(%ebp),%eax
  800c07:	50                   	push   %eax
  800c08:	e8 84 fc ff ff       	call   800891 <getuint>
  800c0d:	83 c4 10             	add    $0x10,%esp
  800c10:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c13:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c16:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c1d:	e9 98 00 00 00       	jmp    800cba <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c22:	83 ec 08             	sub    $0x8,%esp
  800c25:	ff 75 0c             	pushl  0xc(%ebp)
  800c28:	6a 58                	push   $0x58
  800c2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2d:	ff d0                	call   *%eax
  800c2f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c32:	83 ec 08             	sub    $0x8,%esp
  800c35:	ff 75 0c             	pushl  0xc(%ebp)
  800c38:	6a 58                	push   $0x58
  800c3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3d:	ff d0                	call   *%eax
  800c3f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c42:	83 ec 08             	sub    $0x8,%esp
  800c45:	ff 75 0c             	pushl  0xc(%ebp)
  800c48:	6a 58                	push   $0x58
  800c4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4d:	ff d0                	call   *%eax
  800c4f:	83 c4 10             	add    $0x10,%esp
			break;
  800c52:	e9 ce 00 00 00       	jmp    800d25 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800c57:	83 ec 08             	sub    $0x8,%esp
  800c5a:	ff 75 0c             	pushl  0xc(%ebp)
  800c5d:	6a 30                	push   $0x30
  800c5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c62:	ff d0                	call   *%eax
  800c64:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800c67:	83 ec 08             	sub    $0x8,%esp
  800c6a:	ff 75 0c             	pushl  0xc(%ebp)
  800c6d:	6a 78                	push   $0x78
  800c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c72:	ff d0                	call   *%eax
  800c74:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800c77:	8b 45 14             	mov    0x14(%ebp),%eax
  800c7a:	83 c0 04             	add    $0x4,%eax
  800c7d:	89 45 14             	mov    %eax,0x14(%ebp)
  800c80:	8b 45 14             	mov    0x14(%ebp),%eax
  800c83:	83 e8 04             	sub    $0x4,%eax
  800c86:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c88:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c8b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c92:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c99:	eb 1f                	jmp    800cba <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c9b:	83 ec 08             	sub    $0x8,%esp
  800c9e:	ff 75 e8             	pushl  -0x18(%ebp)
  800ca1:	8d 45 14             	lea    0x14(%ebp),%eax
  800ca4:	50                   	push   %eax
  800ca5:	e8 e7 fb ff ff       	call   800891 <getuint>
  800caa:	83 c4 10             	add    $0x10,%esp
  800cad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cb0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800cb3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800cba:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800cbe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800cc1:	83 ec 04             	sub    $0x4,%esp
  800cc4:	52                   	push   %edx
  800cc5:	ff 75 e4             	pushl  -0x1c(%ebp)
  800cc8:	50                   	push   %eax
  800cc9:	ff 75 f4             	pushl  -0xc(%ebp)
  800ccc:	ff 75 f0             	pushl  -0x10(%ebp)
  800ccf:	ff 75 0c             	pushl  0xc(%ebp)
  800cd2:	ff 75 08             	pushl  0x8(%ebp)
  800cd5:	e8 00 fb ff ff       	call   8007da <printnum>
  800cda:	83 c4 20             	add    $0x20,%esp
			break;
  800cdd:	eb 46                	jmp    800d25 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800cdf:	83 ec 08             	sub    $0x8,%esp
  800ce2:	ff 75 0c             	pushl  0xc(%ebp)
  800ce5:	53                   	push   %ebx
  800ce6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce9:	ff d0                	call   *%eax
  800ceb:	83 c4 10             	add    $0x10,%esp
			break;
  800cee:	eb 35                	jmp    800d25 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800cf0:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800cf7:	eb 2c                	jmp    800d25 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800cf9:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d00:	eb 23                	jmp    800d25 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d02:	83 ec 08             	sub    $0x8,%esp
  800d05:	ff 75 0c             	pushl  0xc(%ebp)
  800d08:	6a 25                	push   $0x25
  800d0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0d:	ff d0                	call   *%eax
  800d0f:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d12:	ff 4d 10             	decl   0x10(%ebp)
  800d15:	eb 03                	jmp    800d1a <vprintfmt+0x3c3>
  800d17:	ff 4d 10             	decl   0x10(%ebp)
  800d1a:	8b 45 10             	mov    0x10(%ebp),%eax
  800d1d:	48                   	dec    %eax
  800d1e:	8a 00                	mov    (%eax),%al
  800d20:	3c 25                	cmp    $0x25,%al
  800d22:	75 f3                	jne    800d17 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d24:	90                   	nop
		}
	}
  800d25:	e9 35 fc ff ff       	jmp    80095f <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d2a:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d2b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d2e:	5b                   	pop    %ebx
  800d2f:	5e                   	pop    %esi
  800d30:	5d                   	pop    %ebp
  800d31:	c3                   	ret    

00800d32 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d32:	55                   	push   %ebp
  800d33:	89 e5                	mov    %esp,%ebp
  800d35:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800d38:	8d 45 10             	lea    0x10(%ebp),%eax
  800d3b:	83 c0 04             	add    $0x4,%eax
  800d3e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800d41:	8b 45 10             	mov    0x10(%ebp),%eax
  800d44:	ff 75 f4             	pushl  -0xc(%ebp)
  800d47:	50                   	push   %eax
  800d48:	ff 75 0c             	pushl  0xc(%ebp)
  800d4b:	ff 75 08             	pushl  0x8(%ebp)
  800d4e:	e8 04 fc ff ff       	call   800957 <vprintfmt>
  800d53:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800d56:	90                   	nop
  800d57:	c9                   	leave  
  800d58:	c3                   	ret    

00800d59 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800d59:	55                   	push   %ebp
  800d5a:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800d5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d5f:	8b 40 08             	mov    0x8(%eax),%eax
  800d62:	8d 50 01             	lea    0x1(%eax),%edx
  800d65:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d68:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800d6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d6e:	8b 10                	mov    (%eax),%edx
  800d70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d73:	8b 40 04             	mov    0x4(%eax),%eax
  800d76:	39 c2                	cmp    %eax,%edx
  800d78:	73 12                	jae    800d8c <sprintputch+0x33>
		*b->buf++ = ch;
  800d7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7d:	8b 00                	mov    (%eax),%eax
  800d7f:	8d 48 01             	lea    0x1(%eax),%ecx
  800d82:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d85:	89 0a                	mov    %ecx,(%edx)
  800d87:	8b 55 08             	mov    0x8(%ebp),%edx
  800d8a:	88 10                	mov    %dl,(%eax)
}
  800d8c:	90                   	nop
  800d8d:	5d                   	pop    %ebp
  800d8e:	c3                   	ret    

00800d8f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d8f:	55                   	push   %ebp
  800d90:	89 e5                	mov    %esp,%ebp
  800d92:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d95:	8b 45 08             	mov    0x8(%ebp),%eax
  800d98:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800da1:	8b 45 08             	mov    0x8(%ebp),%eax
  800da4:	01 d0                	add    %edx,%eax
  800da6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800da9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800db0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800db4:	74 06                	je     800dbc <vsnprintf+0x2d>
  800db6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dba:	7f 07                	jg     800dc3 <vsnprintf+0x34>
		return -E_INVAL;
  800dbc:	b8 03 00 00 00       	mov    $0x3,%eax
  800dc1:	eb 20                	jmp    800de3 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800dc3:	ff 75 14             	pushl  0x14(%ebp)
  800dc6:	ff 75 10             	pushl  0x10(%ebp)
  800dc9:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800dcc:	50                   	push   %eax
  800dcd:	68 59 0d 80 00       	push   $0x800d59
  800dd2:	e8 80 fb ff ff       	call   800957 <vprintfmt>
  800dd7:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800dda:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ddd:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800de0:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800de3:	c9                   	leave  
  800de4:	c3                   	ret    

00800de5 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800de5:	55                   	push   %ebp
  800de6:	89 e5                	mov    %esp,%ebp
  800de8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800deb:	8d 45 10             	lea    0x10(%ebp),%eax
  800dee:	83 c0 04             	add    $0x4,%eax
  800df1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800df4:	8b 45 10             	mov    0x10(%ebp),%eax
  800df7:	ff 75 f4             	pushl  -0xc(%ebp)
  800dfa:	50                   	push   %eax
  800dfb:	ff 75 0c             	pushl  0xc(%ebp)
  800dfe:	ff 75 08             	pushl  0x8(%ebp)
  800e01:	e8 89 ff ff ff       	call   800d8f <vsnprintf>
  800e06:	83 c4 10             	add    $0x10,%esp
  800e09:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e0f:	c9                   	leave  
  800e10:	c3                   	ret    

00800e11 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e11:	55                   	push   %ebp
  800e12:	89 e5                	mov    %esp,%ebp
  800e14:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e17:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e1e:	eb 06                	jmp    800e26 <strlen+0x15>
		n++;
  800e20:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e23:	ff 45 08             	incl   0x8(%ebp)
  800e26:	8b 45 08             	mov    0x8(%ebp),%eax
  800e29:	8a 00                	mov    (%eax),%al
  800e2b:	84 c0                	test   %al,%al
  800e2d:	75 f1                	jne    800e20 <strlen+0xf>
		n++;
	return n;
  800e2f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e32:	c9                   	leave  
  800e33:	c3                   	ret    

00800e34 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e34:	55                   	push   %ebp
  800e35:	89 e5                	mov    %esp,%ebp
  800e37:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e3a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e41:	eb 09                	jmp    800e4c <strnlen+0x18>
		n++;
  800e43:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e46:	ff 45 08             	incl   0x8(%ebp)
  800e49:	ff 4d 0c             	decl   0xc(%ebp)
  800e4c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e50:	74 09                	je     800e5b <strnlen+0x27>
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	8a 00                	mov    (%eax),%al
  800e57:	84 c0                	test   %al,%al
  800e59:	75 e8                	jne    800e43 <strnlen+0xf>
		n++;
	return n;
  800e5b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e5e:	c9                   	leave  
  800e5f:	c3                   	ret    

00800e60 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e60:	55                   	push   %ebp
  800e61:	89 e5                	mov    %esp,%ebp
  800e63:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e66:	8b 45 08             	mov    0x8(%ebp),%eax
  800e69:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e6c:	90                   	nop
  800e6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e70:	8d 50 01             	lea    0x1(%eax),%edx
  800e73:	89 55 08             	mov    %edx,0x8(%ebp)
  800e76:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e79:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e7c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e7f:	8a 12                	mov    (%edx),%dl
  800e81:	88 10                	mov    %dl,(%eax)
  800e83:	8a 00                	mov    (%eax),%al
  800e85:	84 c0                	test   %al,%al
  800e87:	75 e4                	jne    800e6d <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e89:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e8c:	c9                   	leave  
  800e8d:	c3                   	ret    

00800e8e <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e8e:	55                   	push   %ebp
  800e8f:	89 e5                	mov    %esp,%ebp
  800e91:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e94:	8b 45 08             	mov    0x8(%ebp),%eax
  800e97:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e9a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ea1:	eb 1f                	jmp    800ec2 <strncpy+0x34>
		*dst++ = *src;
  800ea3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea6:	8d 50 01             	lea    0x1(%eax),%edx
  800ea9:	89 55 08             	mov    %edx,0x8(%ebp)
  800eac:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eaf:	8a 12                	mov    (%edx),%dl
  800eb1:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800eb3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb6:	8a 00                	mov    (%eax),%al
  800eb8:	84 c0                	test   %al,%al
  800eba:	74 03                	je     800ebf <strncpy+0x31>
			src++;
  800ebc:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800ebf:	ff 45 fc             	incl   -0x4(%ebp)
  800ec2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ec5:	3b 45 10             	cmp    0x10(%ebp),%eax
  800ec8:	72 d9                	jb     800ea3 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800eca:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800ecd:	c9                   	leave  
  800ece:	c3                   	ret    

00800ecf <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800ecf:	55                   	push   %ebp
  800ed0:	89 e5                	mov    %esp,%ebp
  800ed2:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800ed5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800edb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800edf:	74 30                	je     800f11 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ee1:	eb 16                	jmp    800ef9 <strlcpy+0x2a>
			*dst++ = *src++;
  800ee3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee6:	8d 50 01             	lea    0x1(%eax),%edx
  800ee9:	89 55 08             	mov    %edx,0x8(%ebp)
  800eec:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eef:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ef2:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ef5:	8a 12                	mov    (%edx),%dl
  800ef7:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800ef9:	ff 4d 10             	decl   0x10(%ebp)
  800efc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f00:	74 09                	je     800f0b <strlcpy+0x3c>
  800f02:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f05:	8a 00                	mov    (%eax),%al
  800f07:	84 c0                	test   %al,%al
  800f09:	75 d8                	jne    800ee3 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0e:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f11:	8b 55 08             	mov    0x8(%ebp),%edx
  800f14:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f17:	29 c2                	sub    %eax,%edx
  800f19:	89 d0                	mov    %edx,%eax
}
  800f1b:	c9                   	leave  
  800f1c:	c3                   	ret    

00800f1d <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f1d:	55                   	push   %ebp
  800f1e:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f20:	eb 06                	jmp    800f28 <strcmp+0xb>
		p++, q++;
  800f22:	ff 45 08             	incl   0x8(%ebp)
  800f25:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f28:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2b:	8a 00                	mov    (%eax),%al
  800f2d:	84 c0                	test   %al,%al
  800f2f:	74 0e                	je     800f3f <strcmp+0x22>
  800f31:	8b 45 08             	mov    0x8(%ebp),%eax
  800f34:	8a 10                	mov    (%eax),%dl
  800f36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f39:	8a 00                	mov    (%eax),%al
  800f3b:	38 c2                	cmp    %al,%dl
  800f3d:	74 e3                	je     800f22 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	8a 00                	mov    (%eax),%al
  800f44:	0f b6 d0             	movzbl %al,%edx
  800f47:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4a:	8a 00                	mov    (%eax),%al
  800f4c:	0f b6 c0             	movzbl %al,%eax
  800f4f:	29 c2                	sub    %eax,%edx
  800f51:	89 d0                	mov    %edx,%eax
}
  800f53:	5d                   	pop    %ebp
  800f54:	c3                   	ret    

00800f55 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f55:	55                   	push   %ebp
  800f56:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f58:	eb 09                	jmp    800f63 <strncmp+0xe>
		n--, p++, q++;
  800f5a:	ff 4d 10             	decl   0x10(%ebp)
  800f5d:	ff 45 08             	incl   0x8(%ebp)
  800f60:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f63:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f67:	74 17                	je     800f80 <strncmp+0x2b>
  800f69:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6c:	8a 00                	mov    (%eax),%al
  800f6e:	84 c0                	test   %al,%al
  800f70:	74 0e                	je     800f80 <strncmp+0x2b>
  800f72:	8b 45 08             	mov    0x8(%ebp),%eax
  800f75:	8a 10                	mov    (%eax),%dl
  800f77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7a:	8a 00                	mov    (%eax),%al
  800f7c:	38 c2                	cmp    %al,%dl
  800f7e:	74 da                	je     800f5a <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f80:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f84:	75 07                	jne    800f8d <strncmp+0x38>
		return 0;
  800f86:	b8 00 00 00 00       	mov    $0x0,%eax
  800f8b:	eb 14                	jmp    800fa1 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f90:	8a 00                	mov    (%eax),%al
  800f92:	0f b6 d0             	movzbl %al,%edx
  800f95:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f98:	8a 00                	mov    (%eax),%al
  800f9a:	0f b6 c0             	movzbl %al,%eax
  800f9d:	29 c2                	sub    %eax,%edx
  800f9f:	89 d0                	mov    %edx,%eax
}
  800fa1:	5d                   	pop    %ebp
  800fa2:	c3                   	ret    

00800fa3 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800fa3:	55                   	push   %ebp
  800fa4:	89 e5                	mov    %esp,%ebp
  800fa6:	83 ec 04             	sub    $0x4,%esp
  800fa9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fac:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800faf:	eb 12                	jmp    800fc3 <strchr+0x20>
		if (*s == c)
  800fb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb4:	8a 00                	mov    (%eax),%al
  800fb6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fb9:	75 05                	jne    800fc0 <strchr+0x1d>
			return (char *) s;
  800fbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbe:	eb 11                	jmp    800fd1 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800fc0:	ff 45 08             	incl   0x8(%ebp)
  800fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc6:	8a 00                	mov    (%eax),%al
  800fc8:	84 c0                	test   %al,%al
  800fca:	75 e5                	jne    800fb1 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800fcc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800fd1:	c9                   	leave  
  800fd2:	c3                   	ret    

00800fd3 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800fd3:	55                   	push   %ebp
  800fd4:	89 e5                	mov    %esp,%ebp
  800fd6:	83 ec 04             	sub    $0x4,%esp
  800fd9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fdc:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fdf:	eb 0d                	jmp    800fee <strfind+0x1b>
		if (*s == c)
  800fe1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe4:	8a 00                	mov    (%eax),%al
  800fe6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fe9:	74 0e                	je     800ff9 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800feb:	ff 45 08             	incl   0x8(%ebp)
  800fee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff1:	8a 00                	mov    (%eax),%al
  800ff3:	84 c0                	test   %al,%al
  800ff5:	75 ea                	jne    800fe1 <strfind+0xe>
  800ff7:	eb 01                	jmp    800ffa <strfind+0x27>
		if (*s == c)
			break;
  800ff9:	90                   	nop
	return (char *) s;
  800ffa:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ffd:	c9                   	leave  
  800ffe:	c3                   	ret    

00800fff <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fff:	55                   	push   %ebp
  801000:	89 e5                	mov    %esp,%ebp
  801002:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801005:	8b 45 08             	mov    0x8(%ebp),%eax
  801008:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80100b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80100f:	76 63                	jbe    801074 <memset+0x75>
		uint64 data_block = c;
  801011:	8b 45 0c             	mov    0xc(%ebp),%eax
  801014:	99                   	cltd   
  801015:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801018:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80101b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80101e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801021:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801025:	c1 e0 08             	shl    $0x8,%eax
  801028:	09 45 f0             	or     %eax,-0x10(%ebp)
  80102b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80102e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801031:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801034:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801038:	c1 e0 10             	shl    $0x10,%eax
  80103b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80103e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801041:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801044:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801047:	89 c2                	mov    %eax,%edx
  801049:	b8 00 00 00 00       	mov    $0x0,%eax
  80104e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801051:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801054:	eb 18                	jmp    80106e <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801056:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801059:	8d 41 08             	lea    0x8(%ecx),%eax
  80105c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80105f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801062:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801065:	89 01                	mov    %eax,(%ecx)
  801067:	89 51 04             	mov    %edx,0x4(%ecx)
  80106a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80106e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801072:	77 e2                	ja     801056 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801074:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801078:	74 23                	je     80109d <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80107a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80107d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801080:	eb 0e                	jmp    801090 <memset+0x91>
			*p8++ = (uint8)c;
  801082:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801085:	8d 50 01             	lea    0x1(%eax),%edx
  801088:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80108b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80108e:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801090:	8b 45 10             	mov    0x10(%ebp),%eax
  801093:	8d 50 ff             	lea    -0x1(%eax),%edx
  801096:	89 55 10             	mov    %edx,0x10(%ebp)
  801099:	85 c0                	test   %eax,%eax
  80109b:	75 e5                	jne    801082 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80109d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010a0:	c9                   	leave  
  8010a1:	c3                   	ret    

008010a2 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8010a2:	55                   	push   %ebp
  8010a3:	89 e5                	mov    %esp,%ebp
  8010a5:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8010a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ab:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8010ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8010b4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010b8:	76 24                	jbe    8010de <memcpy+0x3c>
		while(n >= 8){
  8010ba:	eb 1c                	jmp    8010d8 <memcpy+0x36>
			*d64 = *s64;
  8010bc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010bf:	8b 50 04             	mov    0x4(%eax),%edx
  8010c2:	8b 00                	mov    (%eax),%eax
  8010c4:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8010c7:	89 01                	mov    %eax,(%ecx)
  8010c9:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8010cc:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8010d0:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8010d4:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8010d8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010dc:	77 de                	ja     8010bc <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8010de:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010e2:	74 31                	je     801115 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8010ea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8010f0:	eb 16                	jmp    801108 <memcpy+0x66>
			*d8++ = *s8++;
  8010f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f5:	8d 50 01             	lea    0x1(%eax),%edx
  8010f8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8010fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fe:	8d 4a 01             	lea    0x1(%edx),%ecx
  801101:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801104:	8a 12                	mov    (%edx),%dl
  801106:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801108:	8b 45 10             	mov    0x10(%ebp),%eax
  80110b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80110e:	89 55 10             	mov    %edx,0x10(%ebp)
  801111:	85 c0                	test   %eax,%eax
  801113:	75 dd                	jne    8010f2 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801115:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801118:	c9                   	leave  
  801119:	c3                   	ret    

0080111a <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80111a:	55                   	push   %ebp
  80111b:	89 e5                	mov    %esp,%ebp
  80111d:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801120:	8b 45 0c             	mov    0xc(%ebp),%eax
  801123:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801126:	8b 45 08             	mov    0x8(%ebp),%eax
  801129:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80112c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80112f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801132:	73 50                	jae    801184 <memmove+0x6a>
  801134:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801137:	8b 45 10             	mov    0x10(%ebp),%eax
  80113a:	01 d0                	add    %edx,%eax
  80113c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80113f:	76 43                	jbe    801184 <memmove+0x6a>
		s += n;
  801141:	8b 45 10             	mov    0x10(%ebp),%eax
  801144:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801147:	8b 45 10             	mov    0x10(%ebp),%eax
  80114a:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80114d:	eb 10                	jmp    80115f <memmove+0x45>
			*--d = *--s;
  80114f:	ff 4d f8             	decl   -0x8(%ebp)
  801152:	ff 4d fc             	decl   -0x4(%ebp)
  801155:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801158:	8a 10                	mov    (%eax),%dl
  80115a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80115d:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80115f:	8b 45 10             	mov    0x10(%ebp),%eax
  801162:	8d 50 ff             	lea    -0x1(%eax),%edx
  801165:	89 55 10             	mov    %edx,0x10(%ebp)
  801168:	85 c0                	test   %eax,%eax
  80116a:	75 e3                	jne    80114f <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80116c:	eb 23                	jmp    801191 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80116e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801171:	8d 50 01             	lea    0x1(%eax),%edx
  801174:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801177:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80117a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80117d:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801180:	8a 12                	mov    (%edx),%dl
  801182:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801184:	8b 45 10             	mov    0x10(%ebp),%eax
  801187:	8d 50 ff             	lea    -0x1(%eax),%edx
  80118a:	89 55 10             	mov    %edx,0x10(%ebp)
  80118d:	85 c0                	test   %eax,%eax
  80118f:	75 dd                	jne    80116e <memmove+0x54>
			*d++ = *s++;

	return dst;
  801191:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801194:	c9                   	leave  
  801195:	c3                   	ret    

00801196 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801196:	55                   	push   %ebp
  801197:	89 e5                	mov    %esp,%ebp
  801199:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80119c:	8b 45 08             	mov    0x8(%ebp),%eax
  80119f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8011a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a5:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8011a8:	eb 2a                	jmp    8011d4 <memcmp+0x3e>
		if (*s1 != *s2)
  8011aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ad:	8a 10                	mov    (%eax),%dl
  8011af:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011b2:	8a 00                	mov    (%eax),%al
  8011b4:	38 c2                	cmp    %al,%dl
  8011b6:	74 16                	je     8011ce <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8011b8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011bb:	8a 00                	mov    (%eax),%al
  8011bd:	0f b6 d0             	movzbl %al,%edx
  8011c0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011c3:	8a 00                	mov    (%eax),%al
  8011c5:	0f b6 c0             	movzbl %al,%eax
  8011c8:	29 c2                	sub    %eax,%edx
  8011ca:	89 d0                	mov    %edx,%eax
  8011cc:	eb 18                	jmp    8011e6 <memcmp+0x50>
		s1++, s2++;
  8011ce:	ff 45 fc             	incl   -0x4(%ebp)
  8011d1:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8011d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011da:	89 55 10             	mov    %edx,0x10(%ebp)
  8011dd:	85 c0                	test   %eax,%eax
  8011df:	75 c9                	jne    8011aa <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8011e1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011e6:	c9                   	leave  
  8011e7:	c3                   	ret    

008011e8 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8011e8:	55                   	push   %ebp
  8011e9:	89 e5                	mov    %esp,%ebp
  8011eb:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011ee:	8b 55 08             	mov    0x8(%ebp),%edx
  8011f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f4:	01 d0                	add    %edx,%eax
  8011f6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011f9:	eb 15                	jmp    801210 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fe:	8a 00                	mov    (%eax),%al
  801200:	0f b6 d0             	movzbl %al,%edx
  801203:	8b 45 0c             	mov    0xc(%ebp),%eax
  801206:	0f b6 c0             	movzbl %al,%eax
  801209:	39 c2                	cmp    %eax,%edx
  80120b:	74 0d                	je     80121a <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80120d:	ff 45 08             	incl   0x8(%ebp)
  801210:	8b 45 08             	mov    0x8(%ebp),%eax
  801213:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801216:	72 e3                	jb     8011fb <memfind+0x13>
  801218:	eb 01                	jmp    80121b <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80121a:	90                   	nop
	return (void *) s;
  80121b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80121e:	c9                   	leave  
  80121f:	c3                   	ret    

00801220 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801220:	55                   	push   %ebp
  801221:	89 e5                	mov    %esp,%ebp
  801223:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801226:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80122d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801234:	eb 03                	jmp    801239 <strtol+0x19>
		s++;
  801236:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801239:	8b 45 08             	mov    0x8(%ebp),%eax
  80123c:	8a 00                	mov    (%eax),%al
  80123e:	3c 20                	cmp    $0x20,%al
  801240:	74 f4                	je     801236 <strtol+0x16>
  801242:	8b 45 08             	mov    0x8(%ebp),%eax
  801245:	8a 00                	mov    (%eax),%al
  801247:	3c 09                	cmp    $0x9,%al
  801249:	74 eb                	je     801236 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80124b:	8b 45 08             	mov    0x8(%ebp),%eax
  80124e:	8a 00                	mov    (%eax),%al
  801250:	3c 2b                	cmp    $0x2b,%al
  801252:	75 05                	jne    801259 <strtol+0x39>
		s++;
  801254:	ff 45 08             	incl   0x8(%ebp)
  801257:	eb 13                	jmp    80126c <strtol+0x4c>
	else if (*s == '-')
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	8a 00                	mov    (%eax),%al
  80125e:	3c 2d                	cmp    $0x2d,%al
  801260:	75 0a                	jne    80126c <strtol+0x4c>
		s++, neg = 1;
  801262:	ff 45 08             	incl   0x8(%ebp)
  801265:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80126c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801270:	74 06                	je     801278 <strtol+0x58>
  801272:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801276:	75 20                	jne    801298 <strtol+0x78>
  801278:	8b 45 08             	mov    0x8(%ebp),%eax
  80127b:	8a 00                	mov    (%eax),%al
  80127d:	3c 30                	cmp    $0x30,%al
  80127f:	75 17                	jne    801298 <strtol+0x78>
  801281:	8b 45 08             	mov    0x8(%ebp),%eax
  801284:	40                   	inc    %eax
  801285:	8a 00                	mov    (%eax),%al
  801287:	3c 78                	cmp    $0x78,%al
  801289:	75 0d                	jne    801298 <strtol+0x78>
		s += 2, base = 16;
  80128b:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80128f:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801296:	eb 28                	jmp    8012c0 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801298:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80129c:	75 15                	jne    8012b3 <strtol+0x93>
  80129e:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a1:	8a 00                	mov    (%eax),%al
  8012a3:	3c 30                	cmp    $0x30,%al
  8012a5:	75 0c                	jne    8012b3 <strtol+0x93>
		s++, base = 8;
  8012a7:	ff 45 08             	incl   0x8(%ebp)
  8012aa:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8012b1:	eb 0d                	jmp    8012c0 <strtol+0xa0>
	else if (base == 0)
  8012b3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012b7:	75 07                	jne    8012c0 <strtol+0xa0>
		base = 10;
  8012b9:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8012c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c3:	8a 00                	mov    (%eax),%al
  8012c5:	3c 2f                	cmp    $0x2f,%al
  8012c7:	7e 19                	jle    8012e2 <strtol+0xc2>
  8012c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cc:	8a 00                	mov    (%eax),%al
  8012ce:	3c 39                	cmp    $0x39,%al
  8012d0:	7f 10                	jg     8012e2 <strtol+0xc2>
			dig = *s - '0';
  8012d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d5:	8a 00                	mov    (%eax),%al
  8012d7:	0f be c0             	movsbl %al,%eax
  8012da:	83 e8 30             	sub    $0x30,%eax
  8012dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012e0:	eb 42                	jmp    801324 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e5:	8a 00                	mov    (%eax),%al
  8012e7:	3c 60                	cmp    $0x60,%al
  8012e9:	7e 19                	jle    801304 <strtol+0xe4>
  8012eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ee:	8a 00                	mov    (%eax),%al
  8012f0:	3c 7a                	cmp    $0x7a,%al
  8012f2:	7f 10                	jg     801304 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f7:	8a 00                	mov    (%eax),%al
  8012f9:	0f be c0             	movsbl %al,%eax
  8012fc:	83 e8 57             	sub    $0x57,%eax
  8012ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801302:	eb 20                	jmp    801324 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801304:	8b 45 08             	mov    0x8(%ebp),%eax
  801307:	8a 00                	mov    (%eax),%al
  801309:	3c 40                	cmp    $0x40,%al
  80130b:	7e 39                	jle    801346 <strtol+0x126>
  80130d:	8b 45 08             	mov    0x8(%ebp),%eax
  801310:	8a 00                	mov    (%eax),%al
  801312:	3c 5a                	cmp    $0x5a,%al
  801314:	7f 30                	jg     801346 <strtol+0x126>
			dig = *s - 'A' + 10;
  801316:	8b 45 08             	mov    0x8(%ebp),%eax
  801319:	8a 00                	mov    (%eax),%al
  80131b:	0f be c0             	movsbl %al,%eax
  80131e:	83 e8 37             	sub    $0x37,%eax
  801321:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801324:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801327:	3b 45 10             	cmp    0x10(%ebp),%eax
  80132a:	7d 19                	jge    801345 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80132c:	ff 45 08             	incl   0x8(%ebp)
  80132f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801332:	0f af 45 10          	imul   0x10(%ebp),%eax
  801336:	89 c2                	mov    %eax,%edx
  801338:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80133b:	01 d0                	add    %edx,%eax
  80133d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801340:	e9 7b ff ff ff       	jmp    8012c0 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801345:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801346:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80134a:	74 08                	je     801354 <strtol+0x134>
		*endptr = (char *) s;
  80134c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134f:	8b 55 08             	mov    0x8(%ebp),%edx
  801352:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801354:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801358:	74 07                	je     801361 <strtol+0x141>
  80135a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80135d:	f7 d8                	neg    %eax
  80135f:	eb 03                	jmp    801364 <strtol+0x144>
  801361:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801364:	c9                   	leave  
  801365:	c3                   	ret    

00801366 <ltostr>:

void
ltostr(long value, char *str)
{
  801366:	55                   	push   %ebp
  801367:	89 e5                	mov    %esp,%ebp
  801369:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80136c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801373:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80137a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80137e:	79 13                	jns    801393 <ltostr+0x2d>
	{
		neg = 1;
  801380:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801387:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138a:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80138d:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801390:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801393:	8b 45 08             	mov    0x8(%ebp),%eax
  801396:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80139b:	99                   	cltd   
  80139c:	f7 f9                	idiv   %ecx
  80139e:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8013a1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013a4:	8d 50 01             	lea    0x1(%eax),%edx
  8013a7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8013aa:	89 c2                	mov    %eax,%edx
  8013ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013af:	01 d0                	add    %edx,%eax
  8013b1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013b4:	83 c2 30             	add    $0x30,%edx
  8013b7:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8013b9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8013bc:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8013c1:	f7 e9                	imul   %ecx
  8013c3:	c1 fa 02             	sar    $0x2,%edx
  8013c6:	89 c8                	mov    %ecx,%eax
  8013c8:	c1 f8 1f             	sar    $0x1f,%eax
  8013cb:	29 c2                	sub    %eax,%edx
  8013cd:	89 d0                	mov    %edx,%eax
  8013cf:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8013d2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013d6:	75 bb                	jne    801393 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8013d8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8013df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e2:	48                   	dec    %eax
  8013e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8013e6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013ea:	74 3d                	je     801429 <ltostr+0xc3>
		start = 1 ;
  8013ec:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013f3:	eb 34                	jmp    801429 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013f5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013fb:	01 d0                	add    %edx,%eax
  8013fd:	8a 00                	mov    (%eax),%al
  8013ff:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801402:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801405:	8b 45 0c             	mov    0xc(%ebp),%eax
  801408:	01 c2                	add    %eax,%edx
  80140a:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80140d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801410:	01 c8                	add    %ecx,%eax
  801412:	8a 00                	mov    (%eax),%al
  801414:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801416:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801419:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141c:	01 c2                	add    %eax,%edx
  80141e:	8a 45 eb             	mov    -0x15(%ebp),%al
  801421:	88 02                	mov    %al,(%edx)
		start++ ;
  801423:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801426:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801429:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80142c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80142f:	7c c4                	jl     8013f5 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801431:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801434:	8b 45 0c             	mov    0xc(%ebp),%eax
  801437:	01 d0                	add    %edx,%eax
  801439:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80143c:	90                   	nop
  80143d:	c9                   	leave  
  80143e:	c3                   	ret    

0080143f <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80143f:	55                   	push   %ebp
  801440:	89 e5                	mov    %esp,%ebp
  801442:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801445:	ff 75 08             	pushl  0x8(%ebp)
  801448:	e8 c4 f9 ff ff       	call   800e11 <strlen>
  80144d:	83 c4 04             	add    $0x4,%esp
  801450:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801453:	ff 75 0c             	pushl  0xc(%ebp)
  801456:	e8 b6 f9 ff ff       	call   800e11 <strlen>
  80145b:	83 c4 04             	add    $0x4,%esp
  80145e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801461:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801468:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80146f:	eb 17                	jmp    801488 <strcconcat+0x49>
		final[s] = str1[s] ;
  801471:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801474:	8b 45 10             	mov    0x10(%ebp),%eax
  801477:	01 c2                	add    %eax,%edx
  801479:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80147c:	8b 45 08             	mov    0x8(%ebp),%eax
  80147f:	01 c8                	add    %ecx,%eax
  801481:	8a 00                	mov    (%eax),%al
  801483:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801485:	ff 45 fc             	incl   -0x4(%ebp)
  801488:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80148b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80148e:	7c e1                	jl     801471 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801490:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801497:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80149e:	eb 1f                	jmp    8014bf <strcconcat+0x80>
		final[s++] = str2[i] ;
  8014a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014a3:	8d 50 01             	lea    0x1(%eax),%edx
  8014a6:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8014a9:	89 c2                	mov    %eax,%edx
  8014ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ae:	01 c2                	add    %eax,%edx
  8014b0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b6:	01 c8                	add    %ecx,%eax
  8014b8:	8a 00                	mov    (%eax),%al
  8014ba:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8014bc:	ff 45 f8             	incl   -0x8(%ebp)
  8014bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014c2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014c5:	7c d9                	jl     8014a0 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8014c7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8014cd:	01 d0                	add    %edx,%eax
  8014cf:	c6 00 00             	movb   $0x0,(%eax)
}
  8014d2:	90                   	nop
  8014d3:	c9                   	leave  
  8014d4:	c3                   	ret    

008014d5 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8014d5:	55                   	push   %ebp
  8014d6:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8014d8:	8b 45 14             	mov    0x14(%ebp),%eax
  8014db:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8014e1:	8b 45 14             	mov    0x14(%ebp),%eax
  8014e4:	8b 00                	mov    (%eax),%eax
  8014e6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014ed:	8b 45 10             	mov    0x10(%ebp),%eax
  8014f0:	01 d0                	add    %edx,%eax
  8014f2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014f8:	eb 0c                	jmp    801506 <strsplit+0x31>
			*string++ = 0;
  8014fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fd:	8d 50 01             	lea    0x1(%eax),%edx
  801500:	89 55 08             	mov    %edx,0x8(%ebp)
  801503:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801506:	8b 45 08             	mov    0x8(%ebp),%eax
  801509:	8a 00                	mov    (%eax),%al
  80150b:	84 c0                	test   %al,%al
  80150d:	74 18                	je     801527 <strsplit+0x52>
  80150f:	8b 45 08             	mov    0x8(%ebp),%eax
  801512:	8a 00                	mov    (%eax),%al
  801514:	0f be c0             	movsbl %al,%eax
  801517:	50                   	push   %eax
  801518:	ff 75 0c             	pushl  0xc(%ebp)
  80151b:	e8 83 fa ff ff       	call   800fa3 <strchr>
  801520:	83 c4 08             	add    $0x8,%esp
  801523:	85 c0                	test   %eax,%eax
  801525:	75 d3                	jne    8014fa <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801527:	8b 45 08             	mov    0x8(%ebp),%eax
  80152a:	8a 00                	mov    (%eax),%al
  80152c:	84 c0                	test   %al,%al
  80152e:	74 5a                	je     80158a <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801530:	8b 45 14             	mov    0x14(%ebp),%eax
  801533:	8b 00                	mov    (%eax),%eax
  801535:	83 f8 0f             	cmp    $0xf,%eax
  801538:	75 07                	jne    801541 <strsplit+0x6c>
		{
			return 0;
  80153a:	b8 00 00 00 00       	mov    $0x0,%eax
  80153f:	eb 66                	jmp    8015a7 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801541:	8b 45 14             	mov    0x14(%ebp),%eax
  801544:	8b 00                	mov    (%eax),%eax
  801546:	8d 48 01             	lea    0x1(%eax),%ecx
  801549:	8b 55 14             	mov    0x14(%ebp),%edx
  80154c:	89 0a                	mov    %ecx,(%edx)
  80154e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801555:	8b 45 10             	mov    0x10(%ebp),%eax
  801558:	01 c2                	add    %eax,%edx
  80155a:	8b 45 08             	mov    0x8(%ebp),%eax
  80155d:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80155f:	eb 03                	jmp    801564 <strsplit+0x8f>
			string++;
  801561:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801564:	8b 45 08             	mov    0x8(%ebp),%eax
  801567:	8a 00                	mov    (%eax),%al
  801569:	84 c0                	test   %al,%al
  80156b:	74 8b                	je     8014f8 <strsplit+0x23>
  80156d:	8b 45 08             	mov    0x8(%ebp),%eax
  801570:	8a 00                	mov    (%eax),%al
  801572:	0f be c0             	movsbl %al,%eax
  801575:	50                   	push   %eax
  801576:	ff 75 0c             	pushl  0xc(%ebp)
  801579:	e8 25 fa ff ff       	call   800fa3 <strchr>
  80157e:	83 c4 08             	add    $0x8,%esp
  801581:	85 c0                	test   %eax,%eax
  801583:	74 dc                	je     801561 <strsplit+0x8c>
			string++;
	}
  801585:	e9 6e ff ff ff       	jmp    8014f8 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80158a:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80158b:	8b 45 14             	mov    0x14(%ebp),%eax
  80158e:	8b 00                	mov    (%eax),%eax
  801590:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801597:	8b 45 10             	mov    0x10(%ebp),%eax
  80159a:	01 d0                	add    %edx,%eax
  80159c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8015a2:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8015a7:	c9                   	leave  
  8015a8:	c3                   	ret    

008015a9 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8015a9:	55                   	push   %ebp
  8015aa:	89 e5                	mov    %esp,%ebp
  8015ac:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8015af:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8015b5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015bc:	eb 4a                	jmp    801608 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8015be:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c4:	01 c2                	add    %eax,%edx
  8015c6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015cc:	01 c8                	add    %ecx,%eax
  8015ce:	8a 00                	mov    (%eax),%al
  8015d0:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8015d2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d8:	01 d0                	add    %edx,%eax
  8015da:	8a 00                	mov    (%eax),%al
  8015dc:	3c 40                	cmp    $0x40,%al
  8015de:	7e 25                	jle    801605 <str2lower+0x5c>
  8015e0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015e6:	01 d0                	add    %edx,%eax
  8015e8:	8a 00                	mov    (%eax),%al
  8015ea:	3c 5a                	cmp    $0x5a,%al
  8015ec:	7f 17                	jg     801605 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8015ee:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f4:	01 d0                	add    %edx,%eax
  8015f6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015f9:	8b 55 08             	mov    0x8(%ebp),%edx
  8015fc:	01 ca                	add    %ecx,%edx
  8015fe:	8a 12                	mov    (%edx),%dl
  801600:	83 c2 20             	add    $0x20,%edx
  801603:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801605:	ff 45 fc             	incl   -0x4(%ebp)
  801608:	ff 75 0c             	pushl  0xc(%ebp)
  80160b:	e8 01 f8 ff ff       	call   800e11 <strlen>
  801610:	83 c4 04             	add    $0x4,%esp
  801613:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801616:	7f a6                	jg     8015be <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801618:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80161b:	c9                   	leave  
  80161c:	c3                   	ret    

0080161d <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80161d:	55                   	push   %ebp
  80161e:	89 e5                	mov    %esp,%ebp
  801620:	57                   	push   %edi
  801621:	56                   	push   %esi
  801622:	53                   	push   %ebx
  801623:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801626:	8b 45 08             	mov    0x8(%ebp),%eax
  801629:	8b 55 0c             	mov    0xc(%ebp),%edx
  80162c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80162f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801632:	8b 7d 18             	mov    0x18(%ebp),%edi
  801635:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801638:	cd 30                	int    $0x30
  80163a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80163d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801640:	83 c4 10             	add    $0x10,%esp
  801643:	5b                   	pop    %ebx
  801644:	5e                   	pop    %esi
  801645:	5f                   	pop    %edi
  801646:	5d                   	pop    %ebp
  801647:	c3                   	ret    

00801648 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801648:	55                   	push   %ebp
  801649:	89 e5                	mov    %esp,%ebp
  80164b:	83 ec 04             	sub    $0x4,%esp
  80164e:	8b 45 10             	mov    0x10(%ebp),%eax
  801651:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801654:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801657:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80165b:	8b 45 08             	mov    0x8(%ebp),%eax
  80165e:	6a 00                	push   $0x0
  801660:	51                   	push   %ecx
  801661:	52                   	push   %edx
  801662:	ff 75 0c             	pushl  0xc(%ebp)
  801665:	50                   	push   %eax
  801666:	6a 00                	push   $0x0
  801668:	e8 b0 ff ff ff       	call   80161d <syscall>
  80166d:	83 c4 18             	add    $0x18,%esp
}
  801670:	90                   	nop
  801671:	c9                   	leave  
  801672:	c3                   	ret    

00801673 <sys_cgetc>:

int
sys_cgetc(void)
{
  801673:	55                   	push   %ebp
  801674:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801676:	6a 00                	push   $0x0
  801678:	6a 00                	push   $0x0
  80167a:	6a 00                	push   $0x0
  80167c:	6a 00                	push   $0x0
  80167e:	6a 00                	push   $0x0
  801680:	6a 02                	push   $0x2
  801682:	e8 96 ff ff ff       	call   80161d <syscall>
  801687:	83 c4 18             	add    $0x18,%esp
}
  80168a:	c9                   	leave  
  80168b:	c3                   	ret    

0080168c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80168c:	55                   	push   %ebp
  80168d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80168f:	6a 00                	push   $0x0
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	6a 00                	push   $0x0
  801697:	6a 00                	push   $0x0
  801699:	6a 03                	push   $0x3
  80169b:	e8 7d ff ff ff       	call   80161d <syscall>
  8016a0:	83 c4 18             	add    $0x18,%esp
}
  8016a3:	90                   	nop
  8016a4:	c9                   	leave  
  8016a5:	c3                   	ret    

008016a6 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8016a6:	55                   	push   %ebp
  8016a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	6a 00                	push   $0x0
  8016b1:	6a 00                	push   $0x0
  8016b3:	6a 04                	push   $0x4
  8016b5:	e8 63 ff ff ff       	call   80161d <syscall>
  8016ba:	83 c4 18             	add    $0x18,%esp
}
  8016bd:	90                   	nop
  8016be:	c9                   	leave  
  8016bf:	c3                   	ret    

008016c0 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8016c0:	55                   	push   %ebp
  8016c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8016c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c9:	6a 00                	push   $0x0
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 00                	push   $0x0
  8016cf:	52                   	push   %edx
  8016d0:	50                   	push   %eax
  8016d1:	6a 08                	push   $0x8
  8016d3:	e8 45 ff ff ff       	call   80161d <syscall>
  8016d8:	83 c4 18             	add    $0x18,%esp
}
  8016db:	c9                   	leave  
  8016dc:	c3                   	ret    

008016dd <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8016dd:	55                   	push   %ebp
  8016de:	89 e5                	mov    %esp,%ebp
  8016e0:	56                   	push   %esi
  8016e1:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8016e2:	8b 75 18             	mov    0x18(%ebp),%esi
  8016e5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016e8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f1:	56                   	push   %esi
  8016f2:	53                   	push   %ebx
  8016f3:	51                   	push   %ecx
  8016f4:	52                   	push   %edx
  8016f5:	50                   	push   %eax
  8016f6:	6a 09                	push   $0x9
  8016f8:	e8 20 ff ff ff       	call   80161d <syscall>
  8016fd:	83 c4 18             	add    $0x18,%esp
}
  801700:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801703:	5b                   	pop    %ebx
  801704:	5e                   	pop    %esi
  801705:	5d                   	pop    %ebp
  801706:	c3                   	ret    

00801707 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801707:	55                   	push   %ebp
  801708:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80170a:	6a 00                	push   $0x0
  80170c:	6a 00                	push   $0x0
  80170e:	6a 00                	push   $0x0
  801710:	6a 00                	push   $0x0
  801712:	ff 75 08             	pushl  0x8(%ebp)
  801715:	6a 0a                	push   $0xa
  801717:	e8 01 ff ff ff       	call   80161d <syscall>
  80171c:	83 c4 18             	add    $0x18,%esp
}
  80171f:	c9                   	leave  
  801720:	c3                   	ret    

00801721 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801721:	55                   	push   %ebp
  801722:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801724:	6a 00                	push   $0x0
  801726:	6a 00                	push   $0x0
  801728:	6a 00                	push   $0x0
  80172a:	ff 75 0c             	pushl  0xc(%ebp)
  80172d:	ff 75 08             	pushl  0x8(%ebp)
  801730:	6a 0b                	push   $0xb
  801732:	e8 e6 fe ff ff       	call   80161d <syscall>
  801737:	83 c4 18             	add    $0x18,%esp
}
  80173a:	c9                   	leave  
  80173b:	c3                   	ret    

0080173c <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80173c:	55                   	push   %ebp
  80173d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80173f:	6a 00                	push   $0x0
  801741:	6a 00                	push   $0x0
  801743:	6a 00                	push   $0x0
  801745:	6a 00                	push   $0x0
  801747:	6a 00                	push   $0x0
  801749:	6a 0c                	push   $0xc
  80174b:	e8 cd fe ff ff       	call   80161d <syscall>
  801750:	83 c4 18             	add    $0x18,%esp
}
  801753:	c9                   	leave  
  801754:	c3                   	ret    

00801755 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801755:	55                   	push   %ebp
  801756:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801758:	6a 00                	push   $0x0
  80175a:	6a 00                	push   $0x0
  80175c:	6a 00                	push   $0x0
  80175e:	6a 00                	push   $0x0
  801760:	6a 00                	push   $0x0
  801762:	6a 0d                	push   $0xd
  801764:	e8 b4 fe ff ff       	call   80161d <syscall>
  801769:	83 c4 18             	add    $0x18,%esp
}
  80176c:	c9                   	leave  
  80176d:	c3                   	ret    

0080176e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80176e:	55                   	push   %ebp
  80176f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801771:	6a 00                	push   $0x0
  801773:	6a 00                	push   $0x0
  801775:	6a 00                	push   $0x0
  801777:	6a 00                	push   $0x0
  801779:	6a 00                	push   $0x0
  80177b:	6a 0e                	push   $0xe
  80177d:	e8 9b fe ff ff       	call   80161d <syscall>
  801782:	83 c4 18             	add    $0x18,%esp
}
  801785:	c9                   	leave  
  801786:	c3                   	ret    

00801787 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801787:	55                   	push   %ebp
  801788:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80178a:	6a 00                	push   $0x0
  80178c:	6a 00                	push   $0x0
  80178e:	6a 00                	push   $0x0
  801790:	6a 00                	push   $0x0
  801792:	6a 00                	push   $0x0
  801794:	6a 0f                	push   $0xf
  801796:	e8 82 fe ff ff       	call   80161d <syscall>
  80179b:	83 c4 18             	add    $0x18,%esp
}
  80179e:	c9                   	leave  
  80179f:	c3                   	ret    

008017a0 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8017a0:	55                   	push   %ebp
  8017a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 00                	push   $0x0
  8017ab:	ff 75 08             	pushl  0x8(%ebp)
  8017ae:	6a 10                	push   $0x10
  8017b0:	e8 68 fe ff ff       	call   80161d <syscall>
  8017b5:	83 c4 18             	add    $0x18,%esp
}
  8017b8:	c9                   	leave  
  8017b9:	c3                   	ret    

008017ba <sys_scarce_memory>:

void sys_scarce_memory()
{
  8017ba:	55                   	push   %ebp
  8017bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8017bd:	6a 00                	push   $0x0
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 11                	push   $0x11
  8017c9:	e8 4f fe ff ff       	call   80161d <syscall>
  8017ce:	83 c4 18             	add    $0x18,%esp
}
  8017d1:	90                   	nop
  8017d2:	c9                   	leave  
  8017d3:	c3                   	ret    

008017d4 <sys_cputc>:

void
sys_cputc(const char c)
{
  8017d4:	55                   	push   %ebp
  8017d5:	89 e5                	mov    %esp,%ebp
  8017d7:	83 ec 04             	sub    $0x4,%esp
  8017da:	8b 45 08             	mov    0x8(%ebp),%eax
  8017dd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8017e0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8017e4:	6a 00                	push   $0x0
  8017e6:	6a 00                	push   $0x0
  8017e8:	6a 00                	push   $0x0
  8017ea:	6a 00                	push   $0x0
  8017ec:	50                   	push   %eax
  8017ed:	6a 01                	push   $0x1
  8017ef:	e8 29 fe ff ff       	call   80161d <syscall>
  8017f4:	83 c4 18             	add    $0x18,%esp
}
  8017f7:	90                   	nop
  8017f8:	c9                   	leave  
  8017f9:	c3                   	ret    

008017fa <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8017fa:	55                   	push   %ebp
  8017fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8017fd:	6a 00                	push   $0x0
  8017ff:	6a 00                	push   $0x0
  801801:	6a 00                	push   $0x0
  801803:	6a 00                	push   $0x0
  801805:	6a 00                	push   $0x0
  801807:	6a 14                	push   $0x14
  801809:	e8 0f fe ff ff       	call   80161d <syscall>
  80180e:	83 c4 18             	add    $0x18,%esp
}
  801811:	90                   	nop
  801812:	c9                   	leave  
  801813:	c3                   	ret    

00801814 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801814:	55                   	push   %ebp
  801815:	89 e5                	mov    %esp,%ebp
  801817:	83 ec 04             	sub    $0x4,%esp
  80181a:	8b 45 10             	mov    0x10(%ebp),%eax
  80181d:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801820:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801823:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801827:	8b 45 08             	mov    0x8(%ebp),%eax
  80182a:	6a 00                	push   $0x0
  80182c:	51                   	push   %ecx
  80182d:	52                   	push   %edx
  80182e:	ff 75 0c             	pushl  0xc(%ebp)
  801831:	50                   	push   %eax
  801832:	6a 15                	push   $0x15
  801834:	e8 e4 fd ff ff       	call   80161d <syscall>
  801839:	83 c4 18             	add    $0x18,%esp
}
  80183c:	c9                   	leave  
  80183d:	c3                   	ret    

0080183e <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80183e:	55                   	push   %ebp
  80183f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801841:	8b 55 10             	mov    0x10(%ebp),%edx
  801844:	8b 45 0c             	mov    0xc(%ebp),%eax
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	52                   	push   %edx
  80184c:	50                   	push   %eax
  80184d:	ff 75 08             	pushl  0x8(%ebp)
  801850:	6a 16                	push   $0x16
  801852:	e8 c6 fd ff ff       	call   80161d <syscall>
  801857:	83 c4 18             	add    $0x18,%esp
}
  80185a:	c9                   	leave  
  80185b:	c3                   	ret    

0080185c <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80185c:	55                   	push   %ebp
  80185d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80185f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801862:	8b 45 08             	mov    0x8(%ebp),%eax
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	52                   	push   %edx
  80186c:	50                   	push   %eax
  80186d:	6a 17                	push   $0x17
  80186f:	e8 a9 fd ff ff       	call   80161d <syscall>
  801874:	83 c4 18             	add    $0x18,%esp
}
  801877:	c9                   	leave  
  801878:	c3                   	ret    

00801879 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801879:	55                   	push   %ebp
  80187a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80187c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80187f:	8b 45 08             	mov    0x8(%ebp),%eax
  801882:	6a 00                	push   $0x0
  801884:	6a 00                	push   $0x0
  801886:	6a 00                	push   $0x0
  801888:	52                   	push   %edx
  801889:	50                   	push   %eax
  80188a:	6a 18                	push   $0x18
  80188c:	e8 8c fd ff ff       	call   80161d <syscall>
  801891:	83 c4 18             	add    $0x18,%esp
}
  801894:	c9                   	leave  
  801895:	c3                   	ret    

00801896 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801896:	55                   	push   %ebp
  801897:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801899:	8b 45 08             	mov    0x8(%ebp),%eax
  80189c:	6a 00                	push   $0x0
  80189e:	ff 75 14             	pushl  0x14(%ebp)
  8018a1:	ff 75 10             	pushl  0x10(%ebp)
  8018a4:	ff 75 0c             	pushl  0xc(%ebp)
  8018a7:	50                   	push   %eax
  8018a8:	6a 19                	push   $0x19
  8018aa:	e8 6e fd ff ff       	call   80161d <syscall>
  8018af:	83 c4 18             	add    $0x18,%esp
}
  8018b2:	c9                   	leave  
  8018b3:	c3                   	ret    

008018b4 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8018b4:	55                   	push   %ebp
  8018b5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8018b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ba:	6a 00                	push   $0x0
  8018bc:	6a 00                	push   $0x0
  8018be:	6a 00                	push   $0x0
  8018c0:	6a 00                	push   $0x0
  8018c2:	50                   	push   %eax
  8018c3:	6a 1a                	push   $0x1a
  8018c5:	e8 53 fd ff ff       	call   80161d <syscall>
  8018ca:	83 c4 18             	add    $0x18,%esp
}
  8018cd:	90                   	nop
  8018ce:	c9                   	leave  
  8018cf:	c3                   	ret    

008018d0 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8018d0:	55                   	push   %ebp
  8018d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8018d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d6:	6a 00                	push   $0x0
  8018d8:	6a 00                	push   $0x0
  8018da:	6a 00                	push   $0x0
  8018dc:	6a 00                	push   $0x0
  8018de:	50                   	push   %eax
  8018df:	6a 1b                	push   $0x1b
  8018e1:	e8 37 fd ff ff       	call   80161d <syscall>
  8018e6:	83 c4 18             	add    $0x18,%esp
}
  8018e9:	c9                   	leave  
  8018ea:	c3                   	ret    

008018eb <sys_getenvid>:

int32 sys_getenvid(void)
{
  8018eb:	55                   	push   %ebp
  8018ec:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8018ee:	6a 00                	push   $0x0
  8018f0:	6a 00                	push   $0x0
  8018f2:	6a 00                	push   $0x0
  8018f4:	6a 00                	push   $0x0
  8018f6:	6a 00                	push   $0x0
  8018f8:	6a 05                	push   $0x5
  8018fa:	e8 1e fd ff ff       	call   80161d <syscall>
  8018ff:	83 c4 18             	add    $0x18,%esp
}
  801902:	c9                   	leave  
  801903:	c3                   	ret    

00801904 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801904:	55                   	push   %ebp
  801905:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801907:	6a 00                	push   $0x0
  801909:	6a 00                	push   $0x0
  80190b:	6a 00                	push   $0x0
  80190d:	6a 00                	push   $0x0
  80190f:	6a 00                	push   $0x0
  801911:	6a 06                	push   $0x6
  801913:	e8 05 fd ff ff       	call   80161d <syscall>
  801918:	83 c4 18             	add    $0x18,%esp
}
  80191b:	c9                   	leave  
  80191c:	c3                   	ret    

0080191d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80191d:	55                   	push   %ebp
  80191e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801920:	6a 00                	push   $0x0
  801922:	6a 00                	push   $0x0
  801924:	6a 00                	push   $0x0
  801926:	6a 00                	push   $0x0
  801928:	6a 00                	push   $0x0
  80192a:	6a 07                	push   $0x7
  80192c:	e8 ec fc ff ff       	call   80161d <syscall>
  801931:	83 c4 18             	add    $0x18,%esp
}
  801934:	c9                   	leave  
  801935:	c3                   	ret    

00801936 <sys_exit_env>:


void sys_exit_env(void)
{
  801936:	55                   	push   %ebp
  801937:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801939:	6a 00                	push   $0x0
  80193b:	6a 00                	push   $0x0
  80193d:	6a 00                	push   $0x0
  80193f:	6a 00                	push   $0x0
  801941:	6a 00                	push   $0x0
  801943:	6a 1c                	push   $0x1c
  801945:	e8 d3 fc ff ff       	call   80161d <syscall>
  80194a:	83 c4 18             	add    $0x18,%esp
}
  80194d:	90                   	nop
  80194e:	c9                   	leave  
  80194f:	c3                   	ret    

00801950 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801950:	55                   	push   %ebp
  801951:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801953:	6a 00                	push   $0x0
  801955:	6a 00                	push   $0x0
  801957:	ff 75 10             	pushl  0x10(%ebp)
  80195a:	ff 75 0c             	pushl  0xc(%ebp)
  80195d:	ff 75 08             	pushl  0x8(%ebp)
  801960:	6a 13                	push   $0x13
  801962:	e8 b6 fc ff ff       	call   80161d <syscall>
  801967:	83 c4 18             	add    $0x18,%esp
	return ;
  80196a:	90                   	nop
}
  80196b:	c9                   	leave  
  80196c:	c3                   	ret    

0080196d <sys_rcr2>:
uint32 sys_rcr2()
{
  80196d:	55                   	push   %ebp
  80196e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801970:	6a 00                	push   $0x0
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	6a 00                	push   $0x0
  801978:	6a 00                	push   $0x0
  80197a:	6a 1e                	push   $0x1e
  80197c:	e8 9c fc ff ff       	call   80161d <syscall>
  801981:	83 c4 18             	add    $0x18,%esp
}
  801984:	c9                   	leave  
  801985:	c3                   	ret    

00801986 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801986:	55                   	push   %ebp
  801987:	89 e5                	mov    %esp,%ebp
  801989:	83 ec 04             	sub    $0x4,%esp
  80198c:	8b 45 08             	mov    0x8(%ebp),%eax
  80198f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801992:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801996:	6a 00                	push   $0x0
  801998:	6a 00                	push   $0x0
  80199a:	6a 00                	push   $0x0
  80199c:	6a 00                	push   $0x0
  80199e:	50                   	push   %eax
  80199f:	6a 1f                	push   $0x1f
  8019a1:	e8 77 fc ff ff       	call   80161d <syscall>
  8019a6:	83 c4 18             	add    $0x18,%esp
	return ;
  8019a9:	90                   	nop
}
  8019aa:	c9                   	leave  
  8019ab:	c3                   	ret    

008019ac <rsttst>:
void rsttst()
{
  8019ac:	55                   	push   %ebp
  8019ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8019af:	6a 00                	push   $0x0
  8019b1:	6a 00                	push   $0x0
  8019b3:	6a 00                	push   $0x0
  8019b5:	6a 00                	push   $0x0
  8019b7:	6a 00                	push   $0x0
  8019b9:	6a 21                	push   $0x21
  8019bb:	e8 5d fc ff ff       	call   80161d <syscall>
  8019c0:	83 c4 18             	add    $0x18,%esp
	return ;
  8019c3:	90                   	nop
}
  8019c4:	c9                   	leave  
  8019c5:	c3                   	ret    

008019c6 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8019c6:	55                   	push   %ebp
  8019c7:	89 e5                	mov    %esp,%ebp
  8019c9:	83 ec 04             	sub    $0x4,%esp
  8019cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8019cf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8019d2:	8b 55 18             	mov    0x18(%ebp),%edx
  8019d5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8019d9:	52                   	push   %edx
  8019da:	50                   	push   %eax
  8019db:	ff 75 10             	pushl  0x10(%ebp)
  8019de:	ff 75 0c             	pushl  0xc(%ebp)
  8019e1:	ff 75 08             	pushl  0x8(%ebp)
  8019e4:	6a 20                	push   $0x20
  8019e6:	e8 32 fc ff ff       	call   80161d <syscall>
  8019eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ee:	90                   	nop
}
  8019ef:	c9                   	leave  
  8019f0:	c3                   	ret    

008019f1 <chktst>:
void chktst(uint32 n)
{
  8019f1:	55                   	push   %ebp
  8019f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8019f4:	6a 00                	push   $0x0
  8019f6:	6a 00                	push   $0x0
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	ff 75 08             	pushl  0x8(%ebp)
  8019ff:	6a 22                	push   $0x22
  801a01:	e8 17 fc ff ff       	call   80161d <syscall>
  801a06:	83 c4 18             	add    $0x18,%esp
	return ;
  801a09:	90                   	nop
}
  801a0a:	c9                   	leave  
  801a0b:	c3                   	ret    

00801a0c <inctst>:

void inctst()
{
  801a0c:	55                   	push   %ebp
  801a0d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801a0f:	6a 00                	push   $0x0
  801a11:	6a 00                	push   $0x0
  801a13:	6a 00                	push   $0x0
  801a15:	6a 00                	push   $0x0
  801a17:	6a 00                	push   $0x0
  801a19:	6a 23                	push   $0x23
  801a1b:	e8 fd fb ff ff       	call   80161d <syscall>
  801a20:	83 c4 18             	add    $0x18,%esp
	return ;
  801a23:	90                   	nop
}
  801a24:	c9                   	leave  
  801a25:	c3                   	ret    

00801a26 <gettst>:
uint32 gettst()
{
  801a26:	55                   	push   %ebp
  801a27:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801a29:	6a 00                	push   $0x0
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	6a 24                	push   $0x24
  801a35:	e8 e3 fb ff ff       	call   80161d <syscall>
  801a3a:	83 c4 18             	add    $0x18,%esp
}
  801a3d:	c9                   	leave  
  801a3e:	c3                   	ret    

00801a3f <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801a3f:	55                   	push   %ebp
  801a40:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801a42:	6a 00                	push   $0x0
  801a44:	6a 00                	push   $0x0
  801a46:	6a 00                	push   $0x0
  801a48:	6a 00                	push   $0x0
  801a4a:	6a 00                	push   $0x0
  801a4c:	6a 25                	push   $0x25
  801a4e:	e8 ca fb ff ff       	call   80161d <syscall>
  801a53:	83 c4 18             	add    $0x18,%esp
  801a56:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801a5b:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801a60:	c9                   	leave  
  801a61:	c3                   	ret    

00801a62 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801a62:	55                   	push   %ebp
  801a63:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801a65:	8b 45 08             	mov    0x8(%ebp),%eax
  801a68:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801a6d:	6a 00                	push   $0x0
  801a6f:	6a 00                	push   $0x0
  801a71:	6a 00                	push   $0x0
  801a73:	6a 00                	push   $0x0
  801a75:	ff 75 08             	pushl  0x8(%ebp)
  801a78:	6a 26                	push   $0x26
  801a7a:	e8 9e fb ff ff       	call   80161d <syscall>
  801a7f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a82:	90                   	nop
}
  801a83:	c9                   	leave  
  801a84:	c3                   	ret    

00801a85 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801a85:	55                   	push   %ebp
  801a86:	89 e5                	mov    %esp,%ebp
  801a88:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801a89:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801a8c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a92:	8b 45 08             	mov    0x8(%ebp),%eax
  801a95:	6a 00                	push   $0x0
  801a97:	53                   	push   %ebx
  801a98:	51                   	push   %ecx
  801a99:	52                   	push   %edx
  801a9a:	50                   	push   %eax
  801a9b:	6a 27                	push   $0x27
  801a9d:	e8 7b fb ff ff       	call   80161d <syscall>
  801aa2:	83 c4 18             	add    $0x18,%esp
}
  801aa5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801aa8:	c9                   	leave  
  801aa9:	c3                   	ret    

00801aaa <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801aaa:	55                   	push   %ebp
  801aab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801aad:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ab0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab3:	6a 00                	push   $0x0
  801ab5:	6a 00                	push   $0x0
  801ab7:	6a 00                	push   $0x0
  801ab9:	52                   	push   %edx
  801aba:	50                   	push   %eax
  801abb:	6a 28                	push   $0x28
  801abd:	e8 5b fb ff ff       	call   80161d <syscall>
  801ac2:	83 c4 18             	add    $0x18,%esp
}
  801ac5:	c9                   	leave  
  801ac6:	c3                   	ret    

00801ac7 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801ac7:	55                   	push   %ebp
  801ac8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801aca:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801acd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad3:	6a 00                	push   $0x0
  801ad5:	51                   	push   %ecx
  801ad6:	ff 75 10             	pushl  0x10(%ebp)
  801ad9:	52                   	push   %edx
  801ada:	50                   	push   %eax
  801adb:	6a 29                	push   $0x29
  801add:	e8 3b fb ff ff       	call   80161d <syscall>
  801ae2:	83 c4 18             	add    $0x18,%esp
}
  801ae5:	c9                   	leave  
  801ae6:	c3                   	ret    

00801ae7 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801ae7:	55                   	push   %ebp
  801ae8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801aea:	6a 00                	push   $0x0
  801aec:	6a 00                	push   $0x0
  801aee:	ff 75 10             	pushl  0x10(%ebp)
  801af1:	ff 75 0c             	pushl  0xc(%ebp)
  801af4:	ff 75 08             	pushl  0x8(%ebp)
  801af7:	6a 12                	push   $0x12
  801af9:	e8 1f fb ff ff       	call   80161d <syscall>
  801afe:	83 c4 18             	add    $0x18,%esp
	return ;
  801b01:	90                   	nop
}
  801b02:	c9                   	leave  
  801b03:	c3                   	ret    

00801b04 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b04:	55                   	push   %ebp
  801b05:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b07:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b0a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0d:	6a 00                	push   $0x0
  801b0f:	6a 00                	push   $0x0
  801b11:	6a 00                	push   $0x0
  801b13:	52                   	push   %edx
  801b14:	50                   	push   %eax
  801b15:	6a 2a                	push   $0x2a
  801b17:	e8 01 fb ff ff       	call   80161d <syscall>
  801b1c:	83 c4 18             	add    $0x18,%esp
	return;
  801b1f:	90                   	nop
}
  801b20:	c9                   	leave  
  801b21:	c3                   	ret    

00801b22 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801b22:	55                   	push   %ebp
  801b23:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801b25:	6a 00                	push   $0x0
  801b27:	6a 00                	push   $0x0
  801b29:	6a 00                	push   $0x0
  801b2b:	6a 00                	push   $0x0
  801b2d:	6a 00                	push   $0x0
  801b2f:	6a 2b                	push   $0x2b
  801b31:	e8 e7 fa ff ff       	call   80161d <syscall>
  801b36:	83 c4 18             	add    $0x18,%esp
}
  801b39:	c9                   	leave  
  801b3a:	c3                   	ret    

00801b3b <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801b3b:	55                   	push   %ebp
  801b3c:	89 e5                	mov    %esp,%ebp
  801b3e:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801b41:	83 ec 04             	sub    $0x4,%esp
  801b44:	68 68 27 80 00       	push   $0x802768
  801b49:	68 0a 01 00 00       	push   $0x10a
  801b4e:	68 78 27 80 00       	push   $0x802778
  801b53:	e8 12 e9 ff ff       	call   80046a <_panic>

00801b58 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801b58:	55                   	push   %ebp
  801b59:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801b5b:	6a 00                	push   $0x0
  801b5d:	6a 00                	push   $0x0
  801b5f:	6a 00                	push   $0x0
  801b61:	ff 75 0c             	pushl  0xc(%ebp)
  801b64:	ff 75 08             	pushl  0x8(%ebp)
  801b67:	6a 33                	push   $0x33
  801b69:	e8 af fa ff ff       	call   80161d <syscall>
  801b6e:	83 c4 18             	add    $0x18,%esp
	return;
  801b71:	90                   	nop
}
  801b72:	c9                   	leave  
  801b73:	c3                   	ret    

00801b74 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801b74:	55                   	push   %ebp
  801b75:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801b77:	6a 00                	push   $0x0
  801b79:	6a 00                	push   $0x0
  801b7b:	6a 00                	push   $0x0
  801b7d:	ff 75 0c             	pushl  0xc(%ebp)
  801b80:	ff 75 08             	pushl  0x8(%ebp)
  801b83:	6a 34                	push   $0x34
  801b85:	e8 93 fa ff ff       	call   80161d <syscall>
  801b8a:	83 c4 18             	add    $0x18,%esp
	return ;
  801b8d:	90                   	nop
}
  801b8e:	c9                   	leave  
  801b8f:	c3                   	ret    

00801b90 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801b90:	55                   	push   %ebp
  801b91:	89 e5                	mov    %esp,%ebp
  801b93:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801b96:	8b 55 08             	mov    0x8(%ebp),%edx
  801b99:	89 d0                	mov    %edx,%eax
  801b9b:	c1 e0 02             	shl    $0x2,%eax
  801b9e:	01 d0                	add    %edx,%eax
  801ba0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ba7:	01 d0                	add    %edx,%eax
  801ba9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bb0:	01 d0                	add    %edx,%eax
  801bb2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bb9:	01 d0                	add    %edx,%eax
  801bbb:	c1 e0 04             	shl    $0x4,%eax
  801bbe:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801bc1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801bc8:	0f 31                	rdtsc  
  801bca:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801bcd:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801bd0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bd3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801bd6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801bd9:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801bdc:	eb 46                	jmp    801c24 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801bde:	0f 31                	rdtsc  
  801be0:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801be3:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801be6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801be9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801bec:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801bef:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801bf2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801bf5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bf8:	29 c2                	sub    %eax,%edx
  801bfa:	89 d0                	mov    %edx,%eax
  801bfc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801bff:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c02:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c05:	89 d1                	mov    %edx,%ecx
  801c07:	29 c1                	sub    %eax,%ecx
  801c09:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801c0c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c0f:	39 c2                	cmp    %eax,%edx
  801c11:	0f 97 c0             	seta   %al
  801c14:	0f b6 c0             	movzbl %al,%eax
  801c17:	29 c1                	sub    %eax,%ecx
  801c19:	89 c8                	mov    %ecx,%eax
  801c1b:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801c1e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c21:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c24:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c27:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801c2a:	72 b2                	jb     801bde <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801c2c:	90                   	nop
  801c2d:	c9                   	leave  
  801c2e:	c3                   	ret    

00801c2f <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801c2f:	55                   	push   %ebp
  801c30:	89 e5                	mov    %esp,%ebp
  801c32:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801c35:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801c3c:	eb 03                	jmp    801c41 <busy_wait+0x12>
  801c3e:	ff 45 fc             	incl   -0x4(%ebp)
  801c41:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c44:	3b 45 08             	cmp    0x8(%ebp),%eax
  801c47:	72 f5                	jb     801c3e <busy_wait+0xf>
	return i;
  801c49:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801c4c:	c9                   	leave  
  801c4d:	c3                   	ret    
  801c4e:	66 90                	xchg   %ax,%ax

00801c50 <__udivdi3>:
  801c50:	55                   	push   %ebp
  801c51:	57                   	push   %edi
  801c52:	56                   	push   %esi
  801c53:	53                   	push   %ebx
  801c54:	83 ec 1c             	sub    $0x1c,%esp
  801c57:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801c5b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801c5f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c63:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801c67:	89 ca                	mov    %ecx,%edx
  801c69:	89 f8                	mov    %edi,%eax
  801c6b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801c6f:	85 f6                	test   %esi,%esi
  801c71:	75 2d                	jne    801ca0 <__udivdi3+0x50>
  801c73:	39 cf                	cmp    %ecx,%edi
  801c75:	77 65                	ja     801cdc <__udivdi3+0x8c>
  801c77:	89 fd                	mov    %edi,%ebp
  801c79:	85 ff                	test   %edi,%edi
  801c7b:	75 0b                	jne    801c88 <__udivdi3+0x38>
  801c7d:	b8 01 00 00 00       	mov    $0x1,%eax
  801c82:	31 d2                	xor    %edx,%edx
  801c84:	f7 f7                	div    %edi
  801c86:	89 c5                	mov    %eax,%ebp
  801c88:	31 d2                	xor    %edx,%edx
  801c8a:	89 c8                	mov    %ecx,%eax
  801c8c:	f7 f5                	div    %ebp
  801c8e:	89 c1                	mov    %eax,%ecx
  801c90:	89 d8                	mov    %ebx,%eax
  801c92:	f7 f5                	div    %ebp
  801c94:	89 cf                	mov    %ecx,%edi
  801c96:	89 fa                	mov    %edi,%edx
  801c98:	83 c4 1c             	add    $0x1c,%esp
  801c9b:	5b                   	pop    %ebx
  801c9c:	5e                   	pop    %esi
  801c9d:	5f                   	pop    %edi
  801c9e:	5d                   	pop    %ebp
  801c9f:	c3                   	ret    
  801ca0:	39 ce                	cmp    %ecx,%esi
  801ca2:	77 28                	ja     801ccc <__udivdi3+0x7c>
  801ca4:	0f bd fe             	bsr    %esi,%edi
  801ca7:	83 f7 1f             	xor    $0x1f,%edi
  801caa:	75 40                	jne    801cec <__udivdi3+0x9c>
  801cac:	39 ce                	cmp    %ecx,%esi
  801cae:	72 0a                	jb     801cba <__udivdi3+0x6a>
  801cb0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801cb4:	0f 87 9e 00 00 00    	ja     801d58 <__udivdi3+0x108>
  801cba:	b8 01 00 00 00       	mov    $0x1,%eax
  801cbf:	89 fa                	mov    %edi,%edx
  801cc1:	83 c4 1c             	add    $0x1c,%esp
  801cc4:	5b                   	pop    %ebx
  801cc5:	5e                   	pop    %esi
  801cc6:	5f                   	pop    %edi
  801cc7:	5d                   	pop    %ebp
  801cc8:	c3                   	ret    
  801cc9:	8d 76 00             	lea    0x0(%esi),%esi
  801ccc:	31 ff                	xor    %edi,%edi
  801cce:	31 c0                	xor    %eax,%eax
  801cd0:	89 fa                	mov    %edi,%edx
  801cd2:	83 c4 1c             	add    $0x1c,%esp
  801cd5:	5b                   	pop    %ebx
  801cd6:	5e                   	pop    %esi
  801cd7:	5f                   	pop    %edi
  801cd8:	5d                   	pop    %ebp
  801cd9:	c3                   	ret    
  801cda:	66 90                	xchg   %ax,%ax
  801cdc:	89 d8                	mov    %ebx,%eax
  801cde:	f7 f7                	div    %edi
  801ce0:	31 ff                	xor    %edi,%edi
  801ce2:	89 fa                	mov    %edi,%edx
  801ce4:	83 c4 1c             	add    $0x1c,%esp
  801ce7:	5b                   	pop    %ebx
  801ce8:	5e                   	pop    %esi
  801ce9:	5f                   	pop    %edi
  801cea:	5d                   	pop    %ebp
  801ceb:	c3                   	ret    
  801cec:	bd 20 00 00 00       	mov    $0x20,%ebp
  801cf1:	89 eb                	mov    %ebp,%ebx
  801cf3:	29 fb                	sub    %edi,%ebx
  801cf5:	89 f9                	mov    %edi,%ecx
  801cf7:	d3 e6                	shl    %cl,%esi
  801cf9:	89 c5                	mov    %eax,%ebp
  801cfb:	88 d9                	mov    %bl,%cl
  801cfd:	d3 ed                	shr    %cl,%ebp
  801cff:	89 e9                	mov    %ebp,%ecx
  801d01:	09 f1                	or     %esi,%ecx
  801d03:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d07:	89 f9                	mov    %edi,%ecx
  801d09:	d3 e0                	shl    %cl,%eax
  801d0b:	89 c5                	mov    %eax,%ebp
  801d0d:	89 d6                	mov    %edx,%esi
  801d0f:	88 d9                	mov    %bl,%cl
  801d11:	d3 ee                	shr    %cl,%esi
  801d13:	89 f9                	mov    %edi,%ecx
  801d15:	d3 e2                	shl    %cl,%edx
  801d17:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d1b:	88 d9                	mov    %bl,%cl
  801d1d:	d3 e8                	shr    %cl,%eax
  801d1f:	09 c2                	or     %eax,%edx
  801d21:	89 d0                	mov    %edx,%eax
  801d23:	89 f2                	mov    %esi,%edx
  801d25:	f7 74 24 0c          	divl   0xc(%esp)
  801d29:	89 d6                	mov    %edx,%esi
  801d2b:	89 c3                	mov    %eax,%ebx
  801d2d:	f7 e5                	mul    %ebp
  801d2f:	39 d6                	cmp    %edx,%esi
  801d31:	72 19                	jb     801d4c <__udivdi3+0xfc>
  801d33:	74 0b                	je     801d40 <__udivdi3+0xf0>
  801d35:	89 d8                	mov    %ebx,%eax
  801d37:	31 ff                	xor    %edi,%edi
  801d39:	e9 58 ff ff ff       	jmp    801c96 <__udivdi3+0x46>
  801d3e:	66 90                	xchg   %ax,%ax
  801d40:	8b 54 24 08          	mov    0x8(%esp),%edx
  801d44:	89 f9                	mov    %edi,%ecx
  801d46:	d3 e2                	shl    %cl,%edx
  801d48:	39 c2                	cmp    %eax,%edx
  801d4a:	73 e9                	jae    801d35 <__udivdi3+0xe5>
  801d4c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801d4f:	31 ff                	xor    %edi,%edi
  801d51:	e9 40 ff ff ff       	jmp    801c96 <__udivdi3+0x46>
  801d56:	66 90                	xchg   %ax,%ax
  801d58:	31 c0                	xor    %eax,%eax
  801d5a:	e9 37 ff ff ff       	jmp    801c96 <__udivdi3+0x46>
  801d5f:	90                   	nop

00801d60 <__umoddi3>:
  801d60:	55                   	push   %ebp
  801d61:	57                   	push   %edi
  801d62:	56                   	push   %esi
  801d63:	53                   	push   %ebx
  801d64:	83 ec 1c             	sub    $0x1c,%esp
  801d67:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801d6b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801d6f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d73:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801d77:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801d7b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801d7f:	89 f3                	mov    %esi,%ebx
  801d81:	89 fa                	mov    %edi,%edx
  801d83:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d87:	89 34 24             	mov    %esi,(%esp)
  801d8a:	85 c0                	test   %eax,%eax
  801d8c:	75 1a                	jne    801da8 <__umoddi3+0x48>
  801d8e:	39 f7                	cmp    %esi,%edi
  801d90:	0f 86 a2 00 00 00    	jbe    801e38 <__umoddi3+0xd8>
  801d96:	89 c8                	mov    %ecx,%eax
  801d98:	89 f2                	mov    %esi,%edx
  801d9a:	f7 f7                	div    %edi
  801d9c:	89 d0                	mov    %edx,%eax
  801d9e:	31 d2                	xor    %edx,%edx
  801da0:	83 c4 1c             	add    $0x1c,%esp
  801da3:	5b                   	pop    %ebx
  801da4:	5e                   	pop    %esi
  801da5:	5f                   	pop    %edi
  801da6:	5d                   	pop    %ebp
  801da7:	c3                   	ret    
  801da8:	39 f0                	cmp    %esi,%eax
  801daa:	0f 87 ac 00 00 00    	ja     801e5c <__umoddi3+0xfc>
  801db0:	0f bd e8             	bsr    %eax,%ebp
  801db3:	83 f5 1f             	xor    $0x1f,%ebp
  801db6:	0f 84 ac 00 00 00    	je     801e68 <__umoddi3+0x108>
  801dbc:	bf 20 00 00 00       	mov    $0x20,%edi
  801dc1:	29 ef                	sub    %ebp,%edi
  801dc3:	89 fe                	mov    %edi,%esi
  801dc5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801dc9:	89 e9                	mov    %ebp,%ecx
  801dcb:	d3 e0                	shl    %cl,%eax
  801dcd:	89 d7                	mov    %edx,%edi
  801dcf:	89 f1                	mov    %esi,%ecx
  801dd1:	d3 ef                	shr    %cl,%edi
  801dd3:	09 c7                	or     %eax,%edi
  801dd5:	89 e9                	mov    %ebp,%ecx
  801dd7:	d3 e2                	shl    %cl,%edx
  801dd9:	89 14 24             	mov    %edx,(%esp)
  801ddc:	89 d8                	mov    %ebx,%eax
  801dde:	d3 e0                	shl    %cl,%eax
  801de0:	89 c2                	mov    %eax,%edx
  801de2:	8b 44 24 08          	mov    0x8(%esp),%eax
  801de6:	d3 e0                	shl    %cl,%eax
  801de8:	89 44 24 04          	mov    %eax,0x4(%esp)
  801dec:	8b 44 24 08          	mov    0x8(%esp),%eax
  801df0:	89 f1                	mov    %esi,%ecx
  801df2:	d3 e8                	shr    %cl,%eax
  801df4:	09 d0                	or     %edx,%eax
  801df6:	d3 eb                	shr    %cl,%ebx
  801df8:	89 da                	mov    %ebx,%edx
  801dfa:	f7 f7                	div    %edi
  801dfc:	89 d3                	mov    %edx,%ebx
  801dfe:	f7 24 24             	mull   (%esp)
  801e01:	89 c6                	mov    %eax,%esi
  801e03:	89 d1                	mov    %edx,%ecx
  801e05:	39 d3                	cmp    %edx,%ebx
  801e07:	0f 82 87 00 00 00    	jb     801e94 <__umoddi3+0x134>
  801e0d:	0f 84 91 00 00 00    	je     801ea4 <__umoddi3+0x144>
  801e13:	8b 54 24 04          	mov    0x4(%esp),%edx
  801e17:	29 f2                	sub    %esi,%edx
  801e19:	19 cb                	sbb    %ecx,%ebx
  801e1b:	89 d8                	mov    %ebx,%eax
  801e1d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801e21:	d3 e0                	shl    %cl,%eax
  801e23:	89 e9                	mov    %ebp,%ecx
  801e25:	d3 ea                	shr    %cl,%edx
  801e27:	09 d0                	or     %edx,%eax
  801e29:	89 e9                	mov    %ebp,%ecx
  801e2b:	d3 eb                	shr    %cl,%ebx
  801e2d:	89 da                	mov    %ebx,%edx
  801e2f:	83 c4 1c             	add    $0x1c,%esp
  801e32:	5b                   	pop    %ebx
  801e33:	5e                   	pop    %esi
  801e34:	5f                   	pop    %edi
  801e35:	5d                   	pop    %ebp
  801e36:	c3                   	ret    
  801e37:	90                   	nop
  801e38:	89 fd                	mov    %edi,%ebp
  801e3a:	85 ff                	test   %edi,%edi
  801e3c:	75 0b                	jne    801e49 <__umoddi3+0xe9>
  801e3e:	b8 01 00 00 00       	mov    $0x1,%eax
  801e43:	31 d2                	xor    %edx,%edx
  801e45:	f7 f7                	div    %edi
  801e47:	89 c5                	mov    %eax,%ebp
  801e49:	89 f0                	mov    %esi,%eax
  801e4b:	31 d2                	xor    %edx,%edx
  801e4d:	f7 f5                	div    %ebp
  801e4f:	89 c8                	mov    %ecx,%eax
  801e51:	f7 f5                	div    %ebp
  801e53:	89 d0                	mov    %edx,%eax
  801e55:	e9 44 ff ff ff       	jmp    801d9e <__umoddi3+0x3e>
  801e5a:	66 90                	xchg   %ax,%ax
  801e5c:	89 c8                	mov    %ecx,%eax
  801e5e:	89 f2                	mov    %esi,%edx
  801e60:	83 c4 1c             	add    $0x1c,%esp
  801e63:	5b                   	pop    %ebx
  801e64:	5e                   	pop    %esi
  801e65:	5f                   	pop    %edi
  801e66:	5d                   	pop    %ebp
  801e67:	c3                   	ret    
  801e68:	3b 04 24             	cmp    (%esp),%eax
  801e6b:	72 06                	jb     801e73 <__umoddi3+0x113>
  801e6d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801e71:	77 0f                	ja     801e82 <__umoddi3+0x122>
  801e73:	89 f2                	mov    %esi,%edx
  801e75:	29 f9                	sub    %edi,%ecx
  801e77:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801e7b:	89 14 24             	mov    %edx,(%esp)
  801e7e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e82:	8b 44 24 04          	mov    0x4(%esp),%eax
  801e86:	8b 14 24             	mov    (%esp),%edx
  801e89:	83 c4 1c             	add    $0x1c,%esp
  801e8c:	5b                   	pop    %ebx
  801e8d:	5e                   	pop    %esi
  801e8e:	5f                   	pop    %edi
  801e8f:	5d                   	pop    %ebp
  801e90:	c3                   	ret    
  801e91:	8d 76 00             	lea    0x0(%esi),%esi
  801e94:	2b 04 24             	sub    (%esp),%eax
  801e97:	19 fa                	sbb    %edi,%edx
  801e99:	89 d1                	mov    %edx,%ecx
  801e9b:	89 c6                	mov    %eax,%esi
  801e9d:	e9 71 ff ff ff       	jmp    801e13 <__umoddi3+0xb3>
  801ea2:	66 90                	xchg   %ax,%ax
  801ea4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ea8:	72 ea                	jb     801e94 <__umoddi3+0x134>
  801eaa:	89 d9                	mov    %ebx,%ecx
  801eac:	e9 62 ff ff ff       	jmp    801e13 <__umoddi3+0xb3>
