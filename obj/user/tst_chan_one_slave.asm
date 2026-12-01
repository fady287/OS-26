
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
  800044:	e8 86 18 00 00       	call   8018cf <sys_getenvid>
  800049:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Sleep on the channel
	char cmd0[64] = "__Sleep__";
  80004c:	8d 45 98             	lea    -0x68(%ebp),%eax
  80004f:	bb 21 1f 80 00       	mov    $0x801f21,%ebx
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
  800078:	e8 6b 1a 00 00       	call   801ae8 <sys_utilities>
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
  8000ba:	e8 b5 1a 00 00       	call   801b74 <env_sleep>
  8000bf:	83 c4 10             	add    $0x10,%esp

	//Validate the number of blocked processes till now
	int numOfBlockedProcesses = 0;
  8000c2:	c7 45 94 00 00 00 00 	movl   $0x0,-0x6c(%ebp)
	char cmd1[64] = "__GetChanQueueSize__";
  8000c9:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
  8000cf:	bb 61 1f 80 00       	mov    $0x801f61,%ebx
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
  800100:	e8 e3 19 00 00       	call   801ae8 <sys_utilities>
  800105:	83 c4 10             	add    $0x10,%esp
	int numOfWakenupProcesses = gettst() ;
  800108:	e8 fd 18 00 00       	call   801a0a <gettst>
  80010d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	int numOfSlaves = 0;
  800110:	c7 85 50 ff ff ff 00 	movl   $0x0,-0xb0(%ebp)
  800117:	00 00 00 
	char cmd2[64] = "__NumOfSlaves@Get";
  80011a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800120:	bb a1 1f 80 00       	mov    $0x801fa1,%ebx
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
  800154:	e8 8f 19 00 00       	call   801ae8 <sys_utilities>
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
  800172:	68 a0 1e 80 00       	push   $0x801ea0
  800177:	6a 1d                	push   $0x1d
  800179:	68 ed 1e 80 00       	push   $0x801eed
  80017e:	e8 cb 02 00 00       	call   80044e <_panic>
	}

	//indicates wakenup
	inctst();
  800183:	e8 68 18 00 00       	call   8019f0 <inctst>

	//wakeup another one
	char cmd3[64] = "__WakeupOne__";
  800188:	8d 85 d0 fe ff ff    	lea    -0x130(%ebp),%eax
  80018e:	bb e1 1f 80 00       	mov    $0x801fe1,%ebx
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
  8001bd:	e8 26 19 00 00       	call   801ae8 <sys_utilities>
  8001c2:	83 c4 10             	add    $0x10,%esp

	cprintf_colored(TEXT_light_magenta, ">>> Slave %d is Finished\n", envID);
  8001c5:	83 ec 04             	sub    $0x4,%esp
  8001c8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8001cb:	68 07 1f 80 00       	push   $0x801f07
  8001d0:	6a 0d                	push   $0xd
  8001d2:	e8 72 05 00 00       	call   800749 <cprintf_colored>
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
  8001f9:	e8 ea 16 00 00       	call   8018e8 <sys_getenvindex>
  8001fe:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800201:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800204:	89 d0                	mov    %edx,%eax
  800206:	c1 e0 03             	shl    $0x3,%eax
  800209:	01 d0                	add    %edx,%eax
  80020b:	c1 e0 07             	shl    $0x7,%eax
  80020e:	01 d0                	add    %edx,%eax
  800210:	c1 e0 02             	shl    $0x2,%eax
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
  80025e:	0f 84 b8 01 00 00    	je     80041c <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800264:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80026a:	bb 60 21 80 00       	mov    $0x802160,%ebx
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
  8002a2:	e8 41 18 00 00       	call   801ae8 <sys_utilities>
  8002a7:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8002aa:	e8 c1 13 00 00       	call   801670 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8002af:	83 ec 0c             	sub    $0xc,%esp
  8002b2:	68 3c 20 80 00       	push   $0x80203c
  8002b7:	e8 60 04 00 00       	call   80071c <cprintf>
  8002bc:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8002bf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8002c2:	85 c0                	test   %eax,%eax
  8002c4:	74 58                	je     80031e <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8002c6:	e8 3b 18 00 00       	call   801b06 <sys_get_optimal_num_faults>
  8002cb:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8002ce:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8002d4:	bb c4 21 80 00       	mov    $0x8021c4,%ebx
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
  800301:	e8 e2 17 00 00       	call   801ae8 <sys_utilities>
  800306:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800309:	83 ec 08             	sub    $0x8,%esp
  80030c:	ff 75 dc             	pushl  -0x24(%ebp)
  80030f:	68 64 20 80 00       	push   $0x802064
  800314:	e8 03 04 00 00       	call   80071c <cprintf>
  800319:	83 c4 10             	add    $0x10,%esp
  80031c:	eb 59                	jmp    800377 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80031e:	a1 20 30 80 00       	mov    0x803020,%eax
  800323:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800329:	a1 20 30 80 00       	mov    0x803020,%eax
  80032e:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800334:	83 ec 04             	sub    $0x4,%esp
  800337:	52                   	push   %edx
  800338:	50                   	push   %eax
  800339:	68 88 20 80 00       	push   $0x802088
  80033e:	e8 d9 03 00 00       	call   80071c <cprintf>
  800343:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800346:	a1 20 30 80 00       	mov    0x803020,%eax
  80034b:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800351:	a1 20 30 80 00       	mov    0x803020,%eax
  800356:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80035c:	a1 20 30 80 00       	mov    0x803020,%eax
  800361:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800367:	51                   	push   %ecx
  800368:	52                   	push   %edx
  800369:	50                   	push   %eax
  80036a:	68 b0 20 80 00       	push   $0x8020b0
  80036f:	e8 a8 03 00 00       	call   80071c <cprintf>
  800374:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800377:	a1 20 30 80 00       	mov    0x803020,%eax
  80037c:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800382:	83 ec 08             	sub    $0x8,%esp
  800385:	50                   	push   %eax
  800386:	68 08 21 80 00       	push   $0x802108
  80038b:	e8 8c 03 00 00       	call   80071c <cprintf>
  800390:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800393:	83 ec 0c             	sub    $0xc,%esp
  800396:	68 1c 21 80 00       	push   $0x80211c
  80039b:	e8 7c 03 00 00       	call   80071c <cprintf>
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
  8003c5:	68 33 21 80 00       	push   $0x802133
  8003ca:	e8 4d 03 00 00       	call   80071c <cprintf>
  8003cf:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8003d2:	ff 45 e4             	incl   -0x1c(%ebp)
  8003d5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8003d9:	7e d1                	jle    8003ac <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8003db:	83 ec 0c             	sub    $0xc,%esp
  8003de:	68 42 21 80 00       	push   $0x802142
  8003e3:	e8 34 03 00 00       	call   80071c <cprintf>
  8003e8:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8003eb:	a1 20 30 80 00       	mov    0x803020,%eax
  8003f0:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8003f6:	83 ec 08             	sub    $0x8,%esp
  8003f9:	50                   	push   %eax
  8003fa:	68 46 21 80 00       	push   $0x802146
  8003ff:	e8 18 03 00 00       	call   80071c <cprintf>
  800404:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800407:	83 ec 0c             	sub    $0xc,%esp
  80040a:	68 3c 20 80 00       	push   $0x80203c
  80040f:	e8 08 03 00 00       	call   80071c <cprintf>
  800414:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800417:	e8 6e 12 00 00       	call   80168a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80041c:	e8 1f 00 00 00       	call   800440 <exit>
}
  800421:	90                   	nop
  800422:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800425:	5b                   	pop    %ebx
  800426:	5e                   	pop    %esi
  800427:	5f                   	pop    %edi
  800428:	5d                   	pop    %ebp
  800429:	c3                   	ret    

0080042a <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80042a:	55                   	push   %ebp
  80042b:	89 e5                	mov    %esp,%ebp
  80042d:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800430:	83 ec 0c             	sub    $0xc,%esp
  800433:	6a 00                	push   $0x0
  800435:	e8 7a 14 00 00       	call   8018b4 <sys_destroy_env>
  80043a:	83 c4 10             	add    $0x10,%esp
}
  80043d:	90                   	nop
  80043e:	c9                   	leave  
  80043f:	c3                   	ret    

00800440 <exit>:

void
exit(void)
{
  800440:	55                   	push   %ebp
  800441:	89 e5                	mov    %esp,%ebp
  800443:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800446:	e8 cf 14 00 00       	call   80191a <sys_exit_env>
}
  80044b:	90                   	nop
  80044c:	c9                   	leave  
  80044d:	c3                   	ret    

0080044e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80044e:	55                   	push   %ebp
  80044f:	89 e5                	mov    %esp,%ebp
  800451:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800454:	8d 45 10             	lea    0x10(%ebp),%eax
  800457:	83 c0 04             	add    $0x4,%eax
  80045a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80045d:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  800462:	85 c0                	test   %eax,%eax
  800464:	74 16                	je     80047c <_panic+0x2e>
		cprintf("%s: ", argv0);
  800466:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  80046b:	83 ec 08             	sub    $0x8,%esp
  80046e:	50                   	push   %eax
  80046f:	68 28 22 80 00       	push   $0x802228
  800474:	e8 a3 02 00 00       	call   80071c <cprintf>
  800479:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80047c:	a1 04 30 80 00       	mov    0x803004,%eax
  800481:	83 ec 0c             	sub    $0xc,%esp
  800484:	ff 75 0c             	pushl  0xc(%ebp)
  800487:	ff 75 08             	pushl  0x8(%ebp)
  80048a:	50                   	push   %eax
  80048b:	68 30 22 80 00       	push   $0x802230
  800490:	6a 74                	push   $0x74
  800492:	e8 b2 02 00 00       	call   800749 <cprintf_colored>
  800497:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80049a:	8b 45 10             	mov    0x10(%ebp),%eax
  80049d:	83 ec 08             	sub    $0x8,%esp
  8004a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8004a3:	50                   	push   %eax
  8004a4:	e8 04 02 00 00       	call   8006ad <vcprintf>
  8004a9:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8004ac:	83 ec 08             	sub    $0x8,%esp
  8004af:	6a 00                	push   $0x0
  8004b1:	68 58 22 80 00       	push   $0x802258
  8004b6:	e8 f2 01 00 00       	call   8006ad <vcprintf>
  8004bb:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8004be:	e8 7d ff ff ff       	call   800440 <exit>

	// should not return here
	while (1) ;
  8004c3:	eb fe                	jmp    8004c3 <_panic+0x75>

008004c5 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8004c5:	55                   	push   %ebp
  8004c6:	89 e5                	mov    %esp,%ebp
  8004c8:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8004cb:	a1 20 30 80 00       	mov    0x803020,%eax
  8004d0:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8004d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004d9:	39 c2                	cmp    %eax,%edx
  8004db:	74 14                	je     8004f1 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8004dd:	83 ec 04             	sub    $0x4,%esp
  8004e0:	68 5c 22 80 00       	push   $0x80225c
  8004e5:	6a 26                	push   $0x26
  8004e7:	68 a8 22 80 00       	push   $0x8022a8
  8004ec:	e8 5d ff ff ff       	call   80044e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8004f1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8004f8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8004ff:	e9 c5 00 00 00       	jmp    8005c9 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800504:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800507:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80050e:	8b 45 08             	mov    0x8(%ebp),%eax
  800511:	01 d0                	add    %edx,%eax
  800513:	8b 00                	mov    (%eax),%eax
  800515:	85 c0                	test   %eax,%eax
  800517:	75 08                	jne    800521 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800519:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80051c:	e9 a5 00 00 00       	jmp    8005c6 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800521:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800528:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80052f:	eb 69                	jmp    80059a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800531:	a1 20 30 80 00       	mov    0x803020,%eax
  800536:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80053c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80053f:	89 d0                	mov    %edx,%eax
  800541:	01 c0                	add    %eax,%eax
  800543:	01 d0                	add    %edx,%eax
  800545:	c1 e0 03             	shl    $0x3,%eax
  800548:	01 c8                	add    %ecx,%eax
  80054a:	8a 40 04             	mov    0x4(%eax),%al
  80054d:	84 c0                	test   %al,%al
  80054f:	75 46                	jne    800597 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800551:	a1 20 30 80 00       	mov    0x803020,%eax
  800556:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80055c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80055f:	89 d0                	mov    %edx,%eax
  800561:	01 c0                	add    %eax,%eax
  800563:	01 d0                	add    %edx,%eax
  800565:	c1 e0 03             	shl    $0x3,%eax
  800568:	01 c8                	add    %ecx,%eax
  80056a:	8b 00                	mov    (%eax),%eax
  80056c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80056f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800572:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800577:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800579:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80057c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800583:	8b 45 08             	mov    0x8(%ebp),%eax
  800586:	01 c8                	add    %ecx,%eax
  800588:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80058a:	39 c2                	cmp    %eax,%edx
  80058c:	75 09                	jne    800597 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80058e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800595:	eb 15                	jmp    8005ac <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800597:	ff 45 e8             	incl   -0x18(%ebp)
  80059a:	a1 20 30 80 00       	mov    0x803020,%eax
  80059f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005a5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005a8:	39 c2                	cmp    %eax,%edx
  8005aa:	77 85                	ja     800531 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8005ac:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8005b0:	75 14                	jne    8005c6 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8005b2:	83 ec 04             	sub    $0x4,%esp
  8005b5:	68 b4 22 80 00       	push   $0x8022b4
  8005ba:	6a 3a                	push   $0x3a
  8005bc:	68 a8 22 80 00       	push   $0x8022a8
  8005c1:	e8 88 fe ff ff       	call   80044e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8005c6:	ff 45 f0             	incl   -0x10(%ebp)
  8005c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005cc:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8005cf:	0f 8c 2f ff ff ff    	jl     800504 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8005d5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005dc:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8005e3:	eb 26                	jmp    80060b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8005e5:	a1 20 30 80 00       	mov    0x803020,%eax
  8005ea:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005f0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005f3:	89 d0                	mov    %edx,%eax
  8005f5:	01 c0                	add    %eax,%eax
  8005f7:	01 d0                	add    %edx,%eax
  8005f9:	c1 e0 03             	shl    $0x3,%eax
  8005fc:	01 c8                	add    %ecx,%eax
  8005fe:	8a 40 04             	mov    0x4(%eax),%al
  800601:	3c 01                	cmp    $0x1,%al
  800603:	75 03                	jne    800608 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800605:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800608:	ff 45 e0             	incl   -0x20(%ebp)
  80060b:	a1 20 30 80 00       	mov    0x803020,%eax
  800610:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800616:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800619:	39 c2                	cmp    %eax,%edx
  80061b:	77 c8                	ja     8005e5 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80061d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800620:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800623:	74 14                	je     800639 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800625:	83 ec 04             	sub    $0x4,%esp
  800628:	68 08 23 80 00       	push   $0x802308
  80062d:	6a 44                	push   $0x44
  80062f:	68 a8 22 80 00       	push   $0x8022a8
  800634:	e8 15 fe ff ff       	call   80044e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800639:	90                   	nop
  80063a:	c9                   	leave  
  80063b:	c3                   	ret    

