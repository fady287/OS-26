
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
  800044:	e8 26 19 00 00       	call   80196f <sys_getenvid>
  800049:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Acquire the lock
	char cmd1[64] = "__AcquireSleepLock__";
  80004c:	8d 45 98             	lea    -0x68(%ebp),%eax
  80004f:	bb 30 20 80 00       	mov    $0x802030,%ebx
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
  800078:	e8 0b 1b 00 00       	call   801b88 <sys_utilities>
  80007d:	83 c4 10             	add    $0x10,%esp
	{
		if (gettst() > 1)
  800080:	e8 25 1a 00 00       	call   801aaa <gettst>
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
  8000c4:	e8 4b 1b 00 00       	call   801c14 <env_sleep>
  8000c9:	83 c4 10             	add    $0x10,%esp
  8000cc:	eb 0b                	jmp    8000d9 <_main+0xa1>
		}
		else
		{
			//this is the first slave inside C.S.! so wait until receiving signal from master
			while (gettst() != 1);
  8000ce:	90                   	nop
  8000cf:	e8 d6 19 00 00       	call   801aaa <gettst>
  8000d4:	83 f8 01             	cmp    $0x1,%eax
  8000d7:	75 f6                	jne    8000cf <_main+0x97>
		}

		//Check lock value inside C.S.
		int lockVal = 0;
  8000d9:	c7 85 54 ff ff ff 00 	movl   $0x0,-0xac(%ebp)
  8000e0:	00 00 00 
		char cmd2[64] = "__GetLockValue__";
  8000e3:	8d 85 84 fe ff ff    	lea    -0x17c(%ebp),%eax
  8000e9:	bb 70 20 80 00       	mov    $0x802070,%ebx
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
  80011d:	e8 66 1a 00 00       	call   801b88 <sys_utilities>
  800122:	83 c4 10             	add    $0x10,%esp
		if (lockVal != 1)
  800125:	8b 85 54 ff ff ff    	mov    -0xac(%ebp),%eax
  80012b:	83 f8 01             	cmp    $0x1,%eax
  80012e:	74 14                	je     800144 <_main+0x10c>
		{
			panic("%~test sleeplock failed! lock is not held while it's expected to be");
  800130:	83 ec 04             	sub    $0x4,%esp
  800133:	68 40 1f 80 00       	push   $0x801f40
  800138:	6a 20                	push   $0x20
  80013a:	68 84 1f 80 00       	push   $0x801f84
  80013f:	e8 aa 03 00 00       	call   8004ee <_panic>
		}

		//Validate the number of blocked processes till now
		int numOfBlockedProcesses = 0;
  800144:	c7 85 50 ff ff ff 00 	movl   $0x0,-0xb0(%ebp)
  80014b:	00 00 00 
		char cmd3[64] = "__GetLockQueueSize__";
  80014e:	8d 85 c4 fe ff ff    	lea    -0x13c(%ebp),%eax
  800154:	bb b0 20 80 00       	mov    $0x8020b0,%ebx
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
  800188:	e8 fb 19 00 00       	call   801b88 <sys_utilities>
  80018d:	83 c4 10             	add    $0x10,%esp
		int numOfFinishedProcesses = gettst() -1 /*since master already incremented it by 1*/;
  800190:	e8 15 19 00 00       	call   801aaa <gettst>
  800195:	48                   	dec    %eax
  800196:	89 45 e0             	mov    %eax,-0x20(%ebp)
		int numOfSlaves = 0;
  800199:	c7 85 4c ff ff ff 00 	movl   $0x0,-0xb4(%ebp)
  8001a0:	00 00 00 
		char cmd4[64] = "__NumOfSlaves@Get";
  8001a3:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
  8001a9:	bb f0 20 80 00       	mov    $0x8020f0,%ebx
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
  8001dd:	e8 a6 19 00 00       	call   801b88 <sys_utilities>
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
  800212:	68 a0 1f 80 00       	push   $0x801fa0
  800217:	6a 2e                	push   $0x2e
  800219:	68 84 1f 80 00       	push   $0x801f84
  80021e:	e8 cb 02 00 00       	call   8004ee <_panic>
		}

		//indicates finishing
		inctst();
  800223:	e8 68 18 00 00       	call   801a90 <inctst>
	}
	//Release the lock
	char cmd5[64] = "__ReleaseSleepLock__";
  800228:	8d 85 58 ff ff ff    	lea    -0xa8(%ebp),%eax
  80022e:	bb 30 21 80 00       	mov    $0x802130,%ebx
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
  80025d:	e8 26 19 00 00       	call   801b88 <sys_utilities>
  800262:	83 c4 10             	add    $0x10,%esp

	cprintf_colored(TEXT_light_magenta, ">>> Slave %d is Finished\n", envID);
  800265:	83 ec 04             	sub    $0x4,%esp
  800268:	ff 75 e4             	pushl  -0x1c(%ebp)
  80026b:	68 16 20 80 00       	push   $0x802016
  800270:	6a 0d                	push   $0xd
  800272:	e8 72 05 00 00       	call   8007e9 <cprintf_colored>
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
  800299:	e8 ea 16 00 00       	call   801988 <sys_getenvindex>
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
  8002fe:	0f 84 b8 01 00 00    	je     8004bc <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800304:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80030a:	bb ac 22 80 00       	mov    $0x8022ac,%ebx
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
  800342:	e8 41 18 00 00       	call   801b88 <sys_utilities>
  800347:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80034a:	e8 c1 13 00 00       	call   801710 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80034f:	83 ec 0c             	sub    $0xc,%esp
  800352:	68 88 21 80 00       	push   $0x802188
  800357:	e8 60 04 00 00       	call   8007bc <cprintf>
  80035c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80035f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800362:	85 c0                	test   %eax,%eax
  800364:	74 58                	je     8003be <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800366:	e8 3b 18 00 00       	call   801ba6 <sys_get_optimal_num_faults>
  80036b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80036e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800374:	bb 10 23 80 00       	mov    $0x802310,%ebx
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
  8003a1:	e8 e2 17 00 00       	call   801b88 <sys_utilities>
  8003a6:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8003a9:	83 ec 08             	sub    $0x8,%esp
  8003ac:	ff 75 dc             	pushl  -0x24(%ebp)
  8003af:	68 b0 21 80 00       	push   $0x8021b0
  8003b4:	e8 03 04 00 00       	call   8007bc <cprintf>
  8003b9:	83 c4 10             	add    $0x10,%esp
  8003bc:	eb 59                	jmp    800417 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8003be:	a1 20 30 80 00       	mov    0x803020,%eax
  8003c3:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8003c9:	a1 20 30 80 00       	mov    0x803020,%eax
  8003ce:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8003d4:	83 ec 04             	sub    $0x4,%esp
  8003d7:	52                   	push   %edx
  8003d8:	50                   	push   %eax
  8003d9:	68 d4 21 80 00       	push   $0x8021d4
  8003de:	e8 d9 03 00 00       	call   8007bc <cprintf>
  8003e3:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8003e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8003eb:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8003f1:	a1 20 30 80 00       	mov    0x803020,%eax
  8003f6:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8003fc:	a1 20 30 80 00       	mov    0x803020,%eax
  800401:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800407:	51                   	push   %ecx
  800408:	52                   	push   %edx
  800409:	50                   	push   %eax
  80040a:	68 fc 21 80 00       	push   $0x8021fc
  80040f:	e8 a8 03 00 00       	call   8007bc <cprintf>
  800414:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800417:	a1 20 30 80 00       	mov    0x803020,%eax
  80041c:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800422:	83 ec 08             	sub    $0x8,%esp
  800425:	50                   	push   %eax
  800426:	68 54 22 80 00       	push   $0x802254
  80042b:	e8 8c 03 00 00       	call   8007bc <cprintf>
  800430:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800433:	83 ec 0c             	sub    $0xc,%esp
  800436:	68 68 22 80 00       	push   $0x802268
  80043b:	e8 7c 03 00 00       	call   8007bc <cprintf>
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
  800465:	68 7f 22 80 00       	push   $0x80227f
  80046a:	e8 4d 03 00 00       	call   8007bc <cprintf>
  80046f:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800472:	ff 45 e4             	incl   -0x1c(%ebp)
  800475:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800479:	7e d1                	jle    80044c <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80047b:	83 ec 0c             	sub    $0xc,%esp
  80047e:	68 8e 22 80 00       	push   $0x80228e
  800483:	e8 34 03 00 00       	call   8007bc <cprintf>
  800488:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  80048b:	a1 20 30 80 00       	mov    0x803020,%eax
  800490:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800496:	83 ec 08             	sub    $0x8,%esp
  800499:	50                   	push   %eax
  80049a:	68 92 22 80 00       	push   $0x802292
  80049f:	e8 18 03 00 00       	call   8007bc <cprintf>
  8004a4:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8004a7:	83 ec 0c             	sub    $0xc,%esp
  8004aa:	68 88 21 80 00       	push   $0x802188
  8004af:	e8 08 03 00 00       	call   8007bc <cprintf>
  8004b4:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8004b7:	e8 6e 12 00 00       	call   80172a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8004bc:	e8 1f 00 00 00       	call   8004e0 <exit>
}
  8004c1:	90                   	nop
  8004c2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8004c5:	5b                   	pop    %ebx
  8004c6:	5e                   	pop    %esi
  8004c7:	5f                   	pop    %edi
  8004c8:	5d                   	pop    %ebp
  8004c9:	c3                   	ret    

008004ca <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8004ca:	55                   	push   %ebp
  8004cb:	89 e5                	mov    %esp,%ebp
  8004cd:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8004d0:	83 ec 0c             	sub    $0xc,%esp
  8004d3:	6a 00                	push   $0x0
  8004d5:	e8 7a 14 00 00       	call   801954 <sys_destroy_env>
  8004da:	83 c4 10             	add    $0x10,%esp
}
  8004dd:	90                   	nop
  8004de:	c9                   	leave  
  8004df:	c3                   	ret    

008004e0 <exit>:

void
exit(void)
{
  8004e0:	55                   	push   %ebp
  8004e1:	89 e5                	mov    %esp,%ebp
  8004e3:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8004e6:	e8 cf 14 00 00       	call   8019ba <sys_exit_env>
}
  8004eb:	90                   	nop
  8004ec:	c9                   	leave  
  8004ed:	c3                   	ret    

008004ee <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8004ee:	55                   	push   %ebp
  8004ef:	89 e5                	mov    %esp,%ebp
  8004f1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8004f4:	8d 45 10             	lea    0x10(%ebp),%eax
  8004f7:	83 c0 04             	add    $0x4,%eax
  8004fa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8004fd:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  800502:	85 c0                	test   %eax,%eax
  800504:	74 16                	je     80051c <_panic+0x2e>
		cprintf("%s: ", argv0);
  800506:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  80050b:	83 ec 08             	sub    $0x8,%esp
  80050e:	50                   	push   %eax
  80050f:	68 74 23 80 00       	push   $0x802374
  800514:	e8 a3 02 00 00       	call   8007bc <cprintf>
  800519:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80051c:	a1 04 30 80 00       	mov    0x803004,%eax
  800521:	83 ec 0c             	sub    $0xc,%esp
  800524:	ff 75 0c             	pushl  0xc(%ebp)
  800527:	ff 75 08             	pushl  0x8(%ebp)
  80052a:	50                   	push   %eax
  80052b:	68 7c 23 80 00       	push   $0x80237c
  800530:	6a 74                	push   $0x74
  800532:	e8 b2 02 00 00       	call   8007e9 <cprintf_colored>
  800537:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80053a:	8b 45 10             	mov    0x10(%ebp),%eax
  80053d:	83 ec 08             	sub    $0x8,%esp
  800540:	ff 75 f4             	pushl  -0xc(%ebp)
  800543:	50                   	push   %eax
  800544:	e8 04 02 00 00       	call   80074d <vcprintf>
  800549:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80054c:	83 ec 08             	sub    $0x8,%esp
  80054f:	6a 00                	push   $0x0
  800551:	68 a4 23 80 00       	push   $0x8023a4
  800556:	e8 f2 01 00 00       	call   80074d <vcprintf>
  80055b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80055e:	e8 7d ff ff ff       	call   8004e0 <exit>

	// should not return here
	while (1) ;
  800563:	eb fe                	jmp    800563 <_panic+0x75>

00800565 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800565:	55                   	push   %ebp
  800566:	89 e5                	mov    %esp,%ebp
  800568:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80056b:	a1 20 30 80 00       	mov    0x803020,%eax
  800570:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800576:	8b 45 0c             	mov    0xc(%ebp),%eax
  800579:	39 c2                	cmp    %eax,%edx
  80057b:	74 14                	je     800591 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80057d:	83 ec 04             	sub    $0x4,%esp
  800580:	68 a8 23 80 00       	push   $0x8023a8
  800585:	6a 26                	push   $0x26
  800587:	68 f4 23 80 00       	push   $0x8023f4
  80058c:	e8 5d ff ff ff       	call   8004ee <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800591:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800598:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80059f:	e9 c5 00 00 00       	jmp    800669 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8005a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005a7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b1:	01 d0                	add    %edx,%eax
  8005b3:	8b 00                	mov    (%eax),%eax
  8005b5:	85 c0                	test   %eax,%eax
  8005b7:	75 08                	jne    8005c1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8005b9:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8005bc:	e9 a5 00 00 00       	jmp    800666 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8005c1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005c8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005cf:	eb 69                	jmp    80063a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8005d1:	a1 20 30 80 00       	mov    0x803020,%eax
  8005d6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005dc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005df:	89 d0                	mov    %edx,%eax
  8005e1:	01 c0                	add    %eax,%eax
  8005e3:	01 d0                	add    %edx,%eax
  8005e5:	c1 e0 03             	shl    $0x3,%eax
  8005e8:	01 c8                	add    %ecx,%eax
  8005ea:	8a 40 04             	mov    0x4(%eax),%al
  8005ed:	84 c0                	test   %al,%al
  8005ef:	75 46                	jne    800637 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8005f1:	a1 20 30 80 00       	mov    0x803020,%eax
  8005f6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005fc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8005ff:	89 d0                	mov    %edx,%eax
  800601:	01 c0                	add    %eax,%eax
  800603:	01 d0                	add    %edx,%eax
  800605:	c1 e0 03             	shl    $0x3,%eax
  800608:	01 c8                	add    %ecx,%eax
  80060a:	8b 00                	mov    (%eax),%eax
  80060c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80060f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800612:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800617:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800619:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80061c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800623:	8b 45 08             	mov    0x8(%ebp),%eax
  800626:	01 c8                	add    %ecx,%eax
  800628:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80062a:	39 c2                	cmp    %eax,%edx
  80062c:	75 09                	jne    800637 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80062e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800635:	eb 15                	jmp    80064c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800637:	ff 45 e8             	incl   -0x18(%ebp)
  80063a:	a1 20 30 80 00       	mov    0x803020,%eax
  80063f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800645:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800648:	39 c2                	cmp    %eax,%edx
  80064a:	77 85                	ja     8005d1 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80064c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800650:	75 14                	jne    800666 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800652:	83 ec 04             	sub    $0x4,%esp
  800655:	68 00 24 80 00       	push   $0x802400
  80065a:	6a 3a                	push   $0x3a
  80065c:	68 f4 23 80 00       	push   $0x8023f4
  800661:	e8 88 fe ff ff       	call   8004ee <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800666:	ff 45 f0             	incl   -0x10(%ebp)
  800669:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80066c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80066f:	0f 8c 2f ff ff ff    	jl     8005a4 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800675:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80067c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800683:	eb 26                	jmp    8006ab <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800685:	a1 20 30 80 00       	mov    0x803020,%eax
  80068a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800690:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800693:	89 d0                	mov    %edx,%eax
  800695:	01 c0                	add    %eax,%eax
  800697:	01 d0                	add    %edx,%eax
  800699:	c1 e0 03             	shl    $0x3,%eax
  80069c:	01 c8                	add    %ecx,%eax
  80069e:	8a 40 04             	mov    0x4(%eax),%al
  8006a1:	3c 01                	cmp    $0x1,%al
  8006a3:	75 03                	jne    8006a8 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8006a5:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8006a8:	ff 45 e0             	incl   -0x20(%ebp)
  8006ab:	a1 20 30 80 00       	mov    0x803020,%eax
  8006b0:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8006b6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006b9:	39 c2                	cmp    %eax,%edx
  8006bb:	77 c8                	ja     800685 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8006bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006c0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8006c3:	74 14                	je     8006d9 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8006c5:	83 ec 04             	sub    $0x4,%esp
  8006c8:	68 54 24 80 00       	push   $0x802454
  8006cd:	6a 44                	push   $0x44
  8006cf:	68 f4 23 80 00       	push   $0x8023f4
  8006d4:	e8 15 fe ff ff       	call   8004ee <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8006d9:	90                   	nop
  8006da:	c9                   	leave  
  8006db:	c3                   	ret    

