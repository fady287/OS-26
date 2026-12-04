
obj/user/tst_sleeplock_slave:     file format elf32-i386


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
  800031:	e8 57 02 00 00       	call   80028d <libmain>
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
  80003e:	81 ec 7c 01 00 00    	sub    $0x17c,%esp
	int envID = sys_getenvid();
  800044:	e8 42 19 00 00       	call   80198b <sys_getenvid>
  800049:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Acquire the lock
	char cmd1[64] = "__AcquireSleepLock__";
  80004c:	8d 45 98             	lea    -0x68(%ebp),%eax
  80004f:	bb 50 20 80 00       	mov    $0x802050,%ebx
  800054:	ba 15 00 00 00       	mov    $0x15,%edx
  800059:	89 c7                	mov    %eax,%edi
  80005b:	89 de                	mov    %ebx,%esi
  80005d:	89 d1                	mov    %edx,%ecx
  80005f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800061:	8d 55 ad             	lea    -0x53(%ebp),%edx
  800064:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  800069:	b0 00                	mov    $0x0,%al
  80006b:	89 d7                	mov    %edx,%edi
  80006d:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd1, 0);
  80006f:	83 ec 08             	sub    $0x8,%esp
  800072:	6a 00                	push   $0x0
  800074:	8d 45 98             	lea    -0x68(%ebp),%eax
  800077:	50                   	push   %eax
  800078:	e8 27 1b 00 00       	call   801ba4 <sys_utilities>
  80007d:	83 c4 10             	add    $0x10,%esp
	{
		if (gettst() > 1)
  800080:	e8 41 1a 00 00       	call   801ac6 <gettst>
  800085:	83 f8 01             	cmp    $0x1,%eax
  800088:	76 44                	jbe    8000ce <_main+0x96>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  80008a:	0f 31                	rdtsc  
  80008c:	89 85 44 ff ff ff    	mov    %eax,-0xbc(%ebp)
  800092:	89 95 48 ff ff ff    	mov    %edx,-0xb8(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800098:	8b 85 44 ff ff ff    	mov    -0xbc(%ebp),%eax
  80009e:	8b 95 48 ff ff ff    	mov    -0xb8(%ebp),%edx
  8000a4:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8000a7:	89 55 dc             	mov    %edx,-0x24(%ebp)
		{
			//Other slaves: wait for a while
			env_sleep(RAND(5000, 10000));
  8000aa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8000ad:	b9 88 13 00 00       	mov    $0x1388,%ecx
  8000b2:	ba 00 00 00 00       	mov    $0x0,%edx
  8000b7:	f7 f1                	div    %ecx
  8000b9:	89 d0                	mov    %edx,%eax
  8000bb:	05 88 13 00 00       	add    $0x1388,%eax
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	50                   	push   %eax
  8000c4:	e8 67 1b 00 00       	call   801c30 <env_sleep>
  8000c9:	83 c4 10             	add    $0x10,%esp
  8000cc:	eb 0b                	jmp    8000d9 <_main+0xa1>
		}
		else
		{
			//this is the first slave inside C.S.! so wait until receiving signal from master
			while (gettst() != 1);
  8000ce:	90                   	nop
  8000cf:	e8 f2 19 00 00       	call   801ac6 <gettst>
  8000d4:	83 f8 01             	cmp    $0x1,%eax
  8000d7:	75 f6                	jne    8000cf <_main+0x97>
		}

		//Check lock value inside C.S.
		int lockVal = 0;
  8000d9:	c7 85 54 ff ff ff 00 	movl   $0x0,-0xac(%ebp)
  8000e0:	00 00 00 
		char cmd2[64] = "__GetLockValue__";
  8000e3:	8d 85 84 fe ff ff    	lea    -0x17c(%ebp),%eax
  8000e9:	bb 90 20 80 00       	mov    $0x802090,%ebx
  8000ee:	ba 11 00 00 00       	mov    $0x11,%edx
  8000f3:	89 c7                	mov    %eax,%edi
  8000f5:	89 de                	mov    %ebx,%esi
  8000f7:	89 d1                	mov    %edx,%ecx
  8000f9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000fb:	8d 95 95 fe ff ff    	lea    -0x16b(%ebp),%edx
  800101:	b9 2f 00 00 00       	mov    $0x2f,%ecx
  800106:	b0 00                	mov    $0x0,%al
  800108:	89 d7                	mov    %edx,%edi
  80010a:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(cmd2, (int)(&lockVal));
  80010c:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
  800112:	83 ec 08             	sub    $0x8,%esp
  800115:	50                   	push   %eax
  800116:	8d 85 84 fe ff ff    	lea    -0x17c(%ebp),%eax
  80011c:	50                   	push   %eax
  80011d:	e8 82 1a 00 00       	call   801ba4 <sys_utilities>
  800122:	83 c4 10             	add    $0x10,%esp
		if (lockVal != 1)
  800125:	8b 85 54 ff ff ff    	mov    -0xac(%ebp),%eax
  80012b:	83 f8 01             	cmp    $0x1,%eax
  80012e:	74 14                	je     800144 <_main+0x10c>
		{
			panic("%~test sleeplock failed! lock is not held while it's expected to be");
  800130:	83 ec 04             	sub    $0x4,%esp
  800133:	68 60 1f 80 00       	push   $0x801f60
  800138:	6a 20                	push   $0x20
  80013a:	68 a4 1f 80 00       	push   $0x801fa4
  80013f:	e8 c6 03 00 00       	call   80050a <_panic>
		}

		//Validate the number of blocked processes till now
		int numOfBlockedProcesses = 0;
  800144:	c7 85 50 ff ff ff 00 	movl   $0x0,-0xb0(%ebp)
  80014b:	00 00 00 
		char cmd3[64] = "__GetLockQueueSize__";
  80014e:	8d 85 c4 fe ff ff    	lea    -0x13c(%ebp),%eax
  800154:	bb d0 20 80 00       	mov    $0x8020d0,%ebx
  800159:	ba 15 00 00 00       	mov    $0x15,%edx
  80015e:	89 c7                	mov    %eax,%edi
  800160:	89 de                	mov    %ebx,%esi
  800162:	89 d1                	mov    %edx,%ecx
  800164:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800166:	8d 95 d9 fe ff ff    	lea    -0x127(%ebp),%edx
  80016c:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  800171:	b0 00                	mov    $0x0,%al
  800173:	89 d7                	mov    %edx,%edi
  800175:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(cmd3, (uint32)(&numOfBlockedProcesses));
  800177:	8d 85 50 ff ff ff    	lea    -0xb0(%ebp),%eax
  80017d:	83 ec 08             	sub    $0x8,%esp
  800180:	50                   	push   %eax
  800181:	8d 85 c4 fe ff ff    	lea    -0x13c(%ebp),%eax
  800187:	50                   	push   %eax
  800188:	e8 17 1a 00 00       	call   801ba4 <sys_utilities>
  80018d:	83 c4 10             	add    $0x10,%esp
		int numOfFinishedProcesses = gettst() -1 /*since master already incremented it by 1*/;
  800190:	e8 31 19 00 00       	call   801ac6 <gettst>
  800195:	48                   	dec    %eax
  800196:	89 45 e0             	mov    %eax,-0x20(%ebp)
		int numOfSlaves = 0;
  800199:	c7 85 4c ff ff ff 00 	movl   $0x0,-0xb4(%ebp)
  8001a0:	00 00 00 
		char cmd4[64] = "__NumOfSlaves@Get";
  8001a3:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  8001a9:	bb 10 21 80 00       	mov    $0x802110,%ebx
  8001ae:	ba 12 00 00 00       	mov    $0x12,%edx
  8001b3:	89 c7                	mov    %eax,%edi
  8001b5:	89 de                	mov    %ebx,%esi
  8001b7:	89 d1                	mov    %edx,%ecx
  8001b9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001bb:	8d 95 16 ff ff ff    	lea    -0xea(%ebp),%edx
  8001c1:	b9 2e 00 00 00       	mov    $0x2e,%ecx
  8001c6:	b0 00                	mov    $0x0,%al
  8001c8:	89 d7                	mov    %edx,%edi
  8001ca:	f3 aa                	rep stos %al,%es:(%edi)
		sys_utilities(cmd4, (uint32)(&numOfSlaves));
  8001cc:	8d 85 4c ff ff ff    	lea    -0xb4(%ebp),%eax
  8001d2:	83 ec 08             	sub    $0x8,%esp
  8001d5:	50                   	push   %eax
  8001d6:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  8001dc:	50                   	push   %eax
  8001dd:	e8 c2 19 00 00       	call   801ba4 <sys_utilities>
  8001e2:	83 c4 10             	add    $0x10,%esp

		if (numOfFinishedProcesses + numOfBlockedProcesses != numOfSlaves - 1)
  8001e5:	8b 95 50 ff ff ff    	mov    -0xb0(%ebp),%edx
  8001eb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8001ee:	01 c2                	add    %eax,%edx
  8001f0:	8b 85 4c ff ff ff    	mov    -0xb4(%ebp),%eax
  8001f6:	48                   	dec    %eax
  8001f7:	39 c2                	cmp    %eax,%edx
  8001f9:	74 28                	je     800223 <_main+0x1eb>
		{
			panic("%~test SleepLock failed! inconsistent number of blocked & waken-up processes. #wakenup %d + #blocked %d != #slaves %d", numOfFinishedProcesses, numOfBlockedProcesses, numOfSlaves-1);
  8001fb:	8b 85 4c ff ff ff    	mov    -0xb4(%ebp),%eax
  800201:	8d 50 ff             	lea    -0x1(%eax),%edx
  800204:	8b 85 50 ff ff ff    	mov    -0xb0(%ebp),%eax
  80020a:	83 ec 08             	sub    $0x8,%esp
  80020d:	52                   	push   %edx
  80020e:	50                   	push   %eax
  80020f:	ff 75 e0             	pushl  -0x20(%ebp)
  800212:	68 c0 1f 80 00       	push   $0x801fc0
  800217:	6a 2e                	push   $0x2e
  800219:	68 a4 1f 80 00       	push   $0x801fa4
  80021e:	e8 e7 02 00 00       	call   80050a <_panic>
		}

		//indicates finishing
		inctst();
  800223:	e8 84 18 00 00       	call   801aac <inctst>
	}
	//Release the lock
	char cmd5[64] = "__ReleaseSleepLock__";
  800228:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  80022e:	bb 50 21 80 00       	mov    $0x802150,%ebx
  800233:	ba 15 00 00 00       	mov    $0x15,%edx
  800238:	89 c7                	mov    %eax,%edi
  80023a:	89 de                	mov    %ebx,%esi
  80023c:	89 d1                	mov    %edx,%ecx
  80023e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800240:	8d 95 6d ff ff ff    	lea    -0x93(%ebp),%edx
  800246:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  80024b:	b0 00                	mov    $0x0,%al
  80024d:	89 d7                	mov    %edx,%edi
  80024f:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd5, 0);
  800251:	83 ec 08             	sub    $0x8,%esp
  800254:	6a 00                	push   $0x0
  800256:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  80025c:	50                   	push   %eax
  80025d:	e8 42 19 00 00       	call   801ba4 <sys_utilities>
  800262:	83 c4 10             	add    $0x10,%esp

	cprintf_colored(TEXT_light_magenta, ">>> Slave %d is Finished\n", envID);
  800265:	83 ec 04             	sub    $0x4,%esp
  800268:	ff 75 e4             	pushl  -0x1c(%ebp)
  80026b:	68 36 20 80 00       	push   $0x802036
  800270:	6a 0d                	push   $0xd
  800272:	e8 8e 05 00 00       	call   800805 <cprintf_colored>
  800277:	83 c4 10             	add    $0x10,%esp
	printStats = 0;
  80027a:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800281:	00 00 00 

	return;
  800284:	90                   	nop
}
  800285:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800288:	5b                   	pop    %ebx
  800289:	5e                   	pop    %esi
  80028a:	5f                   	pop    %edi
  80028b:	5d                   	pop    %ebp
  80028c:	c3                   	ret    

0080028d <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80028d:	55                   	push   %ebp
  80028e:	89 e5                	mov    %esp,%ebp
  800290:	57                   	push   %edi
  800291:	56                   	push   %esi
  800292:	53                   	push   %ebx
  800293:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800299:	e8 06 17 00 00       	call   8019a4 <sys_getenvindex>
  80029e:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8002a1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8002a4:	89 d0                	mov    %edx,%eax
  8002a6:	c1 e0 03             	shl    $0x3,%eax
  8002a9:	01 d0                	add    %edx,%eax
  8002ab:	c1 e0 07             	shl    $0x7,%eax
  8002ae:	01 d0                	add    %edx,%eax
  8002b0:	c1 e0 02             	shl    $0x2,%eax
  8002b3:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8002b8:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8002bd:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c2:	8a 40 18             	mov    0x18(%eax),%al
  8002c5:	84 c0                	test   %al,%al
  8002c7:	74 0d                	je     8002d6 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8002c9:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ce:	83 c0 18             	add    $0x18,%eax
  8002d1:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8002d6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8002da:	7e 0a                	jle    8002e6 <libmain+0x59>
		binaryname = argv[0];
  8002dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002df:	8b 00                	mov    (%eax),%eax
  8002e1:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8002e6:	83 ec 08             	sub    $0x8,%esp
  8002e9:	ff 75 0c             	pushl  0xc(%ebp)
  8002ec:	ff 75 08             	pushl  0x8(%ebp)
  8002ef:	e8 44 fd ff ff       	call   800038 <_main>
  8002f4:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8002f7:	a1 00 30 80 00       	mov    0x803000,%eax
  8002fc:	85 c0                	test   %eax,%eax
  8002fe:	0f 84 d4 01 00 00    	je     8004d8 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800304:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80030a:	bb 0b 23 80 00       	mov    $0x80230b,%ebx
  80030f:	ba 0e 00 00 00       	mov    $0xe,%edx
  800314:	89 c7                	mov    %eax,%edi
  800316:	89 de                	mov    %ebx,%esi
  800318:	89 d1                	mov    %edx,%ecx
  80031a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80031c:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800322:	b9 56 00 00 00       	mov    $0x56,%ecx
  800327:	b0 00                	mov    $0x0,%al
  800329:	89 d7                	mov    %edx,%edi
  80032b:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80032d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800334:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800337:	83 ec 08             	sub    $0x8,%esp
  80033a:	50                   	push   %eax
  80033b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800341:	50                   	push   %eax
  800342:	e8 5d 18 00 00       	call   801ba4 <sys_utilities>
  800347:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80034a:	e8 dd 13 00 00       	call   80172c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80034f:	83 ec 0c             	sub    $0xc,%esp
  800352:	68 a8 21 80 00       	push   $0x8021a8
  800357:	e8 7c 04 00 00       	call   8007d8 <cprintf>
  80035c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80035f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800362:	85 c0                	test   %eax,%eax
  800364:	74 58                	je     8003be <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800366:	e8 57 18 00 00       	call   801bc2 <sys_get_optimal_num_faults>
  80036b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80036e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800374:	bb 6f 23 80 00       	mov    $0x80236f,%ebx
  800379:	ba 11 00 00 00       	mov    $0x11,%edx
  80037e:	89 c7                	mov    %eax,%edi
  800380:	89 de                	mov    %ebx,%esi
  800382:	89 d1                	mov    %edx,%ecx
  800384:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800386:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800389:	b9 53 00 00 00       	mov    $0x53,%ecx
  80038e:	b0 00                	mov    $0x0,%al
  800390:	89 d7                	mov    %edx,%edi
  800392:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800394:	83 ec 08             	sub    $0x8,%esp
  800397:	ff 75 dc             	pushl  -0x24(%ebp)
  80039a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8003a0:	50                   	push   %eax
  8003a1:	e8 fe 17 00 00       	call   801ba4 <sys_utilities>
  8003a6:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003a9:	83 ec 08             	sub    $0x8,%esp
  8003ac:	ff 75 dc             	pushl  -0x24(%ebp)
  8003af:	68 d0 21 80 00       	push   $0x8021d0
  8003b4:	e8 1f 04 00 00       	call   8007d8 <cprintf>
  8003b9:	83 c4 10             	add    $0x10,%esp
  8003bc:	eb 59                	jmp    800417 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003be:	a1 20 30 80 00       	mov    0x803020,%eax
  8003c3:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8003c9:	a1 20 30 80 00       	mov    0x803020,%eax
  8003ce:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003d4:	83 ec 04             	sub    $0x4,%esp
  8003d7:	52                   	push   %edx
  8003d8:	50                   	push   %eax
  8003d9:	68 f4 21 80 00       	push   $0x8021f4
  8003de:	e8 f5 03 00 00       	call   8007d8 <cprintf>
  8003e3:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8003eb:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8003f1:	a1 20 30 80 00       	mov    0x803020,%eax
  8003f6:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8003fc:	a1 20 30 80 00       	mov    0x803020,%eax
  800401:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800407:	51                   	push   %ecx
  800408:	52                   	push   %edx
  800409:	50                   	push   %eax
  80040a:	68 20 22 80 00       	push   $0x802220
  80040f:	e8 c4 03 00 00       	call   8007d8 <cprintf>
  800414:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800417:	a1 20 30 80 00       	mov    0x803020,%eax
  80041c:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800422:	83 ec 08             	sub    $0x8,%esp
  800425:	50                   	push   %eax
  800426:	68 7d 22 80 00       	push   $0x80227d
  80042b:	e8 a8 03 00 00       	call   8007d8 <cprintf>
  800430:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800433:	83 ec 0c             	sub    $0xc,%esp
  800436:	68 96 22 80 00       	push   $0x802296
  80043b:	e8 98 03 00 00       	call   8007d8 <cprintf>
  800440:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800443:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80044a:	eb 29                	jmp    800475 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80044c:	a1 20 30 80 00       	mov    0x803020,%eax
  800451:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800454:	81 c2 74 04 00 00    	add    $0x474,%edx
  80045a:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80045e:	83 ec 04             	sub    $0x4,%esp
  800461:	50                   	push   %eax
  800462:	ff 75 e4             	pushl  -0x1c(%ebp)
  800465:	68 b2 22 80 00       	push   $0x8022b2
  80046a:	e8 69 03 00 00       	call   8007d8 <cprintf>
  80046f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800472:	ff 45 e4             	incl   -0x1c(%ebp)
  800475:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800479:	7e d1                	jle    80044c <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80047b:	83 ec 0c             	sub    $0xc,%esp
  80047e:	68 c1 22 80 00       	push   $0x8022c1
  800483:	e8 50 03 00 00       	call   8007d8 <cprintf>
  800488:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80048b:	a1 20 30 80 00       	mov    0x803020,%eax
  800490:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800496:	83 ec 08             	sub    $0x8,%esp
  800499:	50                   	push   %eax
  80049a:	68 c8 22 80 00       	push   $0x8022c8
  80049f:	e8 34 03 00 00       	call   8007d8 <cprintf>
  8004a4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8004a7:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ac:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8004b2:	83 ec 08             	sub    $0x8,%esp
  8004b5:	50                   	push   %eax
  8004b6:	68 e8 22 80 00       	push   $0x8022e8
  8004bb:	e8 18 03 00 00       	call   8007d8 <cprintf>
  8004c0:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004c3:	83 ec 0c             	sub    $0xc,%esp
  8004c6:	68 a8 21 80 00       	push   $0x8021a8
  8004cb:	e8 08 03 00 00       	call   8007d8 <cprintf>
  8004d0:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004d3:	e8 6e 12 00 00       	call   801746 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004d8:	e8 1f 00 00 00       	call   8004fc <exit>
}
  8004dd:	90                   	nop
  8004de:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004e1:	5b                   	pop    %ebx
  8004e2:	5e                   	pop    %esi
  8004e3:	5f                   	pop    %edi
  8004e4:	5d                   	pop    %ebp
  8004e5:	c3                   	ret    