0080063c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80063c:	55                   	push   %ebp
  80063d:	89 e5                	mov    %esp,%ebp
  80063f:	53                   	push   %ebx
  800640:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800643:	8b 45 0c             	mov    0xc(%ebp),%eax
  800646:	8b 00                	mov    (%eax),%eax
  800648:	8d 48 01             	lea    0x1(%eax),%ecx
  80064b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80064e:	89 0a                	mov    %ecx,(%edx)
  800650:	8b 55 08             	mov    0x8(%ebp),%edx
  800653:	88 d1                	mov    %dl,%cl
  800655:	8b 55 0c             	mov    0xc(%ebp),%edx
  800658:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80065c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80065f:	8b 00                	mov    (%eax),%eax
  800661:	3d ff 00 00 00       	cmp    $0xff,%eax
  800666:	75 30                	jne    800698 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800668:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  80066e:	a0 40 30 80 00       	mov    0x803040,%al
  800673:	0f b6 c0             	movzbl %al,%eax
  800676:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800679:	8b 09                	mov    (%ecx),%ecx
  80067b:	89 cb                	mov    %ecx,%ebx
  80067d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800680:	83 c1 08             	add    $0x8,%ecx
  800683:	52                   	push   %edx
  800684:	50                   	push   %eax
  800685:	53                   	push   %ebx
  800686:	51                   	push   %ecx
  800687:	e8 a0 0f 00 00       	call   80162c <sys_cputs>
  80068c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80068f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800692:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800698:	8b 45 0c             	mov    0xc(%ebp),%eax
  80069b:	8b 40 04             	mov    0x4(%eax),%eax
  80069e:	8d 50 01             	lea    0x1(%eax),%edx
  8006a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006a4:	89 50 04             	mov    %edx,0x4(%eax)
}
  8006a7:	90                   	nop
  8006a8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006ab:	c9                   	leave  
  8006ac:	c3                   	ret    

008006ad <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8006ad:	55                   	push   %ebp
  8006ae:	89 e5                	mov    %esp,%ebp
  8006b0:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8006b6:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8006bd:	00 00 00 
	b.cnt = 0;
  8006c0:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8006c7:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8006ca:	ff 75 0c             	pushl  0xc(%ebp)
  8006cd:	ff 75 08             	pushl  0x8(%ebp)
  8006d0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006d6:	50                   	push   %eax
  8006d7:	68 3c 06 80 00       	push   $0x80063c
  8006dc:	e8 5a 02 00 00       	call   80093b <vprintfmt>
  8006e1:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8006e4:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  8006ea:	a0 40 30 80 00       	mov    0x803040,%al
  8006ef:	0f b6 c0             	movzbl %al,%eax
  8006f2:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8006f8:	52                   	push   %edx
  8006f9:	50                   	push   %eax
  8006fa:	51                   	push   %ecx
  8006fb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800701:	83 c0 08             	add    $0x8,%eax
  800704:	50                   	push   %eax
  800705:	e8 22 0f 00 00       	call   80162c <sys_cputs>
  80070a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80070d:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800714:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80071a:	c9                   	leave  
  80071b:	c3                   	ret    

0080071c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80071c:	55                   	push   %ebp
  80071d:	89 e5                	mov    %esp,%ebp
  80071f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800722:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800729:	8d 45 0c             	lea    0xc(%ebp),%eax
  80072c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80072f:	8b 45 08             	mov    0x8(%ebp),%eax
  800732:	83 ec 08             	sub    $0x8,%esp
  800735:	ff 75 f4             	pushl  -0xc(%ebp)
  800738:	50                   	push   %eax
  800739:	e8 6f ff ff ff       	call   8006ad <vcprintf>
  80073e:	83 c4 10             	add    $0x10,%esp
  800741:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800744:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800747:	c9                   	leave  
  800748:	c3                   	ret    

00800749 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800749:	55                   	push   %ebp
  80074a:	89 e5                	mov    %esp,%ebp
  80074c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80074f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800756:	8b 45 08             	mov    0x8(%ebp),%eax
  800759:	c1 e0 08             	shl    $0x8,%eax
  80075c:	a3 ac 31 a0 00       	mov    %eax,0xa031ac
	va_start(ap, fmt);
  800761:	8d 45 0c             	lea    0xc(%ebp),%eax
  800764:	83 c0 04             	add    $0x4,%eax
  800767:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80076a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80076d:	83 ec 08             	sub    $0x8,%esp
  800770:	ff 75 f4             	pushl  -0xc(%ebp)
  800773:	50                   	push   %eax
  800774:	e8 34 ff ff ff       	call   8006ad <vcprintf>
  800779:	83 c4 10             	add    $0x10,%esp
  80077c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80077f:	c7 05 ac 31 a0 00 00 	movl   $0x700,0xa031ac
  800786:	07 00 00 

	return cnt;
  800789:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80078c:	c9                   	leave  
  80078d:	c3                   	ret    

0080078e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80078e:	55                   	push   %ebp
  80078f:	89 e5                	mov    %esp,%ebp
  800791:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800794:	e8 d7 0e 00 00       	call   801670 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800799:	8d 45 0c             	lea    0xc(%ebp),%eax
  80079c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80079f:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a2:	83 ec 08             	sub    $0x8,%esp
  8007a5:	ff 75 f4             	pushl  -0xc(%ebp)
  8007a8:	50                   	push   %eax
  8007a9:	e8 ff fe ff ff       	call   8006ad <vcprintf>
  8007ae:	83 c4 10             	add    $0x10,%esp
  8007b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8007b4:	e8 d1 0e 00 00       	call   80168a <sys_unlock_cons>
	return cnt;
  8007b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007bc:	c9                   	leave  
  8007bd:	c3                   	ret    

008007be <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8007be:	55                   	push   %ebp
  8007bf:	89 e5                	mov    %esp,%ebp
  8007c1:	53                   	push   %ebx
  8007c2:	83 ec 14             	sub    $0x14,%esp
  8007c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8007c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8007cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8007d1:	8b 45 18             	mov    0x18(%ebp),%eax
  8007d4:	ba 00 00 00 00       	mov    $0x0,%edx
  8007d9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007dc:	77 55                	ja     800833 <printnum+0x75>
  8007de:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007e1:	72 05                	jb     8007e8 <printnum+0x2a>
  8007e3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8007e6:	77 4b                	ja     800833 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8007e8:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8007eb:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8007ee:	8b 45 18             	mov    0x18(%ebp),%eax
  8007f1:	ba 00 00 00 00       	mov    $0x0,%edx
  8007f6:	52                   	push   %edx
  8007f7:	50                   	push   %eax
  8007f8:	ff 75 f4             	pushl  -0xc(%ebp)
  8007fb:	ff 75 f0             	pushl  -0x10(%ebp)
  8007fe:	e8 31 14 00 00       	call   801c34 <__udivdi3>
  800803:	83 c4 10             	add    $0x10,%esp
  800806:	83 ec 04             	sub    $0x4,%esp
  800809:	ff 75 20             	pushl  0x20(%ebp)
  80080c:	53                   	push   %ebx
  80080d:	ff 75 18             	pushl  0x18(%ebp)
  800810:	52                   	push   %edx
  800811:	50                   	push   %eax
  800812:	ff 75 0c             	pushl  0xc(%ebp)
  800815:	ff 75 08             	pushl  0x8(%ebp)
  800818:	e8 a1 ff ff ff       	call   8007be <printnum>
  80081d:	83 c4 20             	add    $0x20,%esp
  800820:	eb 1a                	jmp    80083c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800822:	83 ec 08             	sub    $0x8,%esp
  800825:	ff 75 0c             	pushl  0xc(%ebp)
  800828:	ff 75 20             	pushl  0x20(%ebp)
  80082b:	8b 45 08             	mov    0x8(%ebp),%eax
  80082e:	ff d0                	call   *%eax
  800830:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800833:	ff 4d 1c             	decl   0x1c(%ebp)
  800836:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80083a:	7f e6                	jg     800822 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80083c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80083f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800844:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800847:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80084a:	53                   	push   %ebx
  80084b:	51                   	push   %ecx
  80084c:	52                   	push   %edx
  80084d:	50                   	push   %eax
  80084e:	e8 f1 14 00 00       	call   801d44 <__umoddi3>
  800853:	83 c4 10             	add    $0x10,%esp
  800856:	05 74 25 80 00       	add    $0x802574,%eax
  80085b:	8a 00                	mov    (%eax),%al
  80085d:	0f be c0             	movsbl %al,%eax
  800860:	83 ec 08             	sub    $0x8,%esp
  800863:	ff 75 0c             	pushl  0xc(%ebp)
  800866:	50                   	push   %eax
  800867:	8b 45 08             	mov    0x8(%ebp),%eax
  80086a:	ff d0                	call   *%eax
  80086c:	83 c4 10             	add    $0x10,%esp
}
  80086f:	90                   	nop
  800870:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800873:	c9                   	leave  
  800874:	c3                   	ret    

00800875 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800875:	55                   	push   %ebp
  800876:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800878:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80087c:	7e 1c                	jle    80089a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80087e:	8b 45 08             	mov    0x8(%ebp),%eax
  800881:	8b 00                	mov    (%eax),%eax
  800883:	8d 50 08             	lea    0x8(%eax),%edx
  800886:	8b 45 08             	mov    0x8(%ebp),%eax
  800889:	89 10                	mov    %edx,(%eax)
  80088b:	8b 45 08             	mov    0x8(%ebp),%eax
  80088e:	8b 00                	mov    (%eax),%eax
  800890:	83 e8 08             	sub    $0x8,%eax
  800893:	8b 50 04             	mov    0x4(%eax),%edx
  800896:	8b 00                	mov    (%eax),%eax
  800898:	eb 40                	jmp    8008da <getuint+0x65>
	else if (lflag)
  80089a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80089e:	74 1e                	je     8008be <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8008a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a3:	8b 00                	mov    (%eax),%eax
  8008a5:	8d 50 04             	lea    0x4(%eax),%edx
  8008a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ab:	89 10                	mov    %edx,(%eax)
  8008ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b0:	8b 00                	mov    (%eax),%eax
  8008b2:	83 e8 04             	sub    $0x4,%eax
  8008b5:	8b 00                	mov    (%eax),%eax
  8008b7:	ba 00 00 00 00       	mov    $0x0,%edx
  8008bc:	eb 1c                	jmp    8008da <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8008be:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c1:	8b 00                	mov    (%eax),%eax
  8008c3:	8d 50 04             	lea    0x4(%eax),%edx
  8008c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c9:	89 10                	mov    %edx,(%eax)
  8008cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ce:	8b 00                	mov    (%eax),%eax
  8008d0:	83 e8 04             	sub    $0x4,%eax
  8008d3:	8b 00                	mov    (%eax),%eax
  8008d5:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8008da:	5d                   	pop    %ebp
  8008db:	c3                   	ret    

008008dc <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8008dc:	55                   	push   %ebp
  8008dd:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008df:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008e3:	7e 1c                	jle    800901 <getint+0x25>
		return va_arg(*ap, long long);
  8008e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e8:	8b 00                	mov    (%eax),%eax
  8008ea:	8d 50 08             	lea    0x8(%eax),%edx
  8008ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f0:	89 10                	mov    %edx,(%eax)
  8008f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f5:	8b 00                	mov    (%eax),%eax
  8008f7:	83 e8 08             	sub    $0x8,%eax
  8008fa:	8b 50 04             	mov    0x4(%eax),%edx
  8008fd:	8b 00                	mov    (%eax),%eax
  8008ff:	eb 38                	jmp    800939 <getint+0x5d>
	else if (lflag)
  800901:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800905:	74 1a                	je     800921 <getint+0x45>
		return va_arg(*ap, long);
  800907:	8b 45 08             	mov    0x8(%ebp),%eax
  80090a:	8b 00                	mov    (%eax),%eax
  80090c:	8d 50 04             	lea    0x4(%eax),%edx
  80090f:	8b 45 08             	mov    0x8(%ebp),%eax
  800912:	89 10                	mov    %edx,(%eax)
  800914:	8b 45 08             	mov    0x8(%ebp),%eax
  800917:	8b 00                	mov    (%eax),%eax
  800919:	83 e8 04             	sub    $0x4,%eax
  80091c:	8b 00                	mov    (%eax),%eax
  80091e:	99                   	cltd   
  80091f:	eb 18                	jmp    800939 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800921:	8b 45 08             	mov    0x8(%ebp),%eax
  800924:	8b 00                	mov    (%eax),%eax
  800926:	8d 50 04             	lea    0x4(%eax),%edx
  800929:	8b 45 08             	mov    0x8(%ebp),%eax
  80092c:	89 10                	mov    %edx,(%eax)
  80092e:	8b 45 08             	mov    0x8(%ebp),%eax
  800931:	8b 00                	mov    (%eax),%eax
  800933:	83 e8 04             	sub    $0x4,%eax
  800936:	8b 00                	mov    (%eax),%eax
  800938:	99                   	cltd   
}
  800939:	5d                   	pop    %ebp
  80093a:	c3                   	ret    

