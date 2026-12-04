
obj/user/fos_input:     file format elf32-i386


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
  800031:	e8 a5 00 00 00       	call   8000db <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void
_main(void)
{	
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 04 00 00    	sub    $0x418,%esp
	int i1=0;
  800041:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int i2=0;
  800048:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	char buff1[512];
	char buff2[512];


	atomic_readline("Please enter first number :", buff1);
  80004f:	83 ec 08             	sub    $0x8,%esp
  800052:	8d 85 f0 fd ff ff    	lea    -0x210(%ebp),%eax
  800058:	50                   	push   %eax
  800059:	68 00 20 80 00       	push   $0x802000
  80005e:	e8 ad 0b 00 00       	call   800c10 <atomic_readline>
  800063:	83 c4 10             	add    $0x10,%esp
	i1 = strtol(buff1, NULL, 10);
  800066:	83 ec 04             	sub    $0x4,%esp
  800069:	6a 0a                	push   $0xa
  80006b:	6a 00                	push   $0x0
  80006d:	8d 85 f0 fd ff ff    	lea    -0x210(%ebp),%eax
  800073:	50                   	push   %eax
  800074:	e8 af 10 00 00       	call   801128 <strtol>
  800079:	83 c4 10             	add    $0x10,%esp
  80007c:	89 45 f4             	mov    %eax,-0xc(%ebp)

	//sleep
	env_sleep(2800);
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	68 f0 0a 00 00       	push   $0xaf0
  800087:	e8 0c 1a 00 00       	call   801a98 <env_sleep>
  80008c:	83 c4 10             	add    $0x10,%esp

	atomic_readline("Please enter second number :", buff2);
  80008f:	83 ec 08             	sub    $0x8,%esp
  800092:	8d 85 f0 fb ff ff    	lea    -0x410(%ebp),%eax
  800098:	50                   	push   %eax
  800099:	68 1c 20 80 00       	push   $0x80201c
  80009e:	e8 6d 0b 00 00       	call   800c10 <atomic_readline>
  8000a3:	83 c4 10             	add    $0x10,%esp
	
	i2 = strtol(buff2, NULL, 10);
  8000a6:	83 ec 04             	sub    $0x4,%esp
  8000a9:	6a 0a                	push   $0xa
  8000ab:	6a 00                	push   $0x0
  8000ad:	8d 85 f0 fb ff ff    	lea    -0x410(%ebp),%eax
  8000b3:	50                   	push   %eax
  8000b4:	e8 6f 10 00 00       	call   801128 <strtol>
  8000b9:	83 c4 10             	add    $0x10,%esp
  8000bc:	89 45 f0             	mov    %eax,-0x10(%ebp)

	atomic_cprintf("number 1 + number 2 = %d\n",i1+i2);
  8000bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000c5:	01 d0                	add    %edx,%eax
  8000c7:	83 ec 08             	sub    $0x8,%esp
  8000ca:	50                   	push   %eax
  8000cb:	68 39 20 80 00       	push   $0x802039
  8000d0:	e8 d5 03 00 00       	call   8004aa <atomic_cprintf>
  8000d5:	83 c4 10             	add    $0x10,%esp
	return;	
  8000d8:	90                   	nop
}
  8000d9:	c9                   	leave  
  8000da:	c3                   	ret    

008000db <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000db:	55                   	push   %ebp
  8000dc:	89 e5                	mov    %esp,%ebp
  8000de:	57                   	push   %edi
  8000df:	56                   	push   %esi
  8000e0:	53                   	push   %ebx
  8000e1:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000e7:	e8 20 17 00 00       	call   80180c <sys_getenvindex>
  8000ec:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000ef:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000f2:	89 d0                	mov    %edx,%eax
  8000f4:	c1 e0 03             	shl    $0x3,%eax
  8000f7:	01 d0                	add    %edx,%eax
  8000f9:	c1 e0 05             	shl    $0x5,%eax
  8000fc:	01 d0                	add    %edx,%eax
  8000fe:	c1 e0 04             	shl    $0x4,%eax
  800101:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800106:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80010b:	a1 20 30 80 00       	mov    0x803020,%eax
  800110:	8a 40 18             	mov    0x18(%eax),%al
  800113:	84 c0                	test   %al,%al
  800115:	74 0d                	je     800124 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800117:	a1 20 30 80 00       	mov    0x803020,%eax
  80011c:	83 c0 18             	add    $0x18,%eax
  80011f:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800124:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800128:	7e 0a                	jle    800134 <libmain+0x59>
		binaryname = argv[0];
  80012a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80012d:	8b 00                	mov    (%eax),%eax
  80012f:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800134:	83 ec 08             	sub    $0x8,%esp
  800137:	ff 75 0c             	pushl  0xc(%ebp)
  80013a:	ff 75 08             	pushl  0x8(%ebp)
  80013d:	e8 f6 fe ff ff       	call   800038 <_main>
  800142:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800145:	a1 00 30 80 00       	mov    0x803000,%eax
  80014a:	85 c0                	test   %eax,%eax
  80014c:	0f 84 d4 01 00 00    	je     800326 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800152:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800158:	bb cf 21 80 00       	mov    $0x8021cf,%ebx
  80015d:	ba 0e 00 00 00       	mov    $0xe,%edx
  800162:	89 c7                	mov    %eax,%edi
  800164:	89 de                	mov    %ebx,%esi
  800166:	89 d1                	mov    %edx,%ecx
  800168:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80016a:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800170:	b9 56 00 00 00       	mov    $0x56,%ecx
  800175:	b0 00                	mov    $0x0,%al
  800177:	89 d7                	mov    %edx,%edi
  800179:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80017b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800182:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800185:	83 ec 08             	sub    $0x8,%esp
  800188:	50                   	push   %eax
  800189:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80018f:	50                   	push   %eax
  800190:	e8 77 18 00 00       	call   801a0c <sys_utilities>
  800195:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800198:	e8 f7 13 00 00       	call   801594 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80019d:	83 ec 0c             	sub    $0xc,%esp
  8001a0:	68 6c 20 80 00       	push   $0x80206c
  8001a5:	e8 8e 02 00 00       	call   800438 <cprintf>
  8001aa:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001ad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001b0:	85 c0                	test   %eax,%eax
  8001b2:	74 58                	je     80020c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001b4:	e8 71 18 00 00       	call   801a2a <sys_get_optimal_num_faults>
  8001b9:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001bc:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001c2:	bb 33 22 80 00       	mov    $0x802233,%ebx
  8001c7:	ba 11 00 00 00       	mov    $0x11,%edx
  8001cc:	89 c7                	mov    %eax,%edi
  8001ce:	89 de                	mov    %ebx,%esi
  8001d0:	89 d1                	mov    %edx,%ecx
  8001d2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001d4:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001d7:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001dc:	b0 00                	mov    $0x0,%al
  8001de:	89 d7                	mov    %edx,%edi
  8001e0:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001e2:	83 ec 08             	sub    $0x8,%esp
  8001e5:	ff 75 dc             	pushl  -0x24(%ebp)
  8001e8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001ee:	50                   	push   %eax
  8001ef:	e8 18 18 00 00       	call   801a0c <sys_utilities>
  8001f4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001f7:	83 ec 08             	sub    $0x8,%esp
  8001fa:	ff 75 dc             	pushl  -0x24(%ebp)
  8001fd:	68 94 20 80 00       	push   $0x802094
  800202:	e8 31 02 00 00       	call   800438 <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
  80020a:	eb 59                	jmp    800265 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80020c:	a1 20 30 80 00       	mov    0x803020,%eax
  800211:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  800217:	a1 20 30 80 00       	mov    0x803020,%eax
  80021c:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  800222:	83 ec 04             	sub    $0x4,%esp
  800225:	52                   	push   %edx
  800226:	50                   	push   %eax
  800227:	68 b8 20 80 00       	push   $0x8020b8
  80022c:	e8 07 02 00 00       	call   800438 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800234:	a1 20 30 80 00       	mov    0x803020,%eax
  800239:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  80023f:	a1 20 30 80 00       	mov    0x803020,%eax
  800244:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  80024a:	a1 20 30 80 00       	mov    0x803020,%eax
  80024f:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  800255:	51                   	push   %ecx
  800256:	52                   	push   %edx
  800257:	50                   	push   %eax
  800258:	68 e4 20 80 00       	push   $0x8020e4
  80025d:	e8 d6 01 00 00       	call   800438 <cprintf>
  800262:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800265:	a1 20 30 80 00       	mov    0x803020,%eax
  80026a:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800270:	83 ec 08             	sub    $0x8,%esp
  800273:	50                   	push   %eax
  800274:	68 41 21 80 00       	push   $0x802141
  800279:	e8 ba 01 00 00       	call   800438 <cprintf>
  80027e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800281:	83 ec 0c             	sub    $0xc,%esp
  800284:	68 5a 21 80 00       	push   $0x80215a
  800289:	e8 aa 01 00 00       	call   800438 <cprintf>
  80028e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800291:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800298:	eb 29                	jmp    8002c3 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80029a:	a1 20 30 80 00       	mov    0x803020,%eax
  80029f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002a2:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002a8:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8002ac:	83 ec 04             	sub    $0x4,%esp
  8002af:	50                   	push   %eax
  8002b0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002b3:	68 76 21 80 00       	push   $0x802176
  8002b8:	e8 7b 01 00 00       	call   800438 <cprintf>
  8002bd:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002c0:	ff 45 e4             	incl   -0x1c(%ebp)
  8002c3:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002c7:	7e d1                	jle    80029a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002c9:	83 ec 0c             	sub    $0xc,%esp
  8002cc:	68 85 21 80 00       	push   $0x802185
  8002d1:	e8 62 01 00 00       	call   800438 <cprintf>
  8002d6:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002d9:	a1 20 30 80 00       	mov    0x803020,%eax
  8002de:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002e4:	83 ec 08             	sub    $0x8,%esp
  8002e7:	50                   	push   %eax
  8002e8:	68 8c 21 80 00       	push   $0x80218c
  8002ed:	e8 46 01 00 00       	call   800438 <cprintf>
  8002f2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002f5:	a1 20 30 80 00       	mov    0x803020,%eax
  8002fa:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800300:	83 ec 08             	sub    $0x8,%esp
  800303:	50                   	push   %eax
  800304:	68 ac 21 80 00       	push   $0x8021ac
  800309:	e8 2a 01 00 00       	call   800438 <cprintf>
  80030e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800311:	83 ec 0c             	sub    $0xc,%esp
  800314:	68 6c 20 80 00       	push   $0x80206c
  800319:	e8 1a 01 00 00       	call   800438 <cprintf>
  80031e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800321:	e8 88 12 00 00       	call   8015ae <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800326:	e8 1f 00 00 00       	call   80034a <exit>
}
  80032b:	90                   	nop
  80032c:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80032f:	5b                   	pop    %ebx
  800330:	5e                   	pop    %esi
  800331:	5f                   	pop    %edi
  800332:	5d                   	pop    %ebp
  800333:	c3                   	ret    

00800334 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800334:	55                   	push   %ebp
  800335:	89 e5                	mov    %esp,%ebp
  800337:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80033a:	83 ec 0c             	sub    $0xc,%esp
  80033d:	6a 00                	push   $0x0
  80033f:	e8 94 14 00 00       	call   8017d8 <sys_destroy_env>
  800344:	83 c4 10             	add    $0x10,%esp
}
  800347:	90                   	nop
  800348:	c9                   	leave  
  800349:	c3                   	ret    

0080034a <exit>:

void
exit(void)
{
  80034a:	55                   	push   %ebp
  80034b:	89 e5                	mov    %esp,%ebp
  80034d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800350:	e8 e9 14 00 00       	call   80183e <sys_exit_env>
}
  800355:	90                   	nop
  800356:	c9                   	leave  
  800357:	c3                   	ret    

00800358 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800358:	55                   	push   %ebp
  800359:	89 e5                	mov    %esp,%ebp
  80035b:	53                   	push   %ebx
  80035c:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80035f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800362:	8b 00                	mov    (%eax),%eax
  800364:	8d 48 01             	lea    0x1(%eax),%ecx
  800367:	8b 55 0c             	mov    0xc(%ebp),%edx
  80036a:	89 0a                	mov    %ecx,(%edx)
  80036c:	8b 55 08             	mov    0x8(%ebp),%edx
  80036f:	88 d1                	mov    %dl,%cl
  800371:	8b 55 0c             	mov    0xc(%ebp),%edx
  800374:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800378:	8b 45 0c             	mov    0xc(%ebp),%eax
  80037b:	8b 00                	mov    (%eax),%eax
  80037d:	3d ff 00 00 00       	cmp    $0xff,%eax
  800382:	75 30                	jne    8003b4 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800384:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80038a:	a0 40 30 80 00       	mov    0x803040,%al
  80038f:	0f b6 c0             	movzbl %al,%eax
  800392:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800395:	8b 09                	mov    (%ecx),%ecx
  800397:	89 cb                	mov    %ecx,%ebx
  800399:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80039c:	83 c1 08             	add    $0x8,%ecx
  80039f:	52                   	push   %edx
  8003a0:	50                   	push   %eax
  8003a1:	53                   	push   %ebx
  8003a2:	51                   	push   %ecx
  8003a3:	e8 a8 11 00 00       	call   801550 <sys_cputs>
  8003a8:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8003ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ae:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b7:	8b 40 04             	mov    0x4(%eax),%eax
  8003ba:	8d 50 01             	lea    0x1(%eax),%edx
  8003bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c0:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003c3:	90                   	nop
  8003c4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003c7:	c9                   	leave  
  8003c8:	c3                   	ret    

008003c9 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003c9:	55                   	push   %ebp
  8003ca:	89 e5                	mov    %esp,%ebp
  8003cc:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003d2:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003d9:	00 00 00 
	b.cnt = 0;
  8003dc:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003e3:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003e6:	ff 75 0c             	pushl  0xc(%ebp)
  8003e9:	ff 75 08             	pushl  0x8(%ebp)
  8003ec:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003f2:	50                   	push   %eax
  8003f3:	68 58 03 80 00       	push   $0x800358
  8003f8:	e8 5a 02 00 00       	call   800657 <vprintfmt>
  8003fd:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800400:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800406:	a0 40 30 80 00       	mov    0x803040,%al
  80040b:	0f b6 c0             	movzbl %al,%eax
  80040e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800414:	52                   	push   %edx
  800415:	50                   	push   %eax
  800416:	51                   	push   %ecx
  800417:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80041d:	83 c0 08             	add    $0x8,%eax
  800420:	50                   	push   %eax
  800421:	e8 2a 11 00 00       	call   801550 <sys_cputs>
  800426:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800429:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800430:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800436:	c9                   	leave  
  800437:	c3                   	ret    

00800438 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800438:	55                   	push   %ebp
  800439:	89 e5                	mov    %esp,%ebp
  80043b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80043e:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800445:	8d 45 0c             	lea    0xc(%ebp),%eax
  800448:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80044b:	8b 45 08             	mov    0x8(%ebp),%eax
  80044e:	83 ec 08             	sub    $0x8,%esp
  800451:	ff 75 f4             	pushl  -0xc(%ebp)
  800454:	50                   	push   %eax
  800455:	e8 6f ff ff ff       	call   8003c9 <vcprintf>
  80045a:	83 c4 10             	add    $0x10,%esp
  80045d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800460:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800463:	c9                   	leave  
  800464:	c3                   	ret    

00800465 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800465:	55                   	push   %ebp
  800466:	89 e5                	mov    %esp,%ebp
  800468:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80046b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800472:	8b 45 08             	mov    0x8(%ebp),%eax
  800475:	c1 e0 08             	shl    $0x8,%eax
  800478:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80047d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800480:	83 c0 04             	add    $0x4,%eax
  800483:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800486:	8b 45 0c             	mov    0xc(%ebp),%eax
  800489:	83 ec 08             	sub    $0x8,%esp
  80048c:	ff 75 f4             	pushl  -0xc(%ebp)
  80048f:	50                   	push   %eax
  800490:	e8 34 ff ff ff       	call   8003c9 <vcprintf>
  800495:	83 c4 10             	add    $0x10,%esp
  800498:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80049b:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  8004a2:	07 00 00 

	return cnt;
  8004a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004a8:	c9                   	leave  
  8004a9:	c3                   	ret    

008004aa <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8004aa:	55                   	push   %ebp
  8004ab:	89 e5                	mov    %esp,%ebp
  8004ad:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004b0:	e8 df 10 00 00       	call   801594 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004b5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8004be:	83 ec 08             	sub    $0x8,%esp
  8004c1:	ff 75 f4             	pushl  -0xc(%ebp)
  8004c4:	50                   	push   %eax
  8004c5:	e8 ff fe ff ff       	call   8003c9 <vcprintf>
  8004ca:	83 c4 10             	add    $0x10,%esp
  8004cd:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004d0:	e8 d9 10 00 00       	call   8015ae <sys_unlock_cons>
	return cnt;
  8004d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004d8:	c9                   	leave  
  8004d9:	c3                   	ret    