008006dc <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8006dc:	55                   	push   %ebp
  8006dd:	89 e5                	mov    %esp,%ebp
  8006df:	53                   	push   %ebx
  8006e0:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8006e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006e6:	8b 00                	mov    (%eax),%eax
  8006e8:	8d 48 01             	lea    0x1(%eax),%ecx
  8006eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006ee:	89 0a                	mov    %ecx,(%edx)
  8006f0:	8b 55 08             	mov    0x8(%ebp),%edx
  8006f3:	88 d1                	mov    %dl,%cl
  8006f5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8006f8:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8006fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006ff:	8b 00                	mov    (%eax),%eax
  800701:	3d ff 00 00 00       	cmp    $0xff,%eax
  800706:	75 30                	jne    800738 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800708:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  80070e:	a0 40 30 80 00       	mov    0x803040,%al
  800713:	0f b6 c0             	movzbl %al,%eax
  800716:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800719:	8b 09                	mov    (%ecx),%ecx
  80071b:	89 cb                	mov    %ecx,%ebx
  80071d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800720:	83 c1 08             	add    $0x8,%ecx
  800723:	52                   	push   %edx
  800724:	50                   	push   %eax
  800725:	53                   	push   %ebx
  800726:	51                   	push   %ecx
  800727:	e8 a0 0f 00 00       	call   8016cc <sys_cputs>
  80072c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80072f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800732:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800738:	8b 45 0c             	mov    0xc(%ebp),%eax
  80073b:	8b 40 04             	mov    0x4(%eax),%eax
  80073e:	8d 50 01             	lea    0x1(%eax),%edx
  800741:	8b 45 0c             	mov    0xc(%ebp),%eax
  800744:	89 50 04             	mov    %edx,0x4(%eax)
}
  800747:	90                   	nop
  800748:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80074b:	c9                   	leave  
  80074c:	c3                   	ret    

0080074d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80074d:	55                   	push   %ebp
  80074e:	89 e5                	mov    %esp,%ebp
  800750:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800756:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80075d:	00 00 00 
	b.cnt = 0;
  800760:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800767:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80076a:	ff 75 0c             	pushl  0xc(%ebp)
  80076d:	ff 75 08             	pushl  0x8(%ebp)
  800770:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800776:	50                   	push   %eax
  800777:	68 dc 06 80 00       	push   $0x8006dc
  80077c:	e8 5a 02 00 00       	call   8009db <vprintfmt>
  800781:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800784:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  80078a:	a0 40 30 80 00       	mov    0x803040,%al
  80078f:	0f b6 c0             	movzbl %al,%eax
  800792:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800798:	52                   	push   %edx
  800799:	50                   	push   %eax
  80079a:	51                   	push   %ecx
  80079b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8007a1:	83 c0 08             	add    $0x8,%eax
  8007a4:	50                   	push   %eax
  8007a5:	e8 22 0f 00 00       	call   8016cc <sys_cputs>
  8007aa:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8007ad:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8007b4:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8007ba:	c9                   	leave  
  8007bb:	c3                   	ret    

008007bc <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8007bc:	55                   	push   %ebp
  8007bd:	89 e5                	mov    %esp,%ebp
  8007bf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007c2:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8007c9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8007cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8007cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d2:	83 ec 08             	sub    $0x8,%esp
  8007d5:	ff 75 f4             	pushl  -0xc(%ebp)
  8007d8:	50                   	push   %eax
  8007d9:	e8 6f ff ff ff       	call   80074d <vcprintf>
  8007de:	83 c4 10             	add    $0x10,%esp
  8007e1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8007e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8007e7:	c9                   	leave  
  8007e8:	c3                   	ret    

008007e9 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8007e9:	55                   	push   %ebp
  8007ea:	89 e5                	mov    %esp,%ebp
  8007ec:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8007ef:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8007f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f9:	c1 e0 08             	shl    $0x8,%eax
  8007fc:	a3 ac 31 a0 00       	mov    %eax,0xa031ac
	va_start(ap, fmt);
  800801:	8d 45 0c             	lea    0xc(%ebp),%eax
  800804:	83 c0 04             	add    $0x4,%eax
  800807:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80080a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80080d:	83 ec 08             	sub    $0x8,%esp
  800810:	ff 75 f4             	pushl  -0xc(%ebp)
  800813:	50                   	push   %eax
  800814:	e8 34 ff ff ff       	call   80074d <vcprintf>
  800819:	83 c4 10             	add    $0x10,%esp
  80081c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80081f:	c7 05 ac 31 a0 00 00 	movl   $0x700,0xa031ac
  800826:	07 00 00 

	return cnt;
  800829:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80082c:	c9                   	leave  
  80082d:	c3                   	ret    

0080082e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80082e:	55                   	push   %ebp
  80082f:	89 e5                	mov    %esp,%ebp
  800831:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800834:	e8 d7 0e 00 00       	call   801710 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800839:	8d 45 0c             	lea    0xc(%ebp),%eax
  80083c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80083f:	8b 45 08             	mov    0x8(%ebp),%eax
  800842:	83 ec 08             	sub    $0x8,%esp
  800845:	ff 75 f4             	pushl  -0xc(%ebp)
  800848:	50                   	push   %eax
  800849:	e8 ff fe ff ff       	call   80074d <vcprintf>
  80084e:	83 c4 10             	add    $0x10,%esp
  800851:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800854:	e8 d1 0e 00 00       	call   80172a <sys_unlock_cons>
	return cnt;
  800859:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80085c:	c9                   	leave  
  80085d:	c3                   	ret    

0080085e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80085e:	55                   	push   %ebp
  80085f:	89 e5                	mov    %esp,%ebp
  800861:	53                   	push   %ebx
  800862:	83 ec 14             	sub    $0x14,%esp
  800865:	8b 45 10             	mov    0x10(%ebp),%eax
  800868:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80086b:	8b 45 14             	mov    0x14(%ebp),%eax
  80086e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800871:	8b 45 18             	mov    0x18(%ebp),%eax
  800874:	ba 00 00 00 00       	mov    $0x0,%edx
  800879:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80087c:	77 55                	ja     8008d3 <printnum+0x75>
  80087e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800881:	72 05                	jb     800888 <printnum+0x2a>
  800883:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800886:	77 4b                	ja     8008d3 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800888:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80088b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80088e:	8b 45 18             	mov    0x18(%ebp),%eax
  800891:	ba 00 00 00 00       	mov    $0x0,%edx
  800896:	52                   	push   %edx
  800897:	50                   	push   %eax
  800898:	ff 75 f4             	pushl  -0xc(%ebp)
  80089b:	ff 75 f0             	pushl  -0x10(%ebp)
  80089e:	e8 31 14 00 00       	call   801cd4 <__udivdi3>
  8008a3:	83 c4 10             	add    $0x10,%esp
  8008a6:	83 ec 04             	sub    $0x4,%esp
  8008a9:	ff 75 20             	pushl  0x20(%ebp)
  8008ac:	53                   	push   %ebx
  8008ad:	ff 75 18             	pushl  0x18(%ebp)
  8008b0:	52                   	push   %edx
  8008b1:	50                   	push   %eax
  8008b2:	ff 75 0c             	pushl  0xc(%ebp)
  8008b5:	ff 75 08             	pushl  0x8(%ebp)
  8008b8:	e8 a1 ff ff ff       	call   80085e <printnum>
  8008bd:	83 c4 20             	add    $0x20,%esp
  8008c0:	eb 1a                	jmp    8008dc <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8008c2:	83 ec 08             	sub    $0x8,%esp
  8008c5:	ff 75 0c             	pushl  0xc(%ebp)
  8008c8:	ff 75 20             	pushl  0x20(%ebp)
  8008cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ce:	ff d0                	call   *%eax
  8008d0:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8008d3:	ff 4d 1c             	decl   0x1c(%ebp)
  8008d6:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8008da:	7f e6                	jg     8008c2 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8008dc:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8008df:	bb 00 00 00 00       	mov    $0x0,%ebx
  8008e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008e7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008ea:	53                   	push   %ebx
  8008eb:	51                   	push   %ecx
  8008ec:	52                   	push   %edx
  8008ed:	50                   	push   %eax
  8008ee:	e8 f1 14 00 00       	call   801de4 <__umoddi3>
  8008f3:	83 c4 10             	add    $0x10,%esp
  8008f6:	05 b4 26 80 00       	add    $0x8026b4,%eax
  8008fb:	8a 00                	mov    (%eax),%al
  8008fd:	0f be c0             	movsbl %al,%eax
  800900:	83 ec 08             	sub    $0x8,%esp
  800903:	ff 75 0c             	pushl  0xc(%ebp)
  800906:	50                   	push   %eax
  800907:	8b 45 08             	mov    0x8(%ebp),%eax
  80090a:	ff d0                	call   *%eax
  80090c:	83 c4 10             	add    $0x10,%esp
}
  80090f:	90                   	nop
  800910:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800913:	c9                   	leave  
  800914:	c3                   	ret    

00800915 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800915:	55                   	push   %ebp
  800916:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800918:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80091c:	7e 1c                	jle    80093a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80091e:	8b 45 08             	mov    0x8(%ebp),%eax
  800921:	8b 00                	mov    (%eax),%eax
  800923:	8d 50 08             	lea    0x8(%eax),%edx
  800926:	8b 45 08             	mov    0x8(%ebp),%eax
  800929:	89 10                	mov    %edx,(%eax)
  80092b:	8b 45 08             	mov    0x8(%ebp),%eax
  80092e:	8b 00                	mov    (%eax),%eax
  800930:	83 e8 08             	sub    $0x8,%eax
  800933:	8b 50 04             	mov    0x4(%eax),%edx
  800936:	8b 00                	mov    (%eax),%eax
  800938:	eb 40                	jmp    80097a <getuint+0x65>
	else if (lflag)
  80093a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80093e:	74 1e                	je     80095e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800940:	8b 45 08             	mov    0x8(%ebp),%eax
  800943:	8b 00                	mov    (%eax),%eax
  800945:	8d 50 04             	lea    0x4(%eax),%edx
  800948:	8b 45 08             	mov    0x8(%ebp),%eax
  80094b:	89 10                	mov    %edx,(%eax)
  80094d:	8b 45 08             	mov    0x8(%ebp),%eax
  800950:	8b 00                	mov    (%eax),%eax
  800952:	83 e8 04             	sub    $0x4,%eax
  800955:	8b 00                	mov    (%eax),%eax
  800957:	ba 00 00 00 00       	mov    $0x0,%edx
  80095c:	eb 1c                	jmp    80097a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80095e:	8b 45 08             	mov    0x8(%ebp),%eax
  800961:	8b 00                	mov    (%eax),%eax
  800963:	8d 50 04             	lea    0x4(%eax),%edx
  800966:	8b 45 08             	mov    0x8(%ebp),%eax
  800969:	89 10                	mov    %edx,(%eax)
  80096b:	8b 45 08             	mov    0x8(%ebp),%eax
  80096e:	8b 00                	mov    (%eax),%eax
  800970:	83 e8 04             	sub    $0x4,%eax
  800973:	8b 00                	mov    (%eax),%eax
  800975:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80097a:	5d                   	pop    %ebp
  80097b:	c3                   	ret    

0080097c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80097c:	55                   	push   %ebp
  80097d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80097f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800983:	7e 1c                	jle    8009a1 <getint+0x25>
		return va_arg(*ap, long long);
  800985:	8b 45 08             	mov    0x8(%ebp),%eax
  800988:	8b 00                	mov    (%eax),%eax
  80098a:	8d 50 08             	lea    0x8(%eax),%edx
  80098d:	8b 45 08             	mov    0x8(%ebp),%eax
  800990:	89 10                	mov    %edx,(%eax)
  800992:	8b 45 08             	mov    0x8(%ebp),%eax
  800995:	8b 00                	mov    (%eax),%eax
  800997:	83 e8 08             	sub    $0x8,%eax
  80099a:	8b 50 04             	mov    0x4(%eax),%edx
  80099d:	8b 00                	mov    (%eax),%eax
  80099f:	eb 38                	jmp    8009d9 <getint+0x5d>
	else if (lflag)
  8009a1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8009a5:	74 1a                	je     8009c1 <getint+0x45>
		return va_arg(*ap, long);
  8009a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009aa:	8b 00                	mov    (%eax),%eax
  8009ac:	8d 50 04             	lea    0x4(%eax),%edx
  8009af:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b2:	89 10                	mov    %edx,(%eax)
  8009b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b7:	8b 00                	mov    (%eax),%eax
  8009b9:	83 e8 04             	sub    $0x4,%eax
  8009bc:	8b 00                	mov    (%eax),%eax
  8009be:	99                   	cltd   
  8009bf:	eb 18                	jmp    8009d9 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8009c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c4:	8b 00                	mov    (%eax),%eax
  8009c6:	8d 50 04             	lea    0x4(%eax),%edx
  8009c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cc:	89 10                	mov    %edx,(%eax)
  8009ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d1:	8b 00                	mov    (%eax),%eax
  8009d3:	83 e8 04             	sub    $0x4,%eax
  8009d6:	8b 00                	mov    (%eax),%eax
  8009d8:	99                   	cltd   
}
  8009d9:	5d                   	pop    %ebp
  8009da:	c3                   	ret    