0080093b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80093b:	55                   	push   %ebp
  80093c:	89 e5                	mov    %esp,%ebp
  80093e:	56                   	push   %esi
  80093f:	53                   	push   %ebx
  800940:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800943:	eb 17                	jmp    80095c <vprintfmt+0x21>
			if (ch == '\0')
  800945:	85 db                	test   %ebx,%ebx
  800947:	0f 84 c1 03 00 00    	je     800d0e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80094d:	83 ec 08             	sub    $0x8,%esp
  800950:	ff 75 0c             	pushl  0xc(%ebp)
  800953:	53                   	push   %ebx
  800954:	8b 45 08             	mov    0x8(%ebp),%eax
  800957:	ff d0                	call   *%eax
  800959:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80095c:	8b 45 10             	mov    0x10(%ebp),%eax
  80095f:	8d 50 01             	lea    0x1(%eax),%edx
  800962:	89 55 10             	mov    %edx,0x10(%ebp)
  800965:	8a 00                	mov    (%eax),%al
  800967:	0f b6 d8             	movzbl %al,%ebx
  80096a:	83 fb 25             	cmp    $0x25,%ebx
  80096d:	75 d6                	jne    800945 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80096f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800973:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80097a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800981:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800988:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80098f:	8b 45 10             	mov    0x10(%ebp),%eax
  800992:	8d 50 01             	lea    0x1(%eax),%edx
  800995:	89 55 10             	mov    %edx,0x10(%ebp)
  800998:	8a 00                	mov    (%eax),%al
  80099a:	0f b6 d8             	movzbl %al,%ebx
  80099d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8009a0:	83 f8 5b             	cmp    $0x5b,%eax
  8009a3:	0f 87 3d 03 00 00    	ja     800ce6 <vprintfmt+0x3ab>
  8009a9:	8b 04 85 98 25 80 00 	mov    0x802598(,%eax,4),%eax
  8009b0:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8009b2:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8009b6:	eb d7                	jmp    80098f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8009b8:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8009bc:	eb d1                	jmp    80098f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8009be:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8009c5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009c8:	89 d0                	mov    %edx,%eax
  8009ca:	c1 e0 02             	shl    $0x2,%eax
  8009cd:	01 d0                	add    %edx,%eax
  8009cf:	01 c0                	add    %eax,%eax
  8009d1:	01 d8                	add    %ebx,%eax
  8009d3:	83 e8 30             	sub    $0x30,%eax
  8009d6:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8009d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8009dc:	8a 00                	mov    (%eax),%al
  8009de:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8009e1:	83 fb 2f             	cmp    $0x2f,%ebx
  8009e4:	7e 3e                	jle    800a24 <vprintfmt+0xe9>
  8009e6:	83 fb 39             	cmp    $0x39,%ebx
  8009e9:	7f 39                	jg     800a24 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8009eb:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8009ee:	eb d5                	jmp    8009c5 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8009f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8009f3:	83 c0 04             	add    $0x4,%eax
  8009f6:	89 45 14             	mov    %eax,0x14(%ebp)
  8009f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8009fc:	83 e8 04             	sub    $0x4,%eax
  8009ff:	8b 00                	mov    (%eax),%eax
  800a01:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800a04:	eb 1f                	jmp    800a25 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800a06:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a0a:	79 83                	jns    80098f <vprintfmt+0x54>
				width = 0;
  800a0c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800a13:	e9 77 ff ff ff       	jmp    80098f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800a18:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800a1f:	e9 6b ff ff ff       	jmp    80098f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800a24:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800a25:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a29:	0f 89 60 ff ff ff    	jns    80098f <vprintfmt+0x54>
				width = precision, precision = -1;
  800a2f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a32:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800a35:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800a3c:	e9 4e ff ff ff       	jmp    80098f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800a41:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800a44:	e9 46 ff ff ff       	jmp    80098f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800a49:	8b 45 14             	mov    0x14(%ebp),%eax
  800a4c:	83 c0 04             	add    $0x4,%eax
  800a4f:	89 45 14             	mov    %eax,0x14(%ebp)
  800a52:	8b 45 14             	mov    0x14(%ebp),%eax
  800a55:	83 e8 04             	sub    $0x4,%eax
  800a58:	8b 00                	mov    (%eax),%eax
  800a5a:	83 ec 08             	sub    $0x8,%esp
  800a5d:	ff 75 0c             	pushl  0xc(%ebp)
  800a60:	50                   	push   %eax
  800a61:	8b 45 08             	mov    0x8(%ebp),%eax
  800a64:	ff d0                	call   *%eax
  800a66:	83 c4 10             	add    $0x10,%esp
			break;
  800a69:	e9 9b 02 00 00       	jmp    800d09 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a6e:	8b 45 14             	mov    0x14(%ebp),%eax
  800a71:	83 c0 04             	add    $0x4,%eax
  800a74:	89 45 14             	mov    %eax,0x14(%ebp)
  800a77:	8b 45 14             	mov    0x14(%ebp),%eax
  800a7a:	83 e8 04             	sub    $0x4,%eax
  800a7d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a7f:	85 db                	test   %ebx,%ebx
  800a81:	79 02                	jns    800a85 <vprintfmt+0x14a>
				err = -err;
  800a83:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a85:	83 fb 64             	cmp    $0x64,%ebx
  800a88:	7f 0b                	jg     800a95 <vprintfmt+0x15a>
  800a8a:	8b 34 9d e0 23 80 00 	mov    0x8023e0(,%ebx,4),%esi
  800a91:	85 f6                	test   %esi,%esi
  800a93:	75 19                	jne    800aae <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a95:	53                   	push   %ebx
  800a96:	68 85 25 80 00       	push   $0x802585
  800a9b:	ff 75 0c             	pushl  0xc(%ebp)
  800a9e:	ff 75 08             	pushl  0x8(%ebp)
  800aa1:	e8 70 02 00 00       	call   800d16 <printfmt>
  800aa6:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800aa9:	e9 5b 02 00 00       	jmp    800d09 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800aae:	56                   	push   %esi
  800aaf:	68 8e 25 80 00       	push   $0x80258e
  800ab4:	ff 75 0c             	pushl  0xc(%ebp)
  800ab7:	ff 75 08             	pushl  0x8(%ebp)
  800aba:	e8 57 02 00 00       	call   800d16 <printfmt>
  800abf:	83 c4 10             	add    $0x10,%esp
			break;
  800ac2:	e9 42 02 00 00       	jmp    800d09 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ac7:	8b 45 14             	mov    0x14(%ebp),%eax
  800aca:	83 c0 04             	add    $0x4,%eax
  800acd:	89 45 14             	mov    %eax,0x14(%ebp)
  800ad0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ad3:	83 e8 04             	sub    $0x4,%eax
  800ad6:	8b 30                	mov    (%eax),%esi
  800ad8:	85 f6                	test   %esi,%esi
  800ada:	75 05                	jne    800ae1 <vprintfmt+0x1a6>
				p = "(null)";
  800adc:	be 91 25 80 00       	mov    $0x802591,%esi
			if (width > 0 && padc != '-')
  800ae1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ae5:	7e 6d                	jle    800b54 <vprintfmt+0x219>
  800ae7:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800aeb:	74 67                	je     800b54 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800aed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800af0:	83 ec 08             	sub    $0x8,%esp
  800af3:	50                   	push   %eax
  800af4:	56                   	push   %esi
  800af5:	e8 1e 03 00 00       	call   800e18 <strnlen>
  800afa:	83 c4 10             	add    $0x10,%esp
  800afd:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800b00:	eb 16                	jmp    800b18 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800b02:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800b06:	83 ec 08             	sub    $0x8,%esp
  800b09:	ff 75 0c             	pushl  0xc(%ebp)
  800b0c:	50                   	push   %eax
  800b0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b10:	ff d0                	call   *%eax
  800b12:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800b15:	ff 4d e4             	decl   -0x1c(%ebp)
  800b18:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b1c:	7f e4                	jg     800b02 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b1e:	eb 34                	jmp    800b54 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800b20:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800b24:	74 1c                	je     800b42 <vprintfmt+0x207>
  800b26:	83 fb 1f             	cmp    $0x1f,%ebx
  800b29:	7e 05                	jle    800b30 <vprintfmt+0x1f5>
  800b2b:	83 fb 7e             	cmp    $0x7e,%ebx
  800b2e:	7e 12                	jle    800b42 <vprintfmt+0x207>
					putch('?', putdat);
  800b30:	83 ec 08             	sub    $0x8,%esp
  800b33:	ff 75 0c             	pushl  0xc(%ebp)
  800b36:	6a 3f                	push   $0x3f
  800b38:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3b:	ff d0                	call   *%eax
  800b3d:	83 c4 10             	add    $0x10,%esp
  800b40:	eb 0f                	jmp    800b51 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800b42:	83 ec 08             	sub    $0x8,%esp
  800b45:	ff 75 0c             	pushl  0xc(%ebp)
  800b48:	53                   	push   %ebx
  800b49:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4c:	ff d0                	call   *%eax
  800b4e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b51:	ff 4d e4             	decl   -0x1c(%ebp)
  800b54:	89 f0                	mov    %esi,%eax
  800b56:	8d 70 01             	lea    0x1(%eax),%esi
  800b59:	8a 00                	mov    (%eax),%al
  800b5b:	0f be d8             	movsbl %al,%ebx
  800b5e:	85 db                	test   %ebx,%ebx
  800b60:	74 24                	je     800b86 <vprintfmt+0x24b>
  800b62:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b66:	78 b8                	js     800b20 <vprintfmt+0x1e5>
  800b68:	ff 4d e0             	decl   -0x20(%ebp)
  800b6b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b6f:	79 af                	jns    800b20 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b71:	eb 13                	jmp    800b86 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b73:	83 ec 08             	sub    $0x8,%esp
  800b76:	ff 75 0c             	pushl  0xc(%ebp)
  800b79:	6a 20                	push   $0x20
  800b7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7e:	ff d0                	call   *%eax
  800b80:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b83:	ff 4d e4             	decl   -0x1c(%ebp)
  800b86:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b8a:	7f e7                	jg     800b73 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b8c:	e9 78 01 00 00       	jmp    800d09 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b91:	83 ec 08             	sub    $0x8,%esp
  800b94:	ff 75 e8             	pushl  -0x18(%ebp)
  800b97:	8d 45 14             	lea    0x14(%ebp),%eax
  800b9a:	50                   	push   %eax
  800b9b:	e8 3c fd ff ff       	call   8008dc <getint>
  800ba0:	83 c4 10             	add    $0x10,%esp
  800ba3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ba6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800ba9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800bac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800baf:	85 d2                	test   %edx,%edx
  800bb1:	79 23                	jns    800bd6 <vprintfmt+0x29b>
				putch('-', putdat);
  800bb3:	83 ec 08             	sub    $0x8,%esp
  800bb6:	ff 75 0c             	pushl  0xc(%ebp)
  800bb9:	6a 2d                	push   $0x2d
  800bbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbe:	ff d0                	call   *%eax
  800bc0:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800bc3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800bc6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800bc9:	f7 d8                	neg    %eax
  800bcb:	83 d2 00             	adc    $0x0,%edx
  800bce:	f7 da                	neg    %edx
  800bd0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bd3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800bd6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800bdd:	e9 bc 00 00 00       	jmp    800c9e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800be2:	83 ec 08             	sub    $0x8,%esp
  800be5:	ff 75 e8             	pushl  -0x18(%ebp)
  800be8:	8d 45 14             	lea    0x14(%ebp),%eax
  800beb:	50                   	push   %eax
  800bec:	e8 84 fc ff ff       	call   800875 <getuint>
  800bf1:	83 c4 10             	add    $0x10,%esp
  800bf4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bf7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800bfa:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c01:	e9 98 00 00 00       	jmp    800c9e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800c06:	83 ec 08             	sub    $0x8,%esp
  800c09:	ff 75 0c             	pushl  0xc(%ebp)
  800c0c:	6a 58                	push   $0x58
  800c0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c11:	ff d0                	call   *%eax
  800c13:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c16:	83 ec 08             	sub    $0x8,%esp
  800c19:	ff 75 0c             	pushl  0xc(%ebp)
  800c1c:	6a 58                	push   $0x58
  800c1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c21:	ff d0                	call   *%eax
  800c23:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c26:	83 ec 08             	sub    $0x8,%esp
  800c29:	ff 75 0c             	pushl  0xc(%ebp)
  800c2c:	6a 58                	push   $0x58
  800c2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c31:	ff d0                	call   *%eax
  800c33:	83 c4 10             	add    $0x10,%esp
			break;
  800c36:	e9 ce 00 00 00       	jmp    800d09 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800c3b:	83 ec 08             	sub    $0x8,%esp
  800c3e:	ff 75 0c             	pushl  0xc(%ebp)
  800c41:	6a 30                	push   $0x30
  800c43:	8b 45 08             	mov    0x8(%ebp),%eax
  800c46:	ff d0                	call   *%eax
  800c48:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800c4b:	83 ec 08             	sub    $0x8,%esp
  800c4e:	ff 75 0c             	pushl  0xc(%ebp)
  800c51:	6a 78                	push   $0x78
  800c53:	8b 45 08             	mov    0x8(%ebp),%eax
  800c56:	ff d0                	call   *%eax
  800c58:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800c5b:	8b 45 14             	mov    0x14(%ebp),%eax
  800c5e:	83 c0 04             	add    $0x4,%eax
  800c61:	89 45 14             	mov    %eax,0x14(%ebp)
  800c64:	8b 45 14             	mov    0x14(%ebp),%eax
  800c67:	83 e8 04             	sub    $0x4,%eax
  800c6a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c6c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c6f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c76:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c7d:	eb 1f                	jmp    800c9e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c7f:	83 ec 08             	sub    $0x8,%esp
  800c82:	ff 75 e8             	pushl  -0x18(%ebp)
  800c85:	8d 45 14             	lea    0x14(%ebp),%eax
  800c88:	50                   	push   %eax
  800c89:	e8 e7 fb ff ff       	call   800875 <getuint>
  800c8e:	83 c4 10             	add    $0x10,%esp
  800c91:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c94:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c97:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c9e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800ca2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ca5:	83 ec 04             	sub    $0x4,%esp
  800ca8:	52                   	push   %edx
  800ca9:	ff 75 e4             	pushl  -0x1c(%ebp)
  800cac:	50                   	push   %eax
  800cad:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb0:	ff 75 f0             	pushl  -0x10(%ebp)
  800cb3:	ff 75 0c             	pushl  0xc(%ebp)
  800cb6:	ff 75 08             	pushl  0x8(%ebp)
  800cb9:	e8 00 fb ff ff       	call   8007be <printnum>
  800cbe:	83 c4 20             	add    $0x20,%esp
			break;
  800cc1:	eb 46                	jmp    800d09 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800cc3:	83 ec 08             	sub    $0x8,%esp
  800cc6:	ff 75 0c             	pushl  0xc(%ebp)
  800cc9:	53                   	push   %ebx
  800cca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccd:	ff d0                	call   *%eax
  800ccf:	83 c4 10             	add    $0x10,%esp
			break;
  800cd2:	eb 35                	jmp    800d09 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800cd4:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800cdb:	eb 2c                	jmp    800d09 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800cdd:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800ce4:	eb 23                	jmp    800d09 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800ce6:	83 ec 08             	sub    $0x8,%esp
  800ce9:	ff 75 0c             	pushl  0xc(%ebp)
  800cec:	6a 25                	push   $0x25
  800cee:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf1:	ff d0                	call   *%eax
  800cf3:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800cf6:	ff 4d 10             	decl   0x10(%ebp)
  800cf9:	eb 03                	jmp    800cfe <vprintfmt+0x3c3>
  800cfb:	ff 4d 10             	decl   0x10(%ebp)
  800cfe:	8b 45 10             	mov    0x10(%ebp),%eax
  800d01:	48                   	dec    %eax
  800d02:	8a 00                	mov    (%eax),%al
  800d04:	3c 25                	cmp    $0x25,%al
  800d06:	75 f3                	jne    800cfb <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800d08:	90                   	nop
		}
	}
  800d09:	e9 35 fc ff ff       	jmp    800943 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800d0e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800d0f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800d12:	5b                   	pop    %ebx
  800d13:	5e                   	pop    %esi
  800d14:	5d                   	pop    %ebp
  800d15:	c3                   	ret    

00800d16 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800d16:	55                   	push   %ebp
  800d17:	89 e5                	mov    %esp,%ebp
  800d19:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800d1c:	8d 45 10             	lea    0x10(%ebp),%eax
  800d1f:	83 c0 04             	add    $0x4,%eax
  800d22:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800d25:	8b 45 10             	mov    0x10(%ebp),%eax
  800d28:	ff 75 f4             	pushl  -0xc(%ebp)
  800d2b:	50                   	push   %eax
  800d2c:	ff 75 0c             	pushl  0xc(%ebp)
  800d2f:	ff 75 08             	pushl  0x8(%ebp)
  800d32:	e8 04 fc ff ff       	call   80093b <vprintfmt>
  800d37:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800d3a:	90                   	nop
  800d3b:	c9                   	leave  
  800d3c:	c3                   	ret    

00800d3d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800d3d:	55                   	push   %ebp
  800d3e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800d40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d43:	8b 40 08             	mov    0x8(%eax),%eax
  800d46:	8d 50 01             	lea    0x1(%eax),%edx
  800d49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d4c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800d4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d52:	8b 10                	mov    (%eax),%edx
  800d54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d57:	8b 40 04             	mov    0x4(%eax),%eax
  800d5a:	39 c2                	cmp    %eax,%edx
  800d5c:	73 12                	jae    800d70 <sprintputch+0x33>
		*b->buf++ = ch;
  800d5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d61:	8b 00                	mov    (%eax),%eax
  800d63:	8d 48 01             	lea    0x1(%eax),%ecx
  800d66:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d69:	89 0a                	mov    %ecx,(%edx)
  800d6b:	8b 55 08             	mov    0x8(%ebp),%edx
  800d6e:	88 10                	mov    %dl,(%eax)
}
  800d70:	90                   	nop
  800d71:	5d                   	pop    %ebp
  800d72:	c3                   	ret    

00800d73 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d73:	55                   	push   %ebp
  800d74:	89 e5                	mov    %esp,%ebp
  800d76:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d79:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d82:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d85:	8b 45 08             	mov    0x8(%ebp),%eax
  800d88:	01 d0                	add    %edx,%eax
  800d8a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d8d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d94:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d98:	74 06                	je     800da0 <vsnprintf+0x2d>
  800d9a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d9e:	7f 07                	jg     800da7 <vsnprintf+0x34>
		return -E_INVAL;
  800da0:	b8 03 00 00 00       	mov    $0x3,%eax
  800da5:	eb 20                	jmp    800dc7 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800da7:	ff 75 14             	pushl  0x14(%ebp)
  800daa:	ff 75 10             	pushl  0x10(%ebp)
  800dad:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800db0:	50                   	push   %eax
  800db1:	68 3d 0d 80 00       	push   $0x800d3d
  800db6:	e8 80 fb ff ff       	call   80093b <vprintfmt>
  800dbb:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800dbe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800dc1:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800dc4:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800dc7:	c9                   	leave  
  800dc8:	c3                   	ret    