008004da <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004da:	55                   	push   %ebp
  8004db:	89 e5                	mov    %esp,%ebp
  8004dd:	53                   	push   %ebx
  8004de:	83 ec 14             	sub    $0x14,%esp
  8004e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8004e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8004ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004ed:	8b 45 18             	mov    0x18(%ebp),%eax
  8004f0:	ba 00 00 00 00       	mov    $0x0,%edx
  8004f5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004f8:	77 55                	ja     80054f <printnum+0x75>
  8004fa:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004fd:	72 05                	jb     800504 <printnum+0x2a>
  8004ff:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800502:	77 4b                	ja     80054f <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800504:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800507:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80050a:	8b 45 18             	mov    0x18(%ebp),%eax
  80050d:	ba 00 00 00 00       	mov    $0x0,%edx
  800512:	52                   	push   %edx
  800513:	50                   	push   %eax
  800514:	ff 75 f4             	pushl  -0xc(%ebp)
  800517:	ff 75 f0             	pushl  -0x10(%ebp)
  80051a:	e8 69 18 00 00       	call   801d88 <__udivdi3>
  80051f:	83 c4 10             	add    $0x10,%esp
  800522:	83 ec 04             	sub    $0x4,%esp
  800525:	ff 75 20             	pushl  0x20(%ebp)
  800528:	53                   	push   %ebx
  800529:	ff 75 18             	pushl  0x18(%ebp)
  80052c:	52                   	push   %edx
  80052d:	50                   	push   %eax
  80052e:	ff 75 0c             	pushl  0xc(%ebp)
  800531:	ff 75 08             	pushl  0x8(%ebp)
  800534:	e8 a1 ff ff ff       	call   8004da <printnum>
  800539:	83 c4 20             	add    $0x20,%esp
  80053c:	eb 1a                	jmp    800558 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80053e:	83 ec 08             	sub    $0x8,%esp
  800541:	ff 75 0c             	pushl  0xc(%ebp)
  800544:	ff 75 20             	pushl  0x20(%ebp)
  800547:	8b 45 08             	mov    0x8(%ebp),%eax
  80054a:	ff d0                	call   *%eax
  80054c:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80054f:	ff 4d 1c             	decl   0x1c(%ebp)
  800552:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800556:	7f e6                	jg     80053e <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800558:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80055b:	bb 00 00 00 00       	mov    $0x0,%ebx
  800560:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800563:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800566:	53                   	push   %ebx
  800567:	51                   	push   %ecx
  800568:	52                   	push   %edx
  800569:	50                   	push   %eax
  80056a:	e8 29 19 00 00       	call   801e98 <__umoddi3>
  80056f:	83 c4 10             	add    $0x10,%esp
  800572:	05 b4 24 80 00       	add    $0x8024b4,%eax
  800577:	8a 00                	mov    (%eax),%al
  800579:	0f be c0             	movsbl %al,%eax
  80057c:	83 ec 08             	sub    $0x8,%esp
  80057f:	ff 75 0c             	pushl  0xc(%ebp)
  800582:	50                   	push   %eax
  800583:	8b 45 08             	mov    0x8(%ebp),%eax
  800586:	ff d0                	call   *%eax
  800588:	83 c4 10             	add    $0x10,%esp
}
  80058b:	90                   	nop
  80058c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80058f:	c9                   	leave  
  800590:	c3                   	ret    

00800591 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800591:	55                   	push   %ebp
  800592:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800594:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800598:	7e 1c                	jle    8005b6 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80059a:	8b 45 08             	mov    0x8(%ebp),%eax
  80059d:	8b 00                	mov    (%eax),%eax
  80059f:	8d 50 08             	lea    0x8(%eax),%edx
  8005a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a5:	89 10                	mov    %edx,(%eax)
  8005a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005aa:	8b 00                	mov    (%eax),%eax
  8005ac:	83 e8 08             	sub    $0x8,%eax
  8005af:	8b 50 04             	mov    0x4(%eax),%edx
  8005b2:	8b 00                	mov    (%eax),%eax
  8005b4:	eb 40                	jmp    8005f6 <getuint+0x65>
	else if (lflag)
  8005b6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005ba:	74 1e                	je     8005da <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bf:	8b 00                	mov    (%eax),%eax
  8005c1:	8d 50 04             	lea    0x4(%eax),%edx
  8005c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c7:	89 10                	mov    %edx,(%eax)
  8005c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cc:	8b 00                	mov    (%eax),%eax
  8005ce:	83 e8 04             	sub    $0x4,%eax
  8005d1:	8b 00                	mov    (%eax),%eax
  8005d3:	ba 00 00 00 00       	mov    $0x0,%edx
  8005d8:	eb 1c                	jmp    8005f6 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005da:	8b 45 08             	mov    0x8(%ebp),%eax
  8005dd:	8b 00                	mov    (%eax),%eax
  8005df:	8d 50 04             	lea    0x4(%eax),%edx
  8005e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e5:	89 10                	mov    %edx,(%eax)
  8005e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ea:	8b 00                	mov    (%eax),%eax
  8005ec:	83 e8 04             	sub    $0x4,%eax
  8005ef:	8b 00                	mov    (%eax),%eax
  8005f1:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005f6:	5d                   	pop    %ebp
  8005f7:	c3                   	ret    

008005f8 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005f8:	55                   	push   %ebp
  8005f9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005fb:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005ff:	7e 1c                	jle    80061d <getint+0x25>
		return va_arg(*ap, long long);
  800601:	8b 45 08             	mov    0x8(%ebp),%eax
  800604:	8b 00                	mov    (%eax),%eax
  800606:	8d 50 08             	lea    0x8(%eax),%edx
  800609:	8b 45 08             	mov    0x8(%ebp),%eax
  80060c:	89 10                	mov    %edx,(%eax)
  80060e:	8b 45 08             	mov    0x8(%ebp),%eax
  800611:	8b 00                	mov    (%eax),%eax
  800613:	83 e8 08             	sub    $0x8,%eax
  800616:	8b 50 04             	mov    0x4(%eax),%edx
  800619:	8b 00                	mov    (%eax),%eax
  80061b:	eb 38                	jmp    800655 <getint+0x5d>
	else if (lflag)
  80061d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800621:	74 1a                	je     80063d <getint+0x45>
		return va_arg(*ap, long);
  800623:	8b 45 08             	mov    0x8(%ebp),%eax
  800626:	8b 00                	mov    (%eax),%eax
  800628:	8d 50 04             	lea    0x4(%eax),%edx
  80062b:	8b 45 08             	mov    0x8(%ebp),%eax
  80062e:	89 10                	mov    %edx,(%eax)
  800630:	8b 45 08             	mov    0x8(%ebp),%eax
  800633:	8b 00                	mov    (%eax),%eax
  800635:	83 e8 04             	sub    $0x4,%eax
  800638:	8b 00                	mov    (%eax),%eax
  80063a:	99                   	cltd   
  80063b:	eb 18                	jmp    800655 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80063d:	8b 45 08             	mov    0x8(%ebp),%eax
  800640:	8b 00                	mov    (%eax),%eax
  800642:	8d 50 04             	lea    0x4(%eax),%edx
  800645:	8b 45 08             	mov    0x8(%ebp),%eax
  800648:	89 10                	mov    %edx,(%eax)
  80064a:	8b 45 08             	mov    0x8(%ebp),%eax
  80064d:	8b 00                	mov    (%eax),%eax
  80064f:	83 e8 04             	sub    $0x4,%eax
  800652:	8b 00                	mov    (%eax),%eax
  800654:	99                   	cltd   
}
  800655:	5d                   	pop    %ebp
  800656:	c3                   	ret    

00800657 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800657:	55                   	push   %ebp
  800658:	89 e5                	mov    %esp,%ebp
  80065a:	56                   	push   %esi
  80065b:	53                   	push   %ebx
  80065c:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80065f:	eb 17                	jmp    800678 <vprintfmt+0x21>
			if (ch == '\0')
  800661:	85 db                	test   %ebx,%ebx
  800663:	0f 84 c1 03 00 00    	je     800a2a <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800669:	83 ec 08             	sub    $0x8,%esp
  80066c:	ff 75 0c             	pushl  0xc(%ebp)
  80066f:	53                   	push   %ebx
  800670:	8b 45 08             	mov    0x8(%ebp),%eax
  800673:	ff d0                	call   *%eax
  800675:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800678:	8b 45 10             	mov    0x10(%ebp),%eax
  80067b:	8d 50 01             	lea    0x1(%eax),%edx
  80067e:	89 55 10             	mov    %edx,0x10(%ebp)
  800681:	8a 00                	mov    (%eax),%al
  800683:	0f b6 d8             	movzbl %al,%ebx
  800686:	83 fb 25             	cmp    $0x25,%ebx
  800689:	75 d6                	jne    800661 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80068b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80068f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800696:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80069d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8006a4:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8006ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ae:	8d 50 01             	lea    0x1(%eax),%edx
  8006b1:	89 55 10             	mov    %edx,0x10(%ebp)
  8006b4:	8a 00                	mov    (%eax),%al
  8006b6:	0f b6 d8             	movzbl %al,%ebx
  8006b9:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006bc:	83 f8 5b             	cmp    $0x5b,%eax
  8006bf:	0f 87 3d 03 00 00    	ja     800a02 <vprintfmt+0x3ab>
  8006c5:	8b 04 85 d8 24 80 00 	mov    0x8024d8(,%eax,4),%eax
  8006cc:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006ce:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006d2:	eb d7                	jmp    8006ab <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006d4:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006d8:	eb d1                	jmp    8006ab <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006da:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006e1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006e4:	89 d0                	mov    %edx,%eax
  8006e6:	c1 e0 02             	shl    $0x2,%eax
  8006e9:	01 d0                	add    %edx,%eax
  8006eb:	01 c0                	add    %eax,%eax
  8006ed:	01 d8                	add    %ebx,%eax
  8006ef:	83 e8 30             	sub    $0x30,%eax
  8006f2:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8006f8:	8a 00                	mov    (%eax),%al
  8006fa:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006fd:	83 fb 2f             	cmp    $0x2f,%ebx
  800700:	7e 3e                	jle    800740 <vprintfmt+0xe9>
  800702:	83 fb 39             	cmp    $0x39,%ebx
  800705:	7f 39                	jg     800740 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800707:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80070a:	eb d5                	jmp    8006e1 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80070c:	8b 45 14             	mov    0x14(%ebp),%eax
  80070f:	83 c0 04             	add    $0x4,%eax
  800712:	89 45 14             	mov    %eax,0x14(%ebp)
  800715:	8b 45 14             	mov    0x14(%ebp),%eax
  800718:	83 e8 04             	sub    $0x4,%eax
  80071b:	8b 00                	mov    (%eax),%eax
  80071d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800720:	eb 1f                	jmp    800741 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800722:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800726:	79 83                	jns    8006ab <vprintfmt+0x54>
				width = 0;
  800728:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80072f:	e9 77 ff ff ff       	jmp    8006ab <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800734:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80073b:	e9 6b ff ff ff       	jmp    8006ab <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800740:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800741:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800745:	0f 89 60 ff ff ff    	jns    8006ab <vprintfmt+0x54>
				width = precision, precision = -1;
  80074b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80074e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800751:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800758:	e9 4e ff ff ff       	jmp    8006ab <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80075d:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800760:	e9 46 ff ff ff       	jmp    8006ab <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800765:	8b 45 14             	mov    0x14(%ebp),%eax
  800768:	83 c0 04             	add    $0x4,%eax
  80076b:	89 45 14             	mov    %eax,0x14(%ebp)
  80076e:	8b 45 14             	mov    0x14(%ebp),%eax
  800771:	83 e8 04             	sub    $0x4,%eax
  800774:	8b 00                	mov    (%eax),%eax
  800776:	83 ec 08             	sub    $0x8,%esp
  800779:	ff 75 0c             	pushl  0xc(%ebp)
  80077c:	50                   	push   %eax
  80077d:	8b 45 08             	mov    0x8(%ebp),%eax
  800780:	ff d0                	call   *%eax
  800782:	83 c4 10             	add    $0x10,%esp
			break;
  800785:	e9 9b 02 00 00       	jmp    800a25 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80078a:	8b 45 14             	mov    0x14(%ebp),%eax
  80078d:	83 c0 04             	add    $0x4,%eax
  800790:	89 45 14             	mov    %eax,0x14(%ebp)
  800793:	8b 45 14             	mov    0x14(%ebp),%eax
  800796:	83 e8 04             	sub    $0x4,%eax
  800799:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80079b:	85 db                	test   %ebx,%ebx
  80079d:	79 02                	jns    8007a1 <vprintfmt+0x14a>
				err = -err;
  80079f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007a1:	83 fb 64             	cmp    $0x64,%ebx
  8007a4:	7f 0b                	jg     8007b1 <vprintfmt+0x15a>
  8007a6:	8b 34 9d 20 23 80 00 	mov    0x802320(,%ebx,4),%esi
  8007ad:	85 f6                	test   %esi,%esi
  8007af:	75 19                	jne    8007ca <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007b1:	53                   	push   %ebx
  8007b2:	68 c5 24 80 00       	push   $0x8024c5
  8007b7:	ff 75 0c             	pushl  0xc(%ebp)
  8007ba:	ff 75 08             	pushl  0x8(%ebp)
  8007bd:	e8 70 02 00 00       	call   800a32 <printfmt>
  8007c2:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007c5:	e9 5b 02 00 00       	jmp    800a25 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007ca:	56                   	push   %esi
  8007cb:	68 ce 24 80 00       	push   $0x8024ce
  8007d0:	ff 75 0c             	pushl  0xc(%ebp)
  8007d3:	ff 75 08             	pushl  0x8(%ebp)
  8007d6:	e8 57 02 00 00       	call   800a32 <printfmt>
  8007db:	83 c4 10             	add    $0x10,%esp
			break;
  8007de:	e9 42 02 00 00       	jmp    800a25 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e6:	83 c0 04             	add    $0x4,%eax
  8007e9:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ef:	83 e8 04             	sub    $0x4,%eax
  8007f2:	8b 30                	mov    (%eax),%esi
  8007f4:	85 f6                	test   %esi,%esi
  8007f6:	75 05                	jne    8007fd <vprintfmt+0x1a6>
				p = "(null)";
  8007f8:	be d1 24 80 00       	mov    $0x8024d1,%esi
			if (width > 0 && padc != '-')
  8007fd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800801:	7e 6d                	jle    800870 <vprintfmt+0x219>
  800803:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800807:	74 67                	je     800870 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800809:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80080c:	83 ec 08             	sub    $0x8,%esp
  80080f:	50                   	push   %eax
  800810:	56                   	push   %esi
  800811:	e8 26 05 00 00       	call   800d3c <strnlen>
  800816:	83 c4 10             	add    $0x10,%esp
  800819:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80081c:	eb 16                	jmp    800834 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80081e:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800822:	83 ec 08             	sub    $0x8,%esp
  800825:	ff 75 0c             	pushl  0xc(%ebp)
  800828:	50                   	push   %eax
  800829:	8b 45 08             	mov    0x8(%ebp),%eax
  80082c:	ff d0                	call   *%eax
  80082e:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800831:	ff 4d e4             	decl   -0x1c(%ebp)
  800834:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800838:	7f e4                	jg     80081e <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80083a:	eb 34                	jmp    800870 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80083c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800840:	74 1c                	je     80085e <vprintfmt+0x207>
  800842:	83 fb 1f             	cmp    $0x1f,%ebx
  800845:	7e 05                	jle    80084c <vprintfmt+0x1f5>
  800847:	83 fb 7e             	cmp    $0x7e,%ebx
  80084a:	7e 12                	jle    80085e <vprintfmt+0x207>
					putch('?', putdat);
  80084c:	83 ec 08             	sub    $0x8,%esp
  80084f:	ff 75 0c             	pushl  0xc(%ebp)
  800852:	6a 3f                	push   $0x3f
  800854:	8b 45 08             	mov    0x8(%ebp),%eax
  800857:	ff d0                	call   *%eax
  800859:	83 c4 10             	add    $0x10,%esp
  80085c:	eb 0f                	jmp    80086d <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80085e:	83 ec 08             	sub    $0x8,%esp
  800861:	ff 75 0c             	pushl  0xc(%ebp)
  800864:	53                   	push   %ebx
  800865:	8b 45 08             	mov    0x8(%ebp),%eax
  800868:	ff d0                	call   *%eax
  80086a:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80086d:	ff 4d e4             	decl   -0x1c(%ebp)
  800870:	89 f0                	mov    %esi,%eax
  800872:	8d 70 01             	lea    0x1(%eax),%esi
  800875:	8a 00                	mov    (%eax),%al
  800877:	0f be d8             	movsbl %al,%ebx
  80087a:	85 db                	test   %ebx,%ebx
  80087c:	74 24                	je     8008a2 <vprintfmt+0x24b>
  80087e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800882:	78 b8                	js     80083c <vprintfmt+0x1e5>
  800884:	ff 4d e0             	decl   -0x20(%ebp)
  800887:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80088b:	79 af                	jns    80083c <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80088d:	eb 13                	jmp    8008a2 <vprintfmt+0x24b>
				putch(' ', putdat);
  80088f:	83 ec 08             	sub    $0x8,%esp
  800892:	ff 75 0c             	pushl  0xc(%ebp)
  800895:	6a 20                	push   $0x20
  800897:	8b 45 08             	mov    0x8(%ebp),%eax
  80089a:	ff d0                	call   *%eax
  80089c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80089f:	ff 4d e4             	decl   -0x1c(%ebp)
  8008a2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008a6:	7f e7                	jg     80088f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8008a8:	e9 78 01 00 00       	jmp    800a25 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008ad:	83 ec 08             	sub    $0x8,%esp
  8008b0:	ff 75 e8             	pushl  -0x18(%ebp)
  8008b3:	8d 45 14             	lea    0x14(%ebp),%eax
  8008b6:	50                   	push   %eax
  8008b7:	e8 3c fd ff ff       	call   8005f8 <getint>
  8008bc:	83 c4 10             	add    $0x10,%esp
  8008bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008c2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008c8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008cb:	85 d2                	test   %edx,%edx
  8008cd:	79 23                	jns    8008f2 <vprintfmt+0x29b>
				putch('-', putdat);
  8008cf:	83 ec 08             	sub    $0x8,%esp
  8008d2:	ff 75 0c             	pushl  0xc(%ebp)
  8008d5:	6a 2d                	push   $0x2d
  8008d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008da:	ff d0                	call   *%eax
  8008dc:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008e2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008e5:	f7 d8                	neg    %eax
  8008e7:	83 d2 00             	adc    $0x0,%edx
  8008ea:	f7 da                	neg    %edx
  8008ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ef:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008f2:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008f9:	e9 bc 00 00 00       	jmp    8009ba <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008fe:	83 ec 08             	sub    $0x8,%esp
  800901:	ff 75 e8             	pushl  -0x18(%ebp)
  800904:	8d 45 14             	lea    0x14(%ebp),%eax
  800907:	50                   	push   %eax
  800908:	e8 84 fc ff ff       	call   800591 <getuint>
  80090d:	83 c4 10             	add    $0x10,%esp
  800910:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800913:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800916:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80091d:	e9 98 00 00 00       	jmp    8009ba <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800922:	83 ec 08             	sub    $0x8,%esp
  800925:	ff 75 0c             	pushl  0xc(%ebp)
  800928:	6a 58                	push   $0x58
  80092a:	8b 45 08             	mov    0x8(%ebp),%eax
  80092d:	ff d0                	call   *%eax
  80092f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800932:	83 ec 08             	sub    $0x8,%esp
  800935:	ff 75 0c             	pushl  0xc(%ebp)
  800938:	6a 58                	push   $0x58
  80093a:	8b 45 08             	mov    0x8(%ebp),%eax
  80093d:	ff d0                	call   *%eax
  80093f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800942:	83 ec 08             	sub    $0x8,%esp
  800945:	ff 75 0c             	pushl  0xc(%ebp)
  800948:	6a 58                	push   $0x58
  80094a:	8b 45 08             	mov    0x8(%ebp),%eax
  80094d:	ff d0                	call   *%eax
  80094f:	83 c4 10             	add    $0x10,%esp
			break;
  800952:	e9 ce 00 00 00       	jmp    800a25 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800957:	83 ec 08             	sub    $0x8,%esp
  80095a:	ff 75 0c             	pushl  0xc(%ebp)
  80095d:	6a 30                	push   $0x30
  80095f:	8b 45 08             	mov    0x8(%ebp),%eax
  800962:	ff d0                	call   *%eax
  800964:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800967:	83 ec 08             	sub    $0x8,%esp
  80096a:	ff 75 0c             	pushl  0xc(%ebp)
  80096d:	6a 78                	push   $0x78
  80096f:	8b 45 08             	mov    0x8(%ebp),%eax
  800972:	ff d0                	call   *%eax
  800974:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800977:	8b 45 14             	mov    0x14(%ebp),%eax
  80097a:	83 c0 04             	add    $0x4,%eax
  80097d:	89 45 14             	mov    %eax,0x14(%ebp)
  800980:	8b 45 14             	mov    0x14(%ebp),%eax
  800983:	83 e8 04             	sub    $0x4,%eax
  800986:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800988:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80098b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800992:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800999:	eb 1f                	jmp    8009ba <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80099b:	83 ec 08             	sub    $0x8,%esp
  80099e:	ff 75 e8             	pushl  -0x18(%ebp)
  8009a1:	8d 45 14             	lea    0x14(%ebp),%eax
  8009a4:	50                   	push   %eax
  8009a5:	e8 e7 fb ff ff       	call   800591 <getuint>
  8009aa:	83 c4 10             	add    $0x10,%esp
  8009ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009b0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009b3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009ba:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009c1:	83 ec 04             	sub    $0x4,%esp
  8009c4:	52                   	push   %edx
  8009c5:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009c8:	50                   	push   %eax
  8009c9:	ff 75 f4             	pushl  -0xc(%ebp)
  8009cc:	ff 75 f0             	pushl  -0x10(%ebp)
  8009cf:	ff 75 0c             	pushl  0xc(%ebp)
  8009d2:	ff 75 08             	pushl  0x8(%ebp)
  8009d5:	e8 00 fb ff ff       	call   8004da <printnum>
  8009da:	83 c4 20             	add    $0x20,%esp
			break;
  8009dd:	eb 46                	jmp    800a25 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009df:	83 ec 08             	sub    $0x8,%esp
  8009e2:	ff 75 0c             	pushl  0xc(%ebp)
  8009e5:	53                   	push   %ebx
  8009e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e9:	ff d0                	call   *%eax
  8009eb:	83 c4 10             	add    $0x10,%esp
			break;
  8009ee:	eb 35                	jmp    800a25 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009f0:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009f7:	eb 2c                	jmp    800a25 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009f9:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800a00:	eb 23                	jmp    800a25 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a02:	83 ec 08             	sub    $0x8,%esp
  800a05:	ff 75 0c             	pushl  0xc(%ebp)
  800a08:	6a 25                	push   $0x25
  800a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0d:	ff d0                	call   *%eax
  800a0f:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a12:	ff 4d 10             	decl   0x10(%ebp)
  800a15:	eb 03                	jmp    800a1a <vprintfmt+0x3c3>
  800a17:	ff 4d 10             	decl   0x10(%ebp)
  800a1a:	8b 45 10             	mov    0x10(%ebp),%eax
  800a1d:	48                   	dec    %eax
  800a1e:	8a 00                	mov    (%eax),%al
  800a20:	3c 25                	cmp    $0x25,%al
  800a22:	75 f3                	jne    800a17 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a24:	90                   	nop
		}
	}
  800a25:	e9 35 fc ff ff       	jmp    80065f <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a2a:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a2b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a2e:	5b                   	pop    %ebx
  800a2f:	5e                   	pop    %esi
  800a30:	5d                   	pop    %ebp
  800a31:	c3                   	ret    