008009db <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8009db:	55                   	push   %ebp
  8009dc:	89 e5                	mov    %esp,%ebp
  8009de:	56                   	push   %esi
  8009df:	53                   	push   %ebx
  8009e0:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009e3:	eb 17                	jmp    8009fc <vprintfmt+0x21>
			if (ch == '\0')
  8009e5:	85 db                	test   %ebx,%ebx
  8009e7:	0f 84 c1 03 00 00    	je     800dae <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8009ed:	83 ec 08             	sub    $0x8,%esp
  8009f0:	ff 75 0c             	pushl  0xc(%ebp)
  8009f3:	53                   	push   %ebx
  8009f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f7:	ff d0                	call   *%eax
  8009f9:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8009fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ff:	8d 50 01             	lea    0x1(%eax),%edx
  800a02:	89 55 10             	mov    %edx,0x10(%ebp)
  800a05:	8a 00                	mov    (%eax),%al
  800a07:	0f b6 d8             	movzbl %al,%ebx
  800a0a:	83 fb 25             	cmp    $0x25,%ebx
  800a0d:	75 d6                	jne    8009e5 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800a0f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800a13:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800a1a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800a21:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800a28:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800a2f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a32:	8d 50 01             	lea    0x1(%eax),%edx
  800a35:	89 55 10             	mov    %edx,0x10(%ebp)
  800a38:	8a 00                	mov    (%eax),%al
  800a3a:	0f b6 d8             	movzbl %al,%ebx
  800a3d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800a40:	83 f8 5b             	cmp    $0x5b,%eax
  800a43:	0f 87 3d 03 00 00    	ja     800d86 <vprintfmt+0x3ab>
  800a49:	8b 04 85 d8 26 80 00 	mov    0x8026d8(,%eax,4),%eax
  800a50:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800a52:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800a56:	eb d7                	jmp    800a2f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800a58:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800a5c:	eb d1                	jmp    800a2f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a5e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800a65:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a68:	89 d0                	mov    %edx,%eax
  800a6a:	c1 e0 02             	shl    $0x2,%eax
  800a6d:	01 d0                	add    %edx,%eax
  800a6f:	01 c0                	add    %eax,%eax
  800a71:	01 d8                	add    %ebx,%eax
  800a73:	83 e8 30             	sub    $0x30,%eax
  800a76:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800a79:	8b 45 10             	mov    0x10(%ebp),%eax
  800a7c:	8a 00                	mov    (%eax),%al
  800a7e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800a81:	83 fb 2f             	cmp    $0x2f,%ebx
  800a84:	7e 3e                	jle    800ac4 <vprintfmt+0xe9>
  800a86:	83 fb 39             	cmp    $0x39,%ebx
  800a89:	7f 39                	jg     800ac4 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800a8b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800a8e:	eb d5                	jmp    800a65 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800a90:	8b 45 14             	mov    0x14(%ebp),%eax
  800a93:	83 c0 04             	add    $0x4,%eax
  800a96:	89 45 14             	mov    %eax,0x14(%ebp)
  800a99:	8b 45 14             	mov    0x14(%ebp),%eax
  800a9c:	83 e8 04             	sub    $0x4,%eax
  800a9f:	8b 00                	mov    (%eax),%eax
  800aa1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800aa4:	eb 1f                	jmp    800ac5 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800aa6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aaa:	79 83                	jns    800a2f <vprintfmt+0x54>
				width = 0;
  800aac:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ab3:	e9 77 ff ff ff       	jmp    800a2f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800ab8:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800abf:	e9 6b ff ff ff       	jmp    800a2f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800ac4:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800ac5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ac9:	0f 89 60 ff ff ff    	jns    800a2f <vprintfmt+0x54>
				width = precision, precision = -1;
  800acf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ad2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800ad5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800adc:	e9 4e ff ff ff       	jmp    800a2f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ae1:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800ae4:	e9 46 ff ff ff       	jmp    800a2f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800ae9:	8b 45 14             	mov    0x14(%ebp),%eax
  800aec:	83 c0 04             	add    $0x4,%eax
  800aef:	89 45 14             	mov    %eax,0x14(%ebp)
  800af2:	8b 45 14             	mov    0x14(%ebp),%eax
  800af5:	83 e8 04             	sub    $0x4,%eax
  800af8:	8b 00                	mov    (%eax),%eax
  800afa:	83 ec 08             	sub    $0x8,%esp
  800afd:	ff 75 0c             	pushl  0xc(%ebp)
  800b00:	50                   	push   %eax
  800b01:	8b 45 08             	mov    0x8(%ebp),%eax
  800b04:	ff d0                	call   *%eax
  800b06:	83 c4 10             	add    $0x10,%esp
			break;
  800b09:	e9 9b 02 00 00       	jmp    800da9 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800b0e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b11:	83 c0 04             	add    $0x4,%eax
  800b14:	89 45 14             	mov    %eax,0x14(%ebp)
  800b17:	8b 45 14             	mov    0x14(%ebp),%eax
  800b1a:	83 e8 04             	sub    $0x4,%eax
  800b1d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800b1f:	85 db                	test   %ebx,%ebx
  800b21:	79 02                	jns    800b25 <vprintfmt+0x14a>
				err = -err;
  800b23:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800b25:	83 fb 64             	cmp    $0x64,%ebx
  800b28:	7f 0b                	jg     800b35 <vprintfmt+0x15a>
  800b2a:	8b 34 9d 20 25 80 00 	mov    0x802520(,%ebx,4),%esi
  800b31:	85 f6                	test   %esi,%esi
  800b33:	75 19                	jne    800b4e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800b35:	53                   	push   %ebx
  800b36:	68 c5 26 80 00       	push   $0x8026c5
  800b3b:	ff 75 0c             	pushl  0xc(%ebp)
  800b3e:	ff 75 08             	pushl  0x8(%ebp)
  800b41:	e8 70 02 00 00       	call   800db6 <printfmt>
  800b46:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800b49:	e9 5b 02 00 00       	jmp    800da9 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800b4e:	56                   	push   %esi
  800b4f:	68 ce 26 80 00       	push   $0x8026ce
  800b54:	ff 75 0c             	pushl  0xc(%ebp)
  800b57:	ff 75 08             	pushl  0x8(%ebp)
  800b5a:	e8 57 02 00 00       	call   800db6 <printfmt>
  800b5f:	83 c4 10             	add    $0x10,%esp
			break;
  800b62:	e9 42 02 00 00       	jmp    800da9 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800b67:	8b 45 14             	mov    0x14(%ebp),%eax
  800b6a:	83 c0 04             	add    $0x4,%eax
  800b6d:	89 45 14             	mov    %eax,0x14(%ebp)
  800b70:	8b 45 14             	mov    0x14(%ebp),%eax
  800b73:	83 e8 04             	sub    $0x4,%eax
  800b76:	8b 30                	mov    (%eax),%esi
  800b78:	85 f6                	test   %esi,%esi
  800b7a:	75 05                	jne    800b81 <vprintfmt+0x1a6>
				p = "(null)";
  800b7c:	be d1 26 80 00       	mov    $0x8026d1,%esi
			if (width > 0 && padc != '-')
  800b81:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b85:	7e 6d                	jle    800bf4 <vprintfmt+0x219>
  800b87:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800b8b:	74 67                	je     800bf4 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800b8d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b90:	83 ec 08             	sub    $0x8,%esp
  800b93:	50                   	push   %eax
  800b94:	56                   	push   %esi
  800b95:	e8 1e 03 00 00       	call   800eb8 <strnlen>
  800b9a:	83 c4 10             	add    $0x10,%esp
  800b9d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800ba0:	eb 16                	jmp    800bb8 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800ba2:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ba6:	83 ec 08             	sub    $0x8,%esp
  800ba9:	ff 75 0c             	pushl  0xc(%ebp)
  800bac:	50                   	push   %eax
  800bad:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb0:	ff d0                	call   *%eax
  800bb2:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800bb5:	ff 4d e4             	decl   -0x1c(%ebp)
  800bb8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800bbc:	7f e4                	jg     800ba2 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bbe:	eb 34                	jmp    800bf4 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800bc0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800bc4:	74 1c                	je     800be2 <vprintfmt+0x207>
  800bc6:	83 fb 1f             	cmp    $0x1f,%ebx
  800bc9:	7e 05                	jle    800bd0 <vprintfmt+0x1f5>
  800bcb:	83 fb 7e             	cmp    $0x7e,%ebx
  800bce:	7e 12                	jle    800be2 <vprintfmt+0x207>
					putch('?', putdat);
  800bd0:	83 ec 08             	sub    $0x8,%esp
  800bd3:	ff 75 0c             	pushl  0xc(%ebp)
  800bd6:	6a 3f                	push   $0x3f
  800bd8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bdb:	ff d0                	call   *%eax
  800bdd:	83 c4 10             	add    $0x10,%esp
  800be0:	eb 0f                	jmp    800bf1 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800be2:	83 ec 08             	sub    $0x8,%esp
  800be5:	ff 75 0c             	pushl  0xc(%ebp)
  800be8:	53                   	push   %ebx
  800be9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bec:	ff d0                	call   *%eax
  800bee:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800bf1:	ff 4d e4             	decl   -0x1c(%ebp)
  800bf4:	89 f0                	mov    %esi,%eax
  800bf6:	8d 70 01             	lea    0x1(%eax),%esi
  800bf9:	8a 00                	mov    (%eax),%al
  800bfb:	0f be d8             	movsbl %al,%ebx
  800bfe:	85 db                	test   %ebx,%ebx
  800c00:	74 24                	je     800c26 <vprintfmt+0x24b>
  800c02:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c06:	78 b8                	js     800bc0 <vprintfmt+0x1e5>
  800c08:	ff 4d e0             	decl   -0x20(%ebp)
  800c0b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800c0f:	79 af                	jns    800bc0 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c11:	eb 13                	jmp    800c26 <vprintfmt+0x24b>
				putch(' ', putdat);
  800c13:	83 ec 08             	sub    $0x8,%esp
  800c16:	ff 75 0c             	pushl  0xc(%ebp)
  800c19:	6a 20                	push   $0x20
  800c1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1e:	ff d0                	call   *%eax
  800c20:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800c23:	ff 4d e4             	decl   -0x1c(%ebp)
  800c26:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c2a:	7f e7                	jg     800c13 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800c2c:	e9 78 01 00 00       	jmp    800da9 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800c31:	83 ec 08             	sub    $0x8,%esp
  800c34:	ff 75 e8             	pushl  -0x18(%ebp)
  800c37:	8d 45 14             	lea    0x14(%ebp),%eax
  800c3a:	50                   	push   %eax
  800c3b:	e8 3c fd ff ff       	call   80097c <getint>
  800c40:	83 c4 10             	add    $0x10,%esp
  800c43:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c46:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800c49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c4c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c4f:	85 d2                	test   %edx,%edx
  800c51:	79 23                	jns    800c76 <vprintfmt+0x29b>
				putch('-', putdat);
  800c53:	83 ec 08             	sub    $0x8,%esp
  800c56:	ff 75 0c             	pushl  0xc(%ebp)
  800c59:	6a 2d                	push   $0x2d
  800c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5e:	ff d0                	call   *%eax
  800c60:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800c63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c66:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c69:	f7 d8                	neg    %eax
  800c6b:	83 d2 00             	adc    $0x0,%edx
  800c6e:	f7 da                	neg    %edx
  800c70:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c73:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800c76:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800c7d:	e9 bc 00 00 00       	jmp    800d3e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800c82:	83 ec 08             	sub    $0x8,%esp
  800c85:	ff 75 e8             	pushl  -0x18(%ebp)
  800c88:	8d 45 14             	lea    0x14(%ebp),%eax
  800c8b:	50                   	push   %eax
  800c8c:	e8 84 fc ff ff       	call   800915 <getuint>
  800c91:	83 c4 10             	add    $0x10,%esp
  800c94:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c97:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800c9a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ca1:	e9 98 00 00 00       	jmp    800d3e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ca6:	83 ec 08             	sub    $0x8,%esp
  800ca9:	ff 75 0c             	pushl  0xc(%ebp)
  800cac:	6a 58                	push   $0x58
  800cae:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb1:	ff d0                	call   *%eax
  800cb3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cb6:	83 ec 08             	sub    $0x8,%esp
  800cb9:	ff 75 0c             	pushl  0xc(%ebp)
  800cbc:	6a 58                	push   $0x58
  800cbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc1:	ff d0                	call   *%eax
  800cc3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800cc6:	83 ec 08             	sub    $0x8,%esp
  800cc9:	ff 75 0c             	pushl  0xc(%ebp)
  800ccc:	6a 58                	push   $0x58
  800cce:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd1:	ff d0                	call   *%eax
  800cd3:	83 c4 10             	add    $0x10,%esp
			break;
  800cd6:	e9 ce 00 00 00       	jmp    800da9 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800cdb:	83 ec 08             	sub    $0x8,%esp
  800cde:	ff 75 0c             	pushl  0xc(%ebp)
  800ce1:	6a 30                	push   $0x30
  800ce3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce6:	ff d0                	call   *%eax
  800ce8:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ceb:	83 ec 08             	sub    $0x8,%esp
  800cee:	ff 75 0c             	pushl  0xc(%ebp)
  800cf1:	6a 78                	push   $0x78
  800cf3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf6:	ff d0                	call   *%eax
  800cf8:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800cfb:	8b 45 14             	mov    0x14(%ebp),%eax
  800cfe:	83 c0 04             	add    $0x4,%eax
  800d01:	89 45 14             	mov    %eax,0x14(%ebp)
  800d04:	8b 45 14             	mov    0x14(%ebp),%eax
  800d07:	83 e8 04             	sub    $0x4,%eax
  800d0a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800d0c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800d16:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800d1d:	eb 1f                	jmp    800d3e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800d1f:	83 ec 08             	sub    $0x8,%esp
  800d22:	ff 75 e8             	pushl  -0x18(%ebp)
  800d25:	8d 45 14             	lea    0x14(%ebp),%eax
  800d28:	50                   	push   %eax
  800d29:	e8 e7 fb ff ff       	call   800915 <getuint>
  800d2e:	83 c4 10             	add    $0x10,%esp
  800d31:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d34:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800d37:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800d3e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800d42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d45:	83 ec 04             	sub    $0x4,%esp
  800d48:	52                   	push   %edx
  800d49:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d4c:	50                   	push   %eax
  800d4d:	ff 75 f4             	pushl  -0xc(%ebp)
  800d50:	ff 75 f0             	pushl  -0x10(%ebp)
  800d53:	ff 75 0c             	pushl  0xc(%ebp)
  800d56:	ff 75 08             	pushl  0x8(%ebp)
  800d59:	e8 00 fb ff ff       	call   80085e <printnum>
  800d5e:	83 c4 20             	add    $0x20,%esp
			break;
  800d61:	eb 46                	jmp    800da9 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800d63:	83 ec 08             	sub    $0x8,%esp
  800d66:	ff 75 0c             	pushl  0xc(%ebp)
  800d69:	53                   	push   %ebx
  800d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6d:	ff d0                	call   *%eax
  800d6f:	83 c4 10             	add    $0x10,%esp
			break;
  800d72:	eb 35                	jmp    800da9 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800d74:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800d7b:	eb 2c                	jmp    800da9 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800d7d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800d84:	eb 23                	jmp    800da9 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800d86:	83 ec 08             	sub    $0x8,%esp
  800d89:	ff 75 0c             	pushl  0xc(%ebp)
  800d8c:	6a 25                	push   $0x25
  800d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d91:	ff d0                	call   *%eax
  800d93:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800d96:	ff 4d 10             	decl   0x10(%ebp)
  800d99:	eb 03                	jmp    800d9e <vprintfmt+0x3c3>
  800d9b:	ff 4d 10             	decl   0x10(%ebp)
  800d9e:	8b 45 10             	mov    0x10(%ebp),%eax
  800da1:	48                   	dec    %eax
  800da2:	8a 00                	mov    (%eax),%al
  800da4:	3c 25                	cmp    $0x25,%al
  800da6:	75 f3                	jne    800d9b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800da8:	90                   	nop
		}
	}
  800da9:	e9 35 fc ff ff       	jmp    8009e3 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800dae:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800daf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800db2:	5b                   	pop    %ebx
  800db3:	5e                   	pop    %esi
  800db4:	5d                   	pop    %ebp
  800db5:	c3                   	ret    

00800db6 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800db6:	55                   	push   %ebp
  800db7:	89 e5                	mov    %esp,%ebp
  800db9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800dbc:	8d 45 10             	lea    0x10(%ebp),%eax
  800dbf:	83 c0 04             	add    $0x4,%eax
  800dc2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800dc5:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc8:	ff 75 f4             	pushl  -0xc(%ebp)
  800dcb:	50                   	push   %eax
  800dcc:	ff 75 0c             	pushl  0xc(%ebp)
  800dcf:	ff 75 08             	pushl  0x8(%ebp)
  800dd2:	e8 04 fc ff ff       	call   8009db <vprintfmt>
  800dd7:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800dda:	90                   	nop
  800ddb:	c9                   	leave  
  800ddc:	c3                   	ret    

00800ddd <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800ddd:	55                   	push   %ebp
  800dde:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800de0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de3:	8b 40 08             	mov    0x8(%eax),%eax
  800de6:	8d 50 01             	lea    0x1(%eax),%edx
  800de9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dec:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800def:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df2:	8b 10                	mov    (%eax),%edx
  800df4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df7:	8b 40 04             	mov    0x4(%eax),%eax
  800dfa:	39 c2                	cmp    %eax,%edx
  800dfc:	73 12                	jae    800e10 <sprintputch+0x33>
		*b->buf++ = ch;
  800dfe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e01:	8b 00                	mov    (%eax),%eax
  800e03:	8d 48 01             	lea    0x1(%eax),%ecx
  800e06:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e09:	89 0a                	mov    %ecx,(%edx)
  800e0b:	8b 55 08             	mov    0x8(%ebp),%edx
  800e0e:	88 10                	mov    %dl,(%eax)
}
  800e10:	90                   	nop
  800e11:	5d                   	pop    %ebp
  800e12:	c3                   	ret    