00800dc9 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800dc9:	55                   	push   %ebp
  800dca:	89 e5                	mov    %esp,%ebp
  800dcc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800dcf:	8d 45 10             	lea    0x10(%ebp),%eax
  800dd2:	83 c0 04             	add    $0x4,%eax
  800dd5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800dd8:	8b 45 10             	mov    0x10(%ebp),%eax
  800ddb:	ff 75 f4             	pushl  -0xc(%ebp)
  800dde:	50                   	push   %eax
  800ddf:	ff 75 0c             	pushl  0xc(%ebp)
  800de2:	ff 75 08             	pushl  0x8(%ebp)
  800de5:	e8 89 ff ff ff       	call   800d73 <vsnprintf>
  800dea:	83 c4 10             	add    $0x10,%esp
  800ded:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800df0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800df3:	c9                   	leave  
  800df4:	c3                   	ret    

00800df5 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800df5:	55                   	push   %ebp
  800df6:	89 e5                	mov    %esp,%ebp
  800df8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800dfb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e02:	eb 06                	jmp    800e0a <strlen+0x15>
		n++;
  800e04:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800e07:	ff 45 08             	incl   0x8(%ebp)
  800e0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0d:	8a 00                	mov    (%eax),%al
  800e0f:	84 c0                	test   %al,%al
  800e11:	75 f1                	jne    800e04 <strlen+0xf>
		n++;
	return n;
  800e13:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e16:	c9                   	leave  
  800e17:	c3                   	ret    

00800e18 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800e18:	55                   	push   %ebp
  800e19:	89 e5                	mov    %esp,%ebp
  800e1b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e1e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e25:	eb 09                	jmp    800e30 <strnlen+0x18>
		n++;
  800e27:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e2a:	ff 45 08             	incl   0x8(%ebp)
  800e2d:	ff 4d 0c             	decl   0xc(%ebp)
  800e30:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e34:	74 09                	je     800e3f <strnlen+0x27>
  800e36:	8b 45 08             	mov    0x8(%ebp),%eax
  800e39:	8a 00                	mov    (%eax),%al
  800e3b:	84 c0                	test   %al,%al
  800e3d:	75 e8                	jne    800e27 <strnlen+0xf>
		n++;
	return n;
  800e3f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e42:	c9                   	leave  
  800e43:	c3                   	ret    

00800e44 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e44:	55                   	push   %ebp
  800e45:	89 e5                	mov    %esp,%ebp
  800e47:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e50:	90                   	nop
  800e51:	8b 45 08             	mov    0x8(%ebp),%eax
  800e54:	8d 50 01             	lea    0x1(%eax),%edx
  800e57:	89 55 08             	mov    %edx,0x8(%ebp)
  800e5a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e5d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e60:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e63:	8a 12                	mov    (%edx),%dl
  800e65:	88 10                	mov    %dl,(%eax)
  800e67:	8a 00                	mov    (%eax),%al
  800e69:	84 c0                	test   %al,%al
  800e6b:	75 e4                	jne    800e51 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e6d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e70:	c9                   	leave  
  800e71:	c3                   	ret    

00800e72 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e72:	55                   	push   %ebp
  800e73:	89 e5                	mov    %esp,%ebp
  800e75:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e7e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e85:	eb 1f                	jmp    800ea6 <strncpy+0x34>
		*dst++ = *src;
  800e87:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8a:	8d 50 01             	lea    0x1(%eax),%edx
  800e8d:	89 55 08             	mov    %edx,0x8(%ebp)
  800e90:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e93:	8a 12                	mov    (%edx),%dl
  800e95:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e97:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9a:	8a 00                	mov    (%eax),%al
  800e9c:	84 c0                	test   %al,%al
  800e9e:	74 03                	je     800ea3 <strncpy+0x31>
			src++;
  800ea0:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800ea3:	ff 45 fc             	incl   -0x4(%ebp)
  800ea6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ea9:	3b 45 10             	cmp    0x10(%ebp),%eax
  800eac:	72 d9                	jb     800e87 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800eae:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800eb1:	c9                   	leave  
  800eb2:	c3                   	ret    

00800eb3 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800eb3:	55                   	push   %ebp
  800eb4:	89 e5                	mov    %esp,%ebp
  800eb6:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800eb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800ebf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ec3:	74 30                	je     800ef5 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ec5:	eb 16                	jmp    800edd <strlcpy+0x2a>
			*dst++ = *src++;
  800ec7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eca:	8d 50 01             	lea    0x1(%eax),%edx
  800ecd:	89 55 08             	mov    %edx,0x8(%ebp)
  800ed0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ed3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ed6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ed9:	8a 12                	mov    (%edx),%dl
  800edb:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800edd:	ff 4d 10             	decl   0x10(%ebp)
  800ee0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee4:	74 09                	je     800eef <strlcpy+0x3c>
  800ee6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee9:	8a 00                	mov    (%eax),%al
  800eeb:	84 c0                	test   %al,%al
  800eed:	75 d8                	jne    800ec7 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800eef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef2:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ef5:	8b 55 08             	mov    0x8(%ebp),%edx
  800ef8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800efb:	29 c2                	sub    %eax,%edx
  800efd:	89 d0                	mov    %edx,%eax
}
  800eff:	c9                   	leave  
  800f00:	c3                   	ret    

00800f01 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800f01:	55                   	push   %ebp
  800f02:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800f04:	eb 06                	jmp    800f0c <strcmp+0xb>
		p++, q++;
  800f06:	ff 45 08             	incl   0x8(%ebp)
  800f09:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	8a 00                	mov    (%eax),%al
  800f11:	84 c0                	test   %al,%al
  800f13:	74 0e                	je     800f23 <strcmp+0x22>
  800f15:	8b 45 08             	mov    0x8(%ebp),%eax
  800f18:	8a 10                	mov    (%eax),%dl
  800f1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1d:	8a 00                	mov    (%eax),%al
  800f1f:	38 c2                	cmp    %al,%dl
  800f21:	74 e3                	je     800f06 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800f23:	8b 45 08             	mov    0x8(%ebp),%eax
  800f26:	8a 00                	mov    (%eax),%al
  800f28:	0f b6 d0             	movzbl %al,%edx
  800f2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2e:	8a 00                	mov    (%eax),%al
  800f30:	0f b6 c0             	movzbl %al,%eax
  800f33:	29 c2                	sub    %eax,%edx
  800f35:	89 d0                	mov    %edx,%eax
}
  800f37:	5d                   	pop    %ebp
  800f38:	c3                   	ret    

00800f39 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f39:	55                   	push   %ebp
  800f3a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f3c:	eb 09                	jmp    800f47 <strncmp+0xe>
		n--, p++, q++;
  800f3e:	ff 4d 10             	decl   0x10(%ebp)
  800f41:	ff 45 08             	incl   0x8(%ebp)
  800f44:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f47:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f4b:	74 17                	je     800f64 <strncmp+0x2b>
  800f4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f50:	8a 00                	mov    (%eax),%al
  800f52:	84 c0                	test   %al,%al
  800f54:	74 0e                	je     800f64 <strncmp+0x2b>
  800f56:	8b 45 08             	mov    0x8(%ebp),%eax
  800f59:	8a 10                	mov    (%eax),%dl
  800f5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5e:	8a 00                	mov    (%eax),%al
  800f60:	38 c2                	cmp    %al,%dl
  800f62:	74 da                	je     800f3e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f64:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f68:	75 07                	jne    800f71 <strncmp+0x38>
		return 0;
  800f6a:	b8 00 00 00 00       	mov    $0x0,%eax
  800f6f:	eb 14                	jmp    800f85 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f71:	8b 45 08             	mov    0x8(%ebp),%eax
  800f74:	8a 00                	mov    (%eax),%al
  800f76:	0f b6 d0             	movzbl %al,%edx
  800f79:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7c:	8a 00                	mov    (%eax),%al
  800f7e:	0f b6 c0             	movzbl %al,%eax
  800f81:	29 c2                	sub    %eax,%edx
  800f83:	89 d0                	mov    %edx,%eax
}
  800f85:	5d                   	pop    %ebp
  800f86:	c3                   	ret    

00800f87 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f87:	55                   	push   %ebp
  800f88:	89 e5                	mov    %esp,%ebp
  800f8a:	83 ec 04             	sub    $0x4,%esp
  800f8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f90:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f93:	eb 12                	jmp    800fa7 <strchr+0x20>
		if (*s == c)
  800f95:	8b 45 08             	mov    0x8(%ebp),%eax
  800f98:	8a 00                	mov    (%eax),%al
  800f9a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f9d:	75 05                	jne    800fa4 <strchr+0x1d>
			return (char *) s;
  800f9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa2:	eb 11                	jmp    800fb5 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800fa4:	ff 45 08             	incl   0x8(%ebp)
  800fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800faa:	8a 00                	mov    (%eax),%al
  800fac:	84 c0                	test   %al,%al
  800fae:	75 e5                	jne    800f95 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800fb0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800fb5:	c9                   	leave  
  800fb6:	c3                   	ret    

00800fb7 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800fb7:	55                   	push   %ebp
  800fb8:	89 e5                	mov    %esp,%ebp
  800fba:	83 ec 04             	sub    $0x4,%esp
  800fbd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc0:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800fc3:	eb 0d                	jmp    800fd2 <strfind+0x1b>
		if (*s == c)
  800fc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc8:	8a 00                	mov    (%eax),%al
  800fca:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fcd:	74 0e                	je     800fdd <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800fcf:	ff 45 08             	incl   0x8(%ebp)
  800fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd5:	8a 00                	mov    (%eax),%al
  800fd7:	84 c0                	test   %al,%al
  800fd9:	75 ea                	jne    800fc5 <strfind+0xe>
  800fdb:	eb 01                	jmp    800fde <strfind+0x27>
		if (*s == c)
			break;
  800fdd:	90                   	nop
	return (char *) s;
  800fde:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fe1:	c9                   	leave  
  800fe2:	c3                   	ret    

00800fe3 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fe3:	55                   	push   %ebp
  800fe4:	89 e5                	mov    %esp,%ebp
  800fe6:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fe9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fec:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fef:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff3:	76 63                	jbe    801058 <memset+0x75>
		uint64 data_block = c;
  800ff5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff8:	99                   	cltd   
  800ff9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ffc:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801002:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801005:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801009:	c1 e0 08             	shl    $0x8,%eax
  80100c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80100f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801012:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801015:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801018:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80101c:	c1 e0 10             	shl    $0x10,%eax
  80101f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801022:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801025:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801028:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80102b:	89 c2                	mov    %eax,%edx
  80102d:	b8 00 00 00 00       	mov    $0x0,%eax
  801032:	09 45 f0             	or     %eax,-0x10(%ebp)
  801035:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801038:	eb 18                	jmp    801052 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80103a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80103d:	8d 41 08             	lea    0x8(%ecx),%eax
  801040:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801043:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801046:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801049:	89 01                	mov    %eax,(%ecx)
  80104b:	89 51 04             	mov    %edx,0x4(%ecx)
  80104e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801052:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801056:	77 e2                	ja     80103a <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801058:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80105c:	74 23                	je     801081 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80105e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801061:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801064:	eb 0e                	jmp    801074 <memset+0x91>
			*p8++ = (uint8)c;
  801066:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801069:	8d 50 01             	lea    0x1(%eax),%edx
  80106c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80106f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801072:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801074:	8b 45 10             	mov    0x10(%ebp),%eax
  801077:	8d 50 ff             	lea    -0x1(%eax),%edx
  80107a:	89 55 10             	mov    %edx,0x10(%ebp)
  80107d:	85 c0                	test   %eax,%eax
  80107f:	75 e5                	jne    801066 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801081:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801084:	c9                   	leave  
  801085:	c3                   	ret    