008004e6 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004e6:	55                   	push   %ebp
  8004e7:	89 e5                	mov    %esp,%ebp
  8004e9:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004ec:	83 ec 0c             	sub    $0xc,%esp
  8004ef:	6a 00                	push   $0x0
  8004f1:	e8 7a 14 00 00       	call   801970 <sys_destroy_env>
  8004f6:	83 c4 10             	add    $0x10,%esp
}
  8004f9:	90                   	nop
  8004fa:	c9                   	leave  
  8004fb:	c3                   	ret    

008004fc <exit>:

void
exit(void)
{
  8004fc:	55                   	push   %ebp
  8004fd:	89 e5                	mov    %esp,%ebp
  8004ff:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800502:	e8 cf 14 00 00       	call   8019d6 <sys_exit_env>
}
  800507:	90                   	nop
  800508:	c9                   	leave  
  800509:	c3                   	ret    

0080050a <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80050a:	55                   	push   %ebp
  80050b:	89 e5                	mov    %esp,%ebp
  80050d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800510:	8d 45 10             	lea    0x10(%ebp),%eax
  800513:	83 c0 04             	add    $0x4,%eax
  800516:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800519:	a1 28 31 80 00       	mov    0x803128,%eax
  80051e:	85 c0                	test   %eax,%eax
  800520:	74 16                	je     800538 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800522:	a1 28 31 80 00       	mov    0x803128,%eax
  800527:	83 ec 08             	sub    $0x8,%esp
  80052a:	50                   	push   %eax
  80052b:	68 d4 23 80 00       	push   $0x8023d4
  800530:	e8 a3 02 00 00       	call   8007d8 <cprintf>
  800535:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800538:	a1 04 30 80 00       	mov    0x803004,%eax
  80053d:	83 ec 0c             	sub    $0xc,%esp
  800540:	ff 75 0c             	pushl  0xc(%ebp)
  800543:	ff 75 08             	pushl  0x8(%ebp)
  800546:	50                   	push   %eax
  800547:	68 dc 23 80 00       	push   $0x8023dc
  80054c:	6a 74                	push   $0x74
  80054e:	e8 b2 02 00 00       	call   800805 <cprintf_colored>
  800553:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800556:	8b 45 10             	mov    0x10(%ebp),%eax
  800559:	83 ec 08             	sub    $0x8,%esp
  80055c:	ff 75 f4             	pushl  -0xc(%ebp)
  80055f:	50                   	push   %eax
  800560:	e8 04 02 00 00       	call   800769 <vcprintf>
  800565:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800568:	83 ec 08             	sub    $0x8,%esp
  80056b:	6a 00                	push   $0x0
  80056d:	68 04 24 80 00       	push   $0x802404
  800572:	e8 f2 01 00 00       	call   800769 <vcprintf>
  800577:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80057a:	e8 7d ff ff ff       	call   8004fc <exit>

	// should not return here
	while (1) ;
  80057f:	eb fe                	jmp    80057f <_panic+0x75>

00800581 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800581:	55                   	push   %ebp
  800582:	89 e5                	mov    %esp,%ebp
  800584:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800587:	a1 20 30 80 00       	mov    0x803020,%eax
  80058c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800592:	8b 45 0c             	mov    0xc(%ebp),%eax
  800595:	39 c2                	cmp    %eax,%edx
  800597:	74 14                	je     8005ad <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800599:	83 ec 04             	sub    $0x4,%esp
  80059c:	68 08 24 80 00       	push   $0x802408
  8005a1:	6a 26                	push   $0x26
  8005a3:	68 54 24 80 00       	push   $0x802454
  8005a8:	e8 5d ff ff ff       	call   80050a <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8005ad:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8005b4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8005bb:	e9 c5 00 00 00       	jmp    800685 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005c3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cd:	01 d0                	add    %edx,%eax
  8005cf:	8b 00                	mov    (%eax),%eax
  8005d1:	85 c0                	test   %eax,%eax
  8005d3:	75 08                	jne    8005dd <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005d5:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005d8:	e9 a5 00 00 00       	jmp    800682 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005dd:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005e4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005eb:	eb 69                	jmp    800656 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005ed:	a1 20 30 80 00       	mov    0x803020,%eax
  8005f2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005f8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005fb:	89 d0                	mov    %edx,%eax
  8005fd:	01 c0                	add    %eax,%eax
  8005ff:	01 d0                	add    %edx,%eax
  800601:	c1 e0 03             	shl    $0x3,%eax
  800604:	01 c8                	add    %ecx,%eax
  800606:	8a 40 04             	mov    0x4(%eax),%al
  800609:	84 c0                	test   %al,%al
  80060b:	75 46                	jne    800653 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80060d:	a1 20 30 80 00       	mov    0x803020,%eax
  800612:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800618:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80061b:	89 d0                	mov    %edx,%eax
  80061d:	01 c0                	add    %eax,%eax
  80061f:	01 d0                	add    %edx,%eax
  800621:	c1 e0 03             	shl    $0x3,%eax
  800624:	01 c8                	add    %ecx,%eax
  800626:	8b 00                	mov    (%eax),%eax
  800628:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80062b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80062e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800633:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800635:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800638:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80063f:	8b 45 08             	mov    0x8(%ebp),%eax
  800642:	01 c8                	add    %ecx,%eax
  800644:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800646:	39 c2                	cmp    %eax,%edx
  800648:	75 09                	jne    800653 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80064a:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800651:	eb 15                	jmp    800668 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800653:	ff 45 e8             	incl   -0x18(%ebp)
  800656:	a1 20 30 80 00       	mov    0x803020,%eax
  80065b:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800661:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800664:	39 c2                	cmp    %eax,%edx
  800666:	77 85                	ja     8005ed <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800668:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80066c:	75 14                	jne    800682 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80066e:	83 ec 04             	sub    $0x4,%esp
  800671:	68 60 24 80 00       	push   $0x802460
  800676:	6a 3a                	push   $0x3a
  800678:	68 54 24 80 00       	push   $0x802454
  80067d:	e8 88 fe ff ff       	call   80050a <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800682:	ff 45 f0             	incl   -0x10(%ebp)
  800685:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800688:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80068b:	0f 8c 2f ff ff ff    	jl     8005c0 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800691:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800698:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80069f:	eb 26                	jmp    8006c7 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8006a1:	a1 20 30 80 00       	mov    0x803020,%eax
  8006a6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8006ac:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006af:	89 d0                	mov    %edx,%eax
  8006b1:	01 c0                	add    %eax,%eax
  8006b3:	01 d0                	add    %edx,%eax
  8006b5:	c1 e0 03             	shl    $0x3,%eax
  8006b8:	01 c8                	add    %ecx,%eax
  8006ba:	8a 40 04             	mov    0x4(%eax),%al
  8006bd:	3c 01                	cmp    $0x1,%al
  8006bf:	75 03                	jne    8006c4 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006c1:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006c4:	ff 45 e0             	incl   -0x20(%ebp)
  8006c7:	a1 20 30 80 00       	mov    0x803020,%eax
  8006cc:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8006d2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006d5:	39 c2                	cmp    %eax,%edx
  8006d7:	77 c8                	ja     8006a1 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006dc:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006df:	74 14                	je     8006f5 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006e1:	83 ec 04             	sub    $0x4,%esp
  8006e4:	68 b4 24 80 00       	push   $0x8024b4
  8006e9:	6a 44                	push   $0x44
  8006eb:	68 54 24 80 00       	push   $0x802454
  8006f0:	e8 15 fe ff ff       	call   80050a <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006f5:	90                   	nop
  8006f6:	c9                   	leave  
  8006f7:	c3                   	ret    

008006f8 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006f8:	55                   	push   %ebp
  8006f9:	89 e5                	mov    %esp,%ebp
  8006fb:	53                   	push   %ebx
  8006fc:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800702:	8b 00                	mov    (%eax),%eax
  800704:	8d 48 01             	lea    0x1(%eax),%ecx
  800707:	8b 55 0c             	mov    0xc(%ebp),%edx
  80070a:	89 0a                	mov    %ecx,(%edx)
  80070c:	8b 55 08             	mov    0x8(%ebp),%edx
  80070f:	88 d1                	mov    %dl,%cl
  800711:	8b 55 0c             	mov    0xc(%ebp),%edx
  800714:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800718:	8b 45 0c             	mov    0xc(%ebp),%eax
  80071b:	8b 00                	mov    (%eax),%eax
  80071d:	3d ff 00 00 00       	cmp    $0xff,%eax
  800722:	75 30                	jne    800754 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800724:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80072a:	a0 40 30 80 00       	mov    0x803040,%al
  80072f:	0f b6 c0             	movzbl %al,%eax
  800732:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800735:	8b 09                	mov    (%ecx),%ecx
  800737:	89 cb                	mov    %ecx,%ebx
  800739:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80073c:	83 c1 08             	add    $0x8,%ecx
  80073f:	52                   	push   %edx
  800740:	50                   	push   %eax
  800741:	53                   	push   %ebx
  800742:	51                   	push   %ecx
  800743:	e8 a0 0f 00 00       	call   8016e8 <sys_cputs>
  800748:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80074b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80074e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800754:	8b 45 0c             	mov    0xc(%ebp),%eax
  800757:	8b 40 04             	mov    0x4(%eax),%eax
  80075a:	8d 50 01             	lea    0x1(%eax),%edx
  80075d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800760:	89 50 04             	mov    %edx,0x4(%eax)
}
  800763:	90                   	nop
  800764:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800767:	c9                   	leave  
  800768:	c3                   	ret    

00800769 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800769:	55                   	push   %ebp
  80076a:	89 e5                	mov    %esp,%ebp
  80076c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800772:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800779:	00 00 00 
	b.cnt = 0;
  80077c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800783:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800786:	ff 75 0c             	pushl  0xc(%ebp)
  800789:	ff 75 08             	pushl  0x8(%ebp)
  80078c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800792:	50                   	push   %eax
  800793:	68 f8 06 80 00       	push   $0x8006f8
  800798:	e8 5a 02 00 00       	call   8009f7 <vprintfmt>
  80079d:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8007a0:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8007a6:	a0 40 30 80 00       	mov    0x803040,%al
  8007ab:	0f b6 c0             	movzbl %al,%eax
  8007ae:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8007b4:	52                   	push   %edx
  8007b5:	50                   	push   %eax
  8007b6:	51                   	push   %ecx
  8007b7:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007bd:	83 c0 08             	add    $0x8,%eax
  8007c0:	50                   	push   %eax
  8007c1:	e8 22 0f 00 00       	call   8016e8 <sys_cputs>
  8007c6:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007c9:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8007d0:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007d6:	c9                   	leave  
  8007d7:	c3                   	ret    

008007d8 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007d8:	55                   	push   %ebp
  8007d9:	89 e5                	mov    %esp,%ebp
  8007db:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007de:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007e5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ee:	83 ec 08             	sub    $0x8,%esp
  8007f1:	ff 75 f4             	pushl  -0xc(%ebp)
  8007f4:	50                   	push   %eax
  8007f5:	e8 6f ff ff ff       	call   800769 <vcprintf>
  8007fa:	83 c4 10             	add    $0x10,%esp
  8007fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800800:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800803:	c9                   	leave  
  800804:	c3                   	ret    

00800805 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800805:	55                   	push   %ebp
  800806:	89 e5                	mov    %esp,%ebp
  800808:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80080b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800812:	8b 45 08             	mov    0x8(%ebp),%eax
  800815:	c1 e0 08             	shl    $0x8,%eax
  800818:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  80081d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800820:	83 c0 04             	add    $0x4,%eax
  800823:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800826:	8b 45 0c             	mov    0xc(%ebp),%eax
  800829:	83 ec 08             	sub    $0x8,%esp
  80082c:	ff 75 f4             	pushl  -0xc(%ebp)
  80082f:	50                   	push   %eax
  800830:	e8 34 ff ff ff       	call   800769 <vcprintf>
  800835:	83 c4 10             	add    $0x10,%esp
  800838:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80083b:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800842:	07 00 00 

	return cnt;
  800845:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800848:	c9                   	leave  
  800849:	c3                   	ret    

0080084a <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80084a:	55                   	push   %ebp
  80084b:	89 e5                	mov    %esp,%ebp
  80084d:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800850:	e8 d7 0e 00 00       	call   80172c <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800855:	8d 45 0c             	lea    0xc(%ebp),%eax
  800858:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80085b:	8b 45 08             	mov    0x8(%ebp),%eax
  80085e:	83 ec 08             	sub    $0x8,%esp
  800861:	ff 75 f4             	pushl  -0xc(%ebp)
  800864:	50                   	push   %eax
  800865:	e8 ff fe ff ff       	call   800769 <vcprintf>
  80086a:	83 c4 10             	add    $0x10,%esp
  80086d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800870:	e8 d1 0e 00 00       	call   801746 <sys_unlock_cons>
	return cnt;
  800875:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800878:	c9                   	leave  
  800879:	c3                   	ret    

0080087a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80087a:	55                   	push   %ebp
  80087b:	89 e5                	mov    %esp,%ebp
  80087d:	53                   	push   %ebx
  80087e:	83 ec 14             	sub    $0x14,%esp
  800881:	8b 45 10             	mov    0x10(%ebp),%eax
  800884:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800887:	8b 45 14             	mov    0x14(%ebp),%eax
  80088a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80088d:	8b 45 18             	mov    0x18(%ebp),%eax
  800890:	ba 00 00 00 00       	mov    $0x0,%edx
  800895:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800898:	77 55                	ja     8008ef <printnum+0x75>
  80089a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80089d:	72 05                	jb     8008a4 <printnum+0x2a>
  80089f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8008a2:	77 4b                	ja     8008ef <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8008a4:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008a7:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8008aa:	8b 45 18             	mov    0x18(%ebp),%eax
  8008ad:	ba 00 00 00 00       	mov    $0x0,%edx
  8008b2:	52                   	push   %edx
  8008b3:	50                   	push   %eax
  8008b4:	ff 75 f4             	pushl  -0xc(%ebp)
  8008b7:	ff 75 f0             	pushl  -0x10(%ebp)
  8008ba:	e8 31 14 00 00       	call   801cf0 <__udivdi3>
  8008bf:	83 c4 10             	add    $0x10,%esp
  8008c2:	83 ec 04             	sub    $0x4,%esp
  8008c5:	ff 75 20             	pushl  0x20(%ebp)
  8008c8:	53                   	push   %ebx
  8008c9:	ff 75 18             	pushl  0x18(%ebp)
  8008cc:	52                   	push   %edx
  8008cd:	50                   	push   %eax
  8008ce:	ff 75 0c             	pushl  0xc(%ebp)
  8008d1:	ff 75 08             	pushl  0x8(%ebp)
  8008d4:	e8 a1 ff ff ff       	call   80087a <printnum>
  8008d9:	83 c4 20             	add    $0x20,%esp
  8008dc:	eb 1a                	jmp    8008f8 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008de:	83 ec 08             	sub    $0x8,%esp
  8008e1:	ff 75 0c             	pushl  0xc(%ebp)
  8008e4:	ff 75 20             	pushl  0x20(%ebp)
  8008e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ea:	ff d0                	call   *%eax
  8008ec:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008ef:	ff 4d 1c             	decl   0x1c(%ebp)
  8008f2:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008f6:	7f e6                	jg     8008de <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008f8:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008fb:	bb 00 00 00 00       	mov    $0x0,%ebx
  800900:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800903:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800906:	53                   	push   %ebx
  800907:	51                   	push   %ecx
  800908:	52                   	push   %edx
  800909:	50                   	push   %eax
  80090a:	e8 f1 14 00 00       	call   801e00 <__umoddi3>
  80090f:	83 c4 10             	add    $0x10,%esp
  800912:	05 14 27 80 00       	add    $0x802714,%eax
  800917:	8a 00                	mov    (%eax),%al
  800919:	0f be c0             	movsbl %al,%eax
  80091c:	83 ec 08             	sub    $0x8,%esp
  80091f:	ff 75 0c             	pushl  0xc(%ebp)
  800922:	50                   	push   %eax
  800923:	8b 45 08             	mov    0x8(%ebp),%eax
  800926:	ff d0                	call   *%eax
  800928:	83 c4 10             	add    $0x10,%esp
}
  80092b:	90                   	nop
  80092c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80092f:	c9                   	leave  
  800930:	c3                   	ret    