00800e13 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800e13:	55                   	push   %ebp
  800e14:	89 e5                	mov    %esp,%ebp
  800e16:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800e19:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800e1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e22:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e25:	8b 45 08             	mov    0x8(%ebp),%eax
  800e28:	01 d0                	add    %edx,%eax
  800e2a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e2d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800e34:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800e38:	74 06                	je     800e40 <vsnprintf+0x2d>
  800e3a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e3e:	7f 07                	jg     800e47 <vsnprintf+0x34>
		return -E_INVAL;
  800e40:	b8 03 00 00 00       	mov    $0x3,%eax
  800e45:	eb 20                	jmp    800e67 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800e47:	ff 75 14             	pushl  0x14(%ebp)
  800e4a:	ff 75 10             	pushl  0x10(%ebp)
  800e4d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800e50:	50                   	push   %eax
  800e51:	68 dd 0d 80 00       	push   $0x800ddd
  800e56:	e8 80 fb ff ff       	call   8009db <vprintfmt>
  800e5b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800e5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800e61:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800e64:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800e67:	c9                   	leave  
  800e68:	c3                   	ret    

00800e69 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800e69:	55                   	push   %ebp
  800e6a:	89 e5                	mov    %esp,%ebp
  800e6c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800e6f:	8d 45 10             	lea    0x10(%ebp),%eax
  800e72:	83 c0 04             	add    $0x4,%eax
  800e75:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800e78:	8b 45 10             	mov    0x10(%ebp),%eax
  800e7b:	ff 75 f4             	pushl  -0xc(%ebp)
  800e7e:	50                   	push   %eax
  800e7f:	ff 75 0c             	pushl  0xc(%ebp)
  800e82:	ff 75 08             	pushl  0x8(%ebp)
  800e85:	e8 89 ff ff ff       	call   800e13 <vsnprintf>
  800e8a:	83 c4 10             	add    $0x10,%esp
  800e8d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800e90:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800e93:	c9                   	leave  
  800e94:	c3                   	ret    

00800e95 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800e95:	55                   	push   %ebp
  800e96:	89 e5                	mov    %esp,%ebp
  800e98:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800e9b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ea2:	eb 06                	jmp    800eaa <strlen+0x15>
		n++;
  800ea4:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ea7:	ff 45 08             	incl   0x8(%ebp)
  800eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ead:	8a 00                	mov    (%eax),%al
  800eaf:	84 c0                	test   %al,%al
  800eb1:	75 f1                	jne    800ea4 <strlen+0xf>
		n++;
	return n;
  800eb3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800eb6:	c9                   	leave  
  800eb7:	c3                   	ret    

00800eb8 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800eb8:	55                   	push   %ebp
  800eb9:	89 e5                	mov    %esp,%ebp
  800ebb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ebe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ec5:	eb 09                	jmp    800ed0 <strnlen+0x18>
		n++;
  800ec7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800eca:	ff 45 08             	incl   0x8(%ebp)
  800ecd:	ff 4d 0c             	decl   0xc(%ebp)
  800ed0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ed4:	74 09                	je     800edf <strnlen+0x27>
  800ed6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed9:	8a 00                	mov    (%eax),%al
  800edb:	84 c0                	test   %al,%al
  800edd:	75 e8                	jne    800ec7 <strnlen+0xf>
		n++;
	return n;
  800edf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ee2:	c9                   	leave  
  800ee3:	c3                   	ret    

00800ee4 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ee4:	55                   	push   %ebp
  800ee5:	89 e5                	mov    %esp,%ebp
  800ee7:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800eea:	8b 45 08             	mov    0x8(%ebp),%eax
  800eed:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ef0:	90                   	nop
  800ef1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef4:	8d 50 01             	lea    0x1(%eax),%edx
  800ef7:	89 55 08             	mov    %edx,0x8(%ebp)
  800efa:	8b 55 0c             	mov    0xc(%ebp),%edx
  800efd:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f00:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f03:	8a 12                	mov    (%edx),%dl
  800f05:	88 10                	mov    %dl,(%eax)
  800f07:	8a 00                	mov    (%eax),%al
  800f09:	84 c0                	test   %al,%al
  800f0b:	75 e4                	jne    800ef1 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800f0d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800f10:	c9                   	leave  
  800f11:	c3                   	ret    

00800f12 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800f12:	55                   	push   %ebp
  800f13:	89 e5                	mov    %esp,%ebp
  800f15:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800f18:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800f1e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800f25:	eb 1f                	jmp    800f46 <strncpy+0x34>
		*dst++ = *src;
  800f27:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2a:	8d 50 01             	lea    0x1(%eax),%edx
  800f2d:	89 55 08             	mov    %edx,0x8(%ebp)
  800f30:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f33:	8a 12                	mov    (%edx),%dl
  800f35:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800f37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3a:	8a 00                	mov    (%eax),%al
  800f3c:	84 c0                	test   %al,%al
  800f3e:	74 03                	je     800f43 <strncpy+0x31>
			src++;
  800f40:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800f43:	ff 45 fc             	incl   -0x4(%ebp)
  800f46:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f49:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f4c:	72 d9                	jb     800f27 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800f4e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800f51:	c9                   	leave  
  800f52:	c3                   	ret    

00800f53 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800f53:	55                   	push   %ebp
  800f54:	89 e5                	mov    %esp,%ebp
  800f56:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800f59:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800f5f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f63:	74 30                	je     800f95 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800f65:	eb 16                	jmp    800f7d <strlcpy+0x2a>
			*dst++ = *src++;
  800f67:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6a:	8d 50 01             	lea    0x1(%eax),%edx
  800f6d:	89 55 08             	mov    %edx,0x8(%ebp)
  800f70:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f73:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f76:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800f79:	8a 12                	mov    (%edx),%dl
  800f7b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800f7d:	ff 4d 10             	decl   0x10(%ebp)
  800f80:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f84:	74 09                	je     800f8f <strlcpy+0x3c>
  800f86:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f89:	8a 00                	mov    (%eax),%al
  800f8b:	84 c0                	test   %al,%al
  800f8d:	75 d8                	jne    800f67 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800f8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f92:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800f95:	8b 55 08             	mov    0x8(%ebp),%edx
  800f98:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f9b:	29 c2                	sub    %eax,%edx
  800f9d:	89 d0                	mov    %edx,%eax
}
  800f9f:	c9                   	leave  
  800fa0:	c3                   	ret    

00800fa1 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800fa1:	55                   	push   %ebp
  800fa2:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800fa4:	eb 06                	jmp    800fac <strcmp+0xb>
		p++, q++;
  800fa6:	ff 45 08             	incl   0x8(%ebp)
  800fa9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800fac:	8b 45 08             	mov    0x8(%ebp),%eax
  800faf:	8a 00                	mov    (%eax),%al
  800fb1:	84 c0                	test   %al,%al
  800fb3:	74 0e                	je     800fc3 <strcmp+0x22>
  800fb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb8:	8a 10                	mov    (%eax),%dl
  800fba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fbd:	8a 00                	mov    (%eax),%al
  800fbf:	38 c2                	cmp    %al,%dl
  800fc1:	74 e3                	je     800fa6 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc6:	8a 00                	mov    (%eax),%al
  800fc8:	0f b6 d0             	movzbl %al,%edx
  800fcb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fce:	8a 00                	mov    (%eax),%al
  800fd0:	0f b6 c0             	movzbl %al,%eax
  800fd3:	29 c2                	sub    %eax,%edx
  800fd5:	89 d0                	mov    %edx,%eax
}
  800fd7:	5d                   	pop    %ebp
  800fd8:	c3                   	ret    

00800fd9 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800fd9:	55                   	push   %ebp
  800fda:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800fdc:	eb 09                	jmp    800fe7 <strncmp+0xe>
		n--, p++, q++;
  800fde:	ff 4d 10             	decl   0x10(%ebp)
  800fe1:	ff 45 08             	incl   0x8(%ebp)
  800fe4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800fe7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800feb:	74 17                	je     801004 <strncmp+0x2b>
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	8a 00                	mov    (%eax),%al
  800ff2:	84 c0                	test   %al,%al
  800ff4:	74 0e                	je     801004 <strncmp+0x2b>
  800ff6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff9:	8a 10                	mov    (%eax),%dl
  800ffb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ffe:	8a 00                	mov    (%eax),%al
  801000:	38 c2                	cmp    %al,%dl
  801002:	74 da                	je     800fde <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801004:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801008:	75 07                	jne    801011 <strncmp+0x38>
		return 0;
  80100a:	b8 00 00 00 00       	mov    $0x0,%eax
  80100f:	eb 14                	jmp    801025 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801011:	8b 45 08             	mov    0x8(%ebp),%eax
  801014:	8a 00                	mov    (%eax),%al
  801016:	0f b6 d0             	movzbl %al,%edx
  801019:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101c:	8a 00                	mov    (%eax),%al
  80101e:	0f b6 c0             	movzbl %al,%eax
  801021:	29 c2                	sub    %eax,%edx
  801023:	89 d0                	mov    %edx,%eax
}
  801025:	5d                   	pop    %ebp
  801026:	c3                   	ret    

00801027 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801027:	55                   	push   %ebp
  801028:	89 e5                	mov    %esp,%ebp
  80102a:	83 ec 04             	sub    $0x4,%esp
  80102d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801030:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801033:	eb 12                	jmp    801047 <strchr+0x20>
		if (*s == c)
  801035:	8b 45 08             	mov    0x8(%ebp),%eax
  801038:	8a 00                	mov    (%eax),%al
  80103a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80103d:	75 05                	jne    801044 <strchr+0x1d>
			return (char *) s;
  80103f:	8b 45 08             	mov    0x8(%ebp),%eax
  801042:	eb 11                	jmp    801055 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801044:	ff 45 08             	incl   0x8(%ebp)
  801047:	8b 45 08             	mov    0x8(%ebp),%eax
  80104a:	8a 00                	mov    (%eax),%al
  80104c:	84 c0                	test   %al,%al
  80104e:	75 e5                	jne    801035 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801050:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801055:	c9                   	leave  
  801056:	c3                   	ret    

00801057 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801057:	55                   	push   %ebp
  801058:	89 e5                	mov    %esp,%ebp
  80105a:	83 ec 04             	sub    $0x4,%esp
  80105d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801060:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801063:	eb 0d                	jmp    801072 <strfind+0x1b>
		if (*s == c)
  801065:	8b 45 08             	mov    0x8(%ebp),%eax
  801068:	8a 00                	mov    (%eax),%al
  80106a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80106d:	74 0e                	je     80107d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80106f:	ff 45 08             	incl   0x8(%ebp)
  801072:	8b 45 08             	mov    0x8(%ebp),%eax
  801075:	8a 00                	mov    (%eax),%al
  801077:	84 c0                	test   %al,%al
  801079:	75 ea                	jne    801065 <strfind+0xe>
  80107b:	eb 01                	jmp    80107e <strfind+0x27>
		if (*s == c)
			break;
  80107d:	90                   	nop
	return (char *) s;
  80107e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801081:	c9                   	leave  
  801082:	c3                   	ret    

00801083 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801083:	55                   	push   %ebp
  801084:	89 e5                	mov    %esp,%ebp
  801086:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801089:	8b 45 08             	mov    0x8(%ebp),%eax
  80108c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80108f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801093:	76 63                	jbe    8010f8 <memset+0x75>
		uint64 data_block = c;
  801095:	8b 45 0c             	mov    0xc(%ebp),%eax
  801098:	99                   	cltd   
  801099:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80109c:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80109f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a5:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8010a9:	c1 e0 08             	shl    $0x8,%eax
  8010ac:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010af:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8010b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010b8:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8010bc:	c1 e0 10             	shl    $0x10,%eax
  8010bf:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010c2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8010c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010c8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010cb:	89 c2                	mov    %eax,%edx
  8010cd:	b8 00 00 00 00       	mov    $0x0,%eax
  8010d2:	09 45 f0             	or     %eax,-0x10(%ebp)
  8010d5:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8010d8:	eb 18                	jmp    8010f2 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8010da:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010dd:	8d 41 08             	lea    0x8(%ecx),%eax
  8010e0:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8010e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010e6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e9:	89 01                	mov    %eax,(%ecx)
  8010eb:	89 51 04             	mov    %edx,0x4(%ecx)
  8010ee:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8010f2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8010f6:	77 e2                	ja     8010da <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8010f8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010fc:	74 23                	je     801121 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8010fe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801101:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801104:	eb 0e                	jmp    801114 <memset+0x91>
			*p8++ = (uint8)c;
  801106:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801109:	8d 50 01             	lea    0x1(%eax),%edx
  80110c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80110f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801112:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801114:	8b 45 10             	mov    0x10(%ebp),%eax
  801117:	8d 50 ff             	lea    -0x1(%eax),%edx
  80111a:	89 55 10             	mov    %edx,0x10(%ebp)
  80111d:	85 c0                	test   %eax,%eax
  80111f:	75 e5                	jne    801106 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801121:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801124:	c9                   	leave  
  801125:	c3                   	ret    