00801086 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801086:	55                   	push   %ebp
  801087:	89 e5                	mov    %esp,%ebp
  801089:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80108c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801092:	8b 45 08             	mov    0x8(%ebp),%eax
  801095:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801098:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80109c:	76 24                	jbe    8010c2 <memcpy+0x3c>
		while(n >= 8){
  80109e:	eb 1c                	jmp    8010bc <memcpy+0x36>
			*d64 = *s64;
  8010a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a3:	8b 50 04             	mov    0x4(%eax),%edx
  8010a6:	8b 00                	mov    (%eax),%eax
  8010a8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8010ab:	89 01                	mov    %eax,(%ecx)
  8010ad:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8010b0:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8010b4:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8010b8:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8010bc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010c0:	77 de                	ja     8010a0 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8010c2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010c6:	74 31                	je     8010f9 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8010ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8010d4:	eb 16                	jmp    8010ec <memcpy+0x66>
			*d8++ = *s8++;
  8010d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010d9:	8d 50 01             	lea    0x1(%eax),%edx
  8010dc:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8010df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010e5:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010e8:	8a 12                	mov    (%edx),%dl
  8010ea:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ef:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f2:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f5:	85 c0                	test   %eax,%eax
  8010f7:	75 dd                	jne    8010d6 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010f9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010fc:	c9                   	leave  
  8010fd:	c3                   	ret    

008010fe <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010fe:	55                   	push   %ebp
  8010ff:	89 e5                	mov    %esp,%ebp
  801101:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801104:	8b 45 0c             	mov    0xc(%ebp),%eax
  801107:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80110a:	8b 45 08             	mov    0x8(%ebp),%eax
  80110d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801110:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801113:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801116:	73 50                	jae    801168 <memmove+0x6a>
  801118:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80111b:	8b 45 10             	mov    0x10(%ebp),%eax
  80111e:	01 d0                	add    %edx,%eax
  801120:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801123:	76 43                	jbe    801168 <memmove+0x6a>
		s += n;
  801125:	8b 45 10             	mov    0x10(%ebp),%eax
  801128:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80112b:	8b 45 10             	mov    0x10(%ebp),%eax
  80112e:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801131:	eb 10                	jmp    801143 <memmove+0x45>
			*--d = *--s;
  801133:	ff 4d f8             	decl   -0x8(%ebp)
  801136:	ff 4d fc             	decl   -0x4(%ebp)
  801139:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80113c:	8a 10                	mov    (%eax),%dl
  80113e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801141:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801143:	8b 45 10             	mov    0x10(%ebp),%eax
  801146:	8d 50 ff             	lea    -0x1(%eax),%edx
  801149:	89 55 10             	mov    %edx,0x10(%ebp)
  80114c:	85 c0                	test   %eax,%eax
  80114e:	75 e3                	jne    801133 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801150:	eb 23                	jmp    801175 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801152:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801155:	8d 50 01             	lea    0x1(%eax),%edx
  801158:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80115b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80115e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801161:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801164:	8a 12                	mov    (%edx),%dl
  801166:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801168:	8b 45 10             	mov    0x10(%ebp),%eax
  80116b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80116e:	89 55 10             	mov    %edx,0x10(%ebp)
  801171:	85 c0                	test   %eax,%eax
  801173:	75 dd                	jne    801152 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801175:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801178:	c9                   	leave  
  801179:	c3                   	ret    

0080117a <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80117a:	55                   	push   %ebp
  80117b:	89 e5                	mov    %esp,%ebp
  80117d:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801180:	8b 45 08             	mov    0x8(%ebp),%eax
  801183:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801186:	8b 45 0c             	mov    0xc(%ebp),%eax
  801189:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80118c:	eb 2a                	jmp    8011b8 <memcmp+0x3e>
		if (*s1 != *s2)
  80118e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801191:	8a 10                	mov    (%eax),%dl
  801193:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801196:	8a 00                	mov    (%eax),%al
  801198:	38 c2                	cmp    %al,%dl
  80119a:	74 16                	je     8011b2 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80119c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80119f:	8a 00                	mov    (%eax),%al
  8011a1:	0f b6 d0             	movzbl %al,%edx
  8011a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011a7:	8a 00                	mov    (%eax),%al
  8011a9:	0f b6 c0             	movzbl %al,%eax
  8011ac:	29 c2                	sub    %eax,%edx
  8011ae:	89 d0                	mov    %edx,%eax
  8011b0:	eb 18                	jmp    8011ca <memcmp+0x50>
		s1++, s2++;
  8011b2:	ff 45 fc             	incl   -0x4(%ebp)
  8011b5:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8011b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011bb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011be:	89 55 10             	mov    %edx,0x10(%ebp)
  8011c1:	85 c0                	test   %eax,%eax
  8011c3:	75 c9                	jne    80118e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8011c5:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011ca:	c9                   	leave  
  8011cb:	c3                   	ret    

008011cc <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8011cc:	55                   	push   %ebp
  8011cd:	89 e5                	mov    %esp,%ebp
  8011cf:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011d2:	8b 55 08             	mov    0x8(%ebp),%edx
  8011d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d8:	01 d0                	add    %edx,%eax
  8011da:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011dd:	eb 15                	jmp    8011f4 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011df:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e2:	8a 00                	mov    (%eax),%al
  8011e4:	0f b6 d0             	movzbl %al,%edx
  8011e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011ea:	0f b6 c0             	movzbl %al,%eax
  8011ed:	39 c2                	cmp    %eax,%edx
  8011ef:	74 0d                	je     8011fe <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011f1:	ff 45 08             	incl   0x8(%ebp)
  8011f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011fa:	72 e3                	jb     8011df <memfind+0x13>
  8011fc:	eb 01                	jmp    8011ff <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011fe:	90                   	nop
	return (void *) s;
  8011ff:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801202:	c9                   	leave  
  801203:	c3                   	ret    

00801204 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801204:	55                   	push   %ebp
  801205:	89 e5                	mov    %esp,%ebp
  801207:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80120a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801211:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801218:	eb 03                	jmp    80121d <strtol+0x19>
		s++;
  80121a:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80121d:	8b 45 08             	mov    0x8(%ebp),%eax
  801220:	8a 00                	mov    (%eax),%al
  801222:	3c 20                	cmp    $0x20,%al
  801224:	74 f4                	je     80121a <strtol+0x16>
  801226:	8b 45 08             	mov    0x8(%ebp),%eax
  801229:	8a 00                	mov    (%eax),%al
  80122b:	3c 09                	cmp    $0x9,%al
  80122d:	74 eb                	je     80121a <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80122f:	8b 45 08             	mov    0x8(%ebp),%eax
  801232:	8a 00                	mov    (%eax),%al
  801234:	3c 2b                	cmp    $0x2b,%al
  801236:	75 05                	jne    80123d <strtol+0x39>
		s++;
  801238:	ff 45 08             	incl   0x8(%ebp)
  80123b:	eb 13                	jmp    801250 <strtol+0x4c>
	else if (*s == '-')
  80123d:	8b 45 08             	mov    0x8(%ebp),%eax
  801240:	8a 00                	mov    (%eax),%al
  801242:	3c 2d                	cmp    $0x2d,%al
  801244:	75 0a                	jne    801250 <strtol+0x4c>
		s++, neg = 1;
  801246:	ff 45 08             	incl   0x8(%ebp)
  801249:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801250:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801254:	74 06                	je     80125c <strtol+0x58>
  801256:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80125a:	75 20                	jne    80127c <strtol+0x78>
  80125c:	8b 45 08             	mov    0x8(%ebp),%eax
  80125f:	8a 00                	mov    (%eax),%al
  801261:	3c 30                	cmp    $0x30,%al
  801263:	75 17                	jne    80127c <strtol+0x78>
  801265:	8b 45 08             	mov    0x8(%ebp),%eax
  801268:	40                   	inc    %eax
  801269:	8a 00                	mov    (%eax),%al
  80126b:	3c 78                	cmp    $0x78,%al
  80126d:	75 0d                	jne    80127c <strtol+0x78>
		s += 2, base = 16;
  80126f:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801273:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80127a:	eb 28                	jmp    8012a4 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80127c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801280:	75 15                	jne    801297 <strtol+0x93>
  801282:	8b 45 08             	mov    0x8(%ebp),%eax
  801285:	8a 00                	mov    (%eax),%al
  801287:	3c 30                	cmp    $0x30,%al
  801289:	75 0c                	jne    801297 <strtol+0x93>
		s++, base = 8;
  80128b:	ff 45 08             	incl   0x8(%ebp)
  80128e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801295:	eb 0d                	jmp    8012a4 <strtol+0xa0>
	else if (base == 0)
  801297:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80129b:	75 07                	jne    8012a4 <strtol+0xa0>
		base = 10;
  80129d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8012a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a7:	8a 00                	mov    (%eax),%al
  8012a9:	3c 2f                	cmp    $0x2f,%al
  8012ab:	7e 19                	jle    8012c6 <strtol+0xc2>
  8012ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b0:	8a 00                	mov    (%eax),%al
  8012b2:	3c 39                	cmp    $0x39,%al
  8012b4:	7f 10                	jg     8012c6 <strtol+0xc2>
			dig = *s - '0';
  8012b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b9:	8a 00                	mov    (%eax),%al
  8012bb:	0f be c0             	movsbl %al,%eax
  8012be:	83 e8 30             	sub    $0x30,%eax
  8012c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012c4:	eb 42                	jmp    801308 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c9:	8a 00                	mov    (%eax),%al
  8012cb:	3c 60                	cmp    $0x60,%al
  8012cd:	7e 19                	jle    8012e8 <strtol+0xe4>
  8012cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d2:	8a 00                	mov    (%eax),%al
  8012d4:	3c 7a                	cmp    $0x7a,%al
  8012d6:	7f 10                	jg     8012e8 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012db:	8a 00                	mov    (%eax),%al
  8012dd:	0f be c0             	movsbl %al,%eax
  8012e0:	83 e8 57             	sub    $0x57,%eax
  8012e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012e6:	eb 20                	jmp    801308 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012eb:	8a 00                	mov    (%eax),%al
  8012ed:	3c 40                	cmp    $0x40,%al
  8012ef:	7e 39                	jle    80132a <strtol+0x126>
  8012f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f4:	8a 00                	mov    (%eax),%al
  8012f6:	3c 5a                	cmp    $0x5a,%al
  8012f8:	7f 30                	jg     80132a <strtol+0x126>
			dig = *s - 'A' + 10;
  8012fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fd:	8a 00                	mov    (%eax),%al
  8012ff:	0f be c0             	movsbl %al,%eax
  801302:	83 e8 37             	sub    $0x37,%eax
  801305:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801308:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80130b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80130e:	7d 19                	jge    801329 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801310:	ff 45 08             	incl   0x8(%ebp)
  801313:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801316:	0f af 45 10          	imul   0x10(%ebp),%eax
  80131a:	89 c2                	mov    %eax,%edx
  80131c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80131f:	01 d0                	add    %edx,%eax
  801321:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801324:	e9 7b ff ff ff       	jmp    8012a4 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801329:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80132a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80132e:	74 08                	je     801338 <strtol+0x134>
		*endptr = (char *) s;
  801330:	8b 45 0c             	mov    0xc(%ebp),%eax
  801333:	8b 55 08             	mov    0x8(%ebp),%edx
  801336:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801338:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80133c:	74 07                	je     801345 <strtol+0x141>
  80133e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801341:	f7 d8                	neg    %eax
  801343:	eb 03                	jmp    801348 <strtol+0x144>
  801345:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801348:	c9                   	leave  
  801349:	c3                   	ret    

0080134a <ltostr>:

void
ltostr(long value, char *str)
{
  80134a:	55                   	push   %ebp
  80134b:	89 e5                	mov    %esp,%ebp
  80134d:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801350:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801357:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80135e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801362:	79 13                	jns    801377 <ltostr+0x2d>
	{
		neg = 1;
  801364:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80136b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136e:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801371:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801374:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801377:	8b 45 08             	mov    0x8(%ebp),%eax
  80137a:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80137f:	99                   	cltd   
  801380:	f7 f9                	idiv   %ecx
  801382:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801385:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801388:	8d 50 01             	lea    0x1(%eax),%edx
  80138b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80138e:	89 c2                	mov    %eax,%edx
  801390:	8b 45 0c             	mov    0xc(%ebp),%eax
  801393:	01 d0                	add    %edx,%eax
  801395:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801398:	83 c2 30             	add    $0x30,%edx
  80139b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80139d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8013a0:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8013a5:	f7 e9                	imul   %ecx
  8013a7:	c1 fa 02             	sar    $0x2,%edx
  8013aa:	89 c8                	mov    %ecx,%eax
  8013ac:	c1 f8 1f             	sar    $0x1f,%eax
  8013af:	29 c2                	sub    %eax,%edx
  8013b1:	89 d0                	mov    %edx,%eax
  8013b3:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8013b6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013ba:	75 bb                	jne    801377 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8013bc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8013c3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c6:	48                   	dec    %eax
  8013c7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8013ca:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013ce:	74 3d                	je     80140d <ltostr+0xc3>
		start = 1 ;
  8013d0:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013d7:	eb 34                	jmp    80140d <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013d9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013df:	01 d0                	add    %edx,%eax
  8013e1:	8a 00                	mov    (%eax),%al
  8013e3:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013e6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ec:	01 c2                	add    %eax,%edx
  8013ee:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f4:	01 c8                	add    %ecx,%eax
  8013f6:	8a 00                	mov    (%eax),%al
  8013f8:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013fa:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801400:	01 c2                	add    %eax,%edx
  801402:	8a 45 eb             	mov    -0x15(%ebp),%al
  801405:	88 02                	mov    %al,(%edx)
		start++ ;
  801407:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80140a:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80140d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801410:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801413:	7c c4                	jl     8013d9 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801415:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801418:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141b:	01 d0                	add    %edx,%eax
  80141d:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801420:	90                   	nop
  801421:	c9                   	leave  
  801422:	c3                   	ret    

00801423 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801423:	55                   	push   %ebp
  801424:	89 e5                	mov    %esp,%ebp
  801426:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801429:	ff 75 08             	pushl  0x8(%ebp)
  80142c:	e8 c4 f9 ff ff       	call   800df5 <strlen>
  801431:	83 c4 04             	add    $0x4,%esp
  801434:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801437:	ff 75 0c             	pushl  0xc(%ebp)
  80143a:	e8 b6 f9 ff ff       	call   800df5 <strlen>
  80143f:	83 c4 04             	add    $0x4,%esp
  801442:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801445:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80144c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801453:	eb 17                	jmp    80146c <strcconcat+0x49>
		final[s] = str1[s] ;
  801455:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801458:	8b 45 10             	mov    0x10(%ebp),%eax
  80145b:	01 c2                	add    %eax,%edx
  80145d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801460:	8b 45 08             	mov    0x8(%ebp),%eax
  801463:	01 c8                	add    %ecx,%eax
  801465:	8a 00                	mov    (%eax),%al
  801467:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801469:	ff 45 fc             	incl   -0x4(%ebp)
  80146c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80146f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801472:	7c e1                	jl     801455 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801474:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80147b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801482:	eb 1f                	jmp    8014a3 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801484:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801487:	8d 50 01             	lea    0x1(%eax),%edx
  80148a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80148d:	89 c2                	mov    %eax,%edx
  80148f:	8b 45 10             	mov    0x10(%ebp),%eax
  801492:	01 c2                	add    %eax,%edx
  801494:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801497:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149a:	01 c8                	add    %ecx,%eax
  80149c:	8a 00                	mov    (%eax),%al
  80149e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8014a0:	ff 45 f8             	incl   -0x8(%ebp)
  8014a3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014a6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014a9:	7c d9                	jl     801484 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8014ab:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8014b1:	01 d0                	add    %edx,%eax
  8014b3:	c6 00 00             	movb   $0x0,(%eax)
}
  8014b6:	90                   	nop
  8014b7:	c9                   	leave  
  8014b8:	c3                   	ret    

008014b9 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8014b9:	55                   	push   %ebp
  8014ba:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8014bc:	8b 45 14             	mov    0x14(%ebp),%eax
  8014bf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8014c5:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c8:	8b 00                	mov    (%eax),%eax
  8014ca:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d4:	01 d0                	add    %edx,%eax
  8014d6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014dc:	eb 0c                	jmp    8014ea <strsplit+0x31>
			*string++ = 0;
  8014de:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e1:	8d 50 01             	lea    0x1(%eax),%edx
  8014e4:	89 55 08             	mov    %edx,0x8(%ebp)
  8014e7:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ed:	8a 00                	mov    (%eax),%al
  8014ef:	84 c0                	test   %al,%al
  8014f1:	74 18                	je     80150b <strsplit+0x52>
  8014f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f6:	8a 00                	mov    (%eax),%al
  8014f8:	0f be c0             	movsbl %al,%eax
  8014fb:	50                   	push   %eax
  8014fc:	ff 75 0c             	pushl  0xc(%ebp)
  8014ff:	e8 83 fa ff ff       	call   800f87 <strchr>
  801504:	83 c4 08             	add    $0x8,%esp
  801507:	85 c0                	test   %eax,%eax
  801509:	75 d3                	jne    8014de <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80150b:	8b 45 08             	mov    0x8(%ebp),%eax
  80150e:	8a 00                	mov    (%eax),%al
  801510:	84 c0                	test   %al,%al
  801512:	74 5a                	je     80156e <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801514:	8b 45 14             	mov    0x14(%ebp),%eax
  801517:	8b 00                	mov    (%eax),%eax
  801519:	83 f8 0f             	cmp    $0xf,%eax
  80151c:	75 07                	jne    801525 <strsplit+0x6c>
		{
			return 0;
  80151e:	b8 00 00 00 00       	mov    $0x0,%eax
  801523:	eb 66                	jmp    80158b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801525:	8b 45 14             	mov    0x14(%ebp),%eax
  801528:	8b 00                	mov    (%eax),%eax
  80152a:	8d 48 01             	lea    0x1(%eax),%ecx
  80152d:	8b 55 14             	mov    0x14(%ebp),%edx
  801530:	89 0a                	mov    %ecx,(%edx)
  801532:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801539:	8b 45 10             	mov    0x10(%ebp),%eax
  80153c:	01 c2                	add    %eax,%edx
  80153e:	8b 45 08             	mov    0x8(%ebp),%eax
  801541:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801543:	eb 03                	jmp    801548 <strsplit+0x8f>
			string++;
  801545:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801548:	8b 45 08             	mov    0x8(%ebp),%eax
  80154b:	8a 00                	mov    (%eax),%al
  80154d:	84 c0                	test   %al,%al
  80154f:	74 8b                	je     8014dc <strsplit+0x23>
  801551:	8b 45 08             	mov    0x8(%ebp),%eax
  801554:	8a 00                	mov    (%eax),%al
  801556:	0f be c0             	movsbl %al,%eax
  801559:	50                   	push   %eax
  80155a:	ff 75 0c             	pushl  0xc(%ebp)
  80155d:	e8 25 fa ff ff       	call   800f87 <strchr>
  801562:	83 c4 08             	add    $0x8,%esp
  801565:	85 c0                	test   %eax,%eax
  801567:	74 dc                	je     801545 <strsplit+0x8c>
			string++;
	}
  801569:	e9 6e ff ff ff       	jmp    8014dc <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80156e:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80156f:	8b 45 14             	mov    0x14(%ebp),%eax
  801572:	8b 00                	mov    (%eax),%eax
  801574:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80157b:	8b 45 10             	mov    0x10(%ebp),%eax
  80157e:	01 d0                	add    %edx,%eax
  801580:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801586:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80158b:	c9                   	leave  
  80158c:	c3                   	ret    

0080158d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80158d:	55                   	push   %ebp
  80158e:	89 e5                	mov    %esp,%ebp
  801590:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801593:	8b 45 08             	mov    0x8(%ebp),%eax
  801596:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801599:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015a0:	eb 4a                	jmp    8015ec <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8015a2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a8:	01 c2                	add    %eax,%edx
  8015aa:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b0:	01 c8                	add    %ecx,%eax
  8015b2:	8a 00                	mov    (%eax),%al
  8015b4:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8015b6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015bc:	01 d0                	add    %edx,%eax
  8015be:	8a 00                	mov    (%eax),%al
  8015c0:	3c 40                	cmp    $0x40,%al
  8015c2:	7e 25                	jle    8015e9 <str2lower+0x5c>
  8015c4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ca:	01 d0                	add    %edx,%eax
  8015cc:	8a 00                	mov    (%eax),%al
  8015ce:	3c 5a                	cmp    $0x5a,%al
  8015d0:	7f 17                	jg     8015e9 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8015d2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d8:	01 d0                	add    %edx,%eax
  8015da:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015dd:	8b 55 08             	mov    0x8(%ebp),%edx
  8015e0:	01 ca                	add    %ecx,%edx
  8015e2:	8a 12                	mov    (%edx),%dl
  8015e4:	83 c2 20             	add    $0x20,%edx
  8015e7:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015e9:	ff 45 fc             	incl   -0x4(%ebp)
  8015ec:	ff 75 0c             	pushl  0xc(%ebp)
  8015ef:	e8 01 f8 ff ff       	call   800df5 <strlen>
  8015f4:	83 c4 04             	add    $0x4,%esp
  8015f7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015fa:	7f a6                	jg     8015a2 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015ff:	c9                   	leave  
  801600:	c3                   	ret    

00801601 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801601:	55                   	push   %ebp
  801602:	89 e5                	mov    %esp,%ebp
  801604:	57                   	push   %edi
  801605:	56                   	push   %esi
  801606:	53                   	push   %ebx
  801607:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80160a:	8b 45 08             	mov    0x8(%ebp),%eax
  80160d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801610:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801613:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801616:	8b 7d 18             	mov    0x18(%ebp),%edi
  801619:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80161c:	cd 30                	int    $0x30
  80161e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801621:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801624:	83 c4 10             	add    $0x10,%esp
  801627:	5b                   	pop    %ebx
  801628:	5e                   	pop    %esi
  801629:	5f                   	pop    %edi
  80162a:	5d                   	pop    %ebp
  80162b:	c3                   	ret    

0080162c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80162c:	55                   	push   %ebp
  80162d:	89 e5                	mov    %esp,%ebp
  80162f:	83 ec 04             	sub    $0x4,%esp
  801632:	8b 45 10             	mov    0x10(%ebp),%eax
  801635:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801638:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80163b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80163f:	8b 45 08             	mov    0x8(%ebp),%eax
  801642:	6a 00                	push   $0x0
  801644:	51                   	push   %ecx
  801645:	52                   	push   %edx
  801646:	ff 75 0c             	pushl  0xc(%ebp)
  801649:	50                   	push   %eax
  80164a:	6a 00                	push   $0x0
  80164c:	e8 b0 ff ff ff       	call   801601 <syscall>
  801651:	83 c4 18             	add    $0x18,%esp
}
  801654:	90                   	nop
  801655:	c9                   	leave  
  801656:	c3                   	ret    

00801657 <sys_cgetc>:

int
sys_cgetc(void)
{
  801657:	55                   	push   %ebp
  801658:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80165a:	6a 00                	push   $0x0
  80165c:	6a 00                	push   $0x0
  80165e:	6a 00                	push   $0x0
  801660:	6a 00                	push   $0x0
  801662:	6a 00                	push   $0x0
  801664:	6a 02                	push   $0x2
  801666:	e8 96 ff ff ff       	call   801601 <syscall>
  80166b:	83 c4 18             	add    $0x18,%esp
}
  80166e:	c9                   	leave  
  80166f:	c3                   	ret    

00801670 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801670:	55                   	push   %ebp
  801671:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801673:	6a 00                	push   $0x0
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	6a 00                	push   $0x0
  80167d:	6a 03                	push   $0x3
  80167f:	e8 7d ff ff ff       	call   801601 <syscall>
  801684:	83 c4 18             	add    $0x18,%esp
}
  801687:	90                   	nop
  801688:	c9                   	leave  
  801689:	c3                   	ret    