00800931 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800931:	55                   	push   %ebp
  800932:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800934:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800938:	7e 1c                	jle    800956 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80093a:	8b 45 08             	mov    0x8(%ebp),%eax
  80093d:	8b 00                	mov    (%eax),%eax
  80093f:	8d 50 08             	lea    0x8(%eax),%edx
  800942:	8b 45 08             	mov    0x8(%ebp),%eax
  800945:	89 10                	mov    %edx,(%eax)
  800947:	8b 45 08             	mov    0x8(%ebp),%eax
  80094a:	8b 00                	mov    (%eax),%eax
  80094c:	83 e8 08             	sub    $0x8,%eax
  80094f:	8b 50 04             	mov    0x4(%eax),%edx
  800952:	8b 00                	mov    (%eax),%eax
  800954:	eb 40                	jmp    800996 <getuint+0x65>
	else if (lflag)
  800956:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80095a:	74 1e                	je     80097a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80095c:	8b 45 08             	mov    0x8(%ebp),%eax
  80095f:	8b 00                	mov    (%eax),%eax
  800961:	8d 50 04             	lea    0x4(%eax),%edx
  800964:	8b 45 08             	mov    0x8(%ebp),%eax
  800967:	89 10                	mov    %edx,(%eax)
  800969:	8b 45 08             	mov    0x8(%ebp),%eax
  80096c:	8b 00                	mov    (%eax),%eax
  80096e:	83 e8 04             	sub    $0x4,%eax
  800971:	8b 00                	mov    (%eax),%eax
  800973:	ba 00 00 00 00       	mov    $0x0,%edx
  800978:	eb 1c                	jmp    800996 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80097a:	8b 45 08             	mov    0x8(%ebp),%eax
  80097d:	8b 00                	mov    (%eax),%eax
  80097f:	8d 50 04             	lea    0x4(%eax),%edx
  800982:	8b 45 08             	mov    0x8(%ebp),%eax
  800985:	89 10                	mov    %edx,(%eax)
  800987:	8b 45 08             	mov    0x8(%ebp),%eax
  80098a:	8b 00                	mov    (%eax),%eax
  80098c:	83 e8 04             	sub    $0x4,%eax
  80098f:	8b 00                	mov    (%eax),%eax
  800991:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800996:	5d                   	pop    %ebp
  800997:	c3                   	ret    

00800998 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800998:	55                   	push   %ebp
  800999:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80099b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80099f:	7e 1c                	jle    8009bd <getint+0x25>
		return va_arg(*ap, long long);
  8009a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a4:	8b 00                	mov    (%eax),%eax
  8009a6:	8d 50 08             	lea    0x8(%eax),%edx
  8009a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ac:	89 10                	mov    %edx,(%eax)
  8009ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b1:	8b 00                	mov    (%eax),%eax
  8009b3:	83 e8 08             	sub    $0x8,%eax
  8009b6:	8b 50 04             	mov    0x4(%eax),%edx
  8009b9:	8b 00                	mov    (%eax),%eax
  8009bb:	eb 38                	jmp    8009f5 <getint+0x5d>
	else if (lflag)
  8009bd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009c1:	74 1a                	je     8009dd <getint+0x45>
		return va_arg(*ap, long);
  8009c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c6:	8b 00                	mov    (%eax),%eax
  8009c8:	8d 50 04             	lea    0x4(%eax),%edx
  8009cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ce:	89 10                	mov    %edx,(%eax)
  8009d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d3:	8b 00                	mov    (%eax),%eax
  8009d5:	83 e8 04             	sub    $0x4,%eax
  8009d8:	8b 00                	mov    (%eax),%eax
  8009da:	99                   	cltd   
  8009db:	eb 18                	jmp    8009f5 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e0:	8b 00                	mov    (%eax),%eax
  8009e2:	8d 50 04             	lea    0x4(%eax),%edx
  8009e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e8:	89 10                	mov    %edx,(%eax)
  8009ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ed:	8b 00                	mov    (%eax),%eax
  8009ef:	83 e8 04             	sub    $0x4,%eax
  8009f2:	8b 00                	mov    (%eax),%eax
  8009f4:	99                   	cltd   
}
  8009f5:	5d                   	pop    %ebp
  8009f6:	c3                   	ret    

008009f7 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009f7:	55                   	push   %ebp
  8009f8:	89 e5                	mov    %esp,%ebp
  8009fa:	56                   	push   %esi
  8009fb:	53                   	push   %ebx
  8009fc:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009ff:	eb 17                	jmp    800a18 <vprintfmt+0x21>
			if (ch == '\0')
  800a01:	85 db                	test   %ebx,%ebx
  800a03:	0f 84 c1 03 00 00    	je     800dca <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800a09:	83 ec 08             	sub    $0x8,%esp
  800a0c:	ff 75 0c             	pushl  0xc(%ebp)
  800a0f:	53                   	push   %ebx
  800a10:	8b 45 08             	mov    0x8(%ebp),%eax
  800a13:	ff d0                	call   *%eax
  800a15:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800a18:	8b 45 10             	mov    0x10(%ebp),%eax
  800a1b:	8d 50 01             	lea    0x1(%eax),%edx
  800a1e:	89 55 10             	mov    %edx,0x10(%ebp)
  800a21:	8a 00                	mov    (%eax),%al
  800a23:	0f b6 d8             	movzbl %al,%ebx
  800a26:	83 fb 25             	cmp    $0x25,%ebx
  800a29:	75 d6                	jne    800a01 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a2b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a2f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a36:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a3d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a44:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a4b:	8b 45 10             	mov    0x10(%ebp),%eax
  800a4e:	8d 50 01             	lea    0x1(%eax),%edx
  800a51:	89 55 10             	mov    %edx,0x10(%ebp)
  800a54:	8a 00                	mov    (%eax),%al
  800a56:	0f b6 d8             	movzbl %al,%ebx
  800a59:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a5c:	83 f8 5b             	cmp    $0x5b,%eax
  800a5f:	0f 87 3d 03 00 00    	ja     800da2 <vprintfmt+0x3ab>
  800a65:	8b 04 85 38 27 80 00 	mov    0x802738(,%eax,4),%eax
  800a6c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a6e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a72:	eb d7                	jmp    800a4b <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a74:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a78:	eb d1                	jmp    800a4b <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a7a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a81:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a84:	89 d0                	mov    %edx,%eax
  800a86:	c1 e0 02             	shl    $0x2,%eax
  800a89:	01 d0                	add    %edx,%eax
  800a8b:	01 c0                	add    %eax,%eax
  800a8d:	01 d8                	add    %ebx,%eax
  800a8f:	83 e8 30             	sub    $0x30,%eax
  800a92:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a95:	8b 45 10             	mov    0x10(%ebp),%eax
  800a98:	8a 00                	mov    (%eax),%al
  800a9a:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a9d:	83 fb 2f             	cmp    $0x2f,%ebx
  800aa0:	7e 3e                	jle    800ae0 <vprintfmt+0xe9>
  800aa2:	83 fb 39             	cmp    $0x39,%ebx
  800aa5:	7f 39                	jg     800ae0 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800aa7:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800aaa:	eb d5                	jmp    800a81 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800aac:	8b 45 14             	mov    0x14(%ebp),%eax
  800aaf:	83 c0 04             	add    $0x4,%eax
  800ab2:	89 45 14             	mov    %eax,0x14(%ebp)
  800ab5:	8b 45 14             	mov    0x14(%ebp),%eax
  800ab8:	83 e8 04             	sub    $0x4,%eax
  800abb:	8b 00                	mov    (%eax),%eax
  800abd:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800ac0:	eb 1f                	jmp    800ae1 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800ac2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ac6:	79 83                	jns    800a4b <vprintfmt+0x54>
				width = 0;
  800ac8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800acf:	e9 77 ff ff ff       	jmp    800a4b <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800ad4:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800adb:	e9 6b ff ff ff       	jmp    800a4b <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800ae0:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800ae1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ae5:	0f 89 60 ff ff ff    	jns    800a4b <vprintfmt+0x54>
				width = precision, precision = -1;
  800aeb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800aee:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800af1:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800af8:	e9 4e ff ff ff       	jmp    800a4b <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800afd:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800b00:	e9 46 ff ff ff       	jmp    800a4b <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800b05:	8b 45 14             	mov    0x14(%ebp),%eax
  800b08:	83 c0 04             	add    $0x4,%eax
  800b0b:	89 45 14             	mov    %eax,0x14(%ebp)
  800b0e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b11:	83 e8 04             	sub    $0x4,%eax
  800b14:	8b 00                	mov    (%eax),%eax
  800b16:	83 ec 08             	sub    $0x8,%esp
  800b19:	ff 75 0c             	pushl  0xc(%ebp)
  800b1c:	50                   	push   %eax
  800b1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b20:	ff d0                	call   *%eax
  800b22:	83 c4 10             	add    $0x10,%esp
			break;
  800b25:	e9 9b 02 00 00       	jmp    800dc5 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b2a:	8b 45 14             	mov    0x14(%ebp),%eax
  800b2d:	83 c0 04             	add    $0x4,%eax
  800b30:	89 45 14             	mov    %eax,0x14(%ebp)
  800b33:	8b 45 14             	mov    0x14(%ebp),%eax
  800b36:	83 e8 04             	sub    $0x4,%eax
  800b39:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b3b:	85 db                	test   %ebx,%ebx
  800b3d:	79 02                	jns    800b41 <vprintfmt+0x14a>
				err = -err;
  800b3f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b41:	83 fb 64             	cmp    $0x64,%ebx
  800b44:	7f 0b                	jg     800b51 <vprintfmt+0x15a>
  800b46:	8b 34 9d 80 25 80 00 	mov    0x802580(,%ebx,4),%esi
  800b4d:	85 f6                	test   %esi,%esi
  800b4f:	75 19                	jne    800b6a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b51:	53                   	push   %ebx
  800b52:	68 25 27 80 00       	push   $0x802725
  800b57:	ff 75 0c             	pushl  0xc(%ebp)
  800b5a:	ff 75 08             	pushl  0x8(%ebp)
  800b5d:	e8 70 02 00 00       	call   800dd2 <printfmt>
  800b62:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b65:	e9 5b 02 00 00       	jmp    800dc5 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b6a:	56                   	push   %esi
  800b6b:	68 2e 27 80 00       	push   $0x80272e
  800b70:	ff 75 0c             	pushl  0xc(%ebp)
  800b73:	ff 75 08             	pushl  0x8(%ebp)
  800b76:	e8 57 02 00 00       	call   800dd2 <printfmt>
  800b7b:	83 c4 10             	add    $0x10,%esp
			break;
  800b7e:	e9 42 02 00 00       	jmp    800dc5 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b83:	8b 45 14             	mov    0x14(%ebp),%eax
  800b86:	83 c0 04             	add    $0x4,%eax
  800b89:	89 45 14             	mov    %eax,0x14(%ebp)
  800b8c:	8b 45 14             	mov    0x14(%ebp),%eax
  800b8f:	83 e8 04             	sub    $0x4,%eax
  800b92:	8b 30                	mov    (%eax),%esi
  800b94:	85 f6                	test   %esi,%esi
  800b96:	75 05                	jne    800b9d <vprintfmt+0x1a6>
				p = "(null)";
  800b98:	be 31 27 80 00       	mov    $0x802731,%esi
			if (width > 0 && padc != '-')
  800b9d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ba1:	7e 6d                	jle    800c10 <vprintfmt+0x219>
  800ba3:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ba7:	74 67                	je     800c10 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ba9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bac:	83 ec 08             	sub    $0x8,%esp
  800baf:	50                   	push   %eax
  800bb0:	56                   	push   %esi
  800bb1:	e8 1e 03 00 00       	call   800ed4 <strnlen>
  800bb6:	83 c4 10             	add    $0x10,%esp
  800bb9:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800bbc:	eb 16                	jmp    800bd4 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800bbe:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800bc2:	83 ec 08             	sub    $0x8,%esp
  800bc5:	ff 75 0c             	pushl  0xc(%ebp)
  800bc8:	50                   	push   %eax
  800bc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcc:	ff d0                	call   *%eax
  800bce:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800bd1:	ff 4d e4             	decl   -0x1c(%ebp)
  800bd4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bd8:	7f e4                	jg     800bbe <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bda:	eb 34                	jmp    800c10 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bdc:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800be0:	74 1c                	je     800bfe <vprintfmt+0x207>
  800be2:	83 fb 1f             	cmp    $0x1f,%ebx
  800be5:	7e 05                	jle    800bec <vprintfmt+0x1f5>
  800be7:	83 fb 7e             	cmp    $0x7e,%ebx
  800bea:	7e 12                	jle    800bfe <vprintfmt+0x207>
					putch('?', putdat);
  800bec:	83 ec 08             	sub    $0x8,%esp
  800bef:	ff 75 0c             	pushl  0xc(%ebp)
  800bf2:	6a 3f                	push   $0x3f
  800bf4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf7:	ff d0                	call   *%eax
  800bf9:	83 c4 10             	add    $0x10,%esp
  800bfc:	eb 0f                	jmp    800c0d <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800bfe:	83 ec 08             	sub    $0x8,%esp
  800c01:	ff 75 0c             	pushl  0xc(%ebp)
  800c04:	53                   	push   %ebx
  800c05:	8b 45 08             	mov    0x8(%ebp),%eax
  800c08:	ff d0                	call   *%eax
  800c0a:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800c0d:	ff 4d e4             	decl   -0x1c(%ebp)
  800c10:	89 f0                	mov    %esi,%eax
  800c12:	8d 70 01             	lea    0x1(%eax),%esi
  800c15:	8a 00                	mov    (%eax),%al
  800c17:	0f be d8             	movsbl %al,%ebx
  800c1a:	85 db                	test   %ebx,%ebx
  800c1c:	74 24                	je     800c42 <vprintfmt+0x24b>
  800c1e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c22:	78 b8                	js     800bdc <vprintfmt+0x1e5>
  800c24:	ff 4d e0             	decl   -0x20(%ebp)
  800c27:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c2b:	79 af                	jns    800bdc <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c2d:	eb 13                	jmp    800c42 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c2f:	83 ec 08             	sub    $0x8,%esp
  800c32:	ff 75 0c             	pushl  0xc(%ebp)
  800c35:	6a 20                	push   $0x20
  800c37:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3a:	ff d0                	call   *%eax
  800c3c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c3f:	ff 4d e4             	decl   -0x1c(%ebp)
  800c42:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c46:	7f e7                	jg     800c2f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c48:	e9 78 01 00 00       	jmp    800dc5 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c4d:	83 ec 08             	sub    $0x8,%esp
  800c50:	ff 75 e8             	pushl  -0x18(%ebp)
  800c53:	8d 45 14             	lea    0x14(%ebp),%eax
  800c56:	50                   	push   %eax
  800c57:	e8 3c fd ff ff       	call   800998 <getint>
  800c5c:	83 c4 10             	add    $0x10,%esp
  800c5f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c62:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c68:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c6b:	85 d2                	test   %edx,%edx
  800c6d:	79 23                	jns    800c92 <vprintfmt+0x29b>
				putch('-', putdat);
  800c6f:	83 ec 08             	sub    $0x8,%esp
  800c72:	ff 75 0c             	pushl  0xc(%ebp)
  800c75:	6a 2d                	push   $0x2d
  800c77:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7a:	ff d0                	call   *%eax
  800c7c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c82:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c85:	f7 d8                	neg    %eax
  800c87:	83 d2 00             	adc    $0x0,%edx
  800c8a:	f7 da                	neg    %edx
  800c8c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c8f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c92:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c99:	e9 bc 00 00 00       	jmp    800d5a <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c9e:	83 ec 08             	sub    $0x8,%esp
  800ca1:	ff 75 e8             	pushl  -0x18(%ebp)
  800ca4:	8d 45 14             	lea    0x14(%ebp),%eax
  800ca7:	50                   	push   %eax
  800ca8:	e8 84 fc ff ff       	call   800931 <getuint>
  800cad:	83 c4 10             	add    $0x10,%esp
  800cb0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cb3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800cb6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800cbd:	e9 98 00 00 00       	jmp    800d5a <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800cc2:	83 ec 08             	sub    $0x8,%esp
  800cc5:	ff 75 0c             	pushl  0xc(%ebp)
  800cc8:	6a 58                	push   $0x58
  800cca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccd:	ff d0                	call   *%eax
  800ccf:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cd2:	83 ec 08             	sub    $0x8,%esp
  800cd5:	ff 75 0c             	pushl  0xc(%ebp)
  800cd8:	6a 58                	push   $0x58
  800cda:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdd:	ff d0                	call   *%eax
  800cdf:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ce2:	83 ec 08             	sub    $0x8,%esp
  800ce5:	ff 75 0c             	pushl  0xc(%ebp)
  800ce8:	6a 58                	push   $0x58
  800cea:	8b 45 08             	mov    0x8(%ebp),%eax
  800ced:	ff d0                	call   *%eax
  800cef:	83 c4 10             	add    $0x10,%esp
			break;
  800cf2:	e9 ce 00 00 00       	jmp    800dc5 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cf7:	83 ec 08             	sub    $0x8,%esp
  800cfa:	ff 75 0c             	pushl  0xc(%ebp)
  800cfd:	6a 30                	push   $0x30
  800cff:	8b 45 08             	mov    0x8(%ebp),%eax
  800d02:	ff d0                	call   *%eax
  800d04:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800d07:	83 ec 08             	sub    $0x8,%esp
  800d0a:	ff 75 0c             	pushl  0xc(%ebp)
  800d0d:	6a 78                	push   $0x78
  800d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d12:	ff d0                	call   *%eax
  800d14:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800d17:	8b 45 14             	mov    0x14(%ebp),%eax
  800d1a:	83 c0 04             	add    $0x4,%eax
  800d1d:	89 45 14             	mov    %eax,0x14(%ebp)
  800d20:	8b 45 14             	mov    0x14(%ebp),%eax
  800d23:	83 e8 04             	sub    $0x4,%eax
  800d26:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d28:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d2b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d32:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d39:	eb 1f                	jmp    800d5a <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d3b:	83 ec 08             	sub    $0x8,%esp
  800d3e:	ff 75 e8             	pushl  -0x18(%ebp)
  800d41:	8d 45 14             	lea    0x14(%ebp),%eax
  800d44:	50                   	push   %eax
  800d45:	e8 e7 fb ff ff       	call   800931 <getuint>
  800d4a:	83 c4 10             	add    $0x10,%esp
  800d4d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d50:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d53:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d5a:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d61:	83 ec 04             	sub    $0x4,%esp
  800d64:	52                   	push   %edx
  800d65:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d68:	50                   	push   %eax
  800d69:	ff 75 f4             	pushl  -0xc(%ebp)
  800d6c:	ff 75 f0             	pushl  -0x10(%ebp)
  800d6f:	ff 75 0c             	pushl  0xc(%ebp)
  800d72:	ff 75 08             	pushl  0x8(%ebp)
  800d75:	e8 00 fb ff ff       	call   80087a <printnum>
  800d7a:	83 c4 20             	add    $0x20,%esp
			break;
  800d7d:	eb 46                	jmp    800dc5 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d7f:	83 ec 08             	sub    $0x8,%esp
  800d82:	ff 75 0c             	pushl  0xc(%ebp)
  800d85:	53                   	push   %ebx
  800d86:	8b 45 08             	mov    0x8(%ebp),%eax
  800d89:	ff d0                	call   *%eax
  800d8b:	83 c4 10             	add    $0x10,%esp
			break;
  800d8e:	eb 35                	jmp    800dc5 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d90:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d97:	eb 2c                	jmp    800dc5 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d99:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800da0:	eb 23                	jmp    800dc5 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800da2:	83 ec 08             	sub    $0x8,%esp
  800da5:	ff 75 0c             	pushl  0xc(%ebp)
  800da8:	6a 25                	push   $0x25
  800daa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dad:	ff d0                	call   *%eax
  800daf:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800db2:	ff 4d 10             	decl   0x10(%ebp)
  800db5:	eb 03                	jmp    800dba <vprintfmt+0x3c3>
  800db7:	ff 4d 10             	decl   0x10(%ebp)
  800dba:	8b 45 10             	mov    0x10(%ebp),%eax
  800dbd:	48                   	dec    %eax
  800dbe:	8a 00                	mov    (%eax),%al
  800dc0:	3c 25                	cmp    $0x25,%al
  800dc2:	75 f3                	jne    800db7 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800dc4:	90                   	nop
		}
	}
  800dc5:	e9 35 fc ff ff       	jmp    8009ff <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800dca:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800dcb:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800dce:	5b                   	pop    %ebx
  800dcf:	5e                   	pop    %esi
  800dd0:	5d                   	pop    %ebp
  800dd1:	c3                   	ret    