00800a32 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a32:	55                   	push   %ebp
  800a33:	89 e5                	mov    %esp,%ebp
  800a35:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a38:	8d 45 10             	lea    0x10(%ebp),%eax
  800a3b:	83 c0 04             	add    $0x4,%eax
  800a3e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a41:	8b 45 10             	mov    0x10(%ebp),%eax
  800a44:	ff 75 f4             	pushl  -0xc(%ebp)
  800a47:	50                   	push   %eax
  800a48:	ff 75 0c             	pushl  0xc(%ebp)
  800a4b:	ff 75 08             	pushl  0x8(%ebp)
  800a4e:	e8 04 fc ff ff       	call   800657 <vprintfmt>
  800a53:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a56:	90                   	nop
  800a57:	c9                   	leave  
  800a58:	c3                   	ret    

00800a59 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a59:	55                   	push   %ebp
  800a5a:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5f:	8b 40 08             	mov    0x8(%eax),%eax
  800a62:	8d 50 01             	lea    0x1(%eax),%edx
  800a65:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a68:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6e:	8b 10                	mov    (%eax),%edx
  800a70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a73:	8b 40 04             	mov    0x4(%eax),%eax
  800a76:	39 c2                	cmp    %eax,%edx
  800a78:	73 12                	jae    800a8c <sprintputch+0x33>
		*b->buf++ = ch;
  800a7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a7d:	8b 00                	mov    (%eax),%eax
  800a7f:	8d 48 01             	lea    0x1(%eax),%ecx
  800a82:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a85:	89 0a                	mov    %ecx,(%edx)
  800a87:	8b 55 08             	mov    0x8(%ebp),%edx
  800a8a:	88 10                	mov    %dl,(%eax)
}
  800a8c:	90                   	nop
  800a8d:	5d                   	pop    %ebp
  800a8e:	c3                   	ret    

00800a8f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a8f:	55                   	push   %ebp
  800a90:	89 e5                	mov    %esp,%ebp
  800a92:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a95:	8b 45 08             	mov    0x8(%ebp),%eax
  800a98:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800aa1:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa4:	01 d0                	add    %edx,%eax
  800aa6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aa9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ab0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ab4:	74 06                	je     800abc <vsnprintf+0x2d>
  800ab6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800aba:	7f 07                	jg     800ac3 <vsnprintf+0x34>
		return -E_INVAL;
  800abc:	b8 03 00 00 00       	mov    $0x3,%eax
  800ac1:	eb 20                	jmp    800ae3 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ac3:	ff 75 14             	pushl  0x14(%ebp)
  800ac6:	ff 75 10             	pushl  0x10(%ebp)
  800ac9:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800acc:	50                   	push   %eax
  800acd:	68 59 0a 80 00       	push   $0x800a59
  800ad2:	e8 80 fb ff ff       	call   800657 <vprintfmt>
  800ad7:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ada:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800add:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ae0:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ae3:	c9                   	leave  
  800ae4:	c3                   	ret    

00800ae5 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ae5:	55                   	push   %ebp
  800ae6:	89 e5                	mov    %esp,%ebp
  800ae8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800aeb:	8d 45 10             	lea    0x10(%ebp),%eax
  800aee:	83 c0 04             	add    $0x4,%eax
  800af1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800af4:	8b 45 10             	mov    0x10(%ebp),%eax
  800af7:	ff 75 f4             	pushl  -0xc(%ebp)
  800afa:	50                   	push   %eax
  800afb:	ff 75 0c             	pushl  0xc(%ebp)
  800afe:	ff 75 08             	pushl  0x8(%ebp)
  800b01:	e8 89 ff ff ff       	call   800a8f <vsnprintf>
  800b06:	83 c4 10             	add    $0x10,%esp
  800b09:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b0f:	c9                   	leave  
  800b10:	c3                   	ret    

00800b11 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800b11:	55                   	push   %ebp
  800b12:	89 e5                	mov    %esp,%ebp
  800b14:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800b17:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b1b:	74 13                	je     800b30 <readline+0x1f>
		cprintf("%s", prompt);
  800b1d:	83 ec 08             	sub    $0x8,%esp
  800b20:	ff 75 08             	pushl  0x8(%ebp)
  800b23:	68 48 26 80 00       	push   $0x802648
  800b28:	e8 0b f9 ff ff       	call   800438 <cprintf>
  800b2d:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800b30:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800b37:	83 ec 0c             	sub    $0xc,%esp
  800b3a:	6a 00                	push   $0x0
  800b3c:	e8 4d 10 00 00       	call   801b8e <iscons>
  800b41:	83 c4 10             	add    $0x10,%esp
  800b44:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800b47:	e8 29 10 00 00       	call   801b75 <getchar>
  800b4c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800b4f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b53:	79 22                	jns    800b77 <readline+0x66>
			if (c != -E_EOF)
  800b55:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800b59:	0f 84 ad 00 00 00    	je     800c0c <readline+0xfb>
				cprintf("read error: %e\n", c);
  800b5f:	83 ec 08             	sub    $0x8,%esp
  800b62:	ff 75 ec             	pushl  -0x14(%ebp)
  800b65:	68 4b 26 80 00       	push   $0x80264b
  800b6a:	e8 c9 f8 ff ff       	call   800438 <cprintf>
  800b6f:	83 c4 10             	add    $0x10,%esp
			break;
  800b72:	e9 95 00 00 00       	jmp    800c0c <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800b77:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800b7b:	7e 34                	jle    800bb1 <readline+0xa0>
  800b7d:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800b84:	7f 2b                	jg     800bb1 <readline+0xa0>
			if (echoing)
  800b86:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b8a:	74 0e                	je     800b9a <readline+0x89>
				cputchar(c);
  800b8c:	83 ec 0c             	sub    $0xc,%esp
  800b8f:	ff 75 ec             	pushl  -0x14(%ebp)
  800b92:	e8 bf 0f 00 00       	call   801b56 <cputchar>
  800b97:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800b9a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b9d:	8d 50 01             	lea    0x1(%eax),%edx
  800ba0:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800ba3:	89 c2                	mov    %eax,%edx
  800ba5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba8:	01 d0                	add    %edx,%eax
  800baa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800bad:	88 10                	mov    %dl,(%eax)
  800baf:	eb 56                	jmp    800c07 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800bb1:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800bb5:	75 1f                	jne    800bd6 <readline+0xc5>
  800bb7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800bbb:	7e 19                	jle    800bd6 <readline+0xc5>
			if (echoing)
  800bbd:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800bc1:	74 0e                	je     800bd1 <readline+0xc0>
				cputchar(c);
  800bc3:	83 ec 0c             	sub    $0xc,%esp
  800bc6:	ff 75 ec             	pushl  -0x14(%ebp)
  800bc9:	e8 88 0f 00 00       	call   801b56 <cputchar>
  800bce:	83 c4 10             	add    $0x10,%esp

			i--;
  800bd1:	ff 4d f4             	decl   -0xc(%ebp)
  800bd4:	eb 31                	jmp    800c07 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800bd6:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800bda:	74 0a                	je     800be6 <readline+0xd5>
  800bdc:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800be0:	0f 85 61 ff ff ff    	jne    800b47 <readline+0x36>
			if (echoing)
  800be6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800bea:	74 0e                	je     800bfa <readline+0xe9>
				cputchar(c);
  800bec:	83 ec 0c             	sub    $0xc,%esp
  800bef:	ff 75 ec             	pushl  -0x14(%ebp)
  800bf2:	e8 5f 0f 00 00       	call   801b56 <cputchar>
  800bf7:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800bfa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800bfd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c00:	01 d0                	add    %edx,%eax
  800c02:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800c05:	eb 06                	jmp    800c0d <readline+0xfc>
		}
	}
  800c07:	e9 3b ff ff ff       	jmp    800b47 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800c0c:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800c0d:	90                   	nop
  800c0e:	c9                   	leave  
  800c0f:	c3                   	ret    

00800c10 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800c10:	55                   	push   %ebp
  800c11:	89 e5                	mov    %esp,%ebp
  800c13:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800c16:	e8 79 09 00 00       	call   801594 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800c1b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c1f:	74 13                	je     800c34 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800c21:	83 ec 08             	sub    $0x8,%esp
  800c24:	ff 75 08             	pushl  0x8(%ebp)
  800c27:	68 48 26 80 00       	push   $0x802648
  800c2c:	e8 07 f8 ff ff       	call   800438 <cprintf>
  800c31:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800c34:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800c3b:	83 ec 0c             	sub    $0xc,%esp
  800c3e:	6a 00                	push   $0x0
  800c40:	e8 49 0f 00 00       	call   801b8e <iscons>
  800c45:	83 c4 10             	add    $0x10,%esp
  800c48:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800c4b:	e8 25 0f 00 00       	call   801b75 <getchar>
  800c50:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800c53:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c57:	79 22                	jns    800c7b <atomic_readline+0x6b>
				if (c != -E_EOF)
  800c59:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800c5d:	0f 84 ad 00 00 00    	je     800d10 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800c63:	83 ec 08             	sub    $0x8,%esp
  800c66:	ff 75 ec             	pushl  -0x14(%ebp)
  800c69:	68 4b 26 80 00       	push   $0x80264b
  800c6e:	e8 c5 f7 ff ff       	call   800438 <cprintf>
  800c73:	83 c4 10             	add    $0x10,%esp
				break;
  800c76:	e9 95 00 00 00       	jmp    800d10 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800c7b:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c7f:	7e 34                	jle    800cb5 <atomic_readline+0xa5>
  800c81:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c88:	7f 2b                	jg     800cb5 <atomic_readline+0xa5>
				if (echoing)
  800c8a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c8e:	74 0e                	je     800c9e <atomic_readline+0x8e>
					cputchar(c);
  800c90:	83 ec 0c             	sub    $0xc,%esp
  800c93:	ff 75 ec             	pushl  -0x14(%ebp)
  800c96:	e8 bb 0e 00 00       	call   801b56 <cputchar>
  800c9b:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800c9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ca1:	8d 50 01             	lea    0x1(%eax),%edx
  800ca4:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800ca7:	89 c2                	mov    %eax,%edx
  800ca9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cac:	01 d0                	add    %edx,%eax
  800cae:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800cb1:	88 10                	mov    %dl,(%eax)
  800cb3:	eb 56                	jmp    800d0b <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800cb5:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800cb9:	75 1f                	jne    800cda <atomic_readline+0xca>
  800cbb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800cbf:	7e 19                	jle    800cda <atomic_readline+0xca>
				if (echoing)
  800cc1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800cc5:	74 0e                	je     800cd5 <atomic_readline+0xc5>
					cputchar(c);
  800cc7:	83 ec 0c             	sub    $0xc,%esp
  800cca:	ff 75 ec             	pushl  -0x14(%ebp)
  800ccd:	e8 84 0e 00 00       	call   801b56 <cputchar>
  800cd2:	83 c4 10             	add    $0x10,%esp
				i--;
  800cd5:	ff 4d f4             	decl   -0xc(%ebp)
  800cd8:	eb 31                	jmp    800d0b <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800cda:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800cde:	74 0a                	je     800cea <atomic_readline+0xda>
  800ce0:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800ce4:	0f 85 61 ff ff ff    	jne    800c4b <atomic_readline+0x3b>
				if (echoing)
  800cea:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800cee:	74 0e                	je     800cfe <atomic_readline+0xee>
					cputchar(c);
  800cf0:	83 ec 0c             	sub    $0xc,%esp
  800cf3:	ff 75 ec             	pushl  -0x14(%ebp)
  800cf6:	e8 5b 0e 00 00       	call   801b56 <cputchar>
  800cfb:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800cfe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d04:	01 d0                	add    %edx,%eax
  800d06:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800d09:	eb 06                	jmp    800d11 <atomic_readline+0x101>
			}
		}
  800d0b:	e9 3b ff ff ff       	jmp    800c4b <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800d10:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800d11:	e8 98 08 00 00       	call   8015ae <sys_unlock_cons>
}
  800d16:	90                   	nop
  800d17:	c9                   	leave  
  800d18:	c3                   	ret    