0080168a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80168a:	55                   	push   %ebp
  80168b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80168d:	6a 00                	push   $0x0
  80168f:	6a 00                	push   $0x0
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	6a 00                	push   $0x0
  801697:	6a 04                	push   $0x4
  801699:	e8 63 ff ff ff       	call   801601 <syscall>
  80169e:	83 c4 18             	add    $0x18,%esp
}
  8016a1:	90                   	nop
  8016a2:	c9                   	leave  
  8016a3:	c3                   	ret    

008016a4 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8016a4:	55                   	push   %ebp
  8016a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8016a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ad:	6a 00                	push   $0x0
  8016af:	6a 00                	push   $0x0
  8016b1:	6a 00                	push   $0x0
  8016b3:	52                   	push   %edx
  8016b4:	50                   	push   %eax
  8016b5:	6a 08                	push   $0x8
  8016b7:	e8 45 ff ff ff       	call   801601 <syscall>
  8016bc:	83 c4 18             	add    $0x18,%esp
}
  8016bf:	c9                   	leave  
  8016c0:	c3                   	ret    

008016c1 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8016c1:	55                   	push   %ebp
  8016c2:	89 e5                	mov    %esp,%ebp
  8016c4:	56                   	push   %esi
  8016c5:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8016c6:	8b 75 18             	mov    0x18(%ebp),%esi
  8016c9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016cc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d5:	56                   	push   %esi
  8016d6:	53                   	push   %ebx
  8016d7:	51                   	push   %ecx
  8016d8:	52                   	push   %edx
  8016d9:	50                   	push   %eax
  8016da:	6a 09                	push   $0x9
  8016dc:	e8 20 ff ff ff       	call   801601 <syscall>
  8016e1:	83 c4 18             	add    $0x18,%esp
}
  8016e4:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8016e7:	5b                   	pop    %ebx
  8016e8:	5e                   	pop    %esi
  8016e9:	5d                   	pop    %ebp
  8016ea:	c3                   	ret    

008016eb <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8016eb:	55                   	push   %ebp
  8016ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8016ee:	6a 00                	push   $0x0
  8016f0:	6a 00                	push   $0x0
  8016f2:	6a 00                	push   $0x0
  8016f4:	6a 00                	push   $0x0
  8016f6:	ff 75 08             	pushl  0x8(%ebp)
  8016f9:	6a 0a                	push   $0xa
  8016fb:	e8 01 ff ff ff       	call   801601 <syscall>
  801700:	83 c4 18             	add    $0x18,%esp
}
  801703:	c9                   	leave  
  801704:	c3                   	ret    

00801705 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801705:	55                   	push   %ebp
  801706:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801708:	6a 00                	push   $0x0
  80170a:	6a 00                	push   $0x0
  80170c:	6a 00                	push   $0x0
  80170e:	ff 75 0c             	pushl  0xc(%ebp)
  801711:	ff 75 08             	pushl  0x8(%ebp)
  801714:	6a 0b                	push   $0xb
  801716:	e8 e6 fe ff ff       	call   801601 <syscall>
  80171b:	83 c4 18             	add    $0x18,%esp
}
  80171e:	c9                   	leave  
  80171f:	c3                   	ret    

00801720 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801720:	55                   	push   %ebp
  801721:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801723:	6a 00                	push   $0x0
  801725:	6a 00                	push   $0x0
  801727:	6a 00                	push   $0x0
  801729:	6a 00                	push   $0x0
  80172b:	6a 00                	push   $0x0
  80172d:	6a 0c                	push   $0xc
  80172f:	e8 cd fe ff ff       	call   801601 <syscall>
  801734:	83 c4 18             	add    $0x18,%esp
}
  801737:	c9                   	leave  
  801738:	c3                   	ret    

00801739 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801739:	55                   	push   %ebp
  80173a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80173c:	6a 00                	push   $0x0
  80173e:	6a 00                	push   $0x0
  801740:	6a 00                	push   $0x0
  801742:	6a 00                	push   $0x0
  801744:	6a 00                	push   $0x0
  801746:	6a 0d                	push   $0xd
  801748:	e8 b4 fe ff ff       	call   801601 <syscall>
  80174d:	83 c4 18             	add    $0x18,%esp
}
  801750:	c9                   	leave  
  801751:	c3                   	ret    

00801752 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801752:	55                   	push   %ebp
  801753:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801755:	6a 00                	push   $0x0
  801757:	6a 00                	push   $0x0
  801759:	6a 00                	push   $0x0
  80175b:	6a 00                	push   $0x0
  80175d:	6a 00                	push   $0x0
  80175f:	6a 0e                	push   $0xe
  801761:	e8 9b fe ff ff       	call   801601 <syscall>
  801766:	83 c4 18             	add    $0x18,%esp
}
  801769:	c9                   	leave  
  80176a:	c3                   	ret    

0080176b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80176b:	55                   	push   %ebp
  80176c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80176e:	6a 00                	push   $0x0
  801770:	6a 00                	push   $0x0
  801772:	6a 00                	push   $0x0
  801774:	6a 00                	push   $0x0
  801776:	6a 00                	push   $0x0
  801778:	6a 0f                	push   $0xf
  80177a:	e8 82 fe ff ff       	call   801601 <syscall>
  80177f:	83 c4 18             	add    $0x18,%esp
}
  801782:	c9                   	leave  
  801783:	c3                   	ret    

00801784 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801784:	55                   	push   %ebp
  801785:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801787:	6a 00                	push   $0x0
  801789:	6a 00                	push   $0x0
  80178b:	6a 00                	push   $0x0
  80178d:	6a 00                	push   $0x0
  80178f:	ff 75 08             	pushl  0x8(%ebp)
  801792:	6a 10                	push   $0x10
  801794:	e8 68 fe ff ff       	call   801601 <syscall>
  801799:	83 c4 18             	add    $0x18,%esp
}
  80179c:	c9                   	leave  
  80179d:	c3                   	ret    

0080179e <sys_scarce_memory>:

void sys_scarce_memory()
{
  80179e:	55                   	push   %ebp
  80179f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8017a1:	6a 00                	push   $0x0
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 00                	push   $0x0
  8017ab:	6a 11                	push   $0x11
  8017ad:	e8 4f fe ff ff       	call   801601 <syscall>
  8017b2:	83 c4 18             	add    $0x18,%esp
}
  8017b5:	90                   	nop
  8017b6:	c9                   	leave  
  8017b7:	c3                   	ret    

008017b8 <sys_cputc>:

void
sys_cputc(const char c)
{
  8017b8:	55                   	push   %ebp
  8017b9:	89 e5                	mov    %esp,%ebp
  8017bb:	83 ec 04             	sub    $0x4,%esp
  8017be:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8017c4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8017c8:	6a 00                	push   $0x0
  8017ca:	6a 00                	push   $0x0
  8017cc:	6a 00                	push   $0x0
  8017ce:	6a 00                	push   $0x0
  8017d0:	50                   	push   %eax
  8017d1:	6a 01                	push   $0x1
  8017d3:	e8 29 fe ff ff       	call   801601 <syscall>
  8017d8:	83 c4 18             	add    $0x18,%esp
}
  8017db:	90                   	nop
  8017dc:	c9                   	leave  
  8017dd:	c3                   	ret    

008017de <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8017de:	55                   	push   %ebp
  8017df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 00                	push   $0x0
  8017e7:	6a 00                	push   $0x0
  8017e9:	6a 00                	push   $0x0
  8017eb:	6a 14                	push   $0x14
  8017ed:	e8 0f fe ff ff       	call   801601 <syscall>
  8017f2:	83 c4 18             	add    $0x18,%esp
}
  8017f5:	90                   	nop
  8017f6:	c9                   	leave  
  8017f7:	c3                   	ret    

008017f8 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8017f8:	55                   	push   %ebp
  8017f9:	89 e5                	mov    %esp,%ebp
  8017fb:	83 ec 04             	sub    $0x4,%esp
  8017fe:	8b 45 10             	mov    0x10(%ebp),%eax
  801801:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801804:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801807:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80180b:	8b 45 08             	mov    0x8(%ebp),%eax
  80180e:	6a 00                	push   $0x0
  801810:	51                   	push   %ecx
  801811:	52                   	push   %edx
  801812:	ff 75 0c             	pushl  0xc(%ebp)
  801815:	50                   	push   %eax
  801816:	6a 15                	push   $0x15
  801818:	e8 e4 fd ff ff       	call   801601 <syscall>
  80181d:	83 c4 18             	add    $0x18,%esp
}
  801820:	c9                   	leave  
  801821:	c3                   	ret    

00801822 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801822:	55                   	push   %ebp
  801823:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801825:	8b 55 10             	mov    0x10(%ebp),%edx
  801828:	8b 45 0c             	mov    0xc(%ebp),%eax
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	52                   	push   %edx
  801830:	50                   	push   %eax
  801831:	ff 75 08             	pushl  0x8(%ebp)
  801834:	6a 16                	push   $0x16
  801836:	e8 c6 fd ff ff       	call   801601 <syscall>
  80183b:	83 c4 18             	add    $0x18,%esp
}
  80183e:	c9                   	leave  
  80183f:	c3                   	ret    

00801840 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801840:	55                   	push   %ebp
  801841:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801843:	8b 55 0c             	mov    0xc(%ebp),%edx
  801846:	8b 45 08             	mov    0x8(%ebp),%eax
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	52                   	push   %edx
  801850:	50                   	push   %eax
  801851:	6a 17                	push   $0x17
  801853:	e8 a9 fd ff ff       	call   801601 <syscall>
  801858:	83 c4 18             	add    $0x18,%esp
}
  80185b:	c9                   	leave  
  80185c:	c3                   	ret    

0080185d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80185d:	55                   	push   %ebp
  80185e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801860:	8b 55 0c             	mov    0xc(%ebp),%edx
  801863:	8b 45 08             	mov    0x8(%ebp),%eax
  801866:	6a 00                	push   $0x0
  801868:	6a 00                	push   $0x0
  80186a:	6a 00                	push   $0x0
  80186c:	52                   	push   %edx
  80186d:	50                   	push   %eax
  80186e:	6a 18                	push   $0x18
  801870:	e8 8c fd ff ff       	call   801601 <syscall>
  801875:	83 c4 18             	add    $0x18,%esp
}
  801878:	c9                   	leave  
  801879:	c3                   	ret    

0080187a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80187a:	55                   	push   %ebp
  80187b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80187d:	8b 45 08             	mov    0x8(%ebp),%eax
  801880:	6a 00                	push   $0x0
  801882:	ff 75 14             	pushl  0x14(%ebp)
  801885:	ff 75 10             	pushl  0x10(%ebp)
  801888:	ff 75 0c             	pushl  0xc(%ebp)
  80188b:	50                   	push   %eax
  80188c:	6a 19                	push   $0x19
  80188e:	e8 6e fd ff ff       	call   801601 <syscall>
  801893:	83 c4 18             	add    $0x18,%esp
}
  801896:	c9                   	leave  
  801897:	c3                   	ret    

00801898 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801898:	55                   	push   %ebp
  801899:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80189b:	8b 45 08             	mov    0x8(%ebp),%eax
  80189e:	6a 00                	push   $0x0
  8018a0:	6a 00                	push   $0x0
  8018a2:	6a 00                	push   $0x0
  8018a4:	6a 00                	push   $0x0
  8018a6:	50                   	push   %eax
  8018a7:	6a 1a                	push   $0x1a
  8018a9:	e8 53 fd ff ff       	call   801601 <syscall>
  8018ae:	83 c4 18             	add    $0x18,%esp
}
  8018b1:	90                   	nop
  8018b2:	c9                   	leave  
  8018b3:	c3                   	ret    

008018b4 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8018b4:	55                   	push   %ebp
  8018b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8018b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ba:	6a 00                	push   $0x0
  8018bc:	6a 00                	push   $0x0
  8018be:	6a 00                	push   $0x0
  8018c0:	6a 00                	push   $0x0
  8018c2:	50                   	push   %eax
  8018c3:	6a 1b                	push   $0x1b
  8018c5:	e8 37 fd ff ff       	call   801601 <syscall>
  8018ca:	83 c4 18             	add    $0x18,%esp
}
  8018cd:	c9                   	leave  
  8018ce:	c3                   	ret    

008018cf <sys_getenvid>:

int32 sys_getenvid(void)
{
  8018cf:	55                   	push   %ebp
  8018d0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8018d2:	6a 00                	push   $0x0
  8018d4:	6a 00                	push   $0x0
  8018d6:	6a 00                	push   $0x0
  8018d8:	6a 00                	push   $0x0
  8018da:	6a 00                	push   $0x0
  8018dc:	6a 05                	push   $0x5
  8018de:	e8 1e fd ff ff       	call   801601 <syscall>
  8018e3:	83 c4 18             	add    $0x18,%esp
}
  8018e6:	c9                   	leave  
  8018e7:	c3                   	ret    

008018e8 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8018e8:	55                   	push   %ebp
  8018e9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 00                	push   $0x0
  8018ef:	6a 00                	push   $0x0
  8018f1:	6a 00                	push   $0x0
  8018f3:	6a 00                	push   $0x0
  8018f5:	6a 06                	push   $0x6
  8018f7:	e8 05 fd ff ff       	call   801601 <syscall>
  8018fc:	83 c4 18             	add    $0x18,%esp
}
  8018ff:	c9                   	leave  
  801900:	c3                   	ret    

00801901 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801901:	55                   	push   %ebp
  801902:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801904:	6a 00                	push   $0x0
  801906:	6a 00                	push   $0x0
  801908:	6a 00                	push   $0x0
  80190a:	6a 00                	push   $0x0
  80190c:	6a 00                	push   $0x0
  80190e:	6a 07                	push   $0x7
  801910:	e8 ec fc ff ff       	call   801601 <syscall>
  801915:	83 c4 18             	add    $0x18,%esp
}
  801918:	c9                   	leave  
  801919:	c3                   	ret    

0080191a <sys_exit_env>:


void sys_exit_env(void)
{
  80191a:	55                   	push   %ebp
  80191b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80191d:	6a 00                	push   $0x0
  80191f:	6a 00                	push   $0x0
  801921:	6a 00                	push   $0x0
  801923:	6a 00                	push   $0x0
  801925:	6a 00                	push   $0x0
  801927:	6a 1c                	push   $0x1c
  801929:	e8 d3 fc ff ff       	call   801601 <syscall>
  80192e:	83 c4 18             	add    $0x18,%esp
}
  801931:	90                   	nop
  801932:	c9                   	leave  
  801933:	c3                   	ret    

00801934 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801934:	55                   	push   %ebp
  801935:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801937:	6a 00                	push   $0x0
  801939:	6a 00                	push   $0x0
  80193b:	ff 75 10             	pushl  0x10(%ebp)
  80193e:	ff 75 0c             	pushl  0xc(%ebp)
  801941:	ff 75 08             	pushl  0x8(%ebp)
  801944:	6a 13                	push   $0x13
  801946:	e8 b6 fc ff ff       	call   801601 <syscall>
  80194b:	83 c4 18             	add    $0x18,%esp
	return ;
  80194e:	90                   	nop
}
  80194f:	c9                   	leave  
  801950:	c3                   	ret    

00801951 <sys_rcr2>:
uint32 sys_rcr2()
{
  801951:	55                   	push   %ebp
  801952:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801954:	6a 00                	push   $0x0
  801956:	6a 00                	push   $0x0
  801958:	6a 00                	push   $0x0
  80195a:	6a 00                	push   $0x0
  80195c:	6a 00                	push   $0x0
  80195e:	6a 1e                	push   $0x1e
  801960:	e8 9c fc ff ff       	call   801601 <syscall>
  801965:	83 c4 18             	add    $0x18,%esp
}
  801968:	c9                   	leave  
  801969:	c3                   	ret    

0080196a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80196a:	55                   	push   %ebp
  80196b:	89 e5                	mov    %esp,%ebp
  80196d:	83 ec 04             	sub    $0x4,%esp
  801970:	8b 45 08             	mov    0x8(%ebp),%eax
  801973:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801976:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80197a:	6a 00                	push   $0x0
  80197c:	6a 00                	push   $0x0
  80197e:	6a 00                	push   $0x0
  801980:	6a 00                	push   $0x0
  801982:	50                   	push   %eax
  801983:	6a 1f                	push   $0x1f
  801985:	e8 77 fc ff ff       	call   801601 <syscall>
  80198a:	83 c4 18             	add    $0x18,%esp
	return ;
  80198d:	90                   	nop
}
  80198e:	c9                   	leave  
  80198f:	c3                   	ret    

00801990 <rsttst>:
void rsttst()
{
  801990:	55                   	push   %ebp
  801991:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801993:	6a 00                	push   $0x0
  801995:	6a 00                	push   $0x0
  801997:	6a 00                	push   $0x0
  801999:	6a 00                	push   $0x0
  80199b:	6a 00                	push   $0x0
  80199d:	6a 21                	push   $0x21
  80199f:	e8 5d fc ff ff       	call   801601 <syscall>
  8019a4:	83 c4 18             	add    $0x18,%esp
	return ;
  8019a7:	90                   	nop
}
  8019a8:	c9                   	leave  
  8019a9:	c3                   	ret    

008019aa <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8019aa:	55                   	push   %ebp
  8019ab:	89 e5                	mov    %esp,%ebp
  8019ad:	83 ec 04             	sub    $0x4,%esp
  8019b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8019b3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8019b6:	8b 55 18             	mov    0x18(%ebp),%edx
  8019b9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8019bd:	52                   	push   %edx
  8019be:	50                   	push   %eax
  8019bf:	ff 75 10             	pushl  0x10(%ebp)
  8019c2:	ff 75 0c             	pushl  0xc(%ebp)
  8019c5:	ff 75 08             	pushl  0x8(%ebp)
  8019c8:	6a 20                	push   $0x20
  8019ca:	e8 32 fc ff ff       	call   801601 <syscall>
  8019cf:	83 c4 18             	add    $0x18,%esp
	return ;
  8019d2:	90                   	nop
}
  8019d3:	c9                   	leave  
  8019d4:	c3                   	ret    

008019d5 <chktst>:
void chktst(uint32 n)
{
  8019d5:	55                   	push   %ebp
  8019d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8019d8:	6a 00                	push   $0x0
  8019da:	6a 00                	push   $0x0
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 00                	push   $0x0
  8019e0:	ff 75 08             	pushl  0x8(%ebp)
  8019e3:	6a 22                	push   $0x22
  8019e5:	e8 17 fc ff ff       	call   801601 <syscall>
  8019ea:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ed:	90                   	nop
}
  8019ee:	c9                   	leave  
  8019ef:	c3                   	ret    

008019f0 <inctst>:

void inctst()
{
  8019f0:	55                   	push   %ebp
  8019f1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8019f3:	6a 00                	push   $0x0
  8019f5:	6a 00                	push   $0x0
  8019f7:	6a 00                	push   $0x0
  8019f9:	6a 00                	push   $0x0
  8019fb:	6a 00                	push   $0x0
  8019fd:	6a 23                	push   $0x23
  8019ff:	e8 fd fb ff ff       	call   801601 <syscall>
  801a04:	83 c4 18             	add    $0x18,%esp
	return ;
  801a07:	90                   	nop
}
  801a08:	c9                   	leave  
  801a09:	c3                   	ret    

00801a0a <gettst>:
uint32 gettst()
{
  801a0a:	55                   	push   %ebp
  801a0b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801a0d:	6a 00                	push   $0x0
  801a0f:	6a 00                	push   $0x0
  801a11:	6a 00                	push   $0x0
  801a13:	6a 00                	push   $0x0
  801a15:	6a 00                	push   $0x0
  801a17:	6a 24                	push   $0x24
  801a19:	e8 e3 fb ff ff       	call   801601 <syscall>
  801a1e:	83 c4 18             	add    $0x18,%esp
}
  801a21:	c9                   	leave  
  801a22:	c3                   	ret    

00801a23 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801a23:	55                   	push   %ebp
  801a24:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801a26:	6a 00                	push   $0x0
  801a28:	6a 00                	push   $0x0
  801a2a:	6a 00                	push   $0x0
  801a2c:	6a 00                	push   $0x0
  801a2e:	6a 00                	push   $0x0
  801a30:	6a 25                	push   $0x25
  801a32:	e8 ca fb ff ff       	call   801601 <syscall>
  801a37:	83 c4 18             	add    $0x18,%esp
  801a3a:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  801a3f:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801a44:	c9                   	leave  
  801a45:	c3                   	ret    

00801a46 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801a46:	55                   	push   %ebp
  801a47:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801a49:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4c:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801a51:	6a 00                	push   $0x0
  801a53:	6a 00                	push   $0x0
  801a55:	6a 00                	push   $0x0
  801a57:	6a 00                	push   $0x0
  801a59:	ff 75 08             	pushl  0x8(%ebp)
  801a5c:	6a 26                	push   $0x26
  801a5e:	e8 9e fb ff ff       	call   801601 <syscall>
  801a63:	83 c4 18             	add    $0x18,%esp
	return ;
  801a66:	90                   	nop
}
  801a67:	c9                   	leave  
  801a68:	c3                   	ret    

00801a69 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801a69:	55                   	push   %ebp
  801a6a:	89 e5                	mov    %esp,%ebp
  801a6c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801a6d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801a70:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a73:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a76:	8b 45 08             	mov    0x8(%ebp),%eax
  801a79:	6a 00                	push   $0x0
  801a7b:	53                   	push   %ebx
  801a7c:	51                   	push   %ecx
  801a7d:	52                   	push   %edx
  801a7e:	50                   	push   %eax
  801a7f:	6a 27                	push   $0x27
  801a81:	e8 7b fb ff ff       	call   801601 <syscall>
  801a86:	83 c4 18             	add    $0x18,%esp
}
  801a89:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801a8c:	c9                   	leave  
  801a8d:	c3                   	ret    

00801a8e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801a8e:	55                   	push   %ebp
  801a8f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801a91:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a94:	8b 45 08             	mov    0x8(%ebp),%eax
  801a97:	6a 00                	push   $0x0
  801a99:	6a 00                	push   $0x0
  801a9b:	6a 00                	push   $0x0
  801a9d:	52                   	push   %edx
  801a9e:	50                   	push   %eax
  801a9f:	6a 28                	push   $0x28
  801aa1:	e8 5b fb ff ff       	call   801601 <syscall>
  801aa6:	83 c4 18             	add    $0x18,%esp
}
  801aa9:	c9                   	leave  
  801aaa:	c3                   	ret    

00801aab <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801aab:	55                   	push   %ebp
  801aac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801aae:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ab1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ab4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab7:	6a 00                	push   $0x0
  801ab9:	51                   	push   %ecx
  801aba:	ff 75 10             	pushl  0x10(%ebp)
  801abd:	52                   	push   %edx
  801abe:	50                   	push   %eax
  801abf:	6a 29                	push   $0x29
  801ac1:	e8 3b fb ff ff       	call   801601 <syscall>
  801ac6:	83 c4 18             	add    $0x18,%esp
}
  801ac9:	c9                   	leave  
  801aca:	c3                   	ret    

00801acb <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801acb:	55                   	push   %ebp
  801acc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801ace:	6a 00                	push   $0x0
  801ad0:	6a 00                	push   $0x0
  801ad2:	ff 75 10             	pushl  0x10(%ebp)
  801ad5:	ff 75 0c             	pushl  0xc(%ebp)
  801ad8:	ff 75 08             	pushl  0x8(%ebp)
  801adb:	6a 12                	push   $0x12
  801add:	e8 1f fb ff ff       	call   801601 <syscall>
  801ae2:	83 c4 18             	add    $0x18,%esp
	return ;
  801ae5:	90                   	nop
}
  801ae6:	c9                   	leave  
  801ae7:	c3                   	ret    

00801ae8 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801ae8:	55                   	push   %ebp
  801ae9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801aeb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801aee:	8b 45 08             	mov    0x8(%ebp),%eax
  801af1:	6a 00                	push   $0x0
  801af3:	6a 00                	push   $0x0
  801af5:	6a 00                	push   $0x0
  801af7:	52                   	push   %edx
  801af8:	50                   	push   %eax
  801af9:	6a 2a                	push   $0x2a
  801afb:	e8 01 fb ff ff       	call   801601 <syscall>
  801b00:	83 c4 18             	add    $0x18,%esp
	return;
  801b03:	90                   	nop
}
  801b04:	c9                   	leave  
  801b05:	c3                   	ret    

00801b06 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801b06:	55                   	push   %ebp
  801b07:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801b09:	6a 00                	push   $0x0
  801b0b:	6a 00                	push   $0x0
  801b0d:	6a 00                	push   $0x0
  801b0f:	6a 00                	push   $0x0
  801b11:	6a 00                	push   $0x0
  801b13:	6a 2b                	push   $0x2b
  801b15:	e8 e7 fa ff ff       	call   801601 <syscall>
  801b1a:	83 c4 18             	add    $0x18,%esp
}
  801b1d:	c9                   	leave  
  801b1e:	c3                   	ret    

00801b1f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801b1f:	55                   	push   %ebp
  801b20:	89 e5                	mov    %esp,%ebp
  801b22:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801b25:	83 ec 04             	sub    $0x4,%esp
  801b28:	68 08 27 80 00       	push   $0x802708
  801b2d:	68 0a 01 00 00       	push   $0x10a
  801b32:	68 18 27 80 00       	push   $0x802718
  801b37:	e8 12 e9 ff ff       	call   80044e <_panic>

00801b3c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801b3c:	55                   	push   %ebp
  801b3d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801b3f:	6a 00                	push   $0x0
  801b41:	6a 00                	push   $0x0
  801b43:	6a 00                	push   $0x0
  801b45:	ff 75 0c             	pushl  0xc(%ebp)
  801b48:	ff 75 08             	pushl  0x8(%ebp)
  801b4b:	6a 33                	push   $0x33
  801b4d:	e8 af fa ff ff       	call   801601 <syscall>
  801b52:	83 c4 18             	add    $0x18,%esp
	return;
  801b55:	90                   	nop
}
  801b56:	c9                   	leave  
  801b57:	c3                   	ret    

00801b58 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801b58:	55                   	push   %ebp
  801b59:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801b5b:	6a 00                	push   $0x0
  801b5d:	6a 00                	push   $0x0
  801b5f:	6a 00                	push   $0x0
  801b61:	ff 75 0c             	pushl  0xc(%ebp)
  801b64:	ff 75 08             	pushl  0x8(%ebp)
  801b67:	6a 34                	push   $0x34
  801b69:	e8 93 fa ff ff       	call   801601 <syscall>
  801b6e:	83 c4 18             	add    $0x18,%esp
	return ;
  801b71:	90                   	nop
}
  801b72:	c9                   	leave  
  801b73:	c3                   	ret    

00801b74 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801b74:	55                   	push   %ebp
  801b75:	89 e5                	mov    %esp,%ebp
  801b77:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801b7a:	8b 55 08             	mov    0x8(%ebp),%edx
  801b7d:	89 d0                	mov    %edx,%eax
  801b7f:	c1 e0 02             	shl    $0x2,%eax
  801b82:	01 d0                	add    %edx,%eax
  801b84:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b8b:	01 d0                	add    %edx,%eax
  801b8d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b94:	01 d0                	add    %edx,%eax
  801b96:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b9d:	01 d0                	add    %edx,%eax
  801b9f:	c1 e0 04             	shl    $0x4,%eax
  801ba2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801ba5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801bac:	0f 31                	rdtsc  
  801bae:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801bb1:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801bb4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801bb7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801bba:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801bbd:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801bc0:	eb 46                	jmp    801c08 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801bc2:	0f 31                	rdtsc  
  801bc4:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801bc7:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801bca:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801bcd:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801bd0:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801bd3:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801bd6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801bd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bdc:	29 c2                	sub    %eax,%edx
  801bde:	89 d0                	mov    %edx,%eax
  801be0:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801be3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801be6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801be9:	89 d1                	mov    %edx,%ecx
  801beb:	29 c1                	sub    %eax,%ecx
  801bed:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801bf0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bf3:	39 c2                	cmp    %eax,%edx
  801bf5:	0f 97 c0             	seta   %al
  801bf8:	0f b6 c0             	movzbl %al,%eax
  801bfb:	29 c1                	sub    %eax,%ecx
  801bfd:	89 c8                	mov    %ecx,%eax
  801bff:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801c02:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c05:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c08:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c0b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801c0e:	72 b2                	jb     801bc2 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801c10:	90                   	nop
  801c11:	c9                   	leave  
  801c12:	c3                   	ret    