00801126 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801126:	55                   	push   %ebp
  801127:	89 e5                	mov    %esp,%ebp
  801129:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80112c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801132:	8b 45 08             	mov    0x8(%ebp),%eax
  801135:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801138:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80113c:	76 24                	jbe    801162 <memcpy+0x3c>
		while(n >= 8){
  80113e:	eb 1c                	jmp    80115c <memcpy+0x36>
			*d64 = *s64;
  801140:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801143:	8b 50 04             	mov    0x4(%eax),%edx
  801146:	8b 00                	mov    (%eax),%eax
  801148:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80114b:	89 01                	mov    %eax,(%ecx)
  80114d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801150:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801154:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801158:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80115c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801160:	77 de                	ja     801140 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801162:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801166:	74 31                	je     801199 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801168:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80116b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80116e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801171:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801174:	eb 16                	jmp    80118c <memcpy+0x66>
			*d8++ = *s8++;
  801176:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801179:	8d 50 01             	lea    0x1(%eax),%edx
  80117c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80117f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801182:	8d 4a 01             	lea    0x1(%edx),%ecx
  801185:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801188:	8a 12                	mov    (%edx),%dl
  80118a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80118c:	8b 45 10             	mov    0x10(%ebp),%eax
  80118f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801192:	89 55 10             	mov    %edx,0x10(%ebp)
  801195:	85 c0                	test   %eax,%eax
  801197:	75 dd                	jne    801176 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801199:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80119c:	c9                   	leave  
  80119d:	c3                   	ret    

0080119e <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80119e:	55                   	push   %ebp
  80119f:	89 e5                	mov    %esp,%ebp
  8011a1:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8011a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8011aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ad:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8011b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011b3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011b6:	73 50                	jae    801208 <memmove+0x6a>
  8011b8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8011be:	01 d0                	add    %edx,%eax
  8011c0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8011c3:	76 43                	jbe    801208 <memmove+0x6a>
		s += n;
  8011c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8011cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ce:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8011d1:	eb 10                	jmp    8011e3 <memmove+0x45>
			*--d = *--s;
  8011d3:	ff 4d f8             	decl   -0x8(%ebp)
  8011d6:	ff 4d fc             	decl   -0x4(%ebp)
  8011d9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011dc:	8a 10                	mov    (%eax),%dl
  8011de:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011e1:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8011e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011e9:	89 55 10             	mov    %edx,0x10(%ebp)
  8011ec:	85 c0                	test   %eax,%eax
  8011ee:	75 e3                	jne    8011d3 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8011f0:	eb 23                	jmp    801215 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8011f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f5:	8d 50 01             	lea    0x1(%eax),%edx
  8011f8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011fb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011fe:	8d 4a 01             	lea    0x1(%edx),%ecx
  801201:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801204:	8a 12                	mov    (%edx),%dl
  801206:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801208:	8b 45 10             	mov    0x10(%ebp),%eax
  80120b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80120e:	89 55 10             	mov    %edx,0x10(%ebp)
  801211:	85 c0                	test   %eax,%eax
  801213:	75 dd                	jne    8011f2 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801215:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801218:	c9                   	leave  
  801219:	c3                   	ret    

0080121a <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80121a:	55                   	push   %ebp
  80121b:	89 e5                	mov    %esp,%ebp
  80121d:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801220:	8b 45 08             	mov    0x8(%ebp),%eax
  801223:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801226:	8b 45 0c             	mov    0xc(%ebp),%eax
  801229:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80122c:	eb 2a                	jmp    801258 <memcmp+0x3e>
		if (*s1 != *s2)
  80122e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801231:	8a 10                	mov    (%eax),%dl
  801233:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801236:	8a 00                	mov    (%eax),%al
  801238:	38 c2                	cmp    %al,%dl
  80123a:	74 16                	je     801252 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80123c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80123f:	8a 00                	mov    (%eax),%al
  801241:	0f b6 d0             	movzbl %al,%edx
  801244:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801247:	8a 00                	mov    (%eax),%al
  801249:	0f b6 c0             	movzbl %al,%eax
  80124c:	29 c2                	sub    %eax,%edx
  80124e:	89 d0                	mov    %edx,%eax
  801250:	eb 18                	jmp    80126a <memcmp+0x50>
		s1++, s2++;
  801252:	ff 45 fc             	incl   -0x4(%ebp)
  801255:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801258:	8b 45 10             	mov    0x10(%ebp),%eax
  80125b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80125e:	89 55 10             	mov    %edx,0x10(%ebp)
  801261:	85 c0                	test   %eax,%eax
  801263:	75 c9                	jne    80122e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801265:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80126a:	c9                   	leave  
  80126b:	c3                   	ret    

0080126c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80126c:	55                   	push   %ebp
  80126d:	89 e5                	mov    %esp,%ebp
  80126f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801272:	8b 55 08             	mov    0x8(%ebp),%edx
  801275:	8b 45 10             	mov    0x10(%ebp),%eax
  801278:	01 d0                	add    %edx,%eax
  80127a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80127d:	eb 15                	jmp    801294 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80127f:	8b 45 08             	mov    0x8(%ebp),%eax
  801282:	8a 00                	mov    (%eax),%al
  801284:	0f b6 d0             	movzbl %al,%edx
  801287:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128a:	0f b6 c0             	movzbl %al,%eax
  80128d:	39 c2                	cmp    %eax,%edx
  80128f:	74 0d                	je     80129e <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801291:	ff 45 08             	incl   0x8(%ebp)
  801294:	8b 45 08             	mov    0x8(%ebp),%eax
  801297:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80129a:	72 e3                	jb     80127f <memfind+0x13>
  80129c:	eb 01                	jmp    80129f <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80129e:	90                   	nop
	return (void *) s;
  80129f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8012a2:	c9                   	leave  
  8012a3:	c3                   	ret    

008012a4 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8012a4:	55                   	push   %ebp
  8012a5:	89 e5                	mov    %esp,%ebp
  8012a7:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8012aa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8012b1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012b8:	eb 03                	jmp    8012bd <strtol+0x19>
		s++;
  8012ba:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8012bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c0:	8a 00                	mov    (%eax),%al
  8012c2:	3c 20                	cmp    $0x20,%al
  8012c4:	74 f4                	je     8012ba <strtol+0x16>
  8012c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c9:	8a 00                	mov    (%eax),%al
  8012cb:	3c 09                	cmp    $0x9,%al
  8012cd:	74 eb                	je     8012ba <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8012cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d2:	8a 00                	mov    (%eax),%al
  8012d4:	3c 2b                	cmp    $0x2b,%al
  8012d6:	75 05                	jne    8012dd <strtol+0x39>
		s++;
  8012d8:	ff 45 08             	incl   0x8(%ebp)
  8012db:	eb 13                	jmp    8012f0 <strtol+0x4c>
	else if (*s == '-')
  8012dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e0:	8a 00                	mov    (%eax),%al
  8012e2:	3c 2d                	cmp    $0x2d,%al
  8012e4:	75 0a                	jne    8012f0 <strtol+0x4c>
		s++, neg = 1;
  8012e6:	ff 45 08             	incl   0x8(%ebp)
  8012e9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8012f0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012f4:	74 06                	je     8012fc <strtol+0x58>
  8012f6:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8012fa:	75 20                	jne    80131c <strtol+0x78>
  8012fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ff:	8a 00                	mov    (%eax),%al
  801301:	3c 30                	cmp    $0x30,%al
  801303:	75 17                	jne    80131c <strtol+0x78>
  801305:	8b 45 08             	mov    0x8(%ebp),%eax
  801308:	40                   	inc    %eax
  801309:	8a 00                	mov    (%eax),%al
  80130b:	3c 78                	cmp    $0x78,%al
  80130d:	75 0d                	jne    80131c <strtol+0x78>
		s += 2, base = 16;
  80130f:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801313:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80131a:	eb 28                	jmp    801344 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80131c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801320:	75 15                	jne    801337 <strtol+0x93>
  801322:	8b 45 08             	mov    0x8(%ebp),%eax
  801325:	8a 00                	mov    (%eax),%al
  801327:	3c 30                	cmp    $0x30,%al
  801329:	75 0c                	jne    801337 <strtol+0x93>
		s++, base = 8;
  80132b:	ff 45 08             	incl   0x8(%ebp)
  80132e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801335:	eb 0d                	jmp    801344 <strtol+0xa0>
	else if (base == 0)
  801337:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80133b:	75 07                	jne    801344 <strtol+0xa0>
		base = 10;
  80133d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801344:	8b 45 08             	mov    0x8(%ebp),%eax
  801347:	8a 00                	mov    (%eax),%al
  801349:	3c 2f                	cmp    $0x2f,%al
  80134b:	7e 19                	jle    801366 <strtol+0xc2>
  80134d:	8b 45 08             	mov    0x8(%ebp),%eax
  801350:	8a 00                	mov    (%eax),%al
  801352:	3c 39                	cmp    $0x39,%al
  801354:	7f 10                	jg     801366 <strtol+0xc2>
			dig = *s - '0';
  801356:	8b 45 08             	mov    0x8(%ebp),%eax
  801359:	8a 00                	mov    (%eax),%al
  80135b:	0f be c0             	movsbl %al,%eax
  80135e:	83 e8 30             	sub    $0x30,%eax
  801361:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801364:	eb 42                	jmp    8013a8 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801366:	8b 45 08             	mov    0x8(%ebp),%eax
  801369:	8a 00                	mov    (%eax),%al
  80136b:	3c 60                	cmp    $0x60,%al
  80136d:	7e 19                	jle    801388 <strtol+0xe4>
  80136f:	8b 45 08             	mov    0x8(%ebp),%eax
  801372:	8a 00                	mov    (%eax),%al
  801374:	3c 7a                	cmp    $0x7a,%al
  801376:	7f 10                	jg     801388 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801378:	8b 45 08             	mov    0x8(%ebp),%eax
  80137b:	8a 00                	mov    (%eax),%al
  80137d:	0f be c0             	movsbl %al,%eax
  801380:	83 e8 57             	sub    $0x57,%eax
  801383:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801386:	eb 20                	jmp    8013a8 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801388:	8b 45 08             	mov    0x8(%ebp),%eax
  80138b:	8a 00                	mov    (%eax),%al
  80138d:	3c 40                	cmp    $0x40,%al
  80138f:	7e 39                	jle    8013ca <strtol+0x126>
  801391:	8b 45 08             	mov    0x8(%ebp),%eax
  801394:	8a 00                	mov    (%eax),%al
  801396:	3c 5a                	cmp    $0x5a,%al
  801398:	7f 30                	jg     8013ca <strtol+0x126>
			dig = *s - 'A' + 10;
  80139a:	8b 45 08             	mov    0x8(%ebp),%eax
  80139d:	8a 00                	mov    (%eax),%al
  80139f:	0f be c0             	movsbl %al,%eax
  8013a2:	83 e8 37             	sub    $0x37,%eax
  8013a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8013a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ab:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013ae:	7d 19                	jge    8013c9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8013b0:	ff 45 08             	incl   0x8(%ebp)
  8013b3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013b6:	0f af 45 10          	imul   0x10(%ebp),%eax
  8013ba:	89 c2                	mov    %eax,%edx
  8013bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013bf:	01 d0                	add    %edx,%eax
  8013c1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8013c4:	e9 7b ff ff ff       	jmp    801344 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8013c9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8013ca:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013ce:	74 08                	je     8013d8 <strtol+0x134>
		*endptr = (char *) s;
  8013d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d3:	8b 55 08             	mov    0x8(%ebp),%edx
  8013d6:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8013d8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013dc:	74 07                	je     8013e5 <strtol+0x141>
  8013de:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013e1:	f7 d8                	neg    %eax
  8013e3:	eb 03                	jmp    8013e8 <strtol+0x144>
  8013e5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013e8:	c9                   	leave  
  8013e9:	c3                   	ret    

008013ea <ltostr>:

void
ltostr(long value, char *str)
{
  8013ea:	55                   	push   %ebp
  8013eb:	89 e5                	mov    %esp,%ebp
  8013ed:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8013f0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8013f7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8013fe:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801402:	79 13                	jns    801417 <ltostr+0x2d>
	{
		neg = 1;
  801404:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80140b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140e:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801411:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801414:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801417:	8b 45 08             	mov    0x8(%ebp),%eax
  80141a:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80141f:	99                   	cltd   
  801420:	f7 f9                	idiv   %ecx
  801422:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801425:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801428:	8d 50 01             	lea    0x1(%eax),%edx
  80142b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80142e:	89 c2                	mov    %eax,%edx
  801430:	8b 45 0c             	mov    0xc(%ebp),%eax
  801433:	01 d0                	add    %edx,%eax
  801435:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801438:	83 c2 30             	add    $0x30,%edx
  80143b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80143d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801440:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801445:	f7 e9                	imul   %ecx
  801447:	c1 fa 02             	sar    $0x2,%edx
  80144a:	89 c8                	mov    %ecx,%eax
  80144c:	c1 f8 1f             	sar    $0x1f,%eax
  80144f:	29 c2                	sub    %eax,%edx
  801451:	89 d0                	mov    %edx,%eax
  801453:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801456:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80145a:	75 bb                	jne    801417 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80145c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801463:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801466:	48                   	dec    %eax
  801467:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80146a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80146e:	74 3d                	je     8014ad <ltostr+0xc3>
		start = 1 ;
  801470:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801477:	eb 34                	jmp    8014ad <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801479:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80147c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147f:	01 d0                	add    %edx,%eax
  801481:	8a 00                	mov    (%eax),%al
  801483:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801486:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801489:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148c:	01 c2                	add    %eax,%edx
  80148e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801491:	8b 45 0c             	mov    0xc(%ebp),%eax
  801494:	01 c8                	add    %ecx,%eax
  801496:	8a 00                	mov    (%eax),%al
  801498:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80149a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80149d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a0:	01 c2                	add    %eax,%edx
  8014a2:	8a 45 eb             	mov    -0x15(%ebp),%al
  8014a5:	88 02                	mov    %al,(%edx)
		start++ ;
  8014a7:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8014aa:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8014ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014b0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8014b3:	7c c4                	jl     801479 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8014b5:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8014b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bb:	01 d0                	add    %edx,%eax
  8014bd:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8014c0:	90                   	nop
  8014c1:	c9                   	leave  
  8014c2:	c3                   	ret    

008014c3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8014c3:	55                   	push   %ebp
  8014c4:	89 e5                	mov    %esp,%ebp
  8014c6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8014c9:	ff 75 08             	pushl  0x8(%ebp)
  8014cc:	e8 c4 f9 ff ff       	call   800e95 <strlen>
  8014d1:	83 c4 04             	add    $0x4,%esp
  8014d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8014d7:	ff 75 0c             	pushl  0xc(%ebp)
  8014da:	e8 b6 f9 ff ff       	call   800e95 <strlen>
  8014df:	83 c4 04             	add    $0x4,%esp
  8014e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8014e5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8014ec:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014f3:	eb 17                	jmp    80150c <strcconcat+0x49>
		final[s] = str1[s] ;
  8014f5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8014fb:	01 c2                	add    %eax,%edx
  8014fd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801500:	8b 45 08             	mov    0x8(%ebp),%eax
  801503:	01 c8                	add    %ecx,%eax
  801505:	8a 00                	mov    (%eax),%al
  801507:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801509:	ff 45 fc             	incl   -0x4(%ebp)
  80150c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80150f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801512:	7c e1                	jl     8014f5 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801514:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80151b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801522:	eb 1f                	jmp    801543 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801524:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801527:	8d 50 01             	lea    0x1(%eax),%edx
  80152a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80152d:	89 c2                	mov    %eax,%edx
  80152f:	8b 45 10             	mov    0x10(%ebp),%eax
  801532:	01 c2                	add    %eax,%edx
  801534:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801537:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153a:	01 c8                	add    %ecx,%eax
  80153c:	8a 00                	mov    (%eax),%al
  80153e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801540:	ff 45 f8             	incl   -0x8(%ebp)
  801543:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801546:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801549:	7c d9                	jl     801524 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80154b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80154e:	8b 45 10             	mov    0x10(%ebp),%eax
  801551:	01 d0                	add    %edx,%eax
  801553:	c6 00 00             	movb   $0x0,(%eax)
}
  801556:	90                   	nop
  801557:	c9                   	leave  
  801558:	c3                   	ret    

00801559 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801559:	55                   	push   %ebp
  80155a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80155c:	8b 45 14             	mov    0x14(%ebp),%eax
  80155f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801565:	8b 45 14             	mov    0x14(%ebp),%eax
  801568:	8b 00                	mov    (%eax),%eax
  80156a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801571:	8b 45 10             	mov    0x10(%ebp),%eax
  801574:	01 d0                	add    %edx,%eax
  801576:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80157c:	eb 0c                	jmp    80158a <strsplit+0x31>
			*string++ = 0;
  80157e:	8b 45 08             	mov    0x8(%ebp),%eax
  801581:	8d 50 01             	lea    0x1(%eax),%edx
  801584:	89 55 08             	mov    %edx,0x8(%ebp)
  801587:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80158a:	8b 45 08             	mov    0x8(%ebp),%eax
  80158d:	8a 00                	mov    (%eax),%al
  80158f:	84 c0                	test   %al,%al
  801591:	74 18                	je     8015ab <strsplit+0x52>
  801593:	8b 45 08             	mov    0x8(%ebp),%eax
  801596:	8a 00                	mov    (%eax),%al
  801598:	0f be c0             	movsbl %al,%eax
  80159b:	50                   	push   %eax
  80159c:	ff 75 0c             	pushl  0xc(%ebp)
  80159f:	e8 83 fa ff ff       	call   801027 <strchr>
  8015a4:	83 c4 08             	add    $0x8,%esp
  8015a7:	85 c0                	test   %eax,%eax
  8015a9:	75 d3                	jne    80157e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8015ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ae:	8a 00                	mov    (%eax),%al
  8015b0:	84 c0                	test   %al,%al
  8015b2:	74 5a                	je     80160e <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8015b4:	8b 45 14             	mov    0x14(%ebp),%eax
  8015b7:	8b 00                	mov    (%eax),%eax
  8015b9:	83 f8 0f             	cmp    $0xf,%eax
  8015bc:	75 07                	jne    8015c5 <strsplit+0x6c>
		{
			return 0;
  8015be:	b8 00 00 00 00       	mov    $0x0,%eax
  8015c3:	eb 66                	jmp    80162b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8015c5:	8b 45 14             	mov    0x14(%ebp),%eax
  8015c8:	8b 00                	mov    (%eax),%eax
  8015ca:	8d 48 01             	lea    0x1(%eax),%ecx
  8015cd:	8b 55 14             	mov    0x14(%ebp),%edx
  8015d0:	89 0a                	mov    %ecx,(%edx)
  8015d2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8015d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8015dc:	01 c2                	add    %eax,%edx
  8015de:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e1:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015e3:	eb 03                	jmp    8015e8 <strsplit+0x8f>
			string++;
  8015e5:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8015e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015eb:	8a 00                	mov    (%eax),%al
  8015ed:	84 c0                	test   %al,%al
  8015ef:	74 8b                	je     80157c <strsplit+0x23>
  8015f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f4:	8a 00                	mov    (%eax),%al
  8015f6:	0f be c0             	movsbl %al,%eax
  8015f9:	50                   	push   %eax
  8015fa:	ff 75 0c             	pushl  0xc(%ebp)
  8015fd:	e8 25 fa ff ff       	call   801027 <strchr>
  801602:	83 c4 08             	add    $0x8,%esp
  801605:	85 c0                	test   %eax,%eax
  801607:	74 dc                	je     8015e5 <strsplit+0x8c>
			string++;
	}
  801609:	e9 6e ff ff ff       	jmp    80157c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80160e:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80160f:	8b 45 14             	mov    0x14(%ebp),%eax
  801612:	8b 00                	mov    (%eax),%eax
  801614:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80161b:	8b 45 10             	mov    0x10(%ebp),%eax
  80161e:	01 d0                	add    %edx,%eax
  801620:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801626:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80162b:	c9                   	leave  
  80162c:	c3                   	ret    

0080162d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80162d:	55                   	push   %ebp
  80162e:	89 e5                	mov    %esp,%ebp
  801630:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801633:	8b 45 08             	mov    0x8(%ebp),%eax
  801636:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801639:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801640:	eb 4a                	jmp    80168c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801642:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801645:	8b 45 08             	mov    0x8(%ebp),%eax
  801648:	01 c2                	add    %eax,%edx
  80164a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80164d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801650:	01 c8                	add    %ecx,%eax
  801652:	8a 00                	mov    (%eax),%al
  801654:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801656:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801659:	8b 45 0c             	mov    0xc(%ebp),%eax
  80165c:	01 d0                	add    %edx,%eax
  80165e:	8a 00                	mov    (%eax),%al
  801660:	3c 40                	cmp    $0x40,%al
  801662:	7e 25                	jle    801689 <str2lower+0x5c>
  801664:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801667:	8b 45 0c             	mov    0xc(%ebp),%eax
  80166a:	01 d0                	add    %edx,%eax
  80166c:	8a 00                	mov    (%eax),%al
  80166e:	3c 5a                	cmp    $0x5a,%al
  801670:	7f 17                	jg     801689 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801672:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801675:	8b 45 08             	mov    0x8(%ebp),%eax
  801678:	01 d0                	add    %edx,%eax
  80167a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80167d:	8b 55 08             	mov    0x8(%ebp),%edx
  801680:	01 ca                	add    %ecx,%edx
  801682:	8a 12                	mov    (%edx),%dl
  801684:	83 c2 20             	add    $0x20,%edx
  801687:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801689:	ff 45 fc             	incl   -0x4(%ebp)
  80168c:	ff 75 0c             	pushl  0xc(%ebp)
  80168f:	e8 01 f8 ff ff       	call   800e95 <strlen>
  801694:	83 c4 04             	add    $0x4,%esp
  801697:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80169a:	7f a6                	jg     801642 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80169c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80169f:	c9                   	leave  
  8016a0:	c3                   	ret    

008016a1 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8016a1:	55                   	push   %ebp
  8016a2:	89 e5                	mov    %esp,%ebp
  8016a4:	57                   	push   %edi
  8016a5:	56                   	push   %esi
  8016a6:	53                   	push   %ebx
  8016a7:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8016aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016b0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016b3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016b6:	8b 7d 18             	mov    0x18(%ebp),%edi
  8016b9:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8016bc:	cd 30                	int    $0x30
  8016be:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8016c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016c4:	83 c4 10             	add    $0x10,%esp
  8016c7:	5b                   	pop    %ebx
  8016c8:	5e                   	pop    %esi
  8016c9:	5f                   	pop    %edi
  8016ca:	5d                   	pop    %ebp
  8016cb:	c3                   	ret    

008016cc <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8016cc:	55                   	push   %ebp
  8016cd:	89 e5                	mov    %esp,%ebp
  8016cf:	83 ec 04             	sub    $0x4,%esp
  8016d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8016d8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016db:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016df:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e2:	6a 00                	push   $0x0
  8016e4:	51                   	push   %ecx
  8016e5:	52                   	push   %edx
  8016e6:	ff 75 0c             	pushl  0xc(%ebp)
  8016e9:	50                   	push   %eax
  8016ea:	6a 00                	push   $0x0
  8016ec:	e8 b0 ff ff ff       	call   8016a1 <syscall>
  8016f1:	83 c4 18             	add    $0x18,%esp
}
  8016f4:	90                   	nop
  8016f5:	c9                   	leave  
  8016f6:	c3                   	ret    

008016f7 <sys_cgetc>:

int
sys_cgetc(void)
{
  8016f7:	55                   	push   %ebp
  8016f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8016fa:	6a 00                	push   $0x0
  8016fc:	6a 00                	push   $0x0
  8016fe:	6a 00                	push   $0x0
  801700:	6a 00                	push   $0x0
  801702:	6a 00                	push   $0x0
  801704:	6a 02                	push   $0x2
  801706:	e8 96 ff ff ff       	call   8016a1 <syscall>
  80170b:	83 c4 18             	add    $0x18,%esp
}
  80170e:	c9                   	leave  
  80170f:	c3                   	ret    

00801710 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801710:	55                   	push   %ebp
  801711:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801713:	6a 00                	push   $0x0
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	6a 00                	push   $0x0
  80171b:	6a 00                	push   $0x0
  80171d:	6a 03                	push   $0x3
  80171f:	e8 7d ff ff ff       	call   8016a1 <syscall>
  801724:	83 c4 18             	add    $0x18,%esp
}
  801727:	90                   	nop
  801728:	c9                   	leave  
  801729:	c3                   	ret    