00800d19 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d19:	55                   	push   %ebp
  800d1a:	89 e5                	mov    %esp,%ebp
  800d1c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d1f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d26:	eb 06                	jmp    800d2e <strlen+0x15>
		n++;
  800d28:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d2b:	ff 45 08             	incl   0x8(%ebp)
  800d2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d31:	8a 00                	mov    (%eax),%al
  800d33:	84 c0                	test   %al,%al
  800d35:	75 f1                	jne    800d28 <strlen+0xf>
		n++;
	return n;
  800d37:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d3a:	c9                   	leave  
  800d3b:	c3                   	ret    

00800d3c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d3c:	55                   	push   %ebp
  800d3d:	89 e5                	mov    %esp,%ebp
  800d3f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d42:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d49:	eb 09                	jmp    800d54 <strnlen+0x18>
		n++;
  800d4b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d4e:	ff 45 08             	incl   0x8(%ebp)
  800d51:	ff 4d 0c             	decl   0xc(%ebp)
  800d54:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d58:	74 09                	je     800d63 <strnlen+0x27>
  800d5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5d:	8a 00                	mov    (%eax),%al
  800d5f:	84 c0                	test   %al,%al
  800d61:	75 e8                	jne    800d4b <strnlen+0xf>
		n++;
	return n;
  800d63:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d66:	c9                   	leave  
  800d67:	c3                   	ret    

00800d68 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d68:	55                   	push   %ebp
  800d69:	89 e5                	mov    %esp,%ebp
  800d6b:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d71:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d74:	90                   	nop
  800d75:	8b 45 08             	mov    0x8(%ebp),%eax
  800d78:	8d 50 01             	lea    0x1(%eax),%edx
  800d7b:	89 55 08             	mov    %edx,0x8(%ebp)
  800d7e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d81:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d84:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d87:	8a 12                	mov    (%edx),%dl
  800d89:	88 10                	mov    %dl,(%eax)
  800d8b:	8a 00                	mov    (%eax),%al
  800d8d:	84 c0                	test   %al,%al
  800d8f:	75 e4                	jne    800d75 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d91:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d94:	c9                   	leave  
  800d95:	c3                   	ret    

00800d96 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d96:	55                   	push   %ebp
  800d97:	89 e5                	mov    %esp,%ebp
  800d99:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800da2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800da9:	eb 1f                	jmp    800dca <strncpy+0x34>
		*dst++ = *src;
  800dab:	8b 45 08             	mov    0x8(%ebp),%eax
  800dae:	8d 50 01             	lea    0x1(%eax),%edx
  800db1:	89 55 08             	mov    %edx,0x8(%ebp)
  800db4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db7:	8a 12                	mov    (%edx),%dl
  800db9:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800dbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dbe:	8a 00                	mov    (%eax),%al
  800dc0:	84 c0                	test   %al,%al
  800dc2:	74 03                	je     800dc7 <strncpy+0x31>
			src++;
  800dc4:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800dc7:	ff 45 fc             	incl   -0x4(%ebp)
  800dca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dcd:	3b 45 10             	cmp    0x10(%ebp),%eax
  800dd0:	72 d9                	jb     800dab <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800dd2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800dd5:	c9                   	leave  
  800dd6:	c3                   	ret    

00800dd7 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800dd7:	55                   	push   %ebp
  800dd8:	89 e5                	mov    %esp,%ebp
  800dda:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800ddd:	8b 45 08             	mov    0x8(%ebp),%eax
  800de0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800de3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800de7:	74 30                	je     800e19 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800de9:	eb 16                	jmp    800e01 <strlcpy+0x2a>
			*dst++ = *src++;
  800deb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dee:	8d 50 01             	lea    0x1(%eax),%edx
  800df1:	89 55 08             	mov    %edx,0x8(%ebp)
  800df4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800df7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dfa:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dfd:	8a 12                	mov    (%edx),%dl
  800dff:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e01:	ff 4d 10             	decl   0x10(%ebp)
  800e04:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e08:	74 09                	je     800e13 <strlcpy+0x3c>
  800e0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e0d:	8a 00                	mov    (%eax),%al
  800e0f:	84 c0                	test   %al,%al
  800e11:	75 d8                	jne    800deb <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e13:	8b 45 08             	mov    0x8(%ebp),%eax
  800e16:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e19:	8b 55 08             	mov    0x8(%ebp),%edx
  800e1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e1f:	29 c2                	sub    %eax,%edx
  800e21:	89 d0                	mov    %edx,%eax
}
  800e23:	c9                   	leave  
  800e24:	c3                   	ret    

00800e25 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e25:	55                   	push   %ebp
  800e26:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e28:	eb 06                	jmp    800e30 <strcmp+0xb>
		p++, q++;
  800e2a:	ff 45 08             	incl   0x8(%ebp)
  800e2d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e30:	8b 45 08             	mov    0x8(%ebp),%eax
  800e33:	8a 00                	mov    (%eax),%al
  800e35:	84 c0                	test   %al,%al
  800e37:	74 0e                	je     800e47 <strcmp+0x22>
  800e39:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3c:	8a 10                	mov    (%eax),%dl
  800e3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e41:	8a 00                	mov    (%eax),%al
  800e43:	38 c2                	cmp    %al,%dl
  800e45:	74 e3                	je     800e2a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e47:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4a:	8a 00                	mov    (%eax),%al
  800e4c:	0f b6 d0             	movzbl %al,%edx
  800e4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e52:	8a 00                	mov    (%eax),%al
  800e54:	0f b6 c0             	movzbl %al,%eax
  800e57:	29 c2                	sub    %eax,%edx
  800e59:	89 d0                	mov    %edx,%eax
}
  800e5b:	5d                   	pop    %ebp
  800e5c:	c3                   	ret    

00800e5d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e5d:	55                   	push   %ebp
  800e5e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e60:	eb 09                	jmp    800e6b <strncmp+0xe>
		n--, p++, q++;
  800e62:	ff 4d 10             	decl   0x10(%ebp)
  800e65:	ff 45 08             	incl   0x8(%ebp)
  800e68:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e6b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e6f:	74 17                	je     800e88 <strncmp+0x2b>
  800e71:	8b 45 08             	mov    0x8(%ebp),%eax
  800e74:	8a 00                	mov    (%eax),%al
  800e76:	84 c0                	test   %al,%al
  800e78:	74 0e                	je     800e88 <strncmp+0x2b>
  800e7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7d:	8a 10                	mov    (%eax),%dl
  800e7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e82:	8a 00                	mov    (%eax),%al
  800e84:	38 c2                	cmp    %al,%dl
  800e86:	74 da                	je     800e62 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e88:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e8c:	75 07                	jne    800e95 <strncmp+0x38>
		return 0;
  800e8e:	b8 00 00 00 00       	mov    $0x0,%eax
  800e93:	eb 14                	jmp    800ea9 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e95:	8b 45 08             	mov    0x8(%ebp),%eax
  800e98:	8a 00                	mov    (%eax),%al
  800e9a:	0f b6 d0             	movzbl %al,%edx
  800e9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea0:	8a 00                	mov    (%eax),%al
  800ea2:	0f b6 c0             	movzbl %al,%eax
  800ea5:	29 c2                	sub    %eax,%edx
  800ea7:	89 d0                	mov    %edx,%eax
}
  800ea9:	5d                   	pop    %ebp
  800eaa:	c3                   	ret    

00800eab <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800eab:	55                   	push   %ebp
  800eac:	89 e5                	mov    %esp,%ebp
  800eae:	83 ec 04             	sub    $0x4,%esp
  800eb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800eb7:	eb 12                	jmp    800ecb <strchr+0x20>
		if (*s == c)
  800eb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebc:	8a 00                	mov    (%eax),%al
  800ebe:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ec1:	75 05                	jne    800ec8 <strchr+0x1d>
			return (char *) s;
  800ec3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec6:	eb 11                	jmp    800ed9 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ec8:	ff 45 08             	incl   0x8(%ebp)
  800ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ece:	8a 00                	mov    (%eax),%al
  800ed0:	84 c0                	test   %al,%al
  800ed2:	75 e5                	jne    800eb9 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800ed4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ed9:	c9                   	leave  
  800eda:	c3                   	ret    

00800edb <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800edb:	55                   	push   %ebp
  800edc:	89 e5                	mov    %esp,%ebp
  800ede:	83 ec 04             	sub    $0x4,%esp
  800ee1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ee4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ee7:	eb 0d                	jmp    800ef6 <strfind+0x1b>
		if (*s == c)
  800ee9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eec:	8a 00                	mov    (%eax),%al
  800eee:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ef1:	74 0e                	je     800f01 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800ef3:	ff 45 08             	incl   0x8(%ebp)
  800ef6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef9:	8a 00                	mov    (%eax),%al
  800efb:	84 c0                	test   %al,%al
  800efd:	75 ea                	jne    800ee9 <strfind+0xe>
  800eff:	eb 01                	jmp    800f02 <strfind+0x27>
		if (*s == c)
			break;
  800f01:	90                   	nop
	return (char *) s;
  800f02:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f05:	c9                   	leave  
  800f06:	c3                   	ret    

00800f07 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f07:	55                   	push   %ebp
  800f08:	89 e5                	mov    %esp,%ebp
  800f0a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f10:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f13:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f17:	76 63                	jbe    800f7c <memset+0x75>
		uint64 data_block = c;
  800f19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1c:	99                   	cltd   
  800f1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f20:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f26:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f29:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f2d:	c1 e0 08             	shl    $0x8,%eax
  800f30:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f33:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f39:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f3c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f40:	c1 e0 10             	shl    $0x10,%eax
  800f43:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f46:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f4c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f4f:	89 c2                	mov    %eax,%edx
  800f51:	b8 00 00 00 00       	mov    $0x0,%eax
  800f56:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f59:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f5c:	eb 18                	jmp    800f76 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f5e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f61:	8d 41 08             	lea    0x8(%ecx),%eax
  800f64:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f6a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f6d:	89 01                	mov    %eax,(%ecx)
  800f6f:	89 51 04             	mov    %edx,0x4(%ecx)
  800f72:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f76:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f7a:	77 e2                	ja     800f5e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f7c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f80:	74 23                	je     800fa5 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f82:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f85:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f88:	eb 0e                	jmp    800f98 <memset+0x91>
			*p8++ = (uint8)c;
  800f8a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f8d:	8d 50 01             	lea    0x1(%eax),%edx
  800f90:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f93:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f96:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f98:	8b 45 10             	mov    0x10(%ebp),%eax
  800f9b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f9e:	89 55 10             	mov    %edx,0x10(%ebp)
  800fa1:	85 c0                	test   %eax,%eax
  800fa3:	75 e5                	jne    800f8a <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fa5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fa8:	c9                   	leave  
  800fa9:	c3                   	ret    