00801c13 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801c13:	55                   	push   %ebp
  801c14:	89 e5                	mov    %esp,%ebp
  801c16:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801c19:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801c20:	eb 03                	jmp    801c25 <busy_wait+0x12>
  801c22:	ff 45 fc             	incl   -0x4(%ebp)
  801c25:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c28:	3b 45 08             	cmp    0x8(%ebp),%eax
  801c2b:	72 f5                	jb     801c22 <busy_wait+0xf>
	return i;
  801c2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801c30:	c9                   	leave  
  801c31:	c3                   	ret    
  801c32:	66 90                	xchg   %ax,%ax

00801c34 <__udivdi3>:
  801c34:	55                   	push   %ebp
  801c35:	57                   	push   %edi
  801c36:	56                   	push   %esi
  801c37:	53                   	push   %ebx
  801c38:	83 ec 1c             	sub    $0x1c,%esp
  801c3b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801c3f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801c43:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801c47:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801c4b:	89 ca                	mov    %ecx,%edx
  801c4d:	89 f8                	mov    %edi,%eax
  801c4f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801c53:	85 f6                	test   %esi,%esi
  801c55:	75 2d                	jne    801c84 <__udivdi3+0x50>
  801c57:	39 cf                	cmp    %ecx,%edi
  801c59:	77 65                	ja     801cc0 <__udivdi3+0x8c>
  801c5b:	89 fd                	mov    %edi,%ebp
  801c5d:	85 ff                	test   %edi,%edi
  801c5f:	75 0b                	jne    801c6c <__udivdi3+0x38>
  801c61:	b8 01 00 00 00       	mov    $0x1,%eax
  801c66:	31 d2                	xor    %edx,%edx
  801c68:	f7 f7                	div    %edi
  801c6a:	89 c5                	mov    %eax,%ebp
  801c6c:	31 d2                	xor    %edx,%edx
  801c6e:	89 c8                	mov    %ecx,%eax
  801c70:	f7 f5                	div    %ebp
  801c72:	89 c1                	mov    %eax,%ecx
  801c74:	89 d8                	mov    %ebx,%eax
  801c76:	f7 f5                	div    %ebp
  801c78:	89 cf                	mov    %ecx,%edi
  801c7a:	89 fa                	mov    %edi,%edx
  801c7c:	83 c4 1c             	add    $0x1c,%esp
  801c7f:	5b                   	pop    %ebx
  801c80:	5e                   	pop    %esi
  801c81:	5f                   	pop    %edi
  801c82:	5d                   	pop    %ebp
  801c83:	c3                   	ret    
  801c84:	39 ce                	cmp    %ecx,%esi
  801c86:	77 28                	ja     801cb0 <__udivdi3+0x7c>
  801c88:	0f bd fe             	bsr    %esi,%edi
  801c8b:	83 f7 1f             	xor    $0x1f,%edi
  801c8e:	75 40                	jne    801cd0 <__udivdi3+0x9c>
  801c90:	39 ce                	cmp    %ecx,%esi
  801c92:	72 0a                	jb     801c9e <__udivdi3+0x6a>
  801c94:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801c98:	0f 87 9e 00 00 00    	ja     801d3c <__udivdi3+0x108>
  801c9e:	b8 01 00 00 00       	mov    $0x1,%eax
  801ca3:	89 fa                	mov    %edi,%edx
  801ca5:	83 c4 1c             	add    $0x1c,%esp
  801ca8:	5b                   	pop    %ebx
  801ca9:	5e                   	pop    %esi
  801caa:	5f                   	pop    %edi
  801cab:	5d                   	pop    %ebp
  801cac:	c3                   	ret    
  801cad:	8d 76 00             	lea    0x0(%esi),%esi
  801cb0:	31 ff                	xor    %edi,%edi
  801cb2:	31 c0                	xor    %eax,%eax
  801cb4:	89 fa                	mov    %edi,%edx
  801cb6:	83 c4 1c             	add    $0x1c,%esp
  801cb9:	5b                   	pop    %ebx
  801cba:	5e                   	pop    %esi
  801cbb:	5f                   	pop    %edi
  801cbc:	5d                   	pop    %ebp
  801cbd:	c3                   	ret    
  801cbe:	66 90                	xchg   %ax,%ax
  801cc0:	89 d8                	mov    %ebx,%eax
  801cc2:	f7 f7                	div    %edi
  801cc4:	31 ff                	xor    %edi,%edi
  801cc6:	89 fa                	mov    %edi,%edx
  801cc8:	83 c4 1c             	add    $0x1c,%esp
  801ccb:	5b                   	pop    %ebx
  801ccc:	5e                   	pop    %esi
  801ccd:	5f                   	pop    %edi
  801cce:	5d                   	pop    %ebp
  801ccf:	c3                   	ret    
  801cd0:	bd 20 00 00 00       	mov    $0x20,%ebp
  801cd5:	89 eb                	mov    %ebp,%ebx
  801cd7:	29 fb                	sub    %edi,%ebx
  801cd9:	89 f9                	mov    %edi,%ecx
  801cdb:	d3 e6                	shl    %cl,%esi
  801cdd:	89 c5                	mov    %eax,%ebp
  801cdf:	88 d9                	mov    %bl,%cl
  801ce1:	d3 ed                	shr    %cl,%ebp
  801ce3:	89 e9                	mov    %ebp,%ecx
  801ce5:	09 f1                	or     %esi,%ecx
  801ce7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801ceb:	89 f9                	mov    %edi,%ecx
  801ced:	d3 e0                	shl    %cl,%eax
  801cef:	89 c5                	mov    %eax,%ebp
  801cf1:	89 d6                	mov    %edx,%esi
  801cf3:	88 d9                	mov    %bl,%cl
  801cf5:	d3 ee                	shr    %cl,%esi
  801cf7:	89 f9                	mov    %edi,%ecx
  801cf9:	d3 e2                	shl    %cl,%edx
  801cfb:	8b 44 24 08          	mov    0x8(%esp),%eax
  801cff:	88 d9                	mov    %bl,%cl
  801d01:	d3 e8                	shr    %cl,%eax
  801d03:	09 c2                	or     %eax,%edx
  801d05:	89 d0                	mov    %edx,%eax
  801d07:	89 f2                	mov    %esi,%edx
  801d09:	f7 74 24 0c          	divl   0xc(%esp)
  801d0d:	89 d6                	mov    %edx,%esi
  801d0f:	89 c3                	mov    %eax,%ebx
  801d11:	f7 e5                	mul    %ebp
  801d13:	39 d6                	cmp    %edx,%esi
  801d15:	72 19                	jb     801d30 <__udivdi3+0xfc>
  801d17:	74 0b                	je     801d24 <__udivdi3+0xf0>
  801d19:	89 d8                	mov    %ebx,%eax
  801d1b:	31 ff                	xor    %edi,%edi
  801d1d:	e9 58 ff ff ff       	jmp    801c7a <__udivdi3+0x46>
  801d22:	66 90                	xchg   %ax,%ax
  801d24:	8b 54 24 08          	mov    0x8(%esp),%edx
  801d28:	89 f9                	mov    %edi,%ecx
  801d2a:	d3 e2                	shl    %cl,%edx
  801d2c:	39 c2                	cmp    %eax,%edx
  801d2e:	73 e9                	jae    801d19 <__udivdi3+0xe5>
  801d30:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801d33:	31 ff                	xor    %edi,%edi
  801d35:	e9 40 ff ff ff       	jmp    801c7a <__udivdi3+0x46>
  801d3a:	66 90                	xchg   %ax,%ax
  801d3c:	31 c0                	xor    %eax,%eax
  801d3e:	e9 37 ff ff ff       	jmp    801c7a <__udivdi3+0x46>
  801d43:	90                   	nop

00801d44 <__umoddi3>:
  801d44:	55                   	push   %ebp
  801d45:	57                   	push   %edi
  801d46:	56                   	push   %esi
  801d47:	53                   	push   %ebx
  801d48:	83 ec 1c             	sub    $0x1c,%esp
  801d4b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801d4f:	8b 74 24 34          	mov    0x34(%esp),%esi
  801d53:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d57:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801d5b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801d5f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801d63:	89 f3                	mov    %esi,%ebx
  801d65:	89 fa                	mov    %edi,%edx
  801d67:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d6b:	89 34 24             	mov    %esi,(%esp)
  801d6e:	85 c0                	test   %eax,%eax
  801d70:	75 1a                	jne    801d8c <__umoddi3+0x48>
  801d72:	39 f7                	cmp    %esi,%edi
  801d74:	0f 86 a2 00 00 00    	jbe    801e1c <__umoddi3+0xd8>
  801d7a:	89 c8                	mov    %ecx,%eax
  801d7c:	89 f2                	mov    %esi,%edx
  801d7e:	f7 f7                	div    %edi
  801d80:	89 d0                	mov    %edx,%eax
  801d82:	31 d2                	xor    %edx,%edx
  801d84:	83 c4 1c             	add    $0x1c,%esp
  801d87:	5b                   	pop    %ebx
  801d88:	5e                   	pop    %esi
  801d89:	5f                   	pop    %edi
  801d8a:	5d                   	pop    %ebp
  801d8b:	c3                   	ret    
  801d8c:	39 f0                	cmp    %esi,%eax
  801d8e:	0f 87 ac 00 00 00    	ja     801e40 <__umoddi3+0xfc>
  801d94:	0f bd e8             	bsr    %eax,%ebp
  801d97:	83 f5 1f             	xor    $0x1f,%ebp
  801d9a:	0f 84 ac 00 00 00    	je     801e4c <__umoddi3+0x108>
  801da0:	bf 20 00 00 00       	mov    $0x20,%edi
  801da5:	29 ef                	sub    %ebp,%edi
  801da7:	89 fe                	mov    %edi,%esi
  801da9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801dad:	89 e9                	mov    %ebp,%ecx
  801daf:	d3 e0                	shl    %cl,%eax
  801db1:	89 d7                	mov    %edx,%edi
  801db3:	89 f1                	mov    %esi,%ecx
  801db5:	d3 ef                	shr    %cl,%edi
  801db7:	09 c7                	or     %eax,%edi
  801db9:	89 e9                	mov    %ebp,%ecx
  801dbb:	d3 e2                	shl    %cl,%edx
  801dbd:	89 14 24             	mov    %edx,(%esp)
  801dc0:	89 d8                	mov    %ebx,%eax
  801dc2:	d3 e0                	shl    %cl,%eax
  801dc4:	89 c2                	mov    %eax,%edx
  801dc6:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dca:	d3 e0                	shl    %cl,%eax
  801dcc:	89 44 24 04          	mov    %eax,0x4(%esp)
  801dd0:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dd4:	89 f1                	mov    %esi,%ecx
  801dd6:	d3 e8                	shr    %cl,%eax
  801dd8:	09 d0                	or     %edx,%eax
  801dda:	d3 eb                	shr    %cl,%ebx
  801ddc:	89 da                	mov    %ebx,%edx
  801dde:	f7 f7                	div    %edi
  801de0:	89 d3                	mov    %edx,%ebx
  801de2:	f7 24 24             	mull   (%esp)
  801de5:	89 c6                	mov    %eax,%esi
  801de7:	89 d1                	mov    %edx,%ecx
  801de9:	39 d3                	cmp    %edx,%ebx
  801deb:	0f 82 87 00 00 00    	jb     801e78 <__umoddi3+0x134>
  801df1:	0f 84 91 00 00 00    	je     801e88 <__umoddi3+0x144>
  801df7:	8b 54 24 04          	mov    0x4(%esp),%edx
  801dfb:	29 f2                	sub    %esi,%edx
  801dfd:	19 cb                	sbb    %ecx,%ebx
  801dff:	89 d8                	mov    %ebx,%eax
  801e01:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801e05:	d3 e0                	shl    %cl,%eax
  801e07:	89 e9                	mov    %ebp,%ecx
  801e09:	d3 ea                	shr    %cl,%edx
  801e0b:	09 d0                	or     %edx,%eax
  801e0d:	89 e9                	mov    %ebp,%ecx
  801e0f:	d3 eb                	shr    %cl,%ebx
  801e11:	89 da                	mov    %ebx,%edx
  801e13:	83 c4 1c             	add    $0x1c,%esp
  801e16:	5b                   	pop    %ebx
  801e17:	5e                   	pop    %esi
  801e18:	5f                   	pop    %edi
  801e19:	5d                   	pop    %ebp
  801e1a:	c3                   	ret    
  801e1b:	90                   	nop
  801e1c:	89 fd                	mov    %edi,%ebp
  801e1e:	85 ff                	test   %edi,%edi
  801e20:	75 0b                	jne    801e2d <__umoddi3+0xe9>
  801e22:	b8 01 00 00 00       	mov    $0x1,%eax
  801e27:	31 d2                	xor    %edx,%edx
  801e29:	f7 f7                	div    %edi
  801e2b:	89 c5                	mov    %eax,%ebp
  801e2d:	89 f0                	mov    %esi,%eax
  801e2f:	31 d2                	xor    %edx,%edx
  801e31:	f7 f5                	div    %ebp
  801e33:	89 c8                	mov    %ecx,%eax
  801e35:	f7 f5                	div    %ebp
  801e37:	89 d0                	mov    %edx,%eax
  801e39:	e9 44 ff ff ff       	jmp    801d82 <__umoddi3+0x3e>
  801e3e:	66 90                	xchg   %ax,%ax
  801e40:	89 c8                	mov    %ecx,%eax
  801e42:	89 f2                	mov    %esi,%edx
  801e44:	83 c4 1c             	add    $0x1c,%esp
  801e47:	5b                   	pop    %ebx
  801e48:	5e                   	pop    %esi
  801e49:	5f                   	pop    %edi
  801e4a:	5d                   	pop    %ebp
  801e4b:	c3                   	ret    
  801e4c:	3b 04 24             	cmp    (%esp),%eax
  801e4f:	72 06                	jb     801e57 <__umoddi3+0x113>
  801e51:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801e55:	77 0f                	ja     801e66 <__umoddi3+0x122>
  801e57:	89 f2                	mov    %esi,%edx
  801e59:	29 f9                	sub    %edi,%ecx
  801e5b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801e5f:	89 14 24             	mov    %edx,(%esp)
  801e62:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e66:	8b 44 24 04          	mov    0x4(%esp),%eax
  801e6a:	8b 14 24             	mov    (%esp),%edx
  801e6d:	83 c4 1c             	add    $0x1c,%esp
  801e70:	5b                   	pop    %ebx
  801e71:	5e                   	pop    %esi
  801e72:	5f                   	pop    %edi
  801e73:	5d                   	pop    %ebp
  801e74:	c3                   	ret    
  801e75:	8d 76 00             	lea    0x0(%esi),%esi
  801e78:	2b 04 24             	sub    (%esp),%eax
  801e7b:	19 fa                	sbb    %edi,%edx
  801e7d:	89 d1                	mov    %edx,%ecx
  801e7f:	89 c6                	mov    %eax,%esi
  801e81:	e9 71 ff ff ff       	jmp    801df7 <__umoddi3+0xb3>
  801e86:	66 90                	xchg   %ax,%ax
  801e88:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801e8c:	72 ea                	jb     801e78 <__umoddi3+0x134>
  801e8e:	89 d9                	mov    %ebx,%ecx
  801e90:	e9 62 ff ff ff       	jmp    801df7 <__umoddi3+0xb3>