0080172a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80172a:	55                   	push   %ebp
  80172b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80172d:	6a 00                	push   $0x0
  80172f:	6a 00                	push   $0x0
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 04                	push   $0x4
  801739:	e8 63 ff ff ff       	call   8016a1 <syscall>
  80173e:	83 c4 18             	add    $0x18,%esp
}
  801741:	90                   	nop
  801742:	c9                   	leave  
  801743:	c3                   	ret    

00801744 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801744:	55                   	push   %ebp
  801745:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801747:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174a:	8b 45 08             	mov    0x8(%ebp),%eax
  80174d:	6a 00                	push   $0x0
  80174f:	6a 00                	push   $0x0
  801751:	6a 00                	push   $0x0
  801753:	52                   	push   %edx
  801754:	50                   	push   %eax
  801755:	6a 08                	push   $0x8
  801757:	e8 45 ff ff ff       	call   8016a1 <syscall>
  80175c:	83 c4 18             	add    $0x18,%esp
}
  80175f:	c9                   	leave  
  801760:	c3                   	ret    

00801761 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801761:	55                   	push   %ebp
  801762:	89 e5                	mov    %esp,%ebp
  801764:	56                   	push   %esi
  801765:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801766:	8b 75 18             	mov    0x18(%ebp),%esi
  801769:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80176c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80176f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801772:	8b 45 08             	mov    0x8(%ebp),%eax
  801775:	56                   	push   %esi
  801776:	53                   	push   %ebx
  801777:	51                   	push   %ecx
  801778:	52                   	push   %edx
  801779:	50                   	push   %eax
  80177a:	6a 09                	push   $0x9
  80177c:	e8 20 ff ff ff       	call   8016a1 <syscall>
  801781:	83 c4 18             	add    $0x18,%esp
}
  801784:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801787:	5b                   	pop    %ebx
  801788:	5e                   	pop    %esi
  801789:	5d                   	pop    %ebp
  80178a:	c3                   	ret    

0080178b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80178b:	55                   	push   %ebp
  80178c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80178e:	6a 00                	push   $0x0
  801790:	6a 00                	push   $0x0
  801792:	6a 00                	push   $0x0
  801794:	6a 00                	push   $0x0
  801796:	ff 75 08             	pushl  0x8(%ebp)
  801799:	6a 0a                	push   $0xa
  80179b:	e8 01 ff ff ff       	call   8016a1 <syscall>
  8017a0:	83 c4 18             	add    $0x18,%esp
}
  8017a3:	c9                   	leave  
  8017a4:	c3                   	ret    

008017a5 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8017a5:	55                   	push   %ebp
  8017a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 00                	push   $0x0
  8017ac:	6a 00                	push   $0x0
  8017ae:	ff 75 0c             	pushl  0xc(%ebp)
  8017b1:	ff 75 08             	pushl  0x8(%ebp)
  8017b4:	6a 0b                	push   $0xb
  8017b6:	e8 e6 fe ff ff       	call   8016a1 <syscall>
  8017bb:	83 c4 18             	add    $0x18,%esp
}
  8017be:	c9                   	leave  
  8017bf:	c3                   	ret    

008017c0 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8017c0:	55                   	push   %ebp
  8017c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8017c3:	6a 00                	push   $0x0
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 00                	push   $0x0
  8017c9:	6a 00                	push   $0x0
  8017cb:	6a 00                	push   $0x0
  8017cd:	6a 0c                	push   $0xc
  8017cf:	e8 cd fe ff ff       	call   8016a1 <syscall>
  8017d4:	83 c4 18             	add    $0x18,%esp
}
  8017d7:	c9                   	leave  
  8017d8:	c3                   	ret    

008017d9 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8017d9:	55                   	push   %ebp
  8017da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	6a 00                	push   $0x0
  8017e4:	6a 00                	push   $0x0
  8017e6:	6a 0d                	push   $0xd
  8017e8:	e8 b4 fe ff ff       	call   8016a1 <syscall>
  8017ed:	83 c4 18             	add    $0x18,%esp
}
  8017f0:	c9                   	leave  
  8017f1:	c3                   	ret    

008017f2 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8017f2:	55                   	push   %ebp
  8017f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 00                	push   $0x0
  8017ff:	6a 0e                	push   $0xe
  801801:	e8 9b fe ff ff       	call   8016a1 <syscall>
  801806:	83 c4 18             	add    $0x18,%esp
}
  801809:	c9                   	leave  
  80180a:	c3                   	ret    

0080180b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80180b:	55                   	push   %ebp
  80180c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	6a 0f                	push   $0xf
  80181a:	e8 82 fe ff ff       	call   8016a1 <syscall>
  80181f:	83 c4 18             	add    $0x18,%esp
}
  801822:	c9                   	leave  
  801823:	c3                   	ret    

00801824 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801824:	55                   	push   %ebp
  801825:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	ff 75 08             	pushl  0x8(%ebp)
  801832:	6a 10                	push   $0x10
  801834:	e8 68 fe ff ff       	call   8016a1 <syscall>
  801839:	83 c4 18             	add    $0x18,%esp
}
  80183c:	c9                   	leave  
  80183d:	c3                   	ret    

0080183e <sys_scarce_memory>:

void sys_scarce_memory()
{
  80183e:	55                   	push   %ebp
  80183f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801841:	6a 00                	push   $0x0
  801843:	6a 00                	push   $0x0
  801845:	6a 00                	push   $0x0
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	6a 11                	push   $0x11
  80184d:	e8 4f fe ff ff       	call   8016a1 <syscall>
  801852:	83 c4 18             	add    $0x18,%esp
}
  801855:	90                   	nop
  801856:	c9                   	leave  
  801857:	c3                   	ret    

00801858 <sys_cputc>:

void
sys_cputc(const char c)
{
  801858:	55                   	push   %ebp
  801859:	89 e5                	mov    %esp,%ebp
  80185b:	83 ec 04             	sub    $0x4,%esp
  80185e:	8b 45 08             	mov    0x8(%ebp),%eax
  801861:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801864:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801868:	6a 00                	push   $0x0
  80186a:	6a 00                	push   $0x0
  80186c:	6a 00                	push   $0x0
  80186e:	6a 00                	push   $0x0
  801870:	50                   	push   %eax
  801871:	6a 01                	push   $0x1
  801873:	e8 29 fe ff ff       	call   8016a1 <syscall>
  801878:	83 c4 18             	add    $0x18,%esp
}
  80187b:	90                   	nop
  80187c:	c9                   	leave  
  80187d:	c3                   	ret    

0080187e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80187e:	55                   	push   %ebp
  80187f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801881:	6a 00                	push   $0x0
  801883:	6a 00                	push   $0x0
  801885:	6a 00                	push   $0x0
  801887:	6a 00                	push   $0x0
  801889:	6a 00                	push   $0x0
  80188b:	6a 14                	push   $0x14
  80188d:	e8 0f fe ff ff       	call   8016a1 <syscall>
  801892:	83 c4 18             	add    $0x18,%esp
}
  801895:	90                   	nop
  801896:	c9                   	leave  
  801897:	c3                   	ret    

00801898 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801898:	55                   	push   %ebp
  801899:	89 e5                	mov    %esp,%ebp
  80189b:	83 ec 04             	sub    $0x4,%esp
  80189e:	8b 45 10             	mov    0x10(%ebp),%eax
  8018a1:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8018a4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8018a7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8018ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ae:	6a 00                	push   $0x0
  8018b0:	51                   	push   %ecx
  8018b1:	52                   	push   %edx
  8018b2:	ff 75 0c             	pushl  0xc(%ebp)
  8018b5:	50                   	push   %eax
  8018b6:	6a 15                	push   $0x15
  8018b8:	e8 e4 fd ff ff       	call   8016a1 <syscall>
  8018bd:	83 c4 18             	add    $0x18,%esp
}
  8018c0:	c9                   	leave  
  8018c1:	c3                   	ret    

008018c2 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8018c2:	55                   	push   %ebp
  8018c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8018c5:	8b 55 10             	mov    0x10(%ebp),%edx
  8018c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018cb:	6a 00                	push   $0x0
  8018cd:	6a 00                	push   $0x0
  8018cf:	52                   	push   %edx
  8018d0:	50                   	push   %eax
  8018d1:	ff 75 08             	pushl  0x8(%ebp)
  8018d4:	6a 16                	push   $0x16
  8018d6:	e8 c6 fd ff ff       	call   8016a1 <syscall>
  8018db:	83 c4 18             	add    $0x18,%esp
}
  8018de:	c9                   	leave  
  8018df:	c3                   	ret    

008018e0 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8018e0:	55                   	push   %ebp
  8018e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8018e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e9:	6a 00                	push   $0x0
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 00                	push   $0x0
  8018ef:	52                   	push   %edx
  8018f0:	50                   	push   %eax
  8018f1:	6a 17                	push   $0x17
  8018f3:	e8 a9 fd ff ff       	call   8016a1 <syscall>
  8018f8:	83 c4 18             	add    $0x18,%esp
}
  8018fb:	c9                   	leave  
  8018fc:	c3                   	ret    

008018fd <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8018fd:	55                   	push   %ebp
  8018fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801900:	8b 55 0c             	mov    0xc(%ebp),%edx
  801903:	8b 45 08             	mov    0x8(%ebp),%eax
  801906:	6a 00                	push   $0x0
  801908:	6a 00                	push   $0x0
  80190a:	6a 00                	push   $0x0
  80190c:	52                   	push   %edx
  80190d:	50                   	push   %eax
  80190e:	6a 18                	push   $0x18
  801910:	e8 8c fd ff ff       	call   8016a1 <syscall>
  801915:	83 c4 18             	add    $0x18,%esp
}
  801918:	c9                   	leave  
  801919:	c3                   	ret    

0080191a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80191a:	55                   	push   %ebp
  80191b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80191d:	8b 45 08             	mov    0x8(%ebp),%eax
  801920:	6a 00                	push   $0x0
  801922:	ff 75 14             	pushl  0x14(%ebp)
  801925:	ff 75 10             	pushl  0x10(%ebp)
  801928:	ff 75 0c             	pushl  0xc(%ebp)
  80192b:	50                   	push   %eax
  80192c:	6a 19                	push   $0x19
  80192e:	e8 6e fd ff ff       	call   8016a1 <syscall>
  801933:	83 c4 18             	add    $0x18,%esp
}
  801936:	c9                   	leave  
  801937:	c3                   	ret    

00801938 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801938:	55                   	push   %ebp
  801939:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80193b:	8b 45 08             	mov    0x8(%ebp),%eax
  80193e:	6a 00                	push   $0x0
  801940:	6a 00                	push   $0x0
  801942:	6a 00                	push   $0x0
  801944:	6a 00                	push   $0x0
  801946:	50                   	push   %eax
  801947:	6a 1a                	push   $0x1a
  801949:	e8 53 fd ff ff       	call   8016a1 <syscall>
  80194e:	83 c4 18             	add    $0x18,%esp
}
  801951:	90                   	nop
  801952:	c9                   	leave  
  801953:	c3                   	ret    