00800faa <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800faa:	55                   	push   %ebp
  800fab:	89 e5                	mov    %esp,%ebp
  800fad:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fbc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fc0:	76 24                	jbe    800fe6 <memcpy+0x3c>
		while(n >= 8){
  800fc2:	eb 1c                	jmp    800fe0 <memcpy+0x36>
			*d64 = *s64;
  800fc4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fc7:	8b 50 04             	mov    0x4(%eax),%edx
  800fca:	8b 00                	mov    (%eax),%eax
  800fcc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fcf:	89 01                	mov    %eax,(%ecx)
  800fd1:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fd4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fd8:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fdc:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fe0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fe4:	77 de                	ja     800fc4 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fe6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fea:	74 31                	je     80101d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fef:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800ff2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ff5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800ff8:	eb 16                	jmp    801010 <memcpy+0x66>
			*d8++ = *s8++;
  800ffa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ffd:	8d 50 01             	lea    0x1(%eax),%edx
  801000:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801003:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801006:	8d 4a 01             	lea    0x1(%edx),%ecx
  801009:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80100c:	8a 12                	mov    (%edx),%dl
  80100e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801010:	8b 45 10             	mov    0x10(%ebp),%eax
  801013:	8d 50 ff             	lea    -0x1(%eax),%edx
  801016:	89 55 10             	mov    %edx,0x10(%ebp)
  801019:	85 c0                	test   %eax,%eax
  80101b:	75 dd                	jne    800ffa <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80101d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801020:	c9                   	leave  
  801021:	c3                   	ret    

00801022 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801022:	55                   	push   %ebp
  801023:	89 e5                	mov    %esp,%ebp
  801025:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801028:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80102e:	8b 45 08             	mov    0x8(%ebp),%eax
  801031:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801034:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801037:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80103a:	73 50                	jae    80108c <memmove+0x6a>
  80103c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80103f:	8b 45 10             	mov    0x10(%ebp),%eax
  801042:	01 d0                	add    %edx,%eax
  801044:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801047:	76 43                	jbe    80108c <memmove+0x6a>
		s += n;
  801049:	8b 45 10             	mov    0x10(%ebp),%eax
  80104c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80104f:	8b 45 10             	mov    0x10(%ebp),%eax
  801052:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801055:	eb 10                	jmp    801067 <memmove+0x45>
			*--d = *--s;
  801057:	ff 4d f8             	decl   -0x8(%ebp)
  80105a:	ff 4d fc             	decl   -0x4(%ebp)
  80105d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801060:	8a 10                	mov    (%eax),%dl
  801062:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801065:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801067:	8b 45 10             	mov    0x10(%ebp),%eax
  80106a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80106d:	89 55 10             	mov    %edx,0x10(%ebp)
  801070:	85 c0                	test   %eax,%eax
  801072:	75 e3                	jne    801057 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801074:	eb 23                	jmp    801099 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801076:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801079:	8d 50 01             	lea    0x1(%eax),%edx
  80107c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80107f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801082:	8d 4a 01             	lea    0x1(%edx),%ecx
  801085:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801088:	8a 12                	mov    (%edx),%dl
  80108a:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80108c:	8b 45 10             	mov    0x10(%ebp),%eax
  80108f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801092:	89 55 10             	mov    %edx,0x10(%ebp)
  801095:	85 c0                	test   %eax,%eax
  801097:	75 dd                	jne    801076 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801099:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80109c:	c9                   	leave  
  80109d:	c3                   	ret    

0080109e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80109e:	55                   	push   %ebp
  80109f:	89 e5                	mov    %esp,%ebp
  8010a1:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ad:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010b0:	eb 2a                	jmp    8010dc <memcmp+0x3e>
		if (*s1 != *s2)
  8010b2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010b5:	8a 10                	mov    (%eax),%dl
  8010b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ba:	8a 00                	mov    (%eax),%al
  8010bc:	38 c2                	cmp    %al,%dl
  8010be:	74 16                	je     8010d6 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010c3:	8a 00                	mov    (%eax),%al
  8010c5:	0f b6 d0             	movzbl %al,%edx
  8010c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010cb:	8a 00                	mov    (%eax),%al
  8010cd:	0f b6 c0             	movzbl %al,%eax
  8010d0:	29 c2                	sub    %eax,%edx
  8010d2:	89 d0                	mov    %edx,%eax
  8010d4:	eb 18                	jmp    8010ee <memcmp+0x50>
		s1++, s2++;
  8010d6:	ff 45 fc             	incl   -0x4(%ebp)
  8010d9:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8010df:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010e2:	89 55 10             	mov    %edx,0x10(%ebp)
  8010e5:	85 c0                	test   %eax,%eax
  8010e7:	75 c9                	jne    8010b2 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010e9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010ee:	c9                   	leave  
  8010ef:	c3                   	ret    

008010f0 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010f0:	55                   	push   %ebp
  8010f1:	89 e5                	mov    %esp,%ebp
  8010f3:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010f6:	8b 55 08             	mov    0x8(%ebp),%edx
  8010f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010fc:	01 d0                	add    %edx,%eax
  8010fe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801101:	eb 15                	jmp    801118 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801103:	8b 45 08             	mov    0x8(%ebp),%eax
  801106:	8a 00                	mov    (%eax),%al
  801108:	0f b6 d0             	movzbl %al,%edx
  80110b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110e:	0f b6 c0             	movzbl %al,%eax
  801111:	39 c2                	cmp    %eax,%edx
  801113:	74 0d                	je     801122 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801115:	ff 45 08             	incl   0x8(%ebp)
  801118:	8b 45 08             	mov    0x8(%ebp),%eax
  80111b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80111e:	72 e3                	jb     801103 <memfind+0x13>
  801120:	eb 01                	jmp    801123 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801122:	90                   	nop
	return (void *) s;
  801123:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801126:	c9                   	leave  
  801127:	c3                   	ret    

00801128 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801128:	55                   	push   %ebp
  801129:	89 e5                	mov    %esp,%ebp
  80112b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80112e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801135:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80113c:	eb 03                	jmp    801141 <strtol+0x19>
		s++;
  80113e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801141:	8b 45 08             	mov    0x8(%ebp),%eax
  801144:	8a 00                	mov    (%eax),%al
  801146:	3c 20                	cmp    $0x20,%al
  801148:	74 f4                	je     80113e <strtol+0x16>
  80114a:	8b 45 08             	mov    0x8(%ebp),%eax
  80114d:	8a 00                	mov    (%eax),%al
  80114f:	3c 09                	cmp    $0x9,%al
  801151:	74 eb                	je     80113e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801153:	8b 45 08             	mov    0x8(%ebp),%eax
  801156:	8a 00                	mov    (%eax),%al
  801158:	3c 2b                	cmp    $0x2b,%al
  80115a:	75 05                	jne    801161 <strtol+0x39>
		s++;
  80115c:	ff 45 08             	incl   0x8(%ebp)
  80115f:	eb 13                	jmp    801174 <strtol+0x4c>
	else if (*s == '-')
  801161:	8b 45 08             	mov    0x8(%ebp),%eax
  801164:	8a 00                	mov    (%eax),%al
  801166:	3c 2d                	cmp    $0x2d,%al
  801168:	75 0a                	jne    801174 <strtol+0x4c>
		s++, neg = 1;
  80116a:	ff 45 08             	incl   0x8(%ebp)
  80116d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801174:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801178:	74 06                	je     801180 <strtol+0x58>
  80117a:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80117e:	75 20                	jne    8011a0 <strtol+0x78>
  801180:	8b 45 08             	mov    0x8(%ebp),%eax
  801183:	8a 00                	mov    (%eax),%al
  801185:	3c 30                	cmp    $0x30,%al
  801187:	75 17                	jne    8011a0 <strtol+0x78>
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	40                   	inc    %eax
  80118d:	8a 00                	mov    (%eax),%al
  80118f:	3c 78                	cmp    $0x78,%al
  801191:	75 0d                	jne    8011a0 <strtol+0x78>
		s += 2, base = 16;
  801193:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801197:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80119e:	eb 28                	jmp    8011c8 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011a0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011a4:	75 15                	jne    8011bb <strtol+0x93>
  8011a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a9:	8a 00                	mov    (%eax),%al
  8011ab:	3c 30                	cmp    $0x30,%al
  8011ad:	75 0c                	jne    8011bb <strtol+0x93>
		s++, base = 8;
  8011af:	ff 45 08             	incl   0x8(%ebp)
  8011b2:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011b9:	eb 0d                	jmp    8011c8 <strtol+0xa0>
	else if (base == 0)
  8011bb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011bf:	75 07                	jne    8011c8 <strtol+0xa0>
		base = 10;
  8011c1:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cb:	8a 00                	mov    (%eax),%al
  8011cd:	3c 2f                	cmp    $0x2f,%al
  8011cf:	7e 19                	jle    8011ea <strtol+0xc2>
  8011d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d4:	8a 00                	mov    (%eax),%al
  8011d6:	3c 39                	cmp    $0x39,%al
  8011d8:	7f 10                	jg     8011ea <strtol+0xc2>
			dig = *s - '0';
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	8a 00                	mov    (%eax),%al
  8011df:	0f be c0             	movsbl %al,%eax
  8011e2:	83 e8 30             	sub    $0x30,%eax
  8011e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011e8:	eb 42                	jmp    80122c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ed:	8a 00                	mov    (%eax),%al
  8011ef:	3c 60                	cmp    $0x60,%al
  8011f1:	7e 19                	jle    80120c <strtol+0xe4>
  8011f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f6:	8a 00                	mov    (%eax),%al
  8011f8:	3c 7a                	cmp    $0x7a,%al
  8011fa:	7f 10                	jg     80120c <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ff:	8a 00                	mov    (%eax),%al
  801201:	0f be c0             	movsbl %al,%eax
  801204:	83 e8 57             	sub    $0x57,%eax
  801207:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80120a:	eb 20                	jmp    80122c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80120c:	8b 45 08             	mov    0x8(%ebp),%eax
  80120f:	8a 00                	mov    (%eax),%al
  801211:	3c 40                	cmp    $0x40,%al
  801213:	7e 39                	jle    80124e <strtol+0x126>
  801215:	8b 45 08             	mov    0x8(%ebp),%eax
  801218:	8a 00                	mov    (%eax),%al
  80121a:	3c 5a                	cmp    $0x5a,%al
  80121c:	7f 30                	jg     80124e <strtol+0x126>
			dig = *s - 'A' + 10;
  80121e:	8b 45 08             	mov    0x8(%ebp),%eax
  801221:	8a 00                	mov    (%eax),%al
  801223:	0f be c0             	movsbl %al,%eax
  801226:	83 e8 37             	sub    $0x37,%eax
  801229:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80122c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80122f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801232:	7d 19                	jge    80124d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801234:	ff 45 08             	incl   0x8(%ebp)
  801237:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80123a:	0f af 45 10          	imul   0x10(%ebp),%eax
  80123e:	89 c2                	mov    %eax,%edx
  801240:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801243:	01 d0                	add    %edx,%eax
  801245:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801248:	e9 7b ff ff ff       	jmp    8011c8 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80124d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80124e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801252:	74 08                	je     80125c <strtol+0x134>
		*endptr = (char *) s;
  801254:	8b 45 0c             	mov    0xc(%ebp),%eax
  801257:	8b 55 08             	mov    0x8(%ebp),%edx
  80125a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80125c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801260:	74 07                	je     801269 <strtol+0x141>
  801262:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801265:	f7 d8                	neg    %eax
  801267:	eb 03                	jmp    80126c <strtol+0x144>
  801269:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80126c:	c9                   	leave  
  80126d:	c3                   	ret    

0080126e <ltostr>:

void
ltostr(long value, char *str)
{
  80126e:	55                   	push   %ebp
  80126f:	89 e5                	mov    %esp,%ebp
  801271:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801274:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80127b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801282:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801286:	79 13                	jns    80129b <ltostr+0x2d>
	{
		neg = 1;
  801288:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80128f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801292:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801295:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801298:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80129b:	8b 45 08             	mov    0x8(%ebp),%eax
  80129e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012a3:	99                   	cltd   
  8012a4:	f7 f9                	idiv   %ecx
  8012a6:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ac:	8d 50 01             	lea    0x1(%eax),%edx
  8012af:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012b2:	89 c2                	mov    %eax,%edx
  8012b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b7:	01 d0                	add    %edx,%eax
  8012b9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012bc:	83 c2 30             	add    $0x30,%edx
  8012bf:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012c1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012c4:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012c9:	f7 e9                	imul   %ecx
  8012cb:	c1 fa 02             	sar    $0x2,%edx
  8012ce:	89 c8                	mov    %ecx,%eax
  8012d0:	c1 f8 1f             	sar    $0x1f,%eax
  8012d3:	29 c2                	sub    %eax,%edx
  8012d5:	89 d0                	mov    %edx,%eax
  8012d7:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012da:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012de:	75 bb                	jne    80129b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012e0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ea:	48                   	dec    %eax
  8012eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012ee:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012f2:	74 3d                	je     801331 <ltostr+0xc3>
		start = 1 ;
  8012f4:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012fb:	eb 34                	jmp    801331 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012fd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801300:	8b 45 0c             	mov    0xc(%ebp),%eax
  801303:	01 d0                	add    %edx,%eax
  801305:	8a 00                	mov    (%eax),%al
  801307:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80130a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80130d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801310:	01 c2                	add    %eax,%edx
  801312:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801315:	8b 45 0c             	mov    0xc(%ebp),%eax
  801318:	01 c8                	add    %ecx,%eax
  80131a:	8a 00                	mov    (%eax),%al
  80131c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80131e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801321:	8b 45 0c             	mov    0xc(%ebp),%eax
  801324:	01 c2                	add    %eax,%edx
  801326:	8a 45 eb             	mov    -0x15(%ebp),%al
  801329:	88 02                	mov    %al,(%edx)
		start++ ;
  80132b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80132e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801331:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801334:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801337:	7c c4                	jl     8012fd <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801339:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80133c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133f:	01 d0                	add    %edx,%eax
  801341:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801344:	90                   	nop
  801345:	c9                   	leave  
  801346:	c3                   	ret    

00801347 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801347:	55                   	push   %ebp
  801348:	89 e5                	mov    %esp,%ebp
  80134a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80134d:	ff 75 08             	pushl  0x8(%ebp)
  801350:	e8 c4 f9 ff ff       	call   800d19 <strlen>
  801355:	83 c4 04             	add    $0x4,%esp
  801358:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80135b:	ff 75 0c             	pushl  0xc(%ebp)
  80135e:	e8 b6 f9 ff ff       	call   800d19 <strlen>
  801363:	83 c4 04             	add    $0x4,%esp
  801366:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801369:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801370:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801377:	eb 17                	jmp    801390 <strcconcat+0x49>
		final[s] = str1[s] ;
  801379:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80137c:	8b 45 10             	mov    0x10(%ebp),%eax
  80137f:	01 c2                	add    %eax,%edx
  801381:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801384:	8b 45 08             	mov    0x8(%ebp),%eax
  801387:	01 c8                	add    %ecx,%eax
  801389:	8a 00                	mov    (%eax),%al
  80138b:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80138d:	ff 45 fc             	incl   -0x4(%ebp)
  801390:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801393:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801396:	7c e1                	jl     801379 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801398:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80139f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013a6:	eb 1f                	jmp    8013c7 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013ab:	8d 50 01             	lea    0x1(%eax),%edx
  8013ae:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013b1:	89 c2                	mov    %eax,%edx
  8013b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b6:	01 c2                	add    %eax,%edx
  8013b8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013be:	01 c8                	add    %ecx,%eax
  8013c0:	8a 00                	mov    (%eax),%al
  8013c2:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013c4:	ff 45 f8             	incl   -0x8(%ebp)
  8013c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013ca:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013cd:	7c d9                	jl     8013a8 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013cf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8013d5:	01 d0                	add    %edx,%eax
  8013d7:	c6 00 00             	movb   $0x0,(%eax)
}
  8013da:	90                   	nop
  8013db:	c9                   	leave  
  8013dc:	c3                   	ret    

008013dd <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013dd:	55                   	push   %ebp
  8013de:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8013e3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ec:	8b 00                	mov    (%eax),%eax
  8013ee:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f8:	01 d0                	add    %edx,%eax
  8013fa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801400:	eb 0c                	jmp    80140e <strsplit+0x31>
			*string++ = 0;
  801402:	8b 45 08             	mov    0x8(%ebp),%eax
  801405:	8d 50 01             	lea    0x1(%eax),%edx
  801408:	89 55 08             	mov    %edx,0x8(%ebp)
  80140b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80140e:	8b 45 08             	mov    0x8(%ebp),%eax
  801411:	8a 00                	mov    (%eax),%al
  801413:	84 c0                	test   %al,%al
  801415:	74 18                	je     80142f <strsplit+0x52>
  801417:	8b 45 08             	mov    0x8(%ebp),%eax
  80141a:	8a 00                	mov    (%eax),%al
  80141c:	0f be c0             	movsbl %al,%eax
  80141f:	50                   	push   %eax
  801420:	ff 75 0c             	pushl  0xc(%ebp)
  801423:	e8 83 fa ff ff       	call   800eab <strchr>
  801428:	83 c4 08             	add    $0x8,%esp
  80142b:	85 c0                	test   %eax,%eax
  80142d:	75 d3                	jne    801402 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80142f:	8b 45 08             	mov    0x8(%ebp),%eax
  801432:	8a 00                	mov    (%eax),%al
  801434:	84 c0                	test   %al,%al
  801436:	74 5a                	je     801492 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801438:	8b 45 14             	mov    0x14(%ebp),%eax
  80143b:	8b 00                	mov    (%eax),%eax
  80143d:	83 f8 0f             	cmp    $0xf,%eax
  801440:	75 07                	jne    801449 <strsplit+0x6c>
		{
			return 0;
  801442:	b8 00 00 00 00       	mov    $0x0,%eax
  801447:	eb 66                	jmp    8014af <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801449:	8b 45 14             	mov    0x14(%ebp),%eax
  80144c:	8b 00                	mov    (%eax),%eax
  80144e:	8d 48 01             	lea    0x1(%eax),%ecx
  801451:	8b 55 14             	mov    0x14(%ebp),%edx
  801454:	89 0a                	mov    %ecx,(%edx)
  801456:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80145d:	8b 45 10             	mov    0x10(%ebp),%eax
  801460:	01 c2                	add    %eax,%edx
  801462:	8b 45 08             	mov    0x8(%ebp),%eax
  801465:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801467:	eb 03                	jmp    80146c <strsplit+0x8f>
			string++;
  801469:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80146c:	8b 45 08             	mov    0x8(%ebp),%eax
  80146f:	8a 00                	mov    (%eax),%al
  801471:	84 c0                	test   %al,%al
  801473:	74 8b                	je     801400 <strsplit+0x23>
  801475:	8b 45 08             	mov    0x8(%ebp),%eax
  801478:	8a 00                	mov    (%eax),%al
  80147a:	0f be c0             	movsbl %al,%eax
  80147d:	50                   	push   %eax
  80147e:	ff 75 0c             	pushl  0xc(%ebp)
  801481:	e8 25 fa ff ff       	call   800eab <strchr>
  801486:	83 c4 08             	add    $0x8,%esp
  801489:	85 c0                	test   %eax,%eax
  80148b:	74 dc                	je     801469 <strsplit+0x8c>
			string++;
	}
  80148d:	e9 6e ff ff ff       	jmp    801400 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801492:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801493:	8b 45 14             	mov    0x14(%ebp),%eax
  801496:	8b 00                	mov    (%eax),%eax
  801498:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80149f:	8b 45 10             	mov    0x10(%ebp),%eax
  8014a2:	01 d0                	add    %edx,%eax
  8014a4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014aa:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014af:	c9                   	leave  
  8014b0:	c3                   	ret    

008014b1 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014b1:	55                   	push   %ebp
  8014b2:	89 e5                	mov    %esp,%ebp
  8014b4:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ba:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014bd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014c4:	eb 4a                	jmp    801510 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014c6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cc:	01 c2                	add    %eax,%edx
  8014ce:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d4:	01 c8                	add    %ecx,%eax
  8014d6:	8a 00                	mov    (%eax),%al
  8014d8:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014da:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e0:	01 d0                	add    %edx,%eax
  8014e2:	8a 00                	mov    (%eax),%al
  8014e4:	3c 40                	cmp    $0x40,%al
  8014e6:	7e 25                	jle    80150d <str2lower+0x5c>
  8014e8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ee:	01 d0                	add    %edx,%eax
  8014f0:	8a 00                	mov    (%eax),%al
  8014f2:	3c 5a                	cmp    $0x5a,%al
  8014f4:	7f 17                	jg     80150d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014f6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fc:	01 d0                	add    %edx,%eax
  8014fe:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801501:	8b 55 08             	mov    0x8(%ebp),%edx
  801504:	01 ca                	add    %ecx,%edx
  801506:	8a 12                	mov    (%edx),%dl
  801508:	83 c2 20             	add    $0x20,%edx
  80150b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80150d:	ff 45 fc             	incl   -0x4(%ebp)
  801510:	ff 75 0c             	pushl  0xc(%ebp)
  801513:	e8 01 f8 ff ff       	call   800d19 <strlen>
  801518:	83 c4 04             	add    $0x4,%esp
  80151b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80151e:	7f a6                	jg     8014c6 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801520:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801523:	c9                   	leave  
  801524:	c3                   	ret    

00801525 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801525:	55                   	push   %ebp
  801526:	89 e5                	mov    %esp,%ebp
  801528:	57                   	push   %edi
  801529:	56                   	push   %esi
  80152a:	53                   	push   %ebx
  80152b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80152e:	8b 45 08             	mov    0x8(%ebp),%eax
  801531:	8b 55 0c             	mov    0xc(%ebp),%edx
  801534:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801537:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80153a:	8b 7d 18             	mov    0x18(%ebp),%edi
  80153d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801540:	cd 30                	int    $0x30
  801542:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801545:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801548:	83 c4 10             	add    $0x10,%esp
  80154b:	5b                   	pop    %ebx
  80154c:	5e                   	pop    %esi
  80154d:	5f                   	pop    %edi
  80154e:	5d                   	pop    %ebp
  80154f:	c3                   	ret    

00801550 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801550:	55                   	push   %ebp
  801551:	89 e5                	mov    %esp,%ebp
  801553:	83 ec 04             	sub    $0x4,%esp
  801556:	8b 45 10             	mov    0x10(%ebp),%eax
  801559:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80155c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80155f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801563:	8b 45 08             	mov    0x8(%ebp),%eax
  801566:	6a 00                	push   $0x0
  801568:	51                   	push   %ecx
  801569:	52                   	push   %edx
  80156a:	ff 75 0c             	pushl  0xc(%ebp)
  80156d:	50                   	push   %eax
  80156e:	6a 00                	push   $0x0
  801570:	e8 b0 ff ff ff       	call   801525 <syscall>
  801575:	83 c4 18             	add    $0x18,%esp
}
  801578:	90                   	nop
  801579:	c9                   	leave  
  80157a:	c3                   	ret    

0080157b <sys_cgetc>:

int
sys_cgetc(void)
{
  80157b:	55                   	push   %ebp
  80157c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80157e:	6a 00                	push   $0x0
  801580:	6a 00                	push   $0x0
  801582:	6a 00                	push   $0x0
  801584:	6a 00                	push   $0x0
  801586:	6a 00                	push   $0x0
  801588:	6a 02                	push   $0x2
  80158a:	e8 96 ff ff ff       	call   801525 <syscall>
  80158f:	83 c4 18             	add    $0x18,%esp
}
  801592:	c9                   	leave  
  801593:	c3                   	ret    

00801594 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801594:	55                   	push   %ebp
  801595:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801597:	6a 00                	push   $0x0
  801599:	6a 00                	push   $0x0
  80159b:	6a 00                	push   $0x0
  80159d:	6a 00                	push   $0x0
  80159f:	6a 00                	push   $0x0
  8015a1:	6a 03                	push   $0x3
  8015a3:	e8 7d ff ff ff       	call   801525 <syscall>
  8015a8:	83 c4 18             	add    $0x18,%esp
}
  8015ab:	90                   	nop
  8015ac:	c9                   	leave  
  8015ad:	c3                   	ret    