00800dd2 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800dd2:	55                   	push   %ebp
  800dd3:	89 e5                	mov    %esp,%ebp
  800dd5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800dd8:	8d 45 10             	lea    0x10(%ebp),%eax
  800ddb:	83 c0 04             	add    $0x4,%eax
  800dde:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800de1:	8b 45 10             	mov    0x10(%ebp),%eax
  800de4:	ff 75 f4             	pushl  -0xc(%ebp)
  800de7:	50                   	push   %eax
  800de8:	ff 75 0c             	pushl  0xc(%ebp)
  800deb:	ff 75 08             	pushl  0x8(%ebp)
  800dee:	e8 04 fc ff ff       	call   8009f7 <vprintfmt>
  800df3:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800df6:	90                   	nop
  800df7:	c9                   	leave  
  800df8:	c3                   	ret    

00800df9 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800df9:	55                   	push   %ebp
  800dfa:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800dfc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dff:	8b 40 08             	mov    0x8(%eax),%eax
  800e02:	8d 50 01             	lea    0x1(%eax),%edx
  800e05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e08:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800e0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e0e:	8b 10                	mov    (%eax),%edx
  800e10:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e13:	8b 40 04             	mov    0x4(%eax),%eax
  800e16:	39 c2                	cmp    %eax,%edx
  800e18:	73 12                	jae    800e2c <sprintputch+0x33>
		*b->buf++ = ch;
  800e1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1d:	8b 00                	mov    (%eax),%eax
  800e1f:	8d 48 01             	lea    0x1(%eax),%ecx
  800e22:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e25:	89 0a                	mov    %ecx,(%edx)
  800e27:	8b 55 08             	mov    0x8(%ebp),%edx
  800e2a:	88 10                	mov    %dl,(%eax)
}
  800e2c:	90                   	nop
  800e2d:	5d                   	pop    %ebp
  800e2e:	c3                   	ret    

00800e2f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e2f:	55                   	push   %ebp
  800e30:	89 e5                	mov    %esp,%ebp
  800e32:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e35:	8b 45 08             	mov    0x8(%ebp),%eax
  800e38:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e41:	8b 45 08             	mov    0x8(%ebp),%eax
  800e44:	01 d0                	add    %edx,%eax
  800e46:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e49:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e50:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e54:	74 06                	je     800e5c <vsnprintf+0x2d>
  800e56:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e5a:	7f 07                	jg     800e63 <vsnprintf+0x34>
		return -E_INVAL;
  800e5c:	b8 03 00 00 00       	mov    $0x3,%eax
  800e61:	eb 20                	jmp    800e83 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e63:	ff 75 14             	pushl  0x14(%ebp)
  800e66:	ff 75 10             	pushl  0x10(%ebp)
  800e69:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e6c:	50                   	push   %eax
  800e6d:	68 f9 0d 80 00       	push   $0x800df9
  800e72:	e8 80 fb ff ff       	call   8009f7 <vprintfmt>
  800e77:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e7a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e7d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e80:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e83:	c9                   	leave  
  800e84:	c3                   	ret    

00800e85 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e85:	55                   	push   %ebp
  800e86:	89 e5                	mov    %esp,%ebp
  800e88:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e8b:	8d 45 10             	lea    0x10(%ebp),%eax
  800e8e:	83 c0 04             	add    $0x4,%eax
  800e91:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e94:	8b 45 10             	mov    0x10(%ebp),%eax
  800e97:	ff 75 f4             	pushl  -0xc(%ebp)
  800e9a:	50                   	push   %eax
  800e9b:	ff 75 0c             	pushl  0xc(%ebp)
  800e9e:	ff 75 08             	pushl  0x8(%ebp)
  800ea1:	e8 89 ff ff ff       	call   800e2f <vsnprintf>
  800ea6:	83 c4 10             	add    $0x10,%esp
  800ea9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800eac:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800eaf:	c9                   	leave  
  800eb0:	c3                   	ret    

00800eb1 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800eb1:	55                   	push   %ebp
  800eb2:	89 e5                	mov    %esp,%ebp
  800eb4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800eb7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ebe:	eb 06                	jmp    800ec6 <strlen+0x15>
		n++;
  800ec0:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ec3:	ff 45 08             	incl   0x8(%ebp)
  800ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec9:	8a 00                	mov    (%eax),%al
  800ecb:	84 c0                	test   %al,%al
  800ecd:	75 f1                	jne    800ec0 <strlen+0xf>
		n++;
	return n;
  800ecf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ed2:	c9                   	leave  
  800ed3:	c3                   	ret    

00800ed4 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ed4:	55                   	push   %ebp
  800ed5:	89 e5                	mov    %esp,%ebp
  800ed7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800eda:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ee1:	eb 09                	jmp    800eec <strnlen+0x18>
		n++;
  800ee3:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ee6:	ff 45 08             	incl   0x8(%ebp)
  800ee9:	ff 4d 0c             	decl   0xc(%ebp)
  800eec:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ef0:	74 09                	je     800efb <strnlen+0x27>
  800ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef5:	8a 00                	mov    (%eax),%al
  800ef7:	84 c0                	test   %al,%al
  800ef9:	75 e8                	jne    800ee3 <strnlen+0xf>
		n++;
	return n;
  800efb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800efe:	c9                   	leave  
  800eff:	c3                   	ret    

00800f00 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800f00:	55                   	push   %ebp
  800f01:	89 e5                	mov    %esp,%ebp
  800f03:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800f06:	8b 45 08             	mov    0x8(%ebp),%eax
  800f09:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800f0c:	90                   	nop
  800f0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f10:	8d 50 01             	lea    0x1(%eax),%edx
  800f13:	89 55 08             	mov    %edx,0x8(%ebp)
  800f16:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f19:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f1c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f1f:	8a 12                	mov    (%edx),%dl
  800f21:	88 10                	mov    %dl,(%eax)
  800f23:	8a 00                	mov    (%eax),%al
  800f25:	84 c0                	test   %al,%al
  800f27:	75 e4                	jne    800f0d <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f29:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f2c:	c9                   	leave  
  800f2d:	c3                   	ret    

00800f2e <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f2e:	55                   	push   %ebp
  800f2f:	89 e5                	mov    %esp,%ebp
  800f31:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f34:	8b 45 08             	mov    0x8(%ebp),%eax
  800f37:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f3a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f41:	eb 1f                	jmp    800f62 <strncpy+0x34>
		*dst++ = *src;
  800f43:	8b 45 08             	mov    0x8(%ebp),%eax
  800f46:	8d 50 01             	lea    0x1(%eax),%edx
  800f49:	89 55 08             	mov    %edx,0x8(%ebp)
  800f4c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f4f:	8a 12                	mov    (%edx),%dl
  800f51:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f56:	8a 00                	mov    (%eax),%al
  800f58:	84 c0                	test   %al,%al
  800f5a:	74 03                	je     800f5f <strncpy+0x31>
			src++;
  800f5c:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f5f:	ff 45 fc             	incl   -0x4(%ebp)
  800f62:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f65:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f68:	72 d9                	jb     800f43 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f6a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f6d:	c9                   	leave  
  800f6e:	c3                   	ret    

00800f6f <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f6f:	55                   	push   %ebp
  800f70:	89 e5                	mov    %esp,%ebp
  800f72:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f75:	8b 45 08             	mov    0x8(%ebp),%eax
  800f78:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f7b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f7f:	74 30                	je     800fb1 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f81:	eb 16                	jmp    800f99 <strlcpy+0x2a>
			*dst++ = *src++;
  800f83:	8b 45 08             	mov    0x8(%ebp),%eax
  800f86:	8d 50 01             	lea    0x1(%eax),%edx
  800f89:	89 55 08             	mov    %edx,0x8(%ebp)
  800f8c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f8f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f92:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f95:	8a 12                	mov    (%edx),%dl
  800f97:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f99:	ff 4d 10             	decl   0x10(%ebp)
  800f9c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa0:	74 09                	je     800fab <strlcpy+0x3c>
  800fa2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa5:	8a 00                	mov    (%eax),%al
  800fa7:	84 c0                	test   %al,%al
  800fa9:	75 d8                	jne    800f83 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800fab:	8b 45 08             	mov    0x8(%ebp),%eax
  800fae:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800fb1:	8b 55 08             	mov    0x8(%ebp),%edx
  800fb4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb7:	29 c2                	sub    %eax,%edx
  800fb9:	89 d0                	mov    %edx,%eax
}
  800fbb:	c9                   	leave  
  800fbc:	c3                   	ret    

00800fbd <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fbd:	55                   	push   %ebp
  800fbe:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fc0:	eb 06                	jmp    800fc8 <strcmp+0xb>
		p++, q++;
  800fc2:	ff 45 08             	incl   0x8(%ebp)
  800fc5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcb:	8a 00                	mov    (%eax),%al
  800fcd:	84 c0                	test   %al,%al
  800fcf:	74 0e                	je     800fdf <strcmp+0x22>
  800fd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd4:	8a 10                	mov    (%eax),%dl
  800fd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd9:	8a 00                	mov    (%eax),%al
  800fdb:	38 c2                	cmp    %al,%dl
  800fdd:	74 e3                	je     800fc2 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe2:	8a 00                	mov    (%eax),%al
  800fe4:	0f b6 d0             	movzbl %al,%edx
  800fe7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fea:	8a 00                	mov    (%eax),%al
  800fec:	0f b6 c0             	movzbl %al,%eax
  800fef:	29 c2                	sub    %eax,%edx
  800ff1:	89 d0                	mov    %edx,%eax
}
  800ff3:	5d                   	pop    %ebp
  800ff4:	c3                   	ret    

00800ff5 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ff5:	55                   	push   %ebp
  800ff6:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ff8:	eb 09                	jmp    801003 <strncmp+0xe>
		n--, p++, q++;
  800ffa:	ff 4d 10             	decl   0x10(%ebp)
  800ffd:	ff 45 08             	incl   0x8(%ebp)
  801000:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801003:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801007:	74 17                	je     801020 <strncmp+0x2b>
  801009:	8b 45 08             	mov    0x8(%ebp),%eax
  80100c:	8a 00                	mov    (%eax),%al
  80100e:	84 c0                	test   %al,%al
  801010:	74 0e                	je     801020 <strncmp+0x2b>
  801012:	8b 45 08             	mov    0x8(%ebp),%eax
  801015:	8a 10                	mov    (%eax),%dl
  801017:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101a:	8a 00                	mov    (%eax),%al
  80101c:	38 c2                	cmp    %al,%dl
  80101e:	74 da                	je     800ffa <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801020:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801024:	75 07                	jne    80102d <strncmp+0x38>
		return 0;
  801026:	b8 00 00 00 00       	mov    $0x0,%eax
  80102b:	eb 14                	jmp    801041 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80102d:	8b 45 08             	mov    0x8(%ebp),%eax
  801030:	8a 00                	mov    (%eax),%al
  801032:	0f b6 d0             	movzbl %al,%edx
  801035:	8b 45 0c             	mov    0xc(%ebp),%eax
  801038:	8a 00                	mov    (%eax),%al
  80103a:	0f b6 c0             	movzbl %al,%eax
  80103d:	29 c2                	sub    %eax,%edx
  80103f:	89 d0                	mov    %edx,%eax
}
  801041:	5d                   	pop    %ebp
  801042:	c3                   	ret    

00801043 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801043:	55                   	push   %ebp
  801044:	89 e5                	mov    %esp,%ebp
  801046:	83 ec 04             	sub    $0x4,%esp
  801049:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80104f:	eb 12                	jmp    801063 <strchr+0x20>
		if (*s == c)
  801051:	8b 45 08             	mov    0x8(%ebp),%eax
  801054:	8a 00                	mov    (%eax),%al
  801056:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801059:	75 05                	jne    801060 <strchr+0x1d>
			return (char *) s;
  80105b:	8b 45 08             	mov    0x8(%ebp),%eax
  80105e:	eb 11                	jmp    801071 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801060:	ff 45 08             	incl   0x8(%ebp)
  801063:	8b 45 08             	mov    0x8(%ebp),%eax
  801066:	8a 00                	mov    (%eax),%al
  801068:	84 c0                	test   %al,%al
  80106a:	75 e5                	jne    801051 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80106c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801071:	c9                   	leave  
  801072:	c3                   	ret    

00801073 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801073:	55                   	push   %ebp
  801074:	89 e5                	mov    %esp,%ebp
  801076:	83 ec 04             	sub    $0x4,%esp
  801079:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80107f:	eb 0d                	jmp    80108e <strfind+0x1b>
		if (*s == c)
  801081:	8b 45 08             	mov    0x8(%ebp),%eax
  801084:	8a 00                	mov    (%eax),%al
  801086:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801089:	74 0e                	je     801099 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80108b:	ff 45 08             	incl   0x8(%ebp)
  80108e:	8b 45 08             	mov    0x8(%ebp),%eax
  801091:	8a 00                	mov    (%eax),%al
  801093:	84 c0                	test   %al,%al
  801095:	75 ea                	jne    801081 <strfind+0xe>
  801097:	eb 01                	jmp    80109a <strfind+0x27>
		if (*s == c)
			break;
  801099:	90                   	nop
	return (char *) s;
  80109a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80109d:	c9                   	leave  
  80109e:	c3                   	ret    