00801954 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801954:	55                   	push   %ebp
  801955:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801957:	8b 45 08             	mov    0x8(%ebp),%eax
  80195a:	6a 00                	push   $0x0
  80195c:	6a 00                	push   $0x0
  80195e:	6a 00                	push   $0x0
  801960:	6a 00                	push   $0x0
  801962:	50                   	push   %eax
  801963:	6a 1b                	push   $0x1b
  801965:	e8 37 fd ff ff       	call   8016a1 <syscall>
  80196a:	83 c4 18             	add    $0x18,%esp
}
  80196d:	c9                   	leave  
  80196e:	c3                   	ret    

0080196f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80196f:	55                   	push   %ebp
  801970:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	6a 00                	push   $0x0
  801978:	6a 00                	push   $0x0
  80197a:	6a 00                	push   $0x0
  80197c:	6a 05                	push   $0x5
  80197e:	e8 1e fd ff ff       	call   8016a1 <syscall>
  801983:	83 c4 18             	add    $0x18,%esp
}
  801986:	c9                   	leave  
  801987:	c3                   	ret    

00801988 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801988:	55                   	push   %ebp
  801989:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80198b:	6a 00                	push   $0x0
  80198d:	6a 00                	push   $0x0
  80198f:	6a 00                	push   $0x0
  801991:	6a 00                	push   $0x0
  801993:	6a 00                	push   $0x0
  801995:	6a 06                	push   $0x6
  801997:	e8 05 fd ff ff       	call   8016a1 <syscall>
  80199c:	83 c4 18             	add    $0x18,%esp
}
  80199f:	c9                   	leave  
  8019a0:	c3                   	ret    

008019a1 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8019a1:	55                   	push   %ebp
  8019a2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 00                	push   $0x0
  8019aa:	6a 00                	push   $0x0
  8019ac:	6a 00                	push   $0x0
  8019ae:	6a 07                	push   $0x7
  8019b0:	e8 ec fc ff ff       	call   8016a1 <syscall>
  8019b5:	83 c4 18             	add    $0x18,%esp
}
  8019b8:	c9                   	leave  
  8019b9:	c3                   	ret    

008019ba <sys_exit_env>:


void sys_exit_env(void)
{
  8019ba:	55                   	push   %ebp
  8019bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8019bd:	6a 00                	push   $0x0
  8019bf:	6a 00                	push   $0x0
  8019c1:	6a 00                	push   $0x0
  8019c3:	6a 00                	push   $0x0
  8019c5:	6a 00                	push   $0x0
  8019c7:	6a 1c                	push   $0x1c
  8019c9:	e8 d3 fc ff ff       	call   8016a1 <syscall>
  8019ce:	83 c4 18             	add    $0x18,%esp
}
  8019d1:	90                   	nop
  8019d2:	c9                   	leave  
  8019d3:	c3                   	ret    

008019d4 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8019d4:	55                   	push   %ebp
  8019d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8019d7:	6a 00                	push   $0x0
  8019d9:	6a 00                	push   $0x0
  8019db:	ff 75 10             	pushl  0x10(%ebp)
  8019de:	ff 75 0c             	pushl  0xc(%ebp)
  8019e1:	ff 75 08             	pushl  0x8(%ebp)
  8019e4:	6a 13                	push   $0x13
  8019e6:	e8 b6 fc ff ff       	call   8016a1 <syscall>
  8019eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ee:	90                   	nop
}
  8019ef:	c9                   	leave  
  8019f0:	c3                   	ret    

008019f1 <sys_rcr2>:
uint32 sys_rcr2()
{
  8019f1:	55                   	push   %ebp
  8019f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8019f4:	6a 00                	push   $0x0
  8019f6:	6a 00                	push   $0x0
  8019f8:	6a 00                	push   $0x0
  8019fa:	6a 00                	push   $0x0
  8019fc:	6a 00                	push   $0x0
  8019fe:	6a 1e                	push   $0x1e
  801a00:	e8 9c fc ff ff       	call   8016a1 <syscall>
  801a05:	83 c4 18             	add    $0x18,%esp
}
  801a08:	c9                   	leave  
  801a09:	c3                   	ret    

00801a0a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801a0a:	55                   	push   %ebp
  801a0b:	89 e5                	mov    %esp,%ebp
  801a0d:	83 ec 04             	sub    $0x4,%esp
  801a10:	8b 45 08             	mov    0x8(%ebp),%eax
  801a13:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801a16:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801a1a:	6a 00                	push   $0x0
  801a1c:	6a 00                	push   $0x0
  801a1e:	6a 00                	push   $0x0
  801a20:	6a 00                	push   $0x0
  801a22:	50                   	push   %eax
  801a23:	6a 1f                	push   $0x1f
  801a25:	e8 77 fc ff ff       	call   8016a1 <syscall>
  801a2a:	83 c4 18             	add    $0x18,%esp
	return ;
  801a2d:	90                   	nop
}
  801a2e:	c9                   	leave  
  801a2f:	c3                   	ret    

00801a30 <rsttst>:
void rsttst()
{
  801a30:	55                   	push   %ebp
  801a31:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801a33:	6a 00                	push   $0x0
  801a35:	6a 00                	push   $0x0
  801a37:	6a 00                	push   $0x0
  801a39:	6a 00                	push   $0x0
  801a3b:	6a 00                	push   $0x0
  801a3d:	6a 21                	push   $0x21
  801a3f:	e8 5d fc ff ff       	call   8016a1 <syscall>
  801a44:	83 c4 18             	add    $0x18,%esp
	return ;
  801a47:	90                   	nop
}
  801a48:	c9                   	leave  
  801a49:	c3                   	ret    

00801a4a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801a4a:	55                   	push   %ebp
  801a4b:	89 e5                	mov    %esp,%ebp
  801a4d:	83 ec 04             	sub    $0x4,%esp
  801a50:	8b 45 14             	mov    0x14(%ebp),%eax
  801a53:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801a56:	8b 55 18             	mov    0x18(%ebp),%edx
  801a59:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801a5d:	52                   	push   %edx
  801a5e:	50                   	push   %eax
  801a5f:	ff 75 10             	pushl  0x10(%ebp)
  801a62:	ff 75 0c             	pushl  0xc(%ebp)
  801a65:	ff 75 08             	pushl  0x8(%ebp)
  801a68:	6a 20                	push   $0x20
  801a6a:	e8 32 fc ff ff       	call   8016a1 <syscall>
  801a6f:	83 c4 18             	add    $0x18,%esp
	return ;
  801a72:	90                   	nop
}
  801a73:	c9                   	leave  
  801a74:	c3                   	ret    

00801a75 <chktst>:
void chktst(uint32 n)
{
  801a75:	55                   	push   %ebp
  801a76:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801a78:	6a 00                	push   $0x0
  801a7a:	6a 00                	push   $0x0
  801a7c:	6a 00                	push   $0x0
  801a7e:	6a 00                	push   $0x0
  801a80:	ff 75 08             	pushl  0x8(%ebp)
  801a83:	6a 22                	push   $0x22
  801a85:	e8 17 fc ff ff       	call   8016a1 <syscall>
  801a8a:	83 c4 18             	add    $0x18,%esp
	return ;
  801a8d:	90                   	nop
}
  801a8e:	c9                   	leave  
  801a8f:	c3                   	ret    

00801a90 <inctst>:

void inctst()
{
  801a90:	55                   	push   %ebp
  801a91:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801a93:	6a 00                	push   $0x0
  801a95:	6a 00                	push   $0x0
  801a97:	6a 00                	push   $0x0
  801a99:	6a 00                	push   $0x0
  801a9b:	6a 00                	push   $0x0
  801a9d:	6a 23                	push   $0x23
  801a9f:	e8 fd fb ff ff       	call   8016a1 <syscall>
  801aa4:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa7:	90                   	nop
}
  801aa8:	c9                   	leave  
  801aa9:	c3                   	ret    

00801aaa <gettst>:
uint32 gettst()
{
  801aaa:	55                   	push   %ebp
  801aab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801aad:	6a 00                	push   $0x0
  801aaf:	6a 00                	push   $0x0
  801ab1:	6a 00                	push   $0x0
  801ab3:	6a 00                	push   $0x0
  801ab5:	6a 00                	push   $0x0
  801ab7:	6a 24                	push   $0x24
  801ab9:	e8 e3 fb ff ff       	call   8016a1 <syscall>
  801abe:	83 c4 18             	add    $0x18,%esp
}
  801ac1:	c9                   	leave  
  801ac2:	c3                   	ret    

00801ac3 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801ac3:	55                   	push   %ebp
  801ac4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801ac6:	6a 00                	push   $0x0
  801ac8:	6a 00                	push   $0x0
  801aca:	6a 00                	push   $0x0
  801acc:	6a 00                	push   $0x0
  801ace:	6a 00                	push   $0x0
  801ad0:	6a 25                	push   $0x25
  801ad2:	e8 ca fb ff ff       	call   8016a1 <syscall>
  801ad7:	83 c4 18             	add    $0x18,%esp
  801ada:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  801adf:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801ae4:	c9                   	leave  
  801ae5:	c3                   	ret    

00801ae6 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801ae6:	55                   	push   %ebp
  801ae7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801ae9:	8b 45 08             	mov    0x8(%ebp),%eax
  801aec:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801af1:	6a 00                	push   $0x0
  801af3:	6a 00                	push   $0x0
  801af5:	6a 00                	push   $0x0
  801af7:	6a 00                	push   $0x0
  801af9:	ff 75 08             	pushl  0x8(%ebp)
  801afc:	6a 26                	push   $0x26
  801afe:	e8 9e fb ff ff       	call   8016a1 <syscall>
  801b03:	83 c4 18             	add    $0x18,%esp
	return ;
  801b06:	90                   	nop
}
  801b07:	c9                   	leave  
  801b08:	c3                   	ret    

00801b09 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801b09:	55                   	push   %ebp
  801b0a:	89 e5                	mov    %esp,%ebp
  801b0c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801b0d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b10:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b13:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b16:	8b 45 08             	mov    0x8(%ebp),%eax
  801b19:	6a 00                	push   $0x0
  801b1b:	53                   	push   %ebx
  801b1c:	51                   	push   %ecx
  801b1d:	52                   	push   %edx
  801b1e:	50                   	push   %eax
  801b1f:	6a 27                	push   $0x27
  801b21:	e8 7b fb ff ff       	call   8016a1 <syscall>
  801b26:	83 c4 18             	add    $0x18,%esp
}
  801b29:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801b2c:	c9                   	leave  
  801b2d:	c3                   	ret    

00801b2e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801b2e:	55                   	push   %ebp
  801b2f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801b31:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b34:	8b 45 08             	mov    0x8(%ebp),%eax
  801b37:	6a 00                	push   $0x0
  801b39:	6a 00                	push   $0x0
  801b3b:	6a 00                	push   $0x0
  801b3d:	52                   	push   %edx
  801b3e:	50                   	push   %eax
  801b3f:	6a 28                	push   $0x28
  801b41:	e8 5b fb ff ff       	call   8016a1 <syscall>
  801b46:	83 c4 18             	add    $0x18,%esp
}
  801b49:	c9                   	leave  
  801b4a:	c3                   	ret    

00801b4b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801b4b:	55                   	push   %ebp
  801b4c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801b4e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b51:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b54:	8b 45 08             	mov    0x8(%ebp),%eax
  801b57:	6a 00                	push   $0x0
  801b59:	51                   	push   %ecx
  801b5a:	ff 75 10             	pushl  0x10(%ebp)
  801b5d:	52                   	push   %edx
  801b5e:	50                   	push   %eax
  801b5f:	6a 29                	push   $0x29
  801b61:	e8 3b fb ff ff       	call   8016a1 <syscall>
  801b66:	83 c4 18             	add    $0x18,%esp
}
  801b69:	c9                   	leave  
  801b6a:	c3                   	ret    

00801b6b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801b6b:	55                   	push   %ebp
  801b6c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801b6e:	6a 00                	push   $0x0
  801b70:	6a 00                	push   $0x0
  801b72:	ff 75 10             	pushl  0x10(%ebp)
  801b75:	ff 75 0c             	pushl  0xc(%ebp)
  801b78:	ff 75 08             	pushl  0x8(%ebp)
  801b7b:	6a 12                	push   $0x12
  801b7d:	e8 1f fb ff ff       	call   8016a1 <syscall>
  801b82:	83 c4 18             	add    $0x18,%esp
	return ;
  801b85:	90                   	nop
}
  801b86:	c9                   	leave  
  801b87:	c3                   	ret    

00801b88 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801b88:	55                   	push   %ebp
  801b89:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801b8b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b91:	6a 00                	push   $0x0
  801b93:	6a 00                	push   $0x0
  801b95:	6a 00                	push   $0x0
  801b97:	52                   	push   %edx
  801b98:	50                   	push   %eax
  801b99:	6a 2a                	push   $0x2a
  801b9b:	e8 01 fb ff ff       	call   8016a1 <syscall>
  801ba0:	83 c4 18             	add    $0x18,%esp
	return;
  801ba3:	90                   	nop
}
  801ba4:	c9                   	leave  
  801ba5:	c3                   	ret    

00801ba6 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801ba6:	55                   	push   %ebp
  801ba7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801ba9:	6a 00                	push   $0x0
  801bab:	6a 00                	push   $0x0
  801bad:	6a 00                	push   $0x0
  801baf:	6a 00                	push   $0x0
  801bb1:	6a 00                	push   $0x0
  801bb3:	6a 2b                	push   $0x2b
  801bb5:	e8 e7 fa ff ff       	call   8016a1 <syscall>
  801bba:	83 c4 18             	add    $0x18,%esp
}
  801bbd:	c9                   	leave  
  801bbe:	c3                   	ret    

00801bbf <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801bbf:	55                   	push   %ebp
  801bc0:	89 e5                	mov    %esp,%ebp
  801bc2:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801bc5:	83 ec 04             	sub    $0x4,%esp
  801bc8:	68 48 28 80 00       	push   $0x802848
  801bcd:	68 0a 01 00 00       	push   $0x10a
  801bd2:	68 58 28 80 00       	push   $0x802858
  801bd7:	e8 12 e9 ff ff       	call   8004ee <_panic>

00801bdc <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801bdc:	55                   	push   %ebp
  801bdd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801bdf:	6a 00                	push   $0x0
  801be1:	6a 00                	push   $0x0
  801be3:	6a 00                	push   $0x0
  801be5:	ff 75 0c             	pushl  0xc(%ebp)
  801be8:	ff 75 08             	pushl  0x8(%ebp)
  801beb:	6a 33                	push   $0x33
  801bed:	e8 af fa ff ff       	call   8016a1 <syscall>
  801bf2:	83 c4 18             	add    $0x18,%esp
	return;
  801bf5:	90                   	nop
}
  801bf6:	c9                   	leave  
  801bf7:	c3                   	ret    

00801bf8 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801bf8:	55                   	push   %ebp
  801bf9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801bfb:	6a 00                	push   $0x0
  801bfd:	6a 00                	push   $0x0
  801bff:	6a 00                	push   $0x0
  801c01:	ff 75 0c             	pushl  0xc(%ebp)
  801c04:	ff 75 08             	pushl  0x8(%ebp)
  801c07:	6a 34                	push   $0x34
  801c09:	e8 93 fa ff ff       	call   8016a1 <syscall>
  801c0e:	83 c4 18             	add    $0x18,%esp
	return ;
  801c11:	90                   	nop
}
  801c12:	c9                   	leave  
  801c13:	c3                   	ret    