008015ae <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015ae:	55                   	push   %ebp
  8015af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015b1:	6a 00                	push   $0x0
  8015b3:	6a 00                	push   $0x0
  8015b5:	6a 00                	push   $0x0
  8015b7:	6a 00                	push   $0x0
  8015b9:	6a 00                	push   $0x0
  8015bb:	6a 04                	push   $0x4
  8015bd:	e8 63 ff ff ff       	call   801525 <syscall>
  8015c2:	83 c4 18             	add    $0x18,%esp
}
  8015c5:	90                   	nop
  8015c6:	c9                   	leave  
  8015c7:	c3                   	ret    

008015c8 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015c8:	55                   	push   %ebp
  8015c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d1:	6a 00                	push   $0x0
  8015d3:	6a 00                	push   $0x0
  8015d5:	6a 00                	push   $0x0
  8015d7:	52                   	push   %edx
  8015d8:	50                   	push   %eax
  8015d9:	6a 08                	push   $0x8
  8015db:	e8 45 ff ff ff       	call   801525 <syscall>
  8015e0:	83 c4 18             	add    $0x18,%esp
}
  8015e3:	c9                   	leave  
  8015e4:	c3                   	ret    

008015e5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015e5:	55                   	push   %ebp
  8015e6:	89 e5                	mov    %esp,%ebp
  8015e8:	56                   	push   %esi
  8015e9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015ea:	8b 75 18             	mov    0x18(%ebp),%esi
  8015ed:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015f0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f9:	56                   	push   %esi
  8015fa:	53                   	push   %ebx
  8015fb:	51                   	push   %ecx
  8015fc:	52                   	push   %edx
  8015fd:	50                   	push   %eax
  8015fe:	6a 09                	push   $0x9
  801600:	e8 20 ff ff ff       	call   801525 <syscall>
  801605:	83 c4 18             	add    $0x18,%esp
}
  801608:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80160b:	5b                   	pop    %ebx
  80160c:	5e                   	pop    %esi
  80160d:	5d                   	pop    %ebp
  80160e:	c3                   	ret    

0080160f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80160f:	55                   	push   %ebp
  801610:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	6a 00                	push   $0x0
  80161a:	ff 75 08             	pushl  0x8(%ebp)
  80161d:	6a 0a                	push   $0xa
  80161f:	e8 01 ff ff ff       	call   801525 <syscall>
  801624:	83 c4 18             	add    $0x18,%esp
}
  801627:	c9                   	leave  
  801628:	c3                   	ret    

00801629 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801629:	55                   	push   %ebp
  80162a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 00                	push   $0x0
  801632:	ff 75 0c             	pushl  0xc(%ebp)
  801635:	ff 75 08             	pushl  0x8(%ebp)
  801638:	6a 0b                	push   $0xb
  80163a:	e8 e6 fe ff ff       	call   801525 <syscall>
  80163f:	83 c4 18             	add    $0x18,%esp
}
  801642:	c9                   	leave  
  801643:	c3                   	ret    

00801644 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801644:	55                   	push   %ebp
  801645:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801647:	6a 00                	push   $0x0
  801649:	6a 00                	push   $0x0
  80164b:	6a 00                	push   $0x0
  80164d:	6a 00                	push   $0x0
  80164f:	6a 00                	push   $0x0
  801651:	6a 0c                	push   $0xc
  801653:	e8 cd fe ff ff       	call   801525 <syscall>
  801658:	83 c4 18             	add    $0x18,%esp
}
  80165b:	c9                   	leave  
  80165c:	c3                   	ret    

0080165d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80165d:	55                   	push   %ebp
  80165e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801660:	6a 00                	push   $0x0
  801662:	6a 00                	push   $0x0
  801664:	6a 00                	push   $0x0
  801666:	6a 00                	push   $0x0
  801668:	6a 00                	push   $0x0
  80166a:	6a 0d                	push   $0xd
  80166c:	e8 b4 fe ff ff       	call   801525 <syscall>
  801671:	83 c4 18             	add    $0x18,%esp
}
  801674:	c9                   	leave  
  801675:	c3                   	ret    

00801676 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801676:	55                   	push   %ebp
  801677:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801679:	6a 00                	push   $0x0
  80167b:	6a 00                	push   $0x0
  80167d:	6a 00                	push   $0x0
  80167f:	6a 00                	push   $0x0
  801681:	6a 00                	push   $0x0
  801683:	6a 0e                	push   $0xe
  801685:	e8 9b fe ff ff       	call   801525 <syscall>
  80168a:	83 c4 18             	add    $0x18,%esp
}
  80168d:	c9                   	leave  
  80168e:	c3                   	ret    

0080168f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80168f:	55                   	push   %ebp
  801690:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801692:	6a 00                	push   $0x0
  801694:	6a 00                	push   $0x0
  801696:	6a 00                	push   $0x0
  801698:	6a 00                	push   $0x0
  80169a:	6a 00                	push   $0x0
  80169c:	6a 0f                	push   $0xf
  80169e:	e8 82 fe ff ff       	call   801525 <syscall>
  8016a3:	83 c4 18             	add    $0x18,%esp
}
  8016a6:	c9                   	leave  
  8016a7:	c3                   	ret    

008016a8 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016a8:	55                   	push   %ebp
  8016a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	6a 00                	push   $0x0
  8016b1:	6a 00                	push   $0x0
  8016b3:	ff 75 08             	pushl  0x8(%ebp)
  8016b6:	6a 10                	push   $0x10
  8016b8:	e8 68 fe ff ff       	call   801525 <syscall>
  8016bd:	83 c4 18             	add    $0x18,%esp
}
  8016c0:	c9                   	leave  
  8016c1:	c3                   	ret    

008016c2 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016c2:	55                   	push   %ebp
  8016c3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016c5:	6a 00                	push   $0x0
  8016c7:	6a 00                	push   $0x0
  8016c9:	6a 00                	push   $0x0
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 00                	push   $0x0
  8016cf:	6a 11                	push   $0x11
  8016d1:	e8 4f fe ff ff       	call   801525 <syscall>
  8016d6:	83 c4 18             	add    $0x18,%esp
}
  8016d9:	90                   	nop
  8016da:	c9                   	leave  
  8016db:	c3                   	ret    

008016dc <sys_cputc>:

void
sys_cputc(const char c)
{
  8016dc:	55                   	push   %ebp
  8016dd:	89 e5                	mov    %esp,%ebp
  8016df:	83 ec 04             	sub    $0x4,%esp
  8016e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016e8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016ec:	6a 00                	push   $0x0
  8016ee:	6a 00                	push   $0x0
  8016f0:	6a 00                	push   $0x0
  8016f2:	6a 00                	push   $0x0
  8016f4:	50                   	push   %eax
  8016f5:	6a 01                	push   $0x1
  8016f7:	e8 29 fe ff ff       	call   801525 <syscall>
  8016fc:	83 c4 18             	add    $0x18,%esp
}
  8016ff:	90                   	nop
  801700:	c9                   	leave  
  801701:	c3                   	ret    

00801702 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801702:	55                   	push   %ebp
  801703:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801705:	6a 00                	push   $0x0
  801707:	6a 00                	push   $0x0
  801709:	6a 00                	push   $0x0
  80170b:	6a 00                	push   $0x0
  80170d:	6a 00                	push   $0x0
  80170f:	6a 14                	push   $0x14
  801711:	e8 0f fe ff ff       	call   801525 <syscall>
  801716:	83 c4 18             	add    $0x18,%esp
}
  801719:	90                   	nop
  80171a:	c9                   	leave  
  80171b:	c3                   	ret    

0080171c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80171c:	55                   	push   %ebp
  80171d:	89 e5                	mov    %esp,%ebp
  80171f:	83 ec 04             	sub    $0x4,%esp
  801722:	8b 45 10             	mov    0x10(%ebp),%eax
  801725:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801728:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80172b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80172f:	8b 45 08             	mov    0x8(%ebp),%eax
  801732:	6a 00                	push   $0x0
  801734:	51                   	push   %ecx
  801735:	52                   	push   %edx
  801736:	ff 75 0c             	pushl  0xc(%ebp)
  801739:	50                   	push   %eax
  80173a:	6a 15                	push   $0x15
  80173c:	e8 e4 fd ff ff       	call   801525 <syscall>
  801741:	83 c4 18             	add    $0x18,%esp
}
  801744:	c9                   	leave  
  801745:	c3                   	ret    

00801746 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801746:	55                   	push   %ebp
  801747:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801749:	8b 55 10             	mov    0x10(%ebp),%edx
  80174c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174f:	6a 00                	push   $0x0
  801751:	6a 00                	push   $0x0
  801753:	52                   	push   %edx
  801754:	50                   	push   %eax
  801755:	ff 75 08             	pushl  0x8(%ebp)
  801758:	6a 16                	push   $0x16
  80175a:	e8 c6 fd ff ff       	call   801525 <syscall>
  80175f:	83 c4 18             	add    $0x18,%esp
}
  801762:	c9                   	leave  
  801763:	c3                   	ret    

00801764 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801764:	55                   	push   %ebp
  801765:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801767:	8b 55 0c             	mov    0xc(%ebp),%edx
  80176a:	8b 45 08             	mov    0x8(%ebp),%eax
  80176d:	6a 00                	push   $0x0
  80176f:	6a 00                	push   $0x0
  801771:	6a 00                	push   $0x0
  801773:	52                   	push   %edx
  801774:	50                   	push   %eax
  801775:	6a 17                	push   $0x17
  801777:	e8 a9 fd ff ff       	call   801525 <syscall>
  80177c:	83 c4 18             	add    $0x18,%esp
}
  80177f:	c9                   	leave  
  801780:	c3                   	ret    

00801781 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801781:	55                   	push   %ebp
  801782:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801784:	8b 55 0c             	mov    0xc(%ebp),%edx
  801787:	8b 45 08             	mov    0x8(%ebp),%eax
  80178a:	6a 00                	push   $0x0
  80178c:	6a 00                	push   $0x0
  80178e:	6a 00                	push   $0x0
  801790:	52                   	push   %edx
  801791:	50                   	push   %eax
  801792:	6a 18                	push   $0x18
  801794:	e8 8c fd ff ff       	call   801525 <syscall>
  801799:	83 c4 18             	add    $0x18,%esp
}
  80179c:	c9                   	leave  
  80179d:	c3                   	ret    

0080179e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80179e:	55                   	push   %ebp
  80179f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a4:	6a 00                	push   $0x0
  8017a6:	ff 75 14             	pushl  0x14(%ebp)
  8017a9:	ff 75 10             	pushl  0x10(%ebp)
  8017ac:	ff 75 0c             	pushl  0xc(%ebp)
  8017af:	50                   	push   %eax
  8017b0:	6a 19                	push   $0x19
  8017b2:	e8 6e fd ff ff       	call   801525 <syscall>
  8017b7:	83 c4 18             	add    $0x18,%esp
}
  8017ba:	c9                   	leave  
  8017bb:	c3                   	ret    

008017bc <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017bc:	55                   	push   %ebp
  8017bd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	6a 00                	push   $0x0
  8017c8:	6a 00                	push   $0x0
  8017ca:	50                   	push   %eax
  8017cb:	6a 1a                	push   $0x1a
  8017cd:	e8 53 fd ff ff       	call   801525 <syscall>
  8017d2:	83 c4 18             	add    $0x18,%esp
}
  8017d5:	90                   	nop
  8017d6:	c9                   	leave  
  8017d7:	c3                   	ret    

008017d8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017d8:	55                   	push   %ebp
  8017d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017db:	8b 45 08             	mov    0x8(%ebp),%eax
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	6a 00                	push   $0x0
  8017e4:	6a 00                	push   $0x0
  8017e6:	50                   	push   %eax
  8017e7:	6a 1b                	push   $0x1b
  8017e9:	e8 37 fd ff ff       	call   801525 <syscall>
  8017ee:	83 c4 18             	add    $0x18,%esp
}
  8017f1:	c9                   	leave  
  8017f2:	c3                   	ret    

008017f3 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017f3:	55                   	push   %ebp
  8017f4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	6a 05                	push   $0x5
  801802:	e8 1e fd ff ff       	call   801525 <syscall>
  801807:	83 c4 18             	add    $0x18,%esp
}
  80180a:	c9                   	leave  
  80180b:	c3                   	ret    

0080180c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80180c:	55                   	push   %ebp
  80180d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80180f:	6a 00                	push   $0x0
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 06                	push   $0x6
  80181b:	e8 05 fd ff ff       	call   801525 <syscall>
  801820:	83 c4 18             	add    $0x18,%esp
}
  801823:	c9                   	leave  
  801824:	c3                   	ret    

00801825 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801825:	55                   	push   %ebp
  801826:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801828:	6a 00                	push   $0x0
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	6a 00                	push   $0x0
  801832:	6a 07                	push   $0x7
  801834:	e8 ec fc ff ff       	call   801525 <syscall>
  801839:	83 c4 18             	add    $0x18,%esp
}
  80183c:	c9                   	leave  
  80183d:	c3                   	ret    

0080183e <sys_exit_env>:


void sys_exit_env(void)
{
  80183e:	55                   	push   %ebp
  80183f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801841:	6a 00                	push   $0x0
  801843:	6a 00                	push   $0x0
  801845:	6a 00                	push   $0x0
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	6a 1c                	push   $0x1c
  80184d:	e8 d3 fc ff ff       	call   801525 <syscall>
  801852:	83 c4 18             	add    $0x18,%esp
}
  801855:	90                   	nop
  801856:	c9                   	leave  
  801857:	c3                   	ret    

00801858 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801858:	55                   	push   %ebp
  801859:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80185b:	6a 00                	push   $0x0
  80185d:	6a 00                	push   $0x0
  80185f:	ff 75 10             	pushl  0x10(%ebp)
  801862:	ff 75 0c             	pushl  0xc(%ebp)
  801865:	ff 75 08             	pushl  0x8(%ebp)
  801868:	6a 13                	push   $0x13
  80186a:	e8 b6 fc ff ff       	call   801525 <syscall>
  80186f:	83 c4 18             	add    $0x18,%esp
	return ;
  801872:	90                   	nop
}
  801873:	c9                   	leave  
  801874:	c3                   	ret    

00801875 <sys_rcr2>:
uint32 sys_rcr2()
{
  801875:	55                   	push   %ebp
  801876:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801878:	6a 00                	push   $0x0
  80187a:	6a 00                	push   $0x0
  80187c:	6a 00                	push   $0x0
  80187e:	6a 00                	push   $0x0
  801880:	6a 00                	push   $0x0
  801882:	6a 1e                	push   $0x1e
  801884:	e8 9c fc ff ff       	call   801525 <syscall>
  801889:	83 c4 18             	add    $0x18,%esp
}
  80188c:	c9                   	leave  
  80188d:	c3                   	ret    

0080188e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80188e:	55                   	push   %ebp
  80188f:	89 e5                	mov    %esp,%ebp
  801891:	83 ec 04             	sub    $0x4,%esp
  801894:	8b 45 08             	mov    0x8(%ebp),%eax
  801897:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80189a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80189e:	6a 00                	push   $0x0
  8018a0:	6a 00                	push   $0x0
  8018a2:	6a 00                	push   $0x0
  8018a4:	6a 00                	push   $0x0
  8018a6:	50                   	push   %eax
  8018a7:	6a 1f                	push   $0x1f
  8018a9:	e8 77 fc ff ff       	call   801525 <syscall>
  8018ae:	83 c4 18             	add    $0x18,%esp
	return ;
  8018b1:	90                   	nop
}
  8018b2:	c9                   	leave  
  8018b3:	c3                   	ret    

008018b4 <rsttst>:
void rsttst()
{
  8018b4:	55                   	push   %ebp
  8018b5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018b7:	6a 00                	push   $0x0
  8018b9:	6a 00                	push   $0x0
  8018bb:	6a 00                	push   $0x0
  8018bd:	6a 00                	push   $0x0
  8018bf:	6a 00                	push   $0x0
  8018c1:	6a 21                	push   $0x21
  8018c3:	e8 5d fc ff ff       	call   801525 <syscall>
  8018c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8018cb:	90                   	nop
}
  8018cc:	c9                   	leave  
  8018cd:	c3                   	ret    

008018ce <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018ce:	55                   	push   %ebp
  8018cf:	89 e5                	mov    %esp,%ebp
  8018d1:	83 ec 04             	sub    $0x4,%esp
  8018d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8018d7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018da:	8b 55 18             	mov    0x18(%ebp),%edx
  8018dd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018e1:	52                   	push   %edx
  8018e2:	50                   	push   %eax
  8018e3:	ff 75 10             	pushl  0x10(%ebp)
  8018e6:	ff 75 0c             	pushl  0xc(%ebp)
  8018e9:	ff 75 08             	pushl  0x8(%ebp)
  8018ec:	6a 20                	push   $0x20
  8018ee:	e8 32 fc ff ff       	call   801525 <syscall>
  8018f3:	83 c4 18             	add    $0x18,%esp
	return ;
  8018f6:	90                   	nop
}
  8018f7:	c9                   	leave  
  8018f8:	c3                   	ret    

008018f9 <chktst>:
void chktst(uint32 n)
{
  8018f9:	55                   	push   %ebp
  8018fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	6a 00                	push   $0x0
  801902:	6a 00                	push   $0x0
  801904:	ff 75 08             	pushl  0x8(%ebp)
  801907:	6a 22                	push   $0x22
  801909:	e8 17 fc ff ff       	call   801525 <syscall>
  80190e:	83 c4 18             	add    $0x18,%esp
	return ;
  801911:	90                   	nop
}
  801912:	c9                   	leave  
  801913:	c3                   	ret    