0080109f <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80109f:	55                   	push   %ebp
  8010a0:	89 e5                	mov    %esp,%ebp
  8010a2:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8010a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8010ab:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010af:	76 63                	jbe    801114 <memset+0x75>
		uint64 data_block = c;
  8010b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b4:	99                   	cltd   
  8010b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010b8:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8010bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010be:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010c1:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010c5:	c1 e0 08             	shl    $0x8,%eax
  8010c8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010cb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010d4:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010d8:	c1 e0 10             	shl    $0x10,%eax
  8010db:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010de:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e7:	89 c2                	mov    %eax,%edx
  8010e9:	b8 00 00 00 00       	mov    $0x0,%eax
  8010ee:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010f1:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010f4:	eb 18                	jmp    80110e <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010f6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010f9:	8d 41 08             	lea    0x8(%ecx),%eax
  8010fc:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801102:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801105:	89 01                	mov    %eax,(%ecx)
  801107:	89 51 04             	mov    %edx,0x4(%ecx)
  80110a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80110e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801112:	77 e2                	ja     8010f6 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801114:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801118:	74 23                	je     80113d <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80111a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801120:	eb 0e                	jmp    801130 <memset+0x91>
			*p8++ = (uint8)c;
  801122:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801125:	8d 50 01             	lea    0x1(%eax),%edx
  801128:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80112b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80112e:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801130:	8b 45 10             	mov    0x10(%ebp),%eax
  801133:	8d 50 ff             	lea    -0x1(%eax),%edx
  801136:	89 55 10             	mov    %edx,0x10(%ebp)
  801139:	85 c0                	test   %eax,%eax
  80113b:	75 e5                	jne    801122 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80113d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801140:	c9                   	leave  
  801141:	c3                   	ret    

00801142 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801142:	55                   	push   %ebp
  801143:	89 e5                	mov    %esp,%ebp
  801145:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801148:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80114e:	8b 45 08             	mov    0x8(%ebp),%eax
  801151:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801154:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801158:	76 24                	jbe    80117e <memcpy+0x3c>
		while(n >= 8){
  80115a:	eb 1c                	jmp    801178 <memcpy+0x36>
			*d64 = *s64;
  80115c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80115f:	8b 50 04             	mov    0x4(%eax),%edx
  801162:	8b 00                	mov    (%eax),%eax
  801164:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801167:	89 01                	mov    %eax,(%ecx)
  801169:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80116c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801170:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801174:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801178:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80117c:	77 de                	ja     80115c <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80117e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801182:	74 31                	je     8011b5 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801184:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801187:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80118a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80118d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801190:	eb 16                	jmp    8011a8 <memcpy+0x66>
			*d8++ = *s8++;
  801192:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801195:	8d 50 01             	lea    0x1(%eax),%edx
  801198:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80119b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80119e:	8d 4a 01             	lea    0x1(%edx),%ecx
  8011a1:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8011a4:	8a 12                	mov    (%edx),%dl
  8011a6:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8011a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ab:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011ae:	89 55 10             	mov    %edx,0x10(%ebp)
  8011b1:	85 c0                	test   %eax,%eax
  8011b3:	75 dd                	jne    801192 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8011b5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011b8:	c9                   	leave  
  8011b9:	c3                   	ret    

008011ba <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8011ba:	55                   	push   %ebp
  8011bb:	89 e5                	mov    %esp,%ebp
  8011bd:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011c3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011cc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011cf:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011d2:	73 50                	jae    801224 <memmove+0x6a>
  8011d4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8011da:	01 d0                	add    %edx,%eax
  8011dc:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011df:	76 43                	jbe    801224 <memmove+0x6a>
		s += n;
  8011e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e4:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011e7:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ea:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011ed:	eb 10                	jmp    8011ff <memmove+0x45>
			*--d = *--s;
  8011ef:	ff 4d f8             	decl   -0x8(%ebp)
  8011f2:	ff 4d fc             	decl   -0x4(%ebp)
  8011f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011f8:	8a 10                	mov    (%eax),%dl
  8011fa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011fd:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011ff:	8b 45 10             	mov    0x10(%ebp),%eax
  801202:	8d 50 ff             	lea    -0x1(%eax),%edx
  801205:	89 55 10             	mov    %edx,0x10(%ebp)
  801208:	85 c0                	test   %eax,%eax
  80120a:	75 e3                	jne    8011ef <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80120c:	eb 23                	jmp    801231 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80120e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801211:	8d 50 01             	lea    0x1(%eax),%edx
  801214:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801217:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80121a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80121d:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801220:	8a 12                	mov    (%edx),%dl
  801222:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801224:	8b 45 10             	mov    0x10(%ebp),%eax
  801227:	8d 50 ff             	lea    -0x1(%eax),%edx
  80122a:	89 55 10             	mov    %edx,0x10(%ebp)
  80122d:	85 c0                	test   %eax,%eax
  80122f:	75 dd                	jne    80120e <memmove+0x54>
			*d++ = *s++;

	return dst;
  801231:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801234:	c9                   	leave  
  801235:	c3                   	ret    

00801236 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801236:	55                   	push   %ebp
  801237:	89 e5                	mov    %esp,%ebp
  801239:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80123c:	8b 45 08             	mov    0x8(%ebp),%eax
  80123f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801242:	8b 45 0c             	mov    0xc(%ebp),%eax
  801245:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801248:	eb 2a                	jmp    801274 <memcmp+0x3e>
		if (*s1 != *s2)
  80124a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80124d:	8a 10                	mov    (%eax),%dl
  80124f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801252:	8a 00                	mov    (%eax),%al
  801254:	38 c2                	cmp    %al,%dl
  801256:	74 16                	je     80126e <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801258:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80125b:	8a 00                	mov    (%eax),%al
  80125d:	0f b6 d0             	movzbl %al,%edx
  801260:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801263:	8a 00                	mov    (%eax),%al
  801265:	0f b6 c0             	movzbl %al,%eax
  801268:	29 c2                	sub    %eax,%edx
  80126a:	89 d0                	mov    %edx,%eax
  80126c:	eb 18                	jmp    801286 <memcmp+0x50>
		s1++, s2++;
  80126e:	ff 45 fc             	incl   -0x4(%ebp)
  801271:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801274:	8b 45 10             	mov    0x10(%ebp),%eax
  801277:	8d 50 ff             	lea    -0x1(%eax),%edx
  80127a:	89 55 10             	mov    %edx,0x10(%ebp)
  80127d:	85 c0                	test   %eax,%eax
  80127f:	75 c9                	jne    80124a <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801281:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801286:	c9                   	leave  
  801287:	c3                   	ret    

00801288 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801288:	55                   	push   %ebp
  801289:	89 e5                	mov    %esp,%ebp
  80128b:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80128e:	8b 55 08             	mov    0x8(%ebp),%edx
  801291:	8b 45 10             	mov    0x10(%ebp),%eax
  801294:	01 d0                	add    %edx,%eax
  801296:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801299:	eb 15                	jmp    8012b0 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80129b:	8b 45 08             	mov    0x8(%ebp),%eax
  80129e:	8a 00                	mov    (%eax),%al
  8012a0:	0f b6 d0             	movzbl %al,%edx
  8012a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a6:	0f b6 c0             	movzbl %al,%eax
  8012a9:	39 c2                	cmp    %eax,%edx
  8012ab:	74 0d                	je     8012ba <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8012ad:	ff 45 08             	incl   0x8(%ebp)
  8012b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012b6:	72 e3                	jb     80129b <memfind+0x13>
  8012b8:	eb 01                	jmp    8012bb <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8012ba:	90                   	nop
	return (void *) s;
  8012bb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012be:	c9                   	leave  
  8012bf:	c3                   	ret    

008012c0 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012c0:	55                   	push   %ebp
  8012c1:	89 e5                	mov    %esp,%ebp
  8012c3:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012c6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012cd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012d4:	eb 03                	jmp    8012d9 <strtol+0x19>
		s++;
  8012d6:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012dc:	8a 00                	mov    (%eax),%al
  8012de:	3c 20                	cmp    $0x20,%al
  8012e0:	74 f4                	je     8012d6 <strtol+0x16>
  8012e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e5:	8a 00                	mov    (%eax),%al
  8012e7:	3c 09                	cmp    $0x9,%al
  8012e9:	74 eb                	je     8012d6 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ee:	8a 00                	mov    (%eax),%al
  8012f0:	3c 2b                	cmp    $0x2b,%al
  8012f2:	75 05                	jne    8012f9 <strtol+0x39>
		s++;
  8012f4:	ff 45 08             	incl   0x8(%ebp)
  8012f7:	eb 13                	jmp    80130c <strtol+0x4c>
	else if (*s == '-')
  8012f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fc:	8a 00                	mov    (%eax),%al
  8012fe:	3c 2d                	cmp    $0x2d,%al
  801300:	75 0a                	jne    80130c <strtol+0x4c>
		s++, neg = 1;
  801302:	ff 45 08             	incl   0x8(%ebp)
  801305:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80130c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801310:	74 06                	je     801318 <strtol+0x58>
  801312:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801316:	75 20                	jne    801338 <strtol+0x78>
  801318:	8b 45 08             	mov    0x8(%ebp),%eax
  80131b:	8a 00                	mov    (%eax),%al
  80131d:	3c 30                	cmp    $0x30,%al
  80131f:	75 17                	jne    801338 <strtol+0x78>
  801321:	8b 45 08             	mov    0x8(%ebp),%eax
  801324:	40                   	inc    %eax
  801325:	8a 00                	mov    (%eax),%al
  801327:	3c 78                	cmp    $0x78,%al
  801329:	75 0d                	jne    801338 <strtol+0x78>
		s += 2, base = 16;
  80132b:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80132f:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801336:	eb 28                	jmp    801360 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801338:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80133c:	75 15                	jne    801353 <strtol+0x93>
  80133e:	8b 45 08             	mov    0x8(%ebp),%eax
  801341:	8a 00                	mov    (%eax),%al
  801343:	3c 30                	cmp    $0x30,%al
  801345:	75 0c                	jne    801353 <strtol+0x93>
		s++, base = 8;
  801347:	ff 45 08             	incl   0x8(%ebp)
  80134a:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801351:	eb 0d                	jmp    801360 <strtol+0xa0>
	else if (base == 0)
  801353:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801357:	75 07                	jne    801360 <strtol+0xa0>
		base = 10;
  801359:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801360:	8b 45 08             	mov    0x8(%ebp),%eax
  801363:	8a 00                	mov    (%eax),%al
  801365:	3c 2f                	cmp    $0x2f,%al
  801367:	7e 19                	jle    801382 <strtol+0xc2>
  801369:	8b 45 08             	mov    0x8(%ebp),%eax
  80136c:	8a 00                	mov    (%eax),%al
  80136e:	3c 39                	cmp    $0x39,%al
  801370:	7f 10                	jg     801382 <strtol+0xc2>
			dig = *s - '0';
  801372:	8b 45 08             	mov    0x8(%ebp),%eax
  801375:	8a 00                	mov    (%eax),%al
  801377:	0f be c0             	movsbl %al,%eax
  80137a:	83 e8 30             	sub    $0x30,%eax
  80137d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801380:	eb 42                	jmp    8013c4 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801382:	8b 45 08             	mov    0x8(%ebp),%eax
  801385:	8a 00                	mov    (%eax),%al
  801387:	3c 60                	cmp    $0x60,%al
  801389:	7e 19                	jle    8013a4 <strtol+0xe4>
  80138b:	8b 45 08             	mov    0x8(%ebp),%eax
  80138e:	8a 00                	mov    (%eax),%al
  801390:	3c 7a                	cmp    $0x7a,%al
  801392:	7f 10                	jg     8013a4 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801394:	8b 45 08             	mov    0x8(%ebp),%eax
  801397:	8a 00                	mov    (%eax),%al
  801399:	0f be c0             	movsbl %al,%eax
  80139c:	83 e8 57             	sub    $0x57,%eax
  80139f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8013a2:	eb 20                	jmp    8013c4 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8013a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a7:	8a 00                	mov    (%eax),%al
  8013a9:	3c 40                	cmp    $0x40,%al
  8013ab:	7e 39                	jle    8013e6 <strtol+0x126>
  8013ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b0:	8a 00                	mov    (%eax),%al
  8013b2:	3c 5a                	cmp    $0x5a,%al
  8013b4:	7f 30                	jg     8013e6 <strtol+0x126>
			dig = *s - 'A' + 10;
  8013b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b9:	8a 00                	mov    (%eax),%al
  8013bb:	0f be c0             	movsbl %al,%eax
  8013be:	83 e8 37             	sub    $0x37,%eax
  8013c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013c7:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013ca:	7d 19                	jge    8013e5 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013cc:	ff 45 08             	incl   0x8(%ebp)
  8013cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013d2:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013d6:	89 c2                	mov    %eax,%edx
  8013d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013db:	01 d0                	add    %edx,%eax
  8013dd:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013e0:	e9 7b ff ff ff       	jmp    801360 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013e5:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013e6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013ea:	74 08                	je     8013f4 <strtol+0x134>
		*endptr = (char *) s;
  8013ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ef:	8b 55 08             	mov    0x8(%ebp),%edx
  8013f2:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013f4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013f8:	74 07                	je     801401 <strtol+0x141>
  8013fa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013fd:	f7 d8                	neg    %eax
  8013ff:	eb 03                	jmp    801404 <strtol+0x144>
  801401:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801404:	c9                   	leave  
  801405:	c3                   	ret    

00801406 <ltostr>:

void
ltostr(long value, char *str)
{
  801406:	55                   	push   %ebp
  801407:	89 e5                	mov    %esp,%ebp
  801409:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80140c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801413:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80141a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80141e:	79 13                	jns    801433 <ltostr+0x2d>
	{
		neg = 1;
  801420:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801427:	8b 45 0c             	mov    0xc(%ebp),%eax
  80142a:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80142d:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801430:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801433:	8b 45 08             	mov    0x8(%ebp),%eax
  801436:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80143b:	99                   	cltd   
  80143c:	f7 f9                	idiv   %ecx
  80143e:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801441:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801444:	8d 50 01             	lea    0x1(%eax),%edx
  801447:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80144a:	89 c2                	mov    %eax,%edx
  80144c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80144f:	01 d0                	add    %edx,%eax
  801451:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801454:	83 c2 30             	add    $0x30,%edx
  801457:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801459:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80145c:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801461:	f7 e9                	imul   %ecx
  801463:	c1 fa 02             	sar    $0x2,%edx
  801466:	89 c8                	mov    %ecx,%eax
  801468:	c1 f8 1f             	sar    $0x1f,%eax
  80146b:	29 c2                	sub    %eax,%edx
  80146d:	89 d0                	mov    %edx,%eax
  80146f:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801472:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801476:	75 bb                	jne    801433 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801478:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80147f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801482:	48                   	dec    %eax
  801483:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801486:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80148a:	74 3d                	je     8014c9 <ltostr+0xc3>
		start = 1 ;
  80148c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801493:	eb 34                	jmp    8014c9 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801495:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801498:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149b:	01 d0                	add    %edx,%eax
  80149d:	8a 00                	mov    (%eax),%al
  80149f:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8014a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a8:	01 c2                	add    %eax,%edx
  8014aa:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8014ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b0:	01 c8                	add    %ecx,%eax
  8014b2:	8a 00                	mov    (%eax),%al
  8014b4:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8014b6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8014b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bc:	01 c2                	add    %eax,%edx
  8014be:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014c1:	88 02                	mov    %al,(%edx)
		start++ ;
  8014c3:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014c6:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014cc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014cf:	7c c4                	jl     801495 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014d1:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d7:	01 d0                	add    %edx,%eax
  8014d9:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014dc:	90                   	nop
  8014dd:	c9                   	leave  
  8014de:	c3                   	ret    

008014df <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014df:	55                   	push   %ebp
  8014e0:	89 e5                	mov    %esp,%ebp
  8014e2:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014e5:	ff 75 08             	pushl  0x8(%ebp)
  8014e8:	e8 c4 f9 ff ff       	call   800eb1 <strlen>
  8014ed:	83 c4 04             	add    $0x4,%esp
  8014f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014f3:	ff 75 0c             	pushl  0xc(%ebp)
  8014f6:	e8 b6 f9 ff ff       	call   800eb1 <strlen>
  8014fb:	83 c4 04             	add    $0x4,%esp
  8014fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801501:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801508:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80150f:	eb 17                	jmp    801528 <strcconcat+0x49>
		final[s] = str1[s] ;
  801511:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801514:	8b 45 10             	mov    0x10(%ebp),%eax
  801517:	01 c2                	add    %eax,%edx
  801519:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80151c:	8b 45 08             	mov    0x8(%ebp),%eax
  80151f:	01 c8                	add    %ecx,%eax
  801521:	8a 00                	mov    (%eax),%al
  801523:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801525:	ff 45 fc             	incl   -0x4(%ebp)
  801528:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80152b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80152e:	7c e1                	jl     801511 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801530:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801537:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80153e:	eb 1f                	jmp    80155f <strcconcat+0x80>
		final[s++] = str2[i] ;
  801540:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801543:	8d 50 01             	lea    0x1(%eax),%edx
  801546:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801549:	89 c2                	mov    %eax,%edx
  80154b:	8b 45 10             	mov    0x10(%ebp),%eax
  80154e:	01 c2                	add    %eax,%edx
  801550:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801553:	8b 45 0c             	mov    0xc(%ebp),%eax
  801556:	01 c8                	add    %ecx,%eax
  801558:	8a 00                	mov    (%eax),%al
  80155a:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80155c:	ff 45 f8             	incl   -0x8(%ebp)
  80155f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801562:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801565:	7c d9                	jl     801540 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801567:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80156a:	8b 45 10             	mov    0x10(%ebp),%eax
  80156d:	01 d0                	add    %edx,%eax
  80156f:	c6 00 00             	movb   $0x0,(%eax)
}
  801572:	90                   	nop
  801573:	c9                   	leave  
  801574:	c3                   	ret    

00801575 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801575:	55                   	push   %ebp
  801576:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801578:	8b 45 14             	mov    0x14(%ebp),%eax
  80157b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801581:	8b 45 14             	mov    0x14(%ebp),%eax
  801584:	8b 00                	mov    (%eax),%eax
  801586:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80158d:	8b 45 10             	mov    0x10(%ebp),%eax
  801590:	01 d0                	add    %edx,%eax
  801592:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801598:	eb 0c                	jmp    8015a6 <strsplit+0x31>
			*string++ = 0;
  80159a:	8b 45 08             	mov    0x8(%ebp),%eax
  80159d:	8d 50 01             	lea    0x1(%eax),%edx
  8015a0:	89 55 08             	mov    %edx,0x8(%ebp)
  8015a3:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8015a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a9:	8a 00                	mov    (%eax),%al
  8015ab:	84 c0                	test   %al,%al
  8015ad:	74 18                	je     8015c7 <strsplit+0x52>
  8015af:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b2:	8a 00                	mov    (%eax),%al
  8015b4:	0f be c0             	movsbl %al,%eax
  8015b7:	50                   	push   %eax
  8015b8:	ff 75 0c             	pushl  0xc(%ebp)
  8015bb:	e8 83 fa ff ff       	call   801043 <strchr>
  8015c0:	83 c4 08             	add    $0x8,%esp
  8015c3:	85 c0                	test   %eax,%eax
  8015c5:	75 d3                	jne    80159a <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ca:	8a 00                	mov    (%eax),%al
  8015cc:	84 c0                	test   %al,%al
  8015ce:	74 5a                	je     80162a <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8015d3:	8b 00                	mov    (%eax),%eax
  8015d5:	83 f8 0f             	cmp    $0xf,%eax
  8015d8:	75 07                	jne    8015e1 <strsplit+0x6c>
		{
			return 0;
  8015da:	b8 00 00 00 00       	mov    $0x0,%eax
  8015df:	eb 66                	jmp    801647 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015e1:	8b 45 14             	mov    0x14(%ebp),%eax
  8015e4:	8b 00                	mov    (%eax),%eax
  8015e6:	8d 48 01             	lea    0x1(%eax),%ecx
  8015e9:	8b 55 14             	mov    0x14(%ebp),%edx
  8015ec:	89 0a                	mov    %ecx,(%edx)
  8015ee:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8015f8:	01 c2                	add    %eax,%edx
  8015fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fd:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015ff:	eb 03                	jmp    801604 <strsplit+0x8f>
			string++;
  801601:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801604:	8b 45 08             	mov    0x8(%ebp),%eax
  801607:	8a 00                	mov    (%eax),%al
  801609:	84 c0                	test   %al,%al
  80160b:	74 8b                	je     801598 <strsplit+0x23>
  80160d:	8b 45 08             	mov    0x8(%ebp),%eax
  801610:	8a 00                	mov    (%eax),%al
  801612:	0f be c0             	movsbl %al,%eax
  801615:	50                   	push   %eax
  801616:	ff 75 0c             	pushl  0xc(%ebp)
  801619:	e8 25 fa ff ff       	call   801043 <strchr>
  80161e:	83 c4 08             	add    $0x8,%esp
  801621:	85 c0                	test   %eax,%eax
  801623:	74 dc                	je     801601 <strsplit+0x8c>
			string++;
	}
  801625:	e9 6e ff ff ff       	jmp    801598 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80162a:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80162b:	8b 45 14             	mov    0x14(%ebp),%eax
  80162e:	8b 00                	mov    (%eax),%eax
  801630:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801637:	8b 45 10             	mov    0x10(%ebp),%eax
  80163a:	01 d0                	add    %edx,%eax
  80163c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801642:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801647:	c9                   	leave  
  801648:	c3                   	ret    

00801649 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801649:	55                   	push   %ebp
  80164a:	89 e5                	mov    %esp,%ebp
  80164c:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80164f:	8b 45 08             	mov    0x8(%ebp),%eax
  801652:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801655:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80165c:	eb 4a                	jmp    8016a8 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80165e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801661:	8b 45 08             	mov    0x8(%ebp),%eax
  801664:	01 c2                	add    %eax,%edx
  801666:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801669:	8b 45 0c             	mov    0xc(%ebp),%eax
  80166c:	01 c8                	add    %ecx,%eax
  80166e:	8a 00                	mov    (%eax),%al
  801670:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801672:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801675:	8b 45 0c             	mov    0xc(%ebp),%eax
  801678:	01 d0                	add    %edx,%eax
  80167a:	8a 00                	mov    (%eax),%al
  80167c:	3c 40                	cmp    $0x40,%al
  80167e:	7e 25                	jle    8016a5 <str2lower+0x5c>
  801680:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801683:	8b 45 0c             	mov    0xc(%ebp),%eax
  801686:	01 d0                	add    %edx,%eax
  801688:	8a 00                	mov    (%eax),%al
  80168a:	3c 5a                	cmp    $0x5a,%al
  80168c:	7f 17                	jg     8016a5 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80168e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801691:	8b 45 08             	mov    0x8(%ebp),%eax
  801694:	01 d0                	add    %edx,%eax
  801696:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801699:	8b 55 08             	mov    0x8(%ebp),%edx
  80169c:	01 ca                	add    %ecx,%edx
  80169e:	8a 12                	mov    (%edx),%dl
  8016a0:	83 c2 20             	add    $0x20,%edx
  8016a3:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8016a5:	ff 45 fc             	incl   -0x4(%ebp)
  8016a8:	ff 75 0c             	pushl  0xc(%ebp)
  8016ab:	e8 01 f8 ff ff       	call   800eb1 <strlen>
  8016b0:	83 c4 04             	add    $0x4,%esp
  8016b3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016b6:	7f a6                	jg     80165e <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8016b8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016bb:	c9                   	leave  
  8016bc:	c3                   	ret    

008016bd <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016bd:	55                   	push   %ebp
  8016be:	89 e5                	mov    %esp,%ebp
  8016c0:	57                   	push   %edi
  8016c1:	56                   	push   %esi
  8016c2:	53                   	push   %ebx
  8016c3:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016cc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016cf:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016d2:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016d5:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016d8:	cd 30                	int    $0x30
  8016da:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016e0:	83 c4 10             	add    $0x10,%esp
  8016e3:	5b                   	pop    %ebx
  8016e4:	5e                   	pop    %esi
  8016e5:	5f                   	pop    %edi
  8016e6:	5d                   	pop    %ebp
  8016e7:	c3                   	ret    

008016e8 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016e8:	55                   	push   %ebp
  8016e9:	89 e5                	mov    %esp,%ebp
  8016eb:	83 ec 04             	sub    $0x4,%esp
  8016ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8016f1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016f4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016f7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fe:	6a 00                	push   $0x0
  801700:	51                   	push   %ecx
  801701:	52                   	push   %edx
  801702:	ff 75 0c             	pushl  0xc(%ebp)
  801705:	50                   	push   %eax
  801706:	6a 00                	push   $0x0
  801708:	e8 b0 ff ff ff       	call   8016bd <syscall>
  80170d:	83 c4 18             	add    $0x18,%esp
}
  801710:	90                   	nop
  801711:	c9                   	leave  
  801712:	c3                   	ret    

00801713 <sys_cgetc>:

int
sys_cgetc(void)
{
  801713:	55                   	push   %ebp
  801714:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801716:	6a 00                	push   $0x0
  801718:	6a 00                	push   $0x0
  80171a:	6a 00                	push   $0x0
  80171c:	6a 00                	push   $0x0
  80171e:	6a 00                	push   $0x0
  801720:	6a 02                	push   $0x2
  801722:	e8 96 ff ff ff       	call   8016bd <syscall>
  801727:	83 c4 18             	add    $0x18,%esp
}
  80172a:	c9                   	leave  
  80172b:	c3                   	ret    

0080172c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80172c:	55                   	push   %ebp
  80172d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80172f:	6a 00                	push   $0x0
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	6a 03                	push   $0x3
  80173b:	e8 7d ff ff ff       	call   8016bd <syscall>
  801740:	83 c4 18             	add    $0x18,%esp
}
  801743:	90                   	nop
  801744:	c9                   	leave  
  801745:	c3                   	ret    