00801c14 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801c14:	55                   	push   %ebp
  801c15:	89 e5                	mov    %esp,%ebp
  801c17:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801c1a:	8b 55 08             	mov    0x8(%ebp),%edx
  801c1d:	89 d0                	mov    %edx,%eax
  801c1f:	c1 e0 02             	shl    $0x2,%eax
  801c22:	01 d0                	add    %edx,%eax
  801c24:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c2b:	01 d0                	add    %edx,%eax
  801c2d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c34:	01 d0                	add    %edx,%eax
  801c36:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c3d:	01 d0                	add    %edx,%eax
  801c3f:	c1 e0 04             	shl    $0x4,%eax
  801c42:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801c45:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c4c:	0f 31                	rdtsc  
  801c4e:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801c51:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c54:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c57:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c5a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c5d:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801c60:	eb 46                	jmp    801ca8 <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801c62:	0f 31                	rdtsc  
  801c64:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801c67:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801c6a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c6d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801c70:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801c73:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801c76:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c7c:	29 c2                	sub    %eax,%edx
  801c7e:	89 d0                	mov    %edx,%eax
  801c80:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801c83:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801c86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c89:	89 d1                	mov    %edx,%ecx
  801c8b:	29 c1                	sub    %eax,%ecx
  801c8d:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801c90:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c93:	39 c2                	cmp    %eax,%edx
  801c95:	0f 97 c0             	seta   %al
  801c98:	0f b6 c0             	movzbl %al,%eax
  801c9b:	29 c1                	sub    %eax,%ecx
  801c9d:	89 c8                	mov    %ecx,%eax
  801c9f:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801ca2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ca5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801ca8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cab:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801cae:	72 b2                	jb     801c62 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801cb0:	90                   	nop
  801cb1:	c9                   	leave  
  801cb2:	c3                   	ret    

00801cb3 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801cb3:	55                   	push   %ebp
  801cb4:	89 e5                	mov    %esp,%ebp
  801cb6:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801cb9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801cc0:	eb 03                	jmp    801cc5 <busy_wait+0x12>
  801cc2:	ff 45 fc             	incl   -0x4(%ebp)
  801cc5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cc8:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ccb:	72 f5                	jb     801cc2 <busy_wait+0xf>
	return i;
  801ccd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801cd0:	c9                   	leave  
  801cd1:	c3                   	ret    
  801cd2:	66 90                	xchg   %ax,%ax

00801cd4 <__udivdi3>:
  801cd4:	55                   	push   %ebp
  801cd5:	57                   	push   %edi
  801cd6:	56                   	push   %esi
  801cd7:	53                   	push   %ebx
  801cd8:	83 ec 1c             	sub    $0x1c,%esp
  801cdb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801cdf:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801ce3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801ce7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801ceb:	89 ca                	mov    %ecx,%edx
  801ced:	89 f8                	mov    %edi,%eax
  801cef:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801cf3:	85 f6                	test   %esi,%esi
  801cf5:	75 2d                	jne    801d24 <__udivdi3+0x50>
  801cf7:	39 cf                	cmp    %ecx,%edi
  801cf9:	77 65                	ja     801d60 <__udivdi3+0x8c>
  801cfb:	89 fd                	mov    %edi,%ebp
  801cfd:	85 ff                	test   %edi,%edi
  801cff:	75 0b                	jne    801d0c <__udivdi3+0x38>
  801d01:	b8 01 00 00 00       	mov    $0x1,%eax
  801d06:	31 d2                	xor    %edx,%edx
  801d08:	f7 f7                	div    %edi
  801d0a:	89 c5                	mov    %eax,%ebp
  801d0c:	31 d2                	xor    %edx,%edx
  801d0e:	89 c8                	mov    %ecx,%eax
  801d10:	f7 f5                	div    %ebp
  801d12:	89 c1                	mov    %eax,%ecx
  801d14:	89 d8                	mov    %ebx,%eax
  801d16:	f7 f5                	div    %ebp
  801d18:	89 cf                	mov    %ecx,%edi
  801d1a:	89 fa                	mov    %edi,%edx
  801d1c:	83 c4 1c             	add    $0x1c,%esp
  801d1f:	5b                   	pop    %ebx
  801d20:	5e                   	pop    %esi
  801d21:	5f                   	pop    %edi
  801d22:	5d                   	pop    %ebp
  801d23:	c3                   	ret    
  801d24:	39 ce                	cmp    %ecx,%esi
  801d26:	77 28                	ja     801d50 <__udivdi3+0x7c>
  801d28:	0f bd fe             	bsr    %esi,%edi
  801d2b:	83 f7 1f             	xor    $0x1f,%edi
  801d2e:	75 40                	jne    801d70 <__udivdi3+0x9c>
  801d30:	39 ce                	cmp    %ecx,%esi
  801d32:	72 0a                	jb     801d3e <__udivdi3+0x6a>
  801d34:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d38:	0f 87 9e 00 00 00    	ja     801ddc <__udivdi3+0x108>
  801d3e:	b8 01 00 00 00       	mov    $0x1,%eax
  801d43:	89 fa                	mov    %edi,%edx
  801d45:	83 c4 1c             	add    $0x1c,%esp
  801d48:	5b                   	pop    %ebx
  801d49:	5e                   	pop    %esi
  801d4a:	5f                   	pop    %edi
  801d4b:	5d                   	pop    %ebp
  801d4c:	c3                   	ret    
  801d4d:	8d 76 00             	lea    0x0(%esi),%esi
  801d50:	31 ff                	xor    %edi,%edi
  801d52:	31 c0                	xor    %eax,%eax
  801d54:	89 fa                	mov    %edi,%edx
  801d56:	83 c4 1c             	add    $0x1c,%esp
  801d59:	5b                   	pop    %ebx
  801d5a:	5e                   	pop    %esi
  801d5b:	5f                   	pop    %edi
  801d5c:	5d                   	pop    %ebp
  801d5d:	c3                   	ret    
  801d5e:	66 90                	xchg   %ax,%ax
  801d60:	89 d8                	mov    %ebx,%eax
  801d62:	f7 f7                	div    %edi
  801d64:	31 ff                	xor    %edi,%edi
  801d66:	89 fa                	mov    %edi,%edx
  801d68:	83 c4 1c             	add    $0x1c,%esp
  801d6b:	5b                   	pop    %ebx
  801d6c:	5e                   	pop    %esi
  801d6d:	5f                   	pop    %edi
  801d6e:	5d                   	pop    %ebp
  801d6f:	c3                   	ret    
  801d70:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d75:	89 eb                	mov    %ebp,%ebx
  801d77:	29 fb                	sub    %edi,%ebx
  801d79:	89 f9                	mov    %edi,%ecx
  801d7b:	d3 e6                	shl    %cl,%esi
  801d7d:	89 c5                	mov    %eax,%ebp
  801d7f:	88 d9                	mov    %bl,%cl
  801d81:	d3 ed                	shr    %cl,%ebp
  801d83:	89 e9                	mov    %ebp,%ecx
  801d85:	09 f1                	or     %esi,%ecx
  801d87:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d8b:	89 f9                	mov    %edi,%ecx
  801d8d:	d3 e0                	shl    %cl,%eax
  801d8f:	89 c5                	mov    %eax,%ebp
  801d91:	89 d6                	mov    %edx,%esi
  801d93:	88 d9                	mov    %bl,%cl
  801d95:	d3 ee                	shr    %cl,%esi
  801d97:	89 f9                	mov    %edi,%ecx
  801d99:	d3 e2                	shl    %cl,%edx
  801d9b:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d9f:	88 d9                	mov    %bl,%cl
  801da1:	d3 e8                	shr    %cl,%eax
  801da3:	09 c2                	or     %eax,%edx
  801da5:	89 d0                	mov    %edx,%eax
  801da7:	89 f2                	mov    %esi,%edx
  801da9:	f7 74 24 0c          	divl   0xc(%esp)
  801dad:	89 d6                	mov    %edx,%esi
  801daf:	89 c3                	mov    %eax,%ebx
  801db1:	f7 e5                	mul    %ebp
  801db3:	39 d6                	cmp    %edx,%esi
  801db5:	72 19                	jb     801dd0 <__udivdi3+0xfc>
  801db7:	74 0b                	je     801dc4 <__udivdi3+0xf0>
  801db9:	89 d8                	mov    %ebx,%eax
  801dbb:	31 ff                	xor    %edi,%edi
  801dbd:	e9 58 ff ff ff       	jmp    801d1a <__udivdi3+0x46>
  801dc2:	66 90                	xchg   %ax,%ax
  801dc4:	8b 54 24 08          	mov    0x8(%esp),%edx
  801dc8:	89 f9                	mov    %edi,%ecx
  801dca:	d3 e2                	shl    %cl,%edx
  801dcc:	39 c2                	cmp    %eax,%edx
  801dce:	73 e9                	jae    801db9 <__udivdi3+0xe5>
  801dd0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801dd3:	31 ff                	xor    %edi,%edi
  801dd5:	e9 40 ff ff ff       	jmp    801d1a <__udivdi3+0x46>
  801dda:	66 90                	xchg   %ax,%ax
  801ddc:	31 c0                	xor    %eax,%eax
  801dde:	e9 37 ff ff ff       	jmp    801d1a <__udivdi3+0x46>
  801de3:	90                   	nop

00801de4 <__umoddi3>:
  801de4:	55                   	push   %ebp
  801de5:	57                   	push   %edi
  801de6:	56                   	push   %esi
  801de7:	53                   	push   %ebx
  801de8:	83 ec 1c             	sub    $0x1c,%esp
  801deb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801def:	8b 74 24 34          	mov    0x34(%esp),%esi
  801df3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801df7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801dfb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801dff:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e03:	89 f3                	mov    %esi,%ebx
  801e05:	89 fa                	mov    %edi,%edx
  801e07:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e0b:	89 34 24             	mov    %esi,(%esp)
  801e0e:	85 c0                	test   %eax,%eax
  801e10:	75 1a                	jne    801e2c <__umoddi3+0x48>
  801e12:	39 f7                	cmp    %esi,%edi
  801e14:	0f 86 a2 00 00 00    	jbe    801ebc <__umoddi3+0xd8>
  801e1a:	89 c8                	mov    %ecx,%eax
  801e1c:	89 f2                	mov    %esi,%edx
  801e1e:	f7 f7                	div    %edi
  801e20:	89 d0                	mov    %edx,%eax
  801e22:	31 d2                	xor    %edx,%edx
  801e24:	83 c4 1c             	add    $0x1c,%esp
  801e27:	5b                   	pop    %ebx
  801e28:	5e                   	pop    %esi
  801e29:	5f                   	pop    %edi
  801e2a:	5d                   	pop    %ebp
  801e2b:	c3                   	ret    
  801e2c:	39 f0                	cmp    %esi,%eax
  801e2e:	0f 87 ac 00 00 00    	ja     801ee0 <__umoddi3+0xfc>
  801e34:	0f bd e8             	bsr    %eax,%ebp
  801e37:	83 f5 1f             	xor    $0x1f,%ebp
  801e3a:	0f 84 ac 00 00 00    	je     801eec <__umoddi3+0x108>
  801e40:	bf 20 00 00 00       	mov    $0x20,%edi
  801e45:	29 ef                	sub    %ebp,%edi
  801e47:	89 fe                	mov    %edi,%esi
  801e49:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e4d:	89 e9                	mov    %ebp,%ecx
  801e4f:	d3 e0                	shl    %cl,%eax
  801e51:	89 d7                	mov    %edx,%edi
  801e53:	89 f1                	mov    %esi,%ecx
  801e55:	d3 ef                	shr    %cl,%edi
  801e57:	09 c7                	or     %eax,%edi
  801e59:	89 e9                	mov    %ebp,%ecx
  801e5b:	d3 e2                	shl    %cl,%edx
  801e5d:	89 14 24             	mov    %edx,(%esp)
  801e60:	89 d8                	mov    %ebx,%eax
  801e62:	d3 e0                	shl    %cl,%eax
  801e64:	89 c2                	mov    %eax,%edx
  801e66:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e6a:	d3 e0                	shl    %cl,%eax
  801e6c:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e70:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e74:	89 f1                	mov    %esi,%ecx
  801e76:	d3 e8                	shr    %cl,%eax
  801e78:	09 d0                	or     %edx,%eax
  801e7a:	d3 eb                	shr    %cl,%ebx
  801e7c:	89 da                	mov    %ebx,%edx
  801e7e:	f7 f7                	div    %edi
  801e80:	89 d3                	mov    %edx,%ebx
  801e82:	f7 24 24             	mull   (%esp)
  801e85:	89 c6                	mov    %eax,%esi
  801e87:	89 d1                	mov    %edx,%ecx
  801e89:	39 d3                	cmp    %edx,%ebx
  801e8b:	0f 82 87 00 00 00    	jb     801f18 <__umoddi3+0x134>
  801e91:	0f 84 91 00 00 00    	je     801f28 <__umoddi3+0x144>
  801e97:	8b 54 24 04          	mov    0x4(%esp),%edx
  801e9b:	29 f2                	sub    %esi,%edx
  801e9d:	19 cb                	sbb    %ecx,%ebx
  801e9f:	89 d8                	mov    %ebx,%eax
  801ea1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ea5:	d3 e0                	shl    %cl,%eax
  801ea7:	89 e9                	mov    %ebp,%ecx
  801ea9:	d3 ea                	shr    %cl,%edx
  801eab:	09 d0                	or     %edx,%eax
  801ead:	89 e9                	mov    %ebp,%ecx
  801eaf:	d3 eb                	shr    %cl,%ebx
  801eb1:	89 da                	mov    %ebx,%edx
  801eb3:	83 c4 1c             	add    $0x1c,%esp
  801eb6:	5b                   	pop    %ebx
  801eb7:	5e                   	pop    %esi
  801eb8:	5f                   	pop    %edi
  801eb9:	5d                   	pop    %ebp
  801eba:	c3                   	ret    
  801ebb:	90                   	nop
  801ebc:	89 fd                	mov    %edi,%ebp
  801ebe:	85 ff                	test   %edi,%edi
  801ec0:	75 0b                	jne    801ecd <__umoddi3+0xe9>
  801ec2:	b8 01 00 00 00       	mov    $0x1,%eax
  801ec7:	31 d2                	xor    %edx,%edx
  801ec9:	f7 f7                	div    %edi
  801ecb:	89 c5                	mov    %eax,%ebp
  801ecd:	89 f0                	mov    %esi,%eax
  801ecf:	31 d2                	xor    %edx,%edx
  801ed1:	f7 f5                	div    %ebp
  801ed3:	89 c8                	mov    %ecx,%eax
  801ed5:	f7 f5                	div    %ebp
  801ed7:	89 d0                	mov    %edx,%eax
  801ed9:	e9 44 ff ff ff       	jmp    801e22 <__umoddi3+0x3e>
  801ede:	66 90                	xchg   %ax,%ax
  801ee0:	89 c8                	mov    %ecx,%eax
  801ee2:	89 f2                	mov    %esi,%edx
  801ee4:	83 c4 1c             	add    $0x1c,%esp
  801ee7:	5b                   	pop    %ebx
  801ee8:	5e                   	pop    %esi
  801ee9:	5f                   	pop    %edi
  801eea:	5d                   	pop    %ebp
  801eeb:	c3                   	ret    
  801eec:	3b 04 24             	cmp    (%esp),%eax
  801eef:	72 06                	jb     801ef7 <__umoddi3+0x113>
  801ef1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801ef5:	77 0f                	ja     801f06 <__umoddi3+0x122>
  801ef7:	89 f2                	mov    %esi,%edx
  801ef9:	29 f9                	sub    %edi,%ecx
  801efb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801eff:	89 14 24             	mov    %edx,(%esp)
  801f02:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f06:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f0a:	8b 14 24             	mov    (%esp),%edx
  801f0d:	83 c4 1c             	add    $0x1c,%esp
  801f10:	5b                   	pop    %ebx
  801f11:	5e                   	pop    %esi
  801f12:	5f                   	pop    %edi
  801f13:	5d                   	pop    %ebp
  801f14:	c3                   	ret    
  801f15:	8d 76 00             	lea    0x0(%esi),%esi
  801f18:	2b 04 24             	sub    (%esp),%eax
  801f1b:	19 fa                	sbb    %edi,%edx
  801f1d:	89 d1                	mov    %edx,%ecx
  801f1f:	89 c6                	mov    %eax,%esi
  801f21:	e9 71 ff ff ff       	jmp    801e97 <__umoddi3+0xb3>
  801f26:	66 90                	xchg   %ax,%ax
  801f28:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f2c:	72 ea                	jb     801f18 <__umoddi3+0x134>
  801f2e:	89 d9                	mov    %ebx,%ecx
  801f30:	e9 62 ff ff ff       	jmp    801e97 <__umoddi3+0xb3>