00801914 <inctst>:

void inctst()
{
  801914:	55                   	push   %ebp
  801915:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801917:	6a 00                	push   $0x0
  801919:	6a 00                	push   $0x0
  80191b:	6a 00                	push   $0x0
  80191d:	6a 00                	push   $0x0
  80191f:	6a 00                	push   $0x0
  801921:	6a 23                	push   $0x23
  801923:	e8 fd fb ff ff       	call   801525 <syscall>
  801928:	83 c4 18             	add    $0x18,%esp
	return ;
  80192b:	90                   	nop
}
  80192c:	c9                   	leave  
  80192d:	c3                   	ret    

0080192e <gettst>:
uint32 gettst()
{
  80192e:	55                   	push   %ebp
  80192f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801931:	6a 00                	push   $0x0
  801933:	6a 00                	push   $0x0
  801935:	6a 00                	push   $0x0
  801937:	6a 00                	push   $0x0
  801939:	6a 00                	push   $0x0
  80193b:	6a 24                	push   $0x24
  80193d:	e8 e3 fb ff ff       	call   801525 <syscall>
  801942:	83 c4 18             	add    $0x18,%esp
}
  801945:	c9                   	leave  
  801946:	c3                   	ret    

00801947 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801947:	55                   	push   %ebp
  801948:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80194a:	6a 00                	push   $0x0
  80194c:	6a 00                	push   $0x0
  80194e:	6a 00                	push   $0x0
  801950:	6a 00                	push   $0x0
  801952:	6a 00                	push   $0x0
  801954:	6a 25                	push   $0x25
  801956:	e8 ca fb ff ff       	call   801525 <syscall>
  80195b:	83 c4 18             	add    $0x18,%esp
  80195e:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801963:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801968:	c9                   	leave  
  801969:	c3                   	ret    

0080196a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80196a:	55                   	push   %ebp
  80196b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80196d:	8b 45 08             	mov    0x8(%ebp),%eax
  801970:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801975:	6a 00                	push   $0x0
  801977:	6a 00                	push   $0x0
  801979:	6a 00                	push   $0x0
  80197b:	6a 00                	push   $0x0
  80197d:	ff 75 08             	pushl  0x8(%ebp)
  801980:	6a 26                	push   $0x26
  801982:	e8 9e fb ff ff       	call   801525 <syscall>
  801987:	83 c4 18             	add    $0x18,%esp
	return ;
  80198a:	90                   	nop
}
  80198b:	c9                   	leave  
  80198c:	c3                   	ret    

0080198d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80198d:	55                   	push   %ebp
  80198e:	89 e5                	mov    %esp,%ebp
  801990:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801991:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801994:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801997:	8b 55 0c             	mov    0xc(%ebp),%edx
  80199a:	8b 45 08             	mov    0x8(%ebp),%eax
  80199d:	6a 00                	push   $0x0
  80199f:	53                   	push   %ebx
  8019a0:	51                   	push   %ecx
  8019a1:	52                   	push   %edx
  8019a2:	50                   	push   %eax
  8019a3:	6a 27                	push   $0x27
  8019a5:	e8 7b fb ff ff       	call   801525 <syscall>
  8019aa:	83 c4 18             	add    $0x18,%esp
}
  8019ad:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019b0:	c9                   	leave  
  8019b1:	c3                   	ret    

008019b2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019b2:	55                   	push   %ebp
  8019b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019b5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019bb:	6a 00                	push   $0x0
  8019bd:	6a 00                	push   $0x0
  8019bf:	6a 00                	push   $0x0
  8019c1:	52                   	push   %edx
  8019c2:	50                   	push   %eax
  8019c3:	6a 28                	push   $0x28
  8019c5:	e8 5b fb ff ff       	call   801525 <syscall>
  8019ca:	83 c4 18             	add    $0x18,%esp
}
  8019cd:	c9                   	leave  
  8019ce:	c3                   	ret    

008019cf <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019cf:	55                   	push   %ebp
  8019d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019d2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019db:	6a 00                	push   $0x0
  8019dd:	51                   	push   %ecx
  8019de:	ff 75 10             	pushl  0x10(%ebp)
  8019e1:	52                   	push   %edx
  8019e2:	50                   	push   %eax
  8019e3:	6a 29                	push   $0x29
  8019e5:	e8 3b fb ff ff       	call   801525 <syscall>
  8019ea:	83 c4 18             	add    $0x18,%esp
}
  8019ed:	c9                   	leave  
  8019ee:	c3                   	ret    

008019ef <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019ef:	55                   	push   %ebp
  8019f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019f2:	6a 00                	push   $0x0
  8019f4:	6a 00                	push   $0x0
  8019f6:	ff 75 10             	pushl  0x10(%ebp)
  8019f9:	ff 75 0c             	pushl  0xc(%ebp)
  8019fc:	ff 75 08             	pushl  0x8(%ebp)
  8019ff:	6a 12                	push   $0x12
  801a01:	e8 1f fb ff ff       	call   801525 <syscall>
  801a06:	83 c4 18             	add    $0x18,%esp
	return ;
  801a09:	90                   	nop
}
  801a0a:	c9                   	leave  
  801a0b:	c3                   	ret    

00801a0c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a0c:	55                   	push   %ebp
  801a0d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a0f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a12:	8b 45 08             	mov    0x8(%ebp),%eax
  801a15:	6a 00                	push   $0x0
  801a17:	6a 00                	push   $0x0
  801a19:	6a 00                	push   $0x0
  801a1b:	52                   	push   %edx
  801a1c:	50                   	push   %eax
  801a1d:	6a 2a                	push   $0x2a
  801a1f:	e8 01 fb ff ff       	call   801525 <syscall>
  801a24:	83 c4 18             	add    $0x18,%esp
	return;
  801a27:	90                   	nop
}
  801a28:	c9                   	leave  
  801a29:	c3                   	ret    

00801a2a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a2a:	55                   	push   %ebp
  801a2b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a2d:	6a 00                	push   $0x0
  801a2f:	6a 00                	push   $0x0
  801a31:	6a 00                	push   $0x0
  801a33:	6a 00                	push   $0x0
  801a35:	6a 00                	push   $0x0
  801a37:	6a 2b                	push   $0x2b
  801a39:	e8 e7 fa ff ff       	call   801525 <syscall>
  801a3e:	83 c4 18             	add    $0x18,%esp
}
  801a41:	c9                   	leave  
  801a42:	c3                   	ret    

00801a43 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a43:	55                   	push   %ebp
  801a44:	89 e5                	mov    %esp,%ebp
  801a46:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a49:	83 ec 04             	sub    $0x4,%esp
  801a4c:	68 5b 26 80 00       	push   $0x80265b
  801a51:	68 0a 01 00 00       	push   $0x10a
  801a56:	68 6b 26 80 00       	push   $0x80266b
  801a5b:	e8 38 01 00 00       	call   801b98 <_panic>

00801a60 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a60:	55                   	push   %ebp
  801a61:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a63:	6a 00                	push   $0x0
  801a65:	6a 00                	push   $0x0
  801a67:	6a 00                	push   $0x0
  801a69:	ff 75 0c             	pushl  0xc(%ebp)
  801a6c:	ff 75 08             	pushl  0x8(%ebp)
  801a6f:	6a 33                	push   $0x33
  801a71:	e8 af fa ff ff       	call   801525 <syscall>
  801a76:	83 c4 18             	add    $0x18,%esp
	return;
  801a79:	90                   	nop
}
  801a7a:	c9                   	leave  
  801a7b:	c3                   	ret    

00801a7c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a7c:	55                   	push   %ebp
  801a7d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a7f:	6a 00                	push   $0x0
  801a81:	6a 00                	push   $0x0
  801a83:	6a 00                	push   $0x0
  801a85:	ff 75 0c             	pushl  0xc(%ebp)
  801a88:	ff 75 08             	pushl  0x8(%ebp)
  801a8b:	6a 34                	push   $0x34
  801a8d:	e8 93 fa ff ff       	call   801525 <syscall>
  801a92:	83 c4 18             	add    $0x18,%esp
	return ;
  801a95:	90                   	nop
}
  801a96:	c9                   	leave  
  801a97:	c3                   	ret    

00801a98 <env_sleep>:
#include <inc/lib.h>
#include <inc/timerreg.h>

void
env_sleep(uint32 approxMilliSeconds)
{
  801a98:	55                   	push   %ebp
  801a99:	89 e5                	mov    %esp,%ebp
  801a9b:	83 ec 30             	sub    $0x30,%esp
//	cprintf("%s go to sleep...\n", myEnv->prog_name);
	uint32 time_in_cycles=approxMilliSeconds*CYCLES_PER_MILLISEC;
  801a9e:	8b 55 08             	mov    0x8(%ebp),%edx
  801aa1:	89 d0                	mov    %edx,%eax
  801aa3:	c1 e0 02             	shl    $0x2,%eax
  801aa6:	01 d0                	add    %edx,%eax
  801aa8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aaf:	01 d0                	add    %edx,%eax
  801ab1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ab8:	01 d0                	add    %edx,%eax
  801aba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ac1:	01 d0                	add    %edx,%eax
  801ac3:	c1 e0 04             	shl    $0x4,%eax
  801ac6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 cycles_counter =0;
  801ac9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801ad0:	0f 31                	rdtsc  
  801ad2:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801ad5:	89 55 ec             	mov    %edx,-0x14(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801ad8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801adb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801ade:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801ae1:	89 55 f4             	mov    %edx,-0xc(%ebp)

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801ae4:	eb 46                	jmp    801b2c <env_sleep+0x94>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  801ae6:	0f 31                	rdtsc  
  801ae8:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801aeb:	89 55 d4             	mov    %edx,-0x2c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  801aee:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801af1:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801af4:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801af7:	89 55 e4             	mov    %edx,-0x1c(%ebp)

		// update the cycles_count
		#define M32 0xffffffff
		// subtract basetime from current time
		struct uint64 res;
		res.low = (currentTime.low - baseTime.low) & M32;
  801afa:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801afd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b00:	29 c2                	sub    %eax,%edx
  801b02:	89 d0                	mov    %edx,%eax
  801b04:	89 45 d8             	mov    %eax,-0x28(%ebp)
		res.hi = (currentTime.hi - baseTime.hi - (res.low > currentTime.low)) & M32;
  801b07:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b0a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b0d:	89 d1                	mov    %edx,%ecx
  801b0f:	29 c1                	sub    %eax,%ecx
  801b11:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801b14:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b17:	39 c2                	cmp    %eax,%edx
  801b19:	0f 97 c0             	seta   %al
  801b1c:	0f b6 c0             	movzbl %al,%eax
  801b1f:	29 c1                	sub    %eax,%ecx
  801b21:	89 c8                	mov    %ecx,%eax
  801b23:	89 45 dc             	mov    %eax,-0x24(%ebp)

		//update cycles_count with result
		cycles_counter = res.low;
  801b26:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b29:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 cycles_counter =0;

	/*2024*/ //USE A USER-SIDE VERSION OF THIS FUNCTION TO AVOID SLOW-DOWN THE PERFORMANCE DUE SYS_CALL (el7 :))
	//struct uint64 baseTime = sys_get_virtual_time() ;
	struct uint64 baseTime = get_virtual_time() ;
	while(cycles_counter<time_in_cycles)
  801b2c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b2f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801b32:	72 b2                	jb     801ae6 <env_sleep+0x4e>
//				,cycles_counter
//				);
	}
	//cprintf("%s [%d] wake up now!\n", myEnv->prog_name, myEnv->env_id);

}
  801b34:	90                   	nop
  801b35:	c9                   	leave  
  801b36:	c3                   	ret    

00801b37 <busy_wait>:

//2017
uint32 busy_wait(uint32 loopMax)
{
  801b37:	55                   	push   %ebp
  801b38:	89 e5                	mov    %esp,%ebp
  801b3a:	83 ec 10             	sub    $0x10,%esp
	uint32 i = 0 ;
  801b3d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	while (i < loopMax) i++;
  801b44:	eb 03                	jmp    801b49 <busy_wait+0x12>
  801b46:	ff 45 fc             	incl   -0x4(%ebp)
  801b49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b4c:	3b 45 08             	cmp    0x8(%ebp),%eax
  801b4f:	72 f5                	jb     801b46 <busy_wait+0xf>
	return i;
  801b51:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801b54:	c9                   	leave  
  801b55:	c3                   	ret    

00801b56 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  801b56:	55                   	push   %ebp
  801b57:	89 e5                	mov    %esp,%ebp
  801b59:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  801b5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5f:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  801b62:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  801b66:	83 ec 0c             	sub    $0xc,%esp
  801b69:	50                   	push   %eax
  801b6a:	e8 6d fb ff ff       	call   8016dc <sys_cputc>
  801b6f:	83 c4 10             	add    $0x10,%esp
}
  801b72:	90                   	nop
  801b73:	c9                   	leave  
  801b74:	c3                   	ret    

00801b75 <getchar>:


int
getchar(void)
{
  801b75:	55                   	push   %ebp
  801b76:	89 e5                	mov    %esp,%ebp
  801b78:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  801b7b:	e8 fb f9 ff ff       	call   80157b <sys_cgetc>
  801b80:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b83:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801b87:	74 f2                	je     801b7b <getchar+0x6>
	return c;
  801b89:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801b8c:	c9                   	leave  
  801b8d:	c3                   	ret    

00801b8e <iscons>:

int iscons(int fdnum)
{
  801b8e:	55                   	push   %ebp
  801b8f:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  801b91:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b96:	5d                   	pop    %ebp
  801b97:	c3                   	ret    

00801b98 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801b98:	55                   	push   %ebp
  801b99:	89 e5                	mov    %esp,%ebp
  801b9b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801b9e:	8d 45 10             	lea    0x10(%ebp),%eax
  801ba1:	83 c0 04             	add    $0x4,%eax
  801ba4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801ba7:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801bac:	85 c0                	test   %eax,%eax
  801bae:	74 16                	je     801bc6 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801bb0:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801bb5:	83 ec 08             	sub    $0x8,%esp
  801bb8:	50                   	push   %eax
  801bb9:	68 7c 26 80 00       	push   $0x80267c
  801bbe:	e8 75 e8 ff ff       	call   800438 <cprintf>
  801bc3:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801bc6:	a1 04 30 80 00       	mov    0x803004,%eax
  801bcb:	83 ec 0c             	sub    $0xc,%esp
  801bce:	ff 75 0c             	pushl  0xc(%ebp)
  801bd1:	ff 75 08             	pushl  0x8(%ebp)
  801bd4:	50                   	push   %eax
  801bd5:	68 84 26 80 00       	push   $0x802684
  801bda:	6a 74                	push   $0x74
  801bdc:	e8 84 e8 ff ff       	call   800465 <cprintf_colored>
  801be1:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801be4:	8b 45 10             	mov    0x10(%ebp),%eax
  801be7:	83 ec 08             	sub    $0x8,%esp
  801bea:	ff 75 f4             	pushl  -0xc(%ebp)
  801bed:	50                   	push   %eax
  801bee:	e8 d6 e7 ff ff       	call   8003c9 <vcprintf>
  801bf3:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801bf6:	83 ec 08             	sub    $0x8,%esp
  801bf9:	6a 00                	push   $0x0
  801bfb:	68 ac 26 80 00       	push   $0x8026ac
  801c00:	e8 c4 e7 ff ff       	call   8003c9 <vcprintf>
  801c05:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801c08:	e8 3d e7 ff ff       	call   80034a <exit>

	// should not return here
	while (1) ;
  801c0d:	eb fe                	jmp    801c0d <_panic+0x75>

00801c0f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801c0f:	55                   	push   %ebp
  801c10:	89 e5                	mov    %esp,%ebp
  801c12:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801c15:	a1 20 30 80 00       	mov    0x803020,%eax
  801c1a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c20:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c23:	39 c2                	cmp    %eax,%edx
  801c25:	74 14                	je     801c3b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801c27:	83 ec 04             	sub    $0x4,%esp
  801c2a:	68 b0 26 80 00       	push   $0x8026b0
  801c2f:	6a 26                	push   $0x26
  801c31:	68 fc 26 80 00       	push   $0x8026fc
  801c36:	e8 5d ff ff ff       	call   801b98 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801c3b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801c42:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c49:	e9 c5 00 00 00       	jmp    801d13 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801c4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c51:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c58:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5b:	01 d0                	add    %edx,%eax
  801c5d:	8b 00                	mov    (%eax),%eax
  801c5f:	85 c0                	test   %eax,%eax
  801c61:	75 08                	jne    801c6b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801c63:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801c66:	e9 a5 00 00 00       	jmp    801d10 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801c6b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c72:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801c79:	eb 69                	jmp    801ce4 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801c7b:	a1 20 30 80 00       	mov    0x803020,%eax
  801c80:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801c86:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c89:	89 d0                	mov    %edx,%eax
  801c8b:	01 c0                	add    %eax,%eax
  801c8d:	01 d0                	add    %edx,%eax
  801c8f:	c1 e0 03             	shl    $0x3,%eax
  801c92:	01 c8                	add    %ecx,%eax
  801c94:	8a 40 04             	mov    0x4(%eax),%al
  801c97:	84 c0                	test   %al,%al
  801c99:	75 46                	jne    801ce1 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c9b:	a1 20 30 80 00       	mov    0x803020,%eax
  801ca0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801ca6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801ca9:	89 d0                	mov    %edx,%eax
  801cab:	01 c0                	add    %eax,%eax
  801cad:	01 d0                	add    %edx,%eax
  801caf:	c1 e0 03             	shl    $0x3,%eax
  801cb2:	01 c8                	add    %ecx,%eax
  801cb4:	8b 00                	mov    (%eax),%eax
  801cb6:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801cb9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cbc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801cc1:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801cc3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cc6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd0:	01 c8                	add    %ecx,%eax
  801cd2:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801cd4:	39 c2                	cmp    %eax,%edx
  801cd6:	75 09                	jne    801ce1 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801cd8:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801cdf:	eb 15                	jmp    801cf6 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ce1:	ff 45 e8             	incl   -0x18(%ebp)
  801ce4:	a1 20 30 80 00       	mov    0x803020,%eax
  801ce9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801cef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cf2:	39 c2                	cmp    %eax,%edx
  801cf4:	77 85                	ja     801c7b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801cf6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801cfa:	75 14                	jne    801d10 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801cfc:	83 ec 04             	sub    $0x4,%esp
  801cff:	68 08 27 80 00       	push   $0x802708
  801d04:	6a 3a                	push   $0x3a
  801d06:	68 fc 26 80 00       	push   $0x8026fc
  801d0b:	e8 88 fe ff ff       	call   801b98 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801d10:	ff 45 f0             	incl   -0x10(%ebp)
  801d13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d16:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801d19:	0f 8c 2f ff ff ff    	jl     801c4e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801d1f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d26:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801d2d:	eb 26                	jmp    801d55 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801d2f:	a1 20 30 80 00       	mov    0x803020,%eax
  801d34:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801d3a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d3d:	89 d0                	mov    %edx,%eax
  801d3f:	01 c0                	add    %eax,%eax
  801d41:	01 d0                	add    %edx,%eax
  801d43:	c1 e0 03             	shl    $0x3,%eax
  801d46:	01 c8                	add    %ecx,%eax
  801d48:	8a 40 04             	mov    0x4(%eax),%al
  801d4b:	3c 01                	cmp    $0x1,%al
  801d4d:	75 03                	jne    801d52 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801d4f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d52:	ff 45 e0             	incl   -0x20(%ebp)
  801d55:	a1 20 30 80 00       	mov    0x803020,%eax
  801d5a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801d60:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d63:	39 c2                	cmp    %eax,%edx
  801d65:	77 c8                	ja     801d2f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801d67:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d6a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801d6d:	74 14                	je     801d83 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801d6f:	83 ec 04             	sub    $0x4,%esp
  801d72:	68 5c 27 80 00       	push   $0x80275c
  801d77:	6a 44                	push   $0x44
  801d79:	68 fc 26 80 00       	push   $0x8026fc
  801d7e:	e8 15 fe ff ff       	call   801b98 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801d83:	90                   	nop
  801d84:	c9                   	leave  
  801d85:	c3                   	ret    
  801d86:	66 90                	xchg   %ax,%ax

00801d88 <__udivdi3>:
  801d88:	55                   	push   %ebp
  801d89:	57                   	push   %edi
  801d8a:	56                   	push   %esi
  801d8b:	53                   	push   %ebx
  801d8c:	83 ec 1c             	sub    $0x1c,%esp
  801d8f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801d93:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801d97:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801d9b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801d9f:	89 ca                	mov    %ecx,%edx
  801da1:	89 f8                	mov    %edi,%eax
  801da3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801da7:	85 f6                	test   %esi,%esi
  801da9:	75 2d                	jne    801dd8 <__udivdi3+0x50>
  801dab:	39 cf                	cmp    %ecx,%edi
  801dad:	77 65                	ja     801e14 <__udivdi3+0x8c>
  801daf:	89 fd                	mov    %edi,%ebp
  801db1:	85 ff                	test   %edi,%edi
  801db3:	75 0b                	jne    801dc0 <__udivdi3+0x38>
  801db5:	b8 01 00 00 00       	mov    $0x1,%eax
  801dba:	31 d2                	xor    %edx,%edx
  801dbc:	f7 f7                	div    %edi
  801dbe:	89 c5                	mov    %eax,%ebp
  801dc0:	31 d2                	xor    %edx,%edx
  801dc2:	89 c8                	mov    %ecx,%eax
  801dc4:	f7 f5                	div    %ebp
  801dc6:	89 c1                	mov    %eax,%ecx
  801dc8:	89 d8                	mov    %ebx,%eax
  801dca:	f7 f5                	div    %ebp
  801dcc:	89 cf                	mov    %ecx,%edi
  801dce:	89 fa                	mov    %edi,%edx
  801dd0:	83 c4 1c             	add    $0x1c,%esp
  801dd3:	5b                   	pop    %ebx
  801dd4:	5e                   	pop    %esi
  801dd5:	5f                   	pop    %edi
  801dd6:	5d                   	pop    %ebp
  801dd7:	c3                   	ret    
  801dd8:	39 ce                	cmp    %ecx,%esi
  801dda:	77 28                	ja     801e04 <__udivdi3+0x7c>
  801ddc:	0f bd fe             	bsr    %esi,%edi
  801ddf:	83 f7 1f             	xor    $0x1f,%edi
  801de2:	75 40                	jne    801e24 <__udivdi3+0x9c>
  801de4:	39 ce                	cmp    %ecx,%esi
  801de6:	72 0a                	jb     801df2 <__udivdi3+0x6a>
  801de8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801dec:	0f 87 9e 00 00 00    	ja     801e90 <__udivdi3+0x108>
  801df2:	b8 01 00 00 00       	mov    $0x1,%eax
  801df7:	89 fa                	mov    %edi,%edx
  801df9:	83 c4 1c             	add    $0x1c,%esp
  801dfc:	5b                   	pop    %ebx
  801dfd:	5e                   	pop    %esi
  801dfe:	5f                   	pop    %edi
  801dff:	5d                   	pop    %ebp
  801e00:	c3                   	ret    
  801e01:	8d 76 00             	lea    0x0(%esi),%esi
  801e04:	31 ff                	xor    %edi,%edi
  801e06:	31 c0                	xor    %eax,%eax
  801e08:	89 fa                	mov    %edi,%edx
  801e0a:	83 c4 1c             	add    $0x1c,%esp
  801e0d:	5b                   	pop    %ebx
  801e0e:	5e                   	pop    %esi
  801e0f:	5f                   	pop    %edi
  801e10:	5d                   	pop    %ebp
  801e11:	c3                   	ret    
  801e12:	66 90                	xchg   %ax,%ax
  801e14:	89 d8                	mov    %ebx,%eax
  801e16:	f7 f7                	div    %edi
  801e18:	31 ff                	xor    %edi,%edi
  801e1a:	89 fa                	mov    %edi,%edx
  801e1c:	83 c4 1c             	add    $0x1c,%esp
  801e1f:	5b                   	pop    %ebx
  801e20:	5e                   	pop    %esi
  801e21:	5f                   	pop    %edi
  801e22:	5d                   	pop    %ebp
  801e23:	c3                   	ret    
  801e24:	bd 20 00 00 00       	mov    $0x20,%ebp
  801e29:	89 eb                	mov    %ebp,%ebx
  801e2b:	29 fb                	sub    %edi,%ebx
  801e2d:	89 f9                	mov    %edi,%ecx
  801e2f:	d3 e6                	shl    %cl,%esi
  801e31:	89 c5                	mov    %eax,%ebp
  801e33:	88 d9                	mov    %bl,%cl
  801e35:	d3 ed                	shr    %cl,%ebp
  801e37:	89 e9                	mov    %ebp,%ecx
  801e39:	09 f1                	or     %esi,%ecx
  801e3b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801e3f:	89 f9                	mov    %edi,%ecx
  801e41:	d3 e0                	shl    %cl,%eax
  801e43:	89 c5                	mov    %eax,%ebp
  801e45:	89 d6                	mov    %edx,%esi
  801e47:	88 d9                	mov    %bl,%cl
  801e49:	d3 ee                	shr    %cl,%esi
  801e4b:	89 f9                	mov    %edi,%ecx
  801e4d:	d3 e2                	shl    %cl,%edx
  801e4f:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e53:	88 d9                	mov    %bl,%cl
  801e55:	d3 e8                	shr    %cl,%eax
  801e57:	09 c2                	or     %eax,%edx
  801e59:	89 d0                	mov    %edx,%eax
  801e5b:	89 f2                	mov    %esi,%edx
  801e5d:	f7 74 24 0c          	divl   0xc(%esp)
  801e61:	89 d6                	mov    %edx,%esi
  801e63:	89 c3                	mov    %eax,%ebx
  801e65:	f7 e5                	mul    %ebp
  801e67:	39 d6                	cmp    %edx,%esi
  801e69:	72 19                	jb     801e84 <__udivdi3+0xfc>
  801e6b:	74 0b                	je     801e78 <__udivdi3+0xf0>
  801e6d:	89 d8                	mov    %ebx,%eax
  801e6f:	31 ff                	xor    %edi,%edi
  801e71:	e9 58 ff ff ff       	jmp    801dce <__udivdi3+0x46>
  801e76:	66 90                	xchg   %ax,%ax
  801e78:	8b 54 24 08          	mov    0x8(%esp),%edx
  801e7c:	89 f9                	mov    %edi,%ecx
  801e7e:	d3 e2                	shl    %cl,%edx
  801e80:	39 c2                	cmp    %eax,%edx
  801e82:	73 e9                	jae    801e6d <__udivdi3+0xe5>
  801e84:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801e87:	31 ff                	xor    %edi,%edi
  801e89:	e9 40 ff ff ff       	jmp    801dce <__udivdi3+0x46>
  801e8e:	66 90                	xchg   %ax,%ax
  801e90:	31 c0                	xor    %eax,%eax
  801e92:	e9 37 ff ff ff       	jmp    801dce <__udivdi3+0x46>
  801e97:	90                   	nop

00801e98 <__umoddi3>:
  801e98:	55                   	push   %ebp
  801e99:	57                   	push   %edi
  801e9a:	56                   	push   %esi
  801e9b:	53                   	push   %ebx
  801e9c:	83 ec 1c             	sub    $0x1c,%esp
  801e9f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801ea3:	8b 74 24 34          	mov    0x34(%esp),%esi
  801ea7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801eab:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801eaf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801eb3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801eb7:	89 f3                	mov    %esi,%ebx
  801eb9:	89 fa                	mov    %edi,%edx
  801ebb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ebf:	89 34 24             	mov    %esi,(%esp)
  801ec2:	85 c0                	test   %eax,%eax
  801ec4:	75 1a                	jne    801ee0 <__umoddi3+0x48>
  801ec6:	39 f7                	cmp    %esi,%edi
  801ec8:	0f 86 a2 00 00 00    	jbe    801f70 <__umoddi3+0xd8>
  801ece:	89 c8                	mov    %ecx,%eax
  801ed0:	89 f2                	mov    %esi,%edx
  801ed2:	f7 f7                	div    %edi
  801ed4:	89 d0                	mov    %edx,%eax
  801ed6:	31 d2                	xor    %edx,%edx
  801ed8:	83 c4 1c             	add    $0x1c,%esp
  801edb:	5b                   	pop    %ebx
  801edc:	5e                   	pop    %esi
  801edd:	5f                   	pop    %edi
  801ede:	5d                   	pop    %ebp
  801edf:	c3                   	ret    
  801ee0:	39 f0                	cmp    %esi,%eax
  801ee2:	0f 87 ac 00 00 00    	ja     801f94 <__umoddi3+0xfc>
  801ee8:	0f bd e8             	bsr    %eax,%ebp
  801eeb:	83 f5 1f             	xor    $0x1f,%ebp
  801eee:	0f 84 ac 00 00 00    	je     801fa0 <__umoddi3+0x108>
  801ef4:	bf 20 00 00 00       	mov    $0x20,%edi
  801ef9:	29 ef                	sub    %ebp,%edi
  801efb:	89 fe                	mov    %edi,%esi
  801efd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801f01:	89 e9                	mov    %ebp,%ecx
  801f03:	d3 e0                	shl    %cl,%eax
  801f05:	89 d7                	mov    %edx,%edi
  801f07:	89 f1                	mov    %esi,%ecx
  801f09:	d3 ef                	shr    %cl,%edi
  801f0b:	09 c7                	or     %eax,%edi
  801f0d:	89 e9                	mov    %ebp,%ecx
  801f0f:	d3 e2                	shl    %cl,%edx
  801f11:	89 14 24             	mov    %edx,(%esp)
  801f14:	89 d8                	mov    %ebx,%eax
  801f16:	d3 e0                	shl    %cl,%eax
  801f18:	89 c2                	mov    %eax,%edx
  801f1a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801f1e:	d3 e0                	shl    %cl,%eax
  801f20:	89 44 24 04          	mov    %eax,0x4(%esp)
  801f24:	8b 44 24 08          	mov    0x8(%esp),%eax
  801f28:	89 f1                	mov    %esi,%ecx
  801f2a:	d3 e8                	shr    %cl,%eax
  801f2c:	09 d0                	or     %edx,%eax
  801f2e:	d3 eb                	shr    %cl,%ebx
  801f30:	89 da                	mov    %ebx,%edx
  801f32:	f7 f7                	div    %edi
  801f34:	89 d3                	mov    %edx,%ebx
  801f36:	f7 24 24             	mull   (%esp)
  801f39:	89 c6                	mov    %eax,%esi
  801f3b:	89 d1                	mov    %edx,%ecx
  801f3d:	39 d3                	cmp    %edx,%ebx
  801f3f:	0f 82 87 00 00 00    	jb     801fcc <__umoddi3+0x134>
  801f45:	0f 84 91 00 00 00    	je     801fdc <__umoddi3+0x144>
  801f4b:	8b 54 24 04          	mov    0x4(%esp),%edx
  801f4f:	29 f2                	sub    %esi,%edx
  801f51:	19 cb                	sbb    %ecx,%ebx
  801f53:	89 d8                	mov    %ebx,%eax
  801f55:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801f59:	d3 e0                	shl    %cl,%eax
  801f5b:	89 e9                	mov    %ebp,%ecx
  801f5d:	d3 ea                	shr    %cl,%edx
  801f5f:	09 d0                	or     %edx,%eax
  801f61:	89 e9                	mov    %ebp,%ecx
  801f63:	d3 eb                	shr    %cl,%ebx
  801f65:	89 da                	mov    %ebx,%edx
  801f67:	83 c4 1c             	add    $0x1c,%esp
  801f6a:	5b                   	pop    %ebx
  801f6b:	5e                   	pop    %esi
  801f6c:	5f                   	pop    %edi
  801f6d:	5d                   	pop    %ebp
  801f6e:	c3                   	ret    
  801f6f:	90                   	nop
  801f70:	89 fd                	mov    %edi,%ebp
  801f72:	85 ff                	test   %edi,%edi
  801f74:	75 0b                	jne    801f81 <__umoddi3+0xe9>
  801f76:	b8 01 00 00 00       	mov    $0x1,%eax
  801f7b:	31 d2                	xor    %edx,%edx
  801f7d:	f7 f7                	div    %edi
  801f7f:	89 c5                	mov    %eax,%ebp
  801f81:	89 f0                	mov    %esi,%eax
  801f83:	31 d2                	xor    %edx,%edx
  801f85:	f7 f5                	div    %ebp
  801f87:	89 c8                	mov    %ecx,%eax
  801f89:	f7 f5                	div    %ebp
  801f8b:	89 d0                	mov    %edx,%eax
  801f8d:	e9 44 ff ff ff       	jmp    801ed6 <__umoddi3+0x3e>
  801f92:	66 90                	xchg   %ax,%ax
  801f94:	89 c8                	mov    %ecx,%eax
  801f96:	89 f2                	mov    %esi,%edx
  801f98:	83 c4 1c             	add    $0x1c,%esp
  801f9b:	5b                   	pop    %ebx
  801f9c:	5e                   	pop    %esi
  801f9d:	5f                   	pop    %edi
  801f9e:	5d                   	pop    %ebp
  801f9f:	c3                   	ret    
  801fa0:	3b 04 24             	cmp    (%esp),%eax
  801fa3:	72 06                	jb     801fab <__umoddi3+0x113>
  801fa5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801fa9:	77 0f                	ja     801fba <__umoddi3+0x122>
  801fab:	89 f2                	mov    %esi,%edx
  801fad:	29 f9                	sub    %edi,%ecx
  801faf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801fb3:	89 14 24             	mov    %edx,(%esp)
  801fb6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801fba:	8b 44 24 04          	mov    0x4(%esp),%eax
  801fbe:	8b 14 24             	mov    (%esp),%edx
  801fc1:	83 c4 1c             	add    $0x1c,%esp
  801fc4:	5b                   	pop    %ebx
  801fc5:	5e                   	pop    %esi
  801fc6:	5f                   	pop    %edi
  801fc7:	5d                   	pop    %ebp
  801fc8:	c3                   	ret    
  801fc9:	8d 76 00             	lea    0x0(%esi),%esi
  801fcc:	2b 04 24             	sub    (%esp),%eax
  801fcf:	19 fa                	sbb    %edi,%edx
  801fd1:	89 d1                	mov    %edx,%ecx
  801fd3:	89 c6                	mov    %eax,%esi
  801fd5:	e9 71 ff ff ff       	jmp    801f4b <__umoddi3+0xb3>
  801fda:	66 90                	xchg   %ax,%ax
  801fdc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801fe0:	72 ea                	jb     801fcc <__umoddi3+0x134>
  801fe2:	89 d9                	mov    %ebx,%ecx
  801fe4:	e9 62 ff ff ff       	jmp    801f4b <__umoddi3+0xb3>