00801746 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801746:	55                   	push   %ebp
  801747:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801749:	6a 00                	push   $0x0
  80174b:	6a 00                	push   $0x0
  80174d:	6a 00                	push   $0x0
  80174f:	6a 00                	push   $0x0
  801751:	6a 00                	push   $0x0
  801753:	6a 04                	push   $0x4
  801755:	e8 63 ff ff ff       	call   8016bd <syscall>
  80175a:	83 c4 18             	add    $0x18,%esp
}
  80175d:	90                   	nop
  80175e:	c9                   	leave  
  80175f:	c3                   	ret    

00801760 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801760:	55                   	push   %ebp
  801761:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801763:	8b 55 0c             	mov    0xc(%ebp),%edx
  801766:	8b 45 08             	mov    0x8(%ebp),%eax
  801769:	6a 00                	push   $0x0
  80176b:	6a 00                	push   $0x0
  80176d:	6a 00                	push   $0x0
  80176f:	52                   	push   %edx
  801770:	50                   	push   %eax
  801771:	6a 08                	push   $0x8
  801773:	e8 45 ff ff ff       	call   8016bd <syscall>
  801778:	83 c4 18             	add    $0x18,%esp
}
  80177b:	c9                   	leave  
  80177c:	c3                   	ret    

0080177d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80177d:	55                   	push   %ebp
  80177e:	89 e5                	mov    %esp,%ebp
  801780:	56                   	push   %esi
  801781:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801782:	8b 75 18             	mov    0x18(%ebp),%esi
  801785:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801788:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80178b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80178e:	8b 45 08             	mov    0x8(%ebp),%eax
  801791:	56                   	push   %esi
  801792:	53                   	push   %ebx
  801793:	51                   	push   %ecx
  801794:	52                   	push   %edx
  801795:	50                   	push   %eax
  801796:	6a 09                	push   $0x9
  801798:	e8 20 ff ff ff       	call   8016bd <syscall>
  80179d:	83 c4 18             	add    $0x18,%esp
}
  8017a0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8017a3:	5b                   	pop    %ebx
  8017a4:	5e                   	pop    %esi
  8017a5:	5d                   	pop    %ebp
  8017a6:	c3                   	ret    

008017a7 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8017a7:	55                   	push   %ebp
  8017a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8017aa:	6a 00                	push   $0x0
  8017ac:	6a 00                	push   $0x0
  8017ae:	6a 00                	push   $0x0
  8017b0:	6a 00                	push   $0x0
  8017b2:	ff 75 08             	pushl  0x8(%ebp)
  8017b5:	6a 0a                	push   $0xa
  8017b7:	e8 01 ff ff ff       	call   8016bd <syscall>
  8017bc:	83 c4 18             	add    $0x18,%esp
}
  8017bf:	c9                   	leave  
  8017c0:	c3                   	ret    

008017c1 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017c1:	55                   	push   %ebp
  8017c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017c4:	6a 00                	push   $0x0
  8017c6:	6a 00                	push   $0x0
  8017c8:	6a 00                	push   $0x0
  8017ca:	ff 75 0c             	pushl  0xc(%ebp)
  8017cd:	ff 75 08             	pushl  0x8(%ebp)
  8017d0:	6a 0b                	push   $0xb
  8017d2:	e8 e6 fe ff ff       	call   8016bd <syscall>
  8017d7:	83 c4 18             	add    $0x18,%esp
}
  8017da:	c9                   	leave  
  8017db:	c3                   	ret    

008017dc <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017dc:	55                   	push   %ebp
  8017dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 00                	push   $0x0
  8017e7:	6a 00                	push   $0x0
  8017e9:	6a 0c                	push   $0xc
  8017eb:	e8 cd fe ff ff       	call   8016bd <syscall>
  8017f0:	83 c4 18             	add    $0x18,%esp
}
  8017f3:	c9                   	leave  
  8017f4:	c3                   	ret    

008017f5 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017f5:	55                   	push   %ebp
  8017f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	6a 00                	push   $0x0
  801802:	6a 0d                	push   $0xd
  801804:	e8 b4 fe ff ff       	call   8016bd <syscall>
  801809:	83 c4 18             	add    $0x18,%esp
}
  80180c:	c9                   	leave  
  80180d:	c3                   	ret    

0080180e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80180e:	55                   	push   %ebp
  80180f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	6a 0e                	push   $0xe
  80181d:	e8 9b fe ff ff       	call   8016bd <syscall>
  801822:	83 c4 18             	add    $0x18,%esp
}
  801825:	c9                   	leave  
  801826:	c3                   	ret    

00801827 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801827:	55                   	push   %ebp
  801828:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	6a 00                	push   $0x0
  801832:	6a 00                	push   $0x0
  801834:	6a 0f                	push   $0xf
  801836:	e8 82 fe ff ff       	call   8016bd <syscall>
  80183b:	83 c4 18             	add    $0x18,%esp
}
  80183e:	c9                   	leave  
  80183f:	c3                   	ret    

00801840 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801840:	55                   	push   %ebp
  801841:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801843:	6a 00                	push   $0x0
  801845:	6a 00                	push   $0x0
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	ff 75 08             	pushl  0x8(%ebp)
  80184e:	6a 10                	push   $0x10
  801850:	e8 68 fe ff ff       	call   8016bd <syscall>
  801855:	83 c4 18             	add    $0x18,%esp
}
  801858:	c9                   	leave  
  801859:	c3                   	ret    

0080185a <sys_scarce_memory>:

void sys_scarce_memory()
{
  80185a:	55                   	push   %ebp
  80185b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80185d:	6a 00                	push   $0x0
  80185f:	6a 00                	push   $0x0
  801861:	6a 00                	push   $0x0
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 11                	push   $0x11
  801869:	e8 4f fe ff ff       	call   8016bd <syscall>
  80186e:	83 c4 18             	add    $0x18,%esp
}
  801871:	90                   	nop
  801872:	c9                   	leave  
  801873:	c3                   	ret    

00801874 <sys_cputc>:

void
sys_cputc(const char c)
{
  801874:	55                   	push   %ebp
  801875:	89 e5                	mov    %esp,%ebp
  801877:	83 ec 04             	sub    $0x4,%esp
  80187a:	8b 45 08             	mov    0x8(%ebp),%eax
  80187d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801880:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801884:	6a 00                	push   $0x0
  801886:	6a 00                	push   $0x0
  801888:	6a 00                	push   $0x0
  80188a:	6a 00                	push   $0x0
  80188c:	50                   	push   %eax
  80188d:	6a 01                	push   $0x1
  80188f:	e8 29 fe ff ff       	call   8016bd <syscall>
  801894:	83 c4 18             	add    $0x18,%esp
}
  801897:	90                   	nop
  801898:	c9                   	leave  
  801899:	c3                   	ret    

0080189a <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80189a:	55                   	push   %ebp
  80189b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80189d:	6a 00                	push   $0x0
  80189f:	6a 00                	push   $0x0
  8018a1:	6a 00                	push   $0x0
  8018a3:	6a 00                	push   $0x0
  8018a5:	6a 00                	push   $0x0
  8018a7:	6a 14                	push   $0x14
  8018a9:	e8 0f fe ff ff       	call   8016bd <syscall>
  8018ae:	83 c4 18             	add    $0x18,%esp
}
  8018b1:	90                   	nop
  8018b2:	c9                   	leave  
  8018b3:	c3                   	ret    

008018b4 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8018b4:	55                   	push   %ebp
  8018b5:	89 e5                	mov    %esp,%ebp
  8018b7:	83 ec 04             	sub    $0x4,%esp
  8018ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8018bd:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018c0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018c3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ca:	6a 00                	push   $0x0
  8018cc:	51                   	push   %ecx
  8018cd:	52                   	push   %edx
  8018ce:	ff 75 0c             	pushl  0xc(%ebp)
  8018d1:	50                   	push   %eax
  8018d2:	6a 15                	push   $0x15
  8018d4:	e8 e4 fd ff ff       	call   8016bd <syscall>
  8018d9:	83 c4 18             	add    $0x18,%esp
}
  8018dc:	c9                   	leave  
  8018dd:	c3                   	ret    

008018de <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018de:	55                   	push   %ebp
  8018df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018e1:	8b 55 10             	mov    0x10(%ebp),%edx
  8018e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018e7:	6a 00                	push   $0x0
  8018e9:	6a 00                	push   $0x0
  8018eb:	52                   	push   %edx
  8018ec:	50                   	push   %eax
  8018ed:	ff 75 08             	pushl  0x8(%ebp)
  8018f0:	6a 16                	push   $0x16
  8018f2:	e8 c6 fd ff ff       	call   8016bd <syscall>
  8018f7:	83 c4 18             	add    $0x18,%esp
}
  8018fa:	c9                   	leave  
  8018fb:	c3                   	ret    

008018fc <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018fc:	55                   	push   %ebp
  8018fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  801902:	8b 45 08             	mov    0x8(%ebp),%eax
  801905:	6a 00                	push   $0x0
  801907:	6a 00                	push   $0x0
  801909:	6a 00                	push   $0x0
  80190b:	52                   	push   %edx
  80190c:	50                   	push   %eax
  80190d:	6a 17                	push   $0x17
  80190f:	e8 a9 fd ff ff       	call   8016bd <syscall>
  801914:	83 c4 18             	add    $0x18,%esp
}
  801917:	c9                   	leave  
  801918:	c3                   	ret    

00801919 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801919:	55                   	push   %ebp
  80191a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80191c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80191f:	8b 45 08             	mov    0x8(%ebp),%eax
  801922:	6a 00                	push   $0x0
  801924:	6a 00                	push   $0x0
  801926:	6a 00                	push   $0x0
  801928:	52                   	push   %edx
  801929:	50                   	push   %eax
  80192a:	6a 18                	push   $0x18
  80192c:	e8 8c fd ff ff       	call   8016bd <syscall>
  801931:	83 c4 18             	add    $0x18,%esp
}
  801934:	c9                   	leave  
  801935:	c3                   	ret    

00801936 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801936:	55                   	push   %ebp
  801937:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801939:	8b 45 08             	mov    0x8(%ebp),%eax
  80193c:	6a 00                	push   $0x0
  80193e:	ff 75 14             	pushl  0x14(%ebp)
  801941:	ff 75 10             	pushl  0x10(%ebp)
  801944:	ff 75 0c             	pushl  0xc(%ebp)
  801947:	50                   	push   %eax
  801948:	6a 19                	push   $0x19
  80194a:	e8 6e fd ff ff       	call   8016bd <syscall>
  80194f:	83 c4 18             	add    $0x18,%esp
}
  801952:	c9                   	leave  
  801953:	c3                   	ret    

00801954 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801954:	55                   	push   %ebp
  801955:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801957:	8b 45 08             	mov    0x8(%ebp),%eax
  80195a:	6a 00                	push   $0x0
  80195c:	6a 00                	push   $0x0
  80195e:	6a 00                	push   $0x0
  801960:	6a 00                	push   $0x0
  801962:	50                   	push   %eax
  801963:	6a 1a                	push   $0x1a
  801965:	e8 53 fd ff ff       	call   8016bd <syscall>
  80196a:	83 c4 18             	add    $0x18,%esp
}
  80196d:	90                   	nop
  80196e:	c9                   	leave  
  80196f:	c3                   	ret    

00801970 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801970:	55                   	push   %ebp
  801971:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801973:	8b 45 08             	mov    0x8(%ebp),%eax
  801976:	6a 00                	push   $0x0
  801978:	6a 00                	push   $0x0
  80197a:	6a 00                	push   $0x0
  80197c:	6a 00                	push   $0x0
  80197e:	50                   	push   %eax
  80197f:	6a 1b                	push   $0x1b
  801981:	e8 37 fd ff ff       	call   8016bd <syscall>
  801986:	83 c4 18             	add    $0x18,%esp
}
  801989:	c9                   	leave  
  80198a:	c3                   	ret    

0080198b <sys_getenvid>:

int32 sys_getenvid(void)
{
  80198b:	55                   	push   %ebp
  80198c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80198e:	6a 00                	push   $0x0
  801990:	6a 00                	push   $0x0
  801992:	6a 00                	push   $0x0
  801994:	6a 00                	push   $0x0
  801996:	6a 00                	push   $0x0
  801998:	6a 05                	push   $0x5
  80199a:	e8 1e fd ff ff       	call   8016bd <syscall>
  80199f:	83 c4 18             	add    $0x18,%esp
}
  8019a2:	c9                   	leave  
  8019a3:	c3                   	ret    

008019a4 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8019a4:	55                   	push   %ebp
  8019a5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8019a7:	6a 00                	push   $0x0
  8019a9:	6a 00                	push   $0x0
  8019ab:	6a 00                	push   $0x0
  8019ad:	6a 00                	push   $0x0
  8019af:	6a 00                	push   $0x0
  8019b1:	6a 06                	push   $0x6
  8019b3:	e8 05 fd ff ff       	call   8016bd <syscall>
  8019b8:	83 c4 18             	add    $0x18,%esp
}
  8019bb:	c9                   	leave  
  8019bc:	c3                   	ret    

008019bd <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019bd:	55                   	push   %ebp
  8019be:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019c0:	6a 00                	push   $0x0
  8019c2:	6a 00                	push   $0x0
  8019c4:	6a 00                	push   $0x0
  8019c6:	6a 00                	push   $0x0
  8019c8:	6a 00                	push   $0x0
  8019ca:	6a 07                	push   $0x7
  8019cc:	e8 ec fc ff ff       	call   8016bd <syscall>
  8019d1:	83 c4 18             	add    $0x18,%esp
}
  8019d4:	c9                   	leave  
  8019d5:	c3                   	ret    

008019d6 <sys_exit_env>:


void sys_exit_env(void)
{
  8019d6:	55                   	push   %ebp
  8019d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019d9:	6a 00                	push   $0x0
  8019db:	6a 00                	push   $0x0
  8019dd:	6a 00                	push   $0x0
  8019df:	6a 00                	push   $0x0
  8019e1:	6a 00                	push   $0x0
  8019e3:	6a 1c                	push   $0x1c
  8019e5:	e8 d3 fc ff ff       	call   8016bd <syscall>
  8019ea:	83 c4 18             	add    $0x18,%esp
}
  8019ed:	90                   	nop
  8019ee:	c9                   	leave  
  8019ef:	c3                   	ret    

008019f0 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019f0:	55                   	push   %ebp
  8019f1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019f3:	6a 00                	push   $0x0
  8019f5:	6a 00                	push   $0x0
  8019f7:	ff 75 10             	pushl  0x10(%ebp)
  8019fa:	ff 75 0c             	pushl  0xc(%ebp)
  8019fd:	ff 75 08             	pushl  0x8(%ebp)
  801a00:	6a 13                	push   $0x13
  801a02:	e8 b6 fc ff ff       	call   8016bd <syscall>
  801a07:	83 c4 18             	add    $0x18,%esp
	return ;
  801a0a:	90                   	nop
}
  801a0b:	c9                   	leave  
  801a0c:	c3                   	ret    

00801a0d <sys_rcr2>:
uint32 sys_rcr2()
{
  801a0d:	55                   	push   %ebp
  801a0e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801a10:	6a 00                	push   $0x0
  801a12:	6a 00                	push   $0x0
  801a14:	6a 00                	push   $0x0
  801a16:	6a 00                	push   $0x0
  801a18:	6a 00                	push   $0x0
  801a1a:	6a 1e                	push   $0x1e
  801a1c:	e8 9c fc ff ff       	call   8016bd <syscall>
  801a21:	83 c4 18             	add    $0x18,%esp
}
  801a24:	c9                   	leave  
  801a25:	c3                   	ret    

00801a26 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a26:	55                   	push   %ebp
  801a27:	89 e5                	mov    %esp,%ebp
  801a29:	83 ec 04             	sub    $0x4,%esp
  801a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a32:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a36:	6a 00                	push   $0x0
  801a38:	6a 00                	push   $0x0
  801a3a:	6a 00                	push   $0x0
  801a3c:	6a 00                	push   $0x0
  801a3e:	50                   	push   %eax
  801a3f:	6a 1f                	push   $0x1f
  801a41:	e8 77 fc ff ff       	call   8016bd <syscall>
  801a46:	83 c4 18             	add    $0x18,%esp
	return ;
  801a49:	90                   	nop
}
  801a4a:	c9                   	leave  
  801a4b:	c3                   	ret    

00801a4c <rsttst>:
void rsttst()
{
  801a4c:	55                   	push   %ebp
  801a4d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a4f:	6a 00                	push   $0x0
  801a51:	6a 00                	push   $0x0
  801a53:	6a 00                	push   $0x0
  801a55:	6a 00                	push   $0x0
  801a57:	6a 00                	push   $0x0
  801a59:	6a 21                	push   $0x21
  801a5b:	e8 5d fc ff ff       	call   8016bd <syscall>
  801a60:	83 c4 18             	add    $0x18,%esp
	return ;
  801a63:	90                   	nop
}
  801a64:	c9                   	leave  
  801a65:	c3                   	ret    

00801a66 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a66:	55                   	push   %ebp
  801a67:	89 e5                	mov    %esp,%ebp
  801a69:	83 ec 04             	sub    $0x4,%esp
  801a6c:	8b 45 14             	mov    0x14(%ebp),%eax
  801a6f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a72:	8b 55 18             	mov    0x18(%ebp),%edx
  801a75:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a79:	52                   	push   %edx
  801a7a:	50                   	push   %eax
  801a7b:	ff 75 10             	pushl  0x10(%ebp)
  801a7e:	ff 75 0c             	pushl  0xc(%ebp)
  801a81:	ff 75 08             	pushl  0x8(%ebp)
  801a84:	6a 20                	push   $0x20
  801a86:	e8 32 fc ff ff       	call   8016bd <syscall>
  801a8b:	83 c4 18             	add    $0x18,%esp
	return ;
  801a8e:	90                   	nop
}
  801a8f:	c9                   	leave  
  801a90:	c3                   	ret    

00801a91 <chktst>:
void chktst(uint32 n)
{
  801a91:	55                   	push   %ebp
  801a92:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a94:	6a 00                	push   $0x0
  801a96:	6a 00                	push   $0x0
  801a98:	6a 00                	push   $0x0
  801a9a:	6a 00                	push   $0x0
  801a9c:	ff 75 08             	pushl  0x8(%ebp)
  801a9f:	6a 22                	push   $0x22
  801aa1:	e8 17 fc ff ff       	call   8016bd <syscall>
  801aa6:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa9:	90                   	nop
}
  801aaa:	c9                   	leave  
  801aab:	c3                   	ret    

00801aac <inctst>:

void inctst()
{
  801aac:	55                   	push   %ebp
  801aad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801aaf:	6a 00                	push   $0x0
  801ab1:	6a 00                	push   $0x0
  801ab3:	6a 00                	push   $0x0
  801ab5:	6a 00                	push   $0x0
  801ab7:	6a 00                	push   $0x0
  801ab9:	6a 23                	push   $0x23
  801abb:	e8 fd fb ff ff       	call   8016bd <syscall>
  801ac0:	83 c4 18             	add    $0x18,%esp
	return ;
  801ac3:	90                   	nop
}
  801ac4:	c9                   	leave  
  801ac5:	c3                   	ret    

00801ac6 <gettst>:
uint32 gettst()
{
  801ac6:	55                   	push   %ebp
  801ac7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801ac9:	6a 00                	push   $0x0
  801acb:	6a 00                	push   $0x0
  801acd:	6a 00                	push   $0x0
  801acf:	6a 00                	push   $0x0
  801ad1:	6a 00                	push   $0x0
  801ad3:	6a 24                	push   $0x24
  801ad5:	e8 e3 fb ff ff       	call   8016bd <syscall>
  801ada:	83 c4 18             	add    $0x18,%esp
}
  801add:	c9                   	leave  
  801ade:	c3                   	ret    

00801adf <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801adf:	55                   	push   %ebp
  801ae0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801ae2:	6a 00                	push   $0x0
  801ae4:	6a 00                	push   $0x0
  801ae6:	6a 00                	push   $0x0
  801ae8:	6a 00                	push   $0x0
  801aea:	6a 00                	push   $0x0
  801aec:	6a 25                	push   $0x25
  801aee:	e8 ca fb ff ff       	call   8016bd <syscall>
  801af3:	83 c4 18             	add    $0x18,%esp
  801af6:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801afb:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801b00:	c9                   	leave  
  801b01:	c3                   	ret    

00801b02 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801b02:	55                   	push   %ebp
  801b03:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801b05:	8b 45 08             	mov    0x8(%ebp),%eax
  801b08:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801b0d:	6a 00                	push   $0x0
  801b0f:	6a 00                	push   $0x0
  801b11:	6a 00                	push   $0x0
  801b13:	6a 00                	push   $0x0
  801b15:	ff 75 08             	pushl  0x8(%ebp)
  801b18:	6a 26                	push   $0x26
  801b1a:	e8 9e fb ff ff       	call   8016bd <syscall>
  801b1f:	83 c4 18             	add    $0x18,%esp
	return ;
  801b22:	90                   	nop
}
  801b23:	c9                   	leave  
  801b24:	c3                   	ret    

00801b25 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b25:	55                   	push   %ebp
  801b26:	89 e5                	mov    %esp,%ebp
  801b28:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b29:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b2c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b2f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b32:	8b 45 08             	mov    0x8(%ebp),%eax
  801b35:	6a 00                	push   $0x0
  801b37:	53                   	push   %ebx
  801b38:	51                   	push   %ecx
  801b39:	52                   	push   %edx
  801b3a:	50                   	push   %eax
  801b3b:	6a 27                	push   $0x27
  801b3d:	e8 7b fb ff ff       	call   8016bd <syscall>
  801b42:	83 c4 18             	add    $0x18,%esp
}
  801b45:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b48:	c9                   	leave  
  801b49:	c3                   	ret    

00801b4a <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b4a:	55                   	push   %ebp
  801b4b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b4d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b50:	8b 45 08             	mov    0x8(%ebp),%eax
  801b53:	6a 00                	push   $0x0
  801b55:	6a 00                	push   $0x0
  801b57:	6a 00                	push   $0x0
  801b59:	52                   	push   %edx
  801b5a:	50                   	push   %eax
  801b5b:	6a 28                	push   $0x28
  801b5d:	e8 5b fb ff ff       	call   8016bd <syscall>
  801b62:	83 c4 18             	add    $0x18,%esp
}
  801b65:	c9                   	leave  
  801b66:	c3                   	ret    

00801b67 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b67:	55                   	push   %ebp
  801b68:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b6a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b6d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b70:	8b 45 08             	mov    0x8(%ebp),%eax
  801b73:	6a 00                	push   $0x0
  801b75:	51                   	push   %ecx
  801b76:	ff 75 10             	pushl  0x10(%ebp)
  801b79:	52                   	push   %edx
  801b7a:	50                   	push   %eax
  801b7b:	6a 29                	push   $0x29
  801b7d:	e8 3b fb ff ff       	call   8016bd <syscall>
  801b82:	83 c4 18             	add    $0x18,%esp
}
  801b85:	c9                   	leave  
  801b86:	c3                   	ret    

00801b87 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b87:	55                   	push   %ebp
  801b88:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b8a:	6a 00                	push   $0x0
  801b8c:	6a 00                	push   $0x0
  801b8e:	ff 75 10             	pushl  0x10(%ebp)
  801b91:	ff 75 0c             	pushl  0xc(%ebp)
  801b94:	ff 75 08             	pushl  0x8(%ebp)
  801b97:	6a 12                	push   $0x12
  801b99:	e8 1f fb ff ff       	call   8016bd <syscall>
  801b9e:	83 c4 18             	add    $0x18,%esp
	return ;
  801ba1:	90                   	nop
}
  801ba2:	c9                   	leave  
  801ba3:	c3                   	ret    

00801ba4 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801ba4:	55                   	push   %ebp
  801ba5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801ba7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801baa:	8b 45 08             	mov    0x8(%ebp),%eax
  801bad:	6a 00                	push   $0x0
  801baf:	6a 00                	push   $0x0
  801bb1:	6a 00                	push   $0x0
  801bb3:	52                   	push   %edx
  801bb4:	50                   	push   %eax
  801bb5:	6a 2a                	push   $0x2a
  801bb7:	e8 01 fb ff ff       	call   8016bd <syscall>
  801bbc:	83 c4 18             	add    $0x18,%esp
	return;
  801bbf:	90                   	nop
}
  801bc0:	c9                   	leave  
  801bc1:	c3                   	ret    

00801bc2 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801bc2:	55                   	push   %ebp
  801bc3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801bc5:	6a 00                	push   $0x0
  801bc7:	6a 00                	push   $0x0
  801bc9:	6a 00                	push   $0x0
  801bcb:	6a 00                	push   $0x0
  801bcd:	6a 00                	push   $0x0
  801bcf:	6a 2b                	push   $0x2b
  801bd1:	e8 e7 fa ff ff       	call   8016bd <syscall>
  801bd6:	83 c4 18             	add    $0x18,%esp
}
  801bd9:	c9                   	leave  
  801bda:	c3                   	ret    

00801bdb <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bdb:	55                   	push   %ebp
  801bdc:	89 e5                	mov    %esp,%ebp
  801bde:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801be1:	83 ec 04             	sub    $0x4,%esp
  801be4:	68 a8 28 80 00       	push   $0x8028a8
  801be9:	68 0a 01 00 00       	push   $0x10a
  801bee:	68 b8 28 80 00       	push   $0x8028b8
  801bf3:	e8 12 e9 ff ff       	call   80050a <_panic>

00801bf8 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bf8:	55                   	push   %ebp
  801bf9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801bfb:	6a 00                	push   $0x0
  801bfd:	6a 00                	push   $0x0
  801bff:	6a 00                	push   $0x0
  801c01:	ff 75 0c             	pushl  0xc(%ebp)
  801c04:	ff 75 08             	pushl  0x8(%ebp)
  801c07:	6a 33                	push   $0x33
  801c09:	e8 af fa ff ff       	call   8016bd <syscall>
  801c0e:	83 c4 18             	add    $0x18,%esp
	return;
  801c11:	90                   	nop
}
  801c12:	c9                   	leave  
  801c13:	c3                   	ret    

00801c14 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801c14:	55                   	push   %ebp
  801c15:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801c17:	6a 00                	push   $0x0
  801c19:	6a 00                	push   $0x0
  801c1b:	6a 00                	push   $0x0
  801c1d:	ff 75 0c             	pushl  0xc(%ebp)
  801c20:	ff 75 08             	pushl  0x8(%ebp)
  801c23:	6a 34                	push   $0x34
  801c25:	e8 93 fa ff ff       	call   8016bd <syscall>
  801c2a:	83 c4 18             	add    $0x18,%esp
	return ;
  801c2d:	90                   	nop
}
  801c2e:	c9                   	leave  
  801c2f:	c3                   	ret    

00801c30 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801c30:	55                   	push   %ebp
  801c31:	89 e5                	mov    %esp,%ebp
  801c33:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801c36:	8b 55 08             	mov    0x8(%ebp),%edx
  801c39:	89 d0                	mov    %edx,%eax
  801c3b:	c1 e0 02             	shl    $0x2,%eax
  801c3e:	01 d0                	add    %edx,%eax
  801c40:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c47:	01 d0                	add    %edx,%eax
  801c49:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c50:	01 d0                	add    %edx,%eax
  801c52:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c59:	01 d0                	add    %edx,%eax
  801c5b:	c1 e0 04             	shl    $0x4,%eax
  801c5e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801c61:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c68:	0f 31                	rdtsc  
  801c6a:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c6d:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c70:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c73:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c76:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c79:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c7c:	eb 46                	jmp    801cc4 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c7e:	0f 31                	rdtsc  
  801c80:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801c83:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c86:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c89:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801c8c:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c8f:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801c92:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c98:	29 c2                	sub    %eax,%edx
  801c9a:	89 d0                	mov    %edx,%eax
  801c9c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801c9f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801ca2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ca5:	89 d1                	mov    %edx,%ecx
  801ca7:	29 c1                	sub    %eax,%ecx
  801ca9:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801cac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801caf:	39 c2                	cmp    %eax,%edx
  801cb1:	0f 97 c0             	seta   %al
  801cb4:	0f b6 c0             	movzbl %al,%eax
  801cb7:	29 c1                	sub    %eax,%ecx
  801cb9:	89 c8                	mov    %ecx,%eax
  801cbb:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801cbe:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801cc1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801cc4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cc7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801cca:	72 b2                	jb     801c7e <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801ccc:	90                   	nop
  801ccd:	c9                   	leave  
  801cce:	c3                   	ret    

00801ccf <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801ccf:	55                   	push   %ebp
  801cd0:	89 e5                	mov    %esp,%ebp
  801cd2:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801cd5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801cdc:	eb 03                	jmp    801ce1 <busy_wait+0x12>
  801cde:	ff 45 fc             	incl   -0x4(%ebp)
  801ce1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ce4:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ce7:	72 f5                	jb     801cde <busy_wait+0xf>
	return i;
  801ce9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801cec:	c9                   	leave  
  801ced:	c3                   	ret    
  801cee:	66 90                	xchg   %ax,%ax

00801cf0 <__udivdi3>:
  801cf0:	55                   	push   %ebp
  801cf1:	57                   	push   %edi
  801cf2:	56                   	push   %esi
  801cf3:	53                   	push   %ebx
  801cf4:	83 ec 1c             	sub    $0x1c,%esp
  801cf7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801cfb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801cff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d03:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d07:	89 ca                	mov    %ecx,%edx
  801d09:	89 f8                	mov    %edi,%eax
  801d0b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801d0f:	85 f6                	test   %esi,%esi
  801d11:	75 2d                	jne    801d40 <__udivdi3+0x50>
  801d13:	39 cf                	cmp    %ecx,%edi
  801d15:	77 65                	ja     801d7c <__udivdi3+0x8c>
  801d17:	89 fd                	mov    %edi,%ebp
  801d19:	85 ff                	test   %edi,%edi
  801d1b:	75 0b                	jne    801d28 <__udivdi3+0x38>
  801d1d:	b8 01 00 00 00       	mov    $0x1,%eax
  801d22:	31 d2                	xor    %edx,%edx
  801d24:	f7 f7                	div    %edi
  801d26:	89 c5                	mov    %eax,%ebp
  801d28:	31 d2                	xor    %edx,%edx
  801d2a:	89 c8                	mov    %ecx,%eax
  801d2c:	f7 f5                	div    %ebp
  801d2e:	89 c1                	mov    %eax,%ecx
  801d30:	89 d8                	mov    %ebx,%eax
  801d32:	f7 f5                	div    %ebp
  801d34:	89 cf                	mov    %ecx,%edi
  801d36:	89 fa                	mov    %edi,%edx
  801d38:	83 c4 1c             	add    $0x1c,%esp
  801d3b:	5b                   	pop    %ebx
  801d3c:	5e                   	pop    %esi
  801d3d:	5f                   	pop    %edi
  801d3e:	5d                   	pop    %ebp
  801d3f:	c3                   	ret    
  801d40:	39 ce                	cmp    %ecx,%esi
  801d42:	77 28                	ja     801d6c <__udivdi3+0x7c>
  801d44:	0f bd fe             	bsr    %esi,%edi
  801d47:	83 f7 1f             	xor    $0x1f,%edi
  801d4a:	75 40                	jne    801d8c <__udivdi3+0x9c>
  801d4c:	39 ce                	cmp    %ecx,%esi
  801d4e:	72 0a                	jb     801d5a <__udivdi3+0x6a>
  801d50:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d54:	0f 87 9e 00 00 00    	ja     801df8 <__udivdi3+0x108>
  801d5a:	b8 01 00 00 00       	mov    $0x1,%eax
  801d5f:	89 fa                	mov    %edi,%edx
  801d61:	83 c4 1c             	add    $0x1c,%esp
  801d64:	5b                   	pop    %ebx
  801d65:	5e                   	pop    %esi
  801d66:	5f                   	pop    %edi
  801d67:	5d                   	pop    %ebp
  801d68:	c3                   	ret    
  801d69:	8d 76 00             	lea    0x0(%esi),%esi
  801d6c:	31 ff                	xor    %edi,%edi
  801d6e:	31 c0                	xor    %eax,%eax
  801d70:	89 fa                	mov    %edi,%edx
  801d72:	83 c4 1c             	add    $0x1c,%esp
  801d75:	5b                   	pop    %ebx
  801d76:	5e                   	pop    %esi
  801d77:	5f                   	pop    %edi
  801d78:	5d                   	pop    %ebp
  801d79:	c3                   	ret    
  801d7a:	66 90                	xchg   %ax,%ax
  801d7c:	89 d8                	mov    %ebx,%eax
  801d7e:	f7 f7                	div    %edi
  801d80:	31 ff                	xor    %edi,%edi
  801d82:	89 fa                	mov    %edi,%edx
  801d84:	83 c4 1c             	add    $0x1c,%esp
  801d87:	5b                   	pop    %ebx
  801d88:	5e                   	pop    %esi
  801d89:	5f                   	pop    %edi
  801d8a:	5d                   	pop    %ebp
  801d8b:	c3                   	ret    
  801d8c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d91:	89 eb                	mov    %ebp,%ebx
  801d93:	29 fb                	sub    %edi,%ebx
  801d95:	89 f9                	mov    %edi,%ecx
  801d97:	d3 e6                	shl    %cl,%esi
  801d99:	89 c5                	mov    %eax,%ebp
  801d9b:	88 d9                	mov    %bl,%cl
  801d9d:	d3 ed                	shr    %cl,%ebp
  801d9f:	89 e9                	mov    %ebp,%ecx
  801da1:	09 f1                	or     %esi,%ecx
  801da3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801da7:	89 f9                	mov    %edi,%ecx
  801da9:	d3 e0                	shl    %cl,%eax
  801dab:	89 c5                	mov    %eax,%ebp
  801dad:	89 d6                	mov    %edx,%esi
  801daf:	88 d9                	mov    %bl,%cl
  801db1:	d3 ee                	shr    %cl,%esi
  801db3:	89 f9                	mov    %edi,%ecx
  801db5:	d3 e2                	shl    %cl,%edx
  801db7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801dbb:	88 d9                	mov    %bl,%cl
  801dbd:	d3 e8                	shr    %cl,%eax
  801dbf:	09 c2                	or     %eax,%edx
  801dc1:	89 d0                	mov    %edx,%eax
  801dc3:	89 f2                	mov    %esi,%edx
  801dc5:	f7 74 24 0c          	divl   0xc(%esp)
  801dc9:	89 d6                	mov    %edx,%esi
  801dcb:	89 c3                	mov    %eax,%ebx
  801dcd:	f7 e5                	mul    %ebp
  801dcf:	39 d6                	cmp    %edx,%esi
  801dd1:	72 19                	jb     801dec <__udivdi3+0xfc>
  801dd3:	74 0b                	je     801de0 <__udivdi3+0xf0>
  801dd5:	89 d8                	mov    %ebx,%eax
  801dd7:	31 ff                	xor    %edi,%edi
  801dd9:	e9 58 ff ff ff       	jmp    801d36 <__udivdi3+0x46>
  801dde:	66 90                	xchg   %ax,%ax
  801de0:	8b 54 24 08          	mov    0x8(%esp),%edx
  801de4:	89 f9                	mov    %edi,%ecx
  801de6:	d3 e2                	shl    %cl,%edx
  801de8:	39 c2                	cmp    %eax,%edx
  801dea:	73 e9                	jae    801dd5 <__udivdi3+0xe5>
  801dec:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801def:	31 ff                	xor    %edi,%edi
  801df1:	e9 40 ff ff ff       	jmp    801d36 <__udivdi3+0x46>
  801df6:	66 90                	xchg   %ax,%ax
  801df8:	31 c0                	xor    %eax,%eax
  801dfa:	e9 37 ff ff ff       	jmp    801d36 <__udivdi3+0x46>
  801dff:	90                   	nop

00801e00 <__umoddi3>:
  801e00:	55                   	push   %ebp
  801e01:	57                   	push   %edi
  801e02:	56                   	push   %esi
  801e03:	53                   	push   %ebx
  801e04:	83 ec 1c             	sub    $0x1c,%esp
  801e07:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801e0b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801e0f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801e13:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e17:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e1b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e1f:	89 f3                	mov    %esi,%ebx
  801e21:	89 fa                	mov    %edi,%edx
  801e23:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e27:	89 34 24             	mov    %esi,(%esp)
  801e2a:	85 c0                	test   %eax,%eax
  801e2c:	75 1a                	jne    801e48 <__umoddi3+0x48>
  801e2e:	39 f7                	cmp    %esi,%edi
  801e30:	0f 86 a2 00 00 00    	jbe    801ed8 <__umoddi3+0xd8>
  801e36:	89 c8                	mov    %ecx,%eax
  801e38:	89 f2                	mov    %esi,%edx
  801e3a:	f7 f7                	div    %edi
  801e3c:	89 d0                	mov    %edx,%eax
  801e3e:	31 d2                	xor    %edx,%edx
  801e40:	83 c4 1c             	add    $0x1c,%esp
  801e43:	5b                   	pop    %ebx
  801e44:	5e                   	pop    %esi
  801e45:	5f                   	pop    %edi
  801e46:	5d                   	pop    %ebp
  801e47:	c3                   	ret    
  801e48:	39 f0                	cmp    %esi,%eax
  801e4a:	0f 87 ac 00 00 00    	ja     801efc <__umoddi3+0xfc>
  801e50:	0f bd e8             	bsr    %eax,%ebp
  801e53:	83 f5 1f             	xor    $0x1f,%ebp
  801e56:	0f 84 ac 00 00 00    	je     801f08 <__umoddi3+0x108>
  801e5c:	bf 20 00 00 00       	mov    $0x20,%edi
  801e61:	29 ef                	sub    %ebp,%edi
  801e63:	89 fe                	mov    %edi,%esi
  801e65:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e69:	89 e9                	mov    %ebp,%ecx
  801e6b:	d3 e0                	shl    %cl,%eax
  801e6d:	89 d7                	mov    %edx,%edi
  801e6f:	89 f1                	mov    %esi,%ecx
  801e71:	d3 ef                	shr    %cl,%edi
  801e73:	09 c7                	or     %eax,%edi
  801e75:	89 e9                	mov    %ebp,%ecx
  801e77:	d3 e2                	shl    %cl,%edx
  801e79:	89 14 24             	mov    %edx,(%esp)
  801e7c:	89 d8                	mov    %ebx,%eax
  801e7e:	d3 e0                	shl    %cl,%eax
  801e80:	89 c2                	mov    %eax,%edx
  801e82:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e86:	d3 e0                	shl    %cl,%eax
  801e88:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e8c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e90:	89 f1                	mov    %esi,%ecx
  801e92:	d3 e8                	shr    %cl,%eax
  801e94:	09 d0                	or     %edx,%eax
  801e96:	d3 eb                	shr    %cl,%ebx
  801e98:	89 da                	mov    %ebx,%edx
  801e9a:	f7 f7                	div    %edi
  801e9c:	89 d3                	mov    %edx,%ebx
  801e9e:	f7 24 24             	mull   (%esp)
  801ea1:	89 c6                	mov    %eax,%esi
  801ea3:	89 d1                	mov    %edx,%ecx
  801ea5:	39 d3                	cmp    %edx,%ebx
  801ea7:	0f 82 87 00 00 00    	jb     801f34 <__umoddi3+0x134>
  801ead:	0f 84 91 00 00 00    	je     801f44 <__umoddi3+0x144>
  801eb3:	8b 54 24 04          	mov    0x4(%esp),%edx
  801eb7:	29 f2                	sub    %esi,%edx
  801eb9:	19 cb                	sbb    %ecx,%ebx
  801ebb:	89 d8                	mov    %ebx,%eax
  801ebd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ec1:	d3 e0                	shl    %cl,%eax
  801ec3:	89 e9                	mov    %ebp,%ecx
  801ec5:	d3 ea                	shr    %cl,%edx
  801ec7:	09 d0                	or     %edx,%eax
  801ec9:	89 e9                	mov    %ebp,%ecx
  801ecb:	d3 eb                	shr    %cl,%ebx
  801ecd:	89 da                	mov    %ebx,%edx
  801ecf:	83 c4 1c             	add    $0x1c,%esp
  801ed2:	5b                   	pop    %ebx
  801ed3:	5e                   	pop    %esi
  801ed4:	5f                   	pop    %edi
  801ed5:	5d                   	pop    %ebp
  801ed6:	c3                   	ret    
  801ed7:	90                   	nop
  801ed8:	89 fd                	mov    %edi,%ebp
  801eda:	85 ff                	test   %edi,%edi
  801edc:	75 0b                	jne    801ee9 <__umoddi3+0xe9>
  801ede:	b8 01 00 00 00       	mov    $0x1,%eax
  801ee3:	31 d2                	xor    %edx,%edx
  801ee5:	f7 f7                	div    %edi
  801ee7:	89 c5                	mov    %eax,%ebp
  801ee9:	89 f0                	mov    %esi,%eax
  801eeb:	31 d2                	xor    %edx,%edx
  801eed:	f7 f5                	div    %ebp
  801eef:	89 c8                	mov    %ecx,%eax
  801ef1:	f7 f5                	div    %ebp
  801ef3:	89 d0                	mov    %edx,%eax
  801ef5:	e9 44 ff ff ff       	jmp    801e3e <__umoddi3+0x3e>
  801efa:	66 90                	xchg   %ax,%ax
  801efc:	89 c8                	mov    %ecx,%eax
  801efe:	89 f2                	mov    %esi,%edx
  801f00:	83 c4 1c             	add    $0x1c,%esp
  801f03:	5b                   	pop    %ebx
  801f04:	5e                   	pop    %esi
  801f05:	5f                   	pop    %edi
  801f06:	5d                   	pop    %ebp
  801f07:	c3                   	ret    
  801f08:	3b 04 24             	cmp    (%esp),%eax
  801f0b:	72 06                	jb     801f13 <__umoddi3+0x113>
  801f0d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801f11:	77 0f                	ja     801f22 <__umoddi3+0x122>
  801f13:	89 f2                	mov    %esi,%edx
  801f15:	29 f9                	sub    %edi,%ecx
  801f17:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f1b:	89 14 24             	mov    %edx,(%esp)
  801f1e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f22:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f26:	8b 14 24             	mov    (%esp),%edx
  801f29:	83 c4 1c             	add    $0x1c,%esp
  801f2c:	5b                   	pop    %ebx
  801f2d:	5e                   	pop    %esi
  801f2e:	5f                   	pop    %edi
  801f2f:	5d                   	pop    %ebp
  801f30:	c3                   	ret    
  801f31:	8d 76 00             	lea    0x0(%esi),%esi
  801f34:	2b 04 24             	sub    (%esp),%eax
  801f37:	19 fa                	sbb    %edi,%edx
  801f39:	89 d1                	mov    %edx,%ecx
  801f3b:	89 c6                	mov    %eax,%esi
  801f3d:	e9 71 ff ff ff       	jmp    801eb3 <__umoddi3+0xb3>
  801f42:	66 90                	xchg   %ax,%ax
  801f44:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f48:	72 ea                	jb     801f34 <__umoddi3+0x134>
  801f4a:	89 d9                	mov    %ebx,%ecx
  801f4c:	e9 62 ff ff ff       	jmp    801eb3 <__umoddi3+0xb3>
