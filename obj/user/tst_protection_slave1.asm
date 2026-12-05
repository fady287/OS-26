
obj/user/tst_protection_slave1:     file format elf32-i386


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
  800031:	e8 35 01 00 00       	call   80016b <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 58 4e 00 00    	sub    $0x4e58,%esp

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  800041:	a1 20 40 80 00       	mov    0x804020,%eax
  800046:	8b 90 98 00 00 00    	mov    0x98(%eax),%edx
  80004c:	a1 20 40 80 00       	mov    0x804020,%eax
  800051:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  800057:	39 c2                	cmp    %eax,%edx
  800059:	72 14                	jb     80006f <_main+0x37>
			panic("Please increase the WS size");
  80005b:	83 ec 04             	sub    $0x4,%esp
  80005e:	68 60 30 80 00       	push   $0x803060
  800063:	6a 0c                	push   $0xc
  800065:	68 7c 30 80 00       	push   $0x80307c
  80006a:	e8 79 03 00 00       	call   8003e8 <_panic>
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	{
		char initname[10] = "x";
  80006f:	c7 45 e6 78 00 00 00 	movl   $0x78,-0x1a(%ebp)
  800076:	c7 45 ea 00 00 00 00 	movl   $0x0,-0x16(%ebp)
  80007d:	66 c7 45 ee 00 00    	movw   $0x0,-0x12(%ebp)
		char name[10] ;
#define NUM_OF_OBJS 5000
		uint32* vars[NUM_OF_OBJS];
		for (int s = 0; s < NUM_OF_OBJS; ++s)
  800083:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80008a:	e9 89 00 00 00       	jmp    800118 <_main+0xe0>
		{
			char index[10];
			ltostr(s, index);
  80008f:	83 ec 08             	sub    $0x8,%esp
  800092:	8d 45 d2             	lea    -0x2e(%ebp),%eax
  800095:	50                   	push   %eax
  800096:	ff 75 f4             	pushl  -0xc(%ebp)
  800099:	e8 46 12 00 00       	call   8012e4 <ltostr>
  80009e:	83 c4 10             	add    $0x10,%esp
			strcconcat(initname, index, name);
  8000a1:	83 ec 04             	sub    $0x4,%esp
  8000a4:	8d 45 dc             	lea    -0x24(%ebp),%eax
  8000a7:	50                   	push   %eax
  8000a8:	8d 45 d2             	lea    -0x2e(%ebp),%eax
  8000ab:	50                   	push   %eax
  8000ac:	8d 45 e6             	lea    -0x1a(%ebp),%eax
  8000af:	50                   	push   %eax
  8000b0:	e8 08 13 00 00       	call   8013bd <strcconcat>
  8000b5:	83 c4 10             	add    $0x10,%esp
			vars[s] = smalloc(name, PAGE_SIZE, 1);
  8000b8:	83 ec 04             	sub    $0x4,%esp
  8000bb:	6a 01                	push   $0x1
  8000bd:	68 00 10 00 00       	push   $0x1000
  8000c2:	8d 45 dc             	lea    -0x24(%ebp),%eax
  8000c5:	50                   	push   %eax
  8000c6:	e8 3d 1b 00 00       	call   801c08 <smalloc>
  8000cb:	83 c4 10             	add    $0x10,%esp
  8000ce:	89 c2                	mov    %eax,%edx
  8000d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000d3:	89 94 85 b0 b1 ff ff 	mov    %edx,-0x4e50(%ebp,%eax,4)
			*vars[s] = s;
  8000da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000dd:	8b 84 85 b0 b1 ff ff 	mov    -0x4e50(%ebp,%eax,4),%eax
  8000e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8000e7:	89 10                	mov    %edx,(%eax)
			if (s % 1000 == 0)
  8000e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000ec:	b9 e8 03 00 00       	mov    $0x3e8,%ecx
  8000f1:	99                   	cltd   
  8000f2:	f7 f9                	idiv   %ecx
  8000f4:	89 d0                	mov    %edx,%eax
  8000f6:	85 c0                	test   %eax,%eax
  8000f8:	75 1b                	jne    800115 <_main+0xdd>
				cprintf_colored(TEXT_light_cyan, "%d creates %d shared objects\n", myEnv->env_id, s);
  8000fa:	a1 20 40 80 00       	mov    0x804020,%eax
  8000ff:	8b 40 08             	mov    0x8(%eax),%eax
  800102:	ff 75 f4             	pushl  -0xc(%ebp)
  800105:	50                   	push   %eax
  800106:	68 99 30 80 00       	push   $0x803099
  80010b:	6a 0b                	push   $0xb
  80010d:	e8 d1 05 00 00       	call   8006e3 <cprintf_colored>
  800112:	83 c4 10             	add    $0x10,%esp
	{
		char initname[10] = "x";
		char name[10] ;
#define NUM_OF_OBJS 5000
		uint32* vars[NUM_OF_OBJS];
		for (int s = 0; s < NUM_OF_OBJS; ++s)
  800115:	ff 45 f4             	incl   -0xc(%ebp)
  800118:	81 7d f4 87 13 00 00 	cmpl   $0x1387,-0xc(%ebp)
  80011f:	0f 8e 6a ff ff ff    	jle    80008f <_main+0x57>
			vars[s] = smalloc(name, PAGE_SIZE, 1);
			*vars[s] = s;
			if (s % 1000 == 0)
				cprintf_colored(TEXT_light_cyan, "%d creates %d shared objects\n", myEnv->env_id, s);
		}
		for (int s = 0; s < NUM_OF_OBJS; ++s)
  800125:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80012c:	eb 2c                	jmp    80015a <_main+0x122>
		{
			assert(*vars[s] == s);
  80012e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800131:	8b 84 85 b0 b1 ff ff 	mov    -0x4e50(%ebp,%eax,4),%eax
  800138:	8b 10                	mov    (%eax),%edx
  80013a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80013d:	39 c2                	cmp    %eax,%edx
  80013f:	74 16                	je     800157 <_main+0x11f>
  800141:	68 b7 30 80 00       	push   $0x8030b7
  800146:	68 c5 30 80 00       	push   $0x8030c5
  80014b:	6a 24                	push   $0x24
  80014d:	68 7c 30 80 00       	push   $0x80307c
  800152:	e8 91 02 00 00       	call   8003e8 <_panic>
			vars[s] = smalloc(name, PAGE_SIZE, 1);
			*vars[s] = s;
			if (s % 1000 == 0)
				cprintf_colored(TEXT_light_cyan, "%d creates %d shared objects\n", myEnv->env_id, s);
		}
		for (int s = 0; s < NUM_OF_OBJS; ++s)
  800157:	ff 45 f0             	incl   -0x10(%ebp)
  80015a:	81 7d f0 87 13 00 00 	cmpl   $0x1387,-0x10(%ebp)
  800161:	7e cb                	jle    80012e <_main+0xf6>
		{
			assert(*vars[s] == s);
		}
	}

	inctst();
  800163:	e8 fb 1f 00 00       	call   802163 <inctst>
}
  800168:	90                   	nop
  800169:	c9                   	leave  
  80016a:	c3                   	ret    

0080016b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80016b:	55                   	push   %ebp
  80016c:	89 e5                	mov    %esp,%ebp
  80016e:	57                   	push   %edi
  80016f:	56                   	push   %esi
  800170:	53                   	push   %ebx
  800171:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800177:	e8 df 1e 00 00       	call   80205b <sys_getenvindex>
  80017c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80017f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800182:	89 d0                	mov    %edx,%eax
  800184:	c1 e0 03             	shl    $0x3,%eax
  800187:	01 d0                	add    %edx,%eax
  800189:	c1 e0 07             	shl    $0x7,%eax
  80018c:	01 d0                	add    %edx,%eax
  80018e:	c1 e0 02             	shl    $0x2,%eax
  800191:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800196:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80019b:	a1 20 40 80 00       	mov    0x804020,%eax
  8001a0:	8a 40 18             	mov    0x18(%eax),%al
  8001a3:	84 c0                	test   %al,%al
  8001a5:	74 0d                	je     8001b4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ac:	83 c0 18             	add    $0x18,%eax
  8001af:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001b4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001b8:	7e 0a                	jle    8001c4 <libmain+0x59>
		binaryname = argv[0];
  8001ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001bd:	8b 00                	mov    (%eax),%eax
  8001bf:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8001c4:	83 ec 08             	sub    $0x8,%esp
  8001c7:	ff 75 0c             	pushl  0xc(%ebp)
  8001ca:	ff 75 08             	pushl  0x8(%ebp)
  8001cd:	e8 66 fe ff ff       	call   800038 <_main>
  8001d2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001d5:	a1 00 40 80 00       	mov    0x804000,%eax
  8001da:	85 c0                	test   %eax,%eax
  8001dc:	0f 84 d4 01 00 00    	je     8003b6 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001e2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001e8:	bb 57 32 80 00       	mov    $0x803257,%ebx
  8001ed:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001f2:	89 c7                	mov    %eax,%edi
  8001f4:	89 de                	mov    %ebx,%esi
  8001f6:	89 d1                	mov    %edx,%ecx
  8001f8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001fa:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800200:	b9 56 00 00 00       	mov    $0x56,%ecx
  800205:	b0 00                	mov    $0x0,%al
  800207:	89 d7                	mov    %edx,%edi
  800209:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80020b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800212:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800215:	83 ec 08             	sub    $0x8,%esp
  800218:	50                   	push   %eax
  800219:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80021f:	50                   	push   %eax
  800220:	e8 36 20 00 00       	call   80225b <sys_utilities>
  800225:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800228:	e8 b6 1b 00 00       	call   801de3 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80022d:	83 ec 0c             	sub    $0xc,%esp
  800230:	68 f4 30 80 00       	push   $0x8030f4
  800235:	e8 7c 04 00 00       	call   8006b6 <cprintf>
  80023a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80023d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800240:	85 c0                	test   %eax,%eax
  800242:	74 58                	je     80029c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800244:	e8 30 20 00 00       	call   802279 <sys_get_optimal_num_faults>
  800249:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800252:	bb bb 32 80 00       	mov    $0x8032bb,%ebx
  800257:	ba 11 00 00 00       	mov    $0x11,%edx
  80025c:	89 c7                	mov    %eax,%edi
  80025e:	89 de                	mov    %ebx,%esi
  800260:	89 d1                	mov    %edx,%ecx
  800262:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800264:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800267:	b9 53 00 00 00       	mov    $0x53,%ecx
  80026c:	b0 00                	mov    $0x0,%al
  80026e:	89 d7                	mov    %edx,%edi
  800270:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800272:	83 ec 08             	sub    $0x8,%esp
  800275:	ff 75 dc             	pushl  -0x24(%ebp)
  800278:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80027e:	50                   	push   %eax
  80027f:	e8 d7 1f 00 00       	call   80225b <sys_utilities>
  800284:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800287:	83 ec 08             	sub    $0x8,%esp
  80028a:	ff 75 dc             	pushl  -0x24(%ebp)
  80028d:	68 1c 31 80 00       	push   $0x80311c
  800292:	e8 1f 04 00 00       	call   8006b6 <cprintf>
  800297:	83 c4 10             	add    $0x10,%esp
  80029a:	eb 59                	jmp    8002f5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80029c:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a1:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8002a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ac:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002b2:	83 ec 04             	sub    $0x4,%esp
  8002b5:	52                   	push   %edx
  8002b6:	50                   	push   %eax
  8002b7:	68 40 31 80 00       	push   $0x803140
  8002bc:	e8 f5 03 00 00       	call   8006b6 <cprintf>
  8002c1:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002c4:	a1 20 40 80 00       	mov    0x804020,%eax
  8002c9:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8002cf:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d4:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8002da:	a1 20 40 80 00       	mov    0x804020,%eax
  8002df:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002e5:	51                   	push   %ecx
  8002e6:	52                   	push   %edx
  8002e7:	50                   	push   %eax
  8002e8:	68 6c 31 80 00       	push   $0x80316c
  8002ed:	e8 c4 03 00 00       	call   8006b6 <cprintf>
  8002f2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002f5:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fa:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800300:	83 ec 08             	sub    $0x8,%esp
  800303:	50                   	push   %eax
  800304:	68 c9 31 80 00       	push   $0x8031c9
  800309:	e8 a8 03 00 00       	call   8006b6 <cprintf>
  80030e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800311:	83 ec 0c             	sub    $0xc,%esp
  800314:	68 e2 31 80 00       	push   $0x8031e2
  800319:	e8 98 03 00 00       	call   8006b6 <cprintf>
  80031e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800321:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800328:	eb 29                	jmp    800353 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80032a:	a1 20 40 80 00       	mov    0x804020,%eax
  80032f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800332:	81 c2 74 04 00 00    	add    $0x474,%edx
  800338:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80033c:	83 ec 04             	sub    $0x4,%esp
  80033f:	50                   	push   %eax
  800340:	ff 75 e4             	pushl  -0x1c(%ebp)
  800343:	68 fe 31 80 00       	push   $0x8031fe
  800348:	e8 69 03 00 00       	call   8006b6 <cprintf>
  80034d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800350:	ff 45 e4             	incl   -0x1c(%ebp)
  800353:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800357:	7e d1                	jle    80032a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800359:	83 ec 0c             	sub    $0xc,%esp
  80035c:	68 0d 32 80 00       	push   $0x80320d
  800361:	e8 50 03 00 00       	call   8006b6 <cprintf>
  800366:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800369:	a1 20 40 80 00       	mov    0x804020,%eax
  80036e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800374:	83 ec 08             	sub    $0x8,%esp
  800377:	50                   	push   %eax
  800378:	68 14 32 80 00       	push   $0x803214
  80037d:	e8 34 03 00 00       	call   8006b6 <cprintf>
  800382:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800385:	a1 20 40 80 00       	mov    0x804020,%eax
  80038a:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800390:	83 ec 08             	sub    $0x8,%esp
  800393:	50                   	push   %eax
  800394:	68 34 32 80 00       	push   $0x803234
  800399:	e8 18 03 00 00       	call   8006b6 <cprintf>
  80039e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003a1:	83 ec 0c             	sub    $0xc,%esp
  8003a4:	68 f4 30 80 00       	push   $0x8030f4
  8003a9:	e8 08 03 00 00       	call   8006b6 <cprintf>
  8003ae:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003b1:	e8 47 1a 00 00       	call   801dfd <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003b6:	e8 1f 00 00 00       	call   8003da <exit>
}
  8003bb:	90                   	nop
  8003bc:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003bf:	5b                   	pop    %ebx
  8003c0:	5e                   	pop    %esi
  8003c1:	5f                   	pop    %edi
  8003c2:	5d                   	pop    %ebp
  8003c3:	c3                   	ret    

008003c4 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003c4:	55                   	push   %ebp
  8003c5:	89 e5                	mov    %esp,%ebp
  8003c7:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003ca:	83 ec 0c             	sub    $0xc,%esp
  8003cd:	6a 00                	push   $0x0
  8003cf:	e8 53 1c 00 00       	call   802027 <sys_destroy_env>
  8003d4:	83 c4 10             	add    $0x10,%esp
}
  8003d7:	90                   	nop
  8003d8:	c9                   	leave  
  8003d9:	c3                   	ret    

008003da <exit>:

void
exit(void)
{
  8003da:	55                   	push   %ebp
  8003db:	89 e5                	mov    %esp,%ebp
  8003dd:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003e0:	e8 a8 1c 00 00       	call   80208d <sys_exit_env>
}
  8003e5:	90                   	nop
  8003e6:	c9                   	leave  
  8003e7:	c3                   	ret    

008003e8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003e8:	55                   	push   %ebp
  8003e9:	89 e5                	mov    %esp,%ebp
  8003eb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003ee:	8d 45 10             	lea    0x10(%ebp),%eax
  8003f1:	83 c0 04             	add    $0x4,%eax
  8003f4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003f7:	a1 28 41 80 00       	mov    0x804128,%eax
  8003fc:	85 c0                	test   %eax,%eax
  8003fe:	74 16                	je     800416 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800400:	a1 28 41 80 00       	mov    0x804128,%eax
  800405:	83 ec 08             	sub    $0x8,%esp
  800408:	50                   	push   %eax
  800409:	68 20 33 80 00       	push   $0x803320
  80040e:	e8 a3 02 00 00       	call   8006b6 <cprintf>
  800413:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800416:	a1 04 40 80 00       	mov    0x804004,%eax
  80041b:	83 ec 0c             	sub    $0xc,%esp
  80041e:	ff 75 0c             	pushl  0xc(%ebp)
  800421:	ff 75 08             	pushl  0x8(%ebp)
  800424:	50                   	push   %eax
  800425:	68 28 33 80 00       	push   $0x803328
  80042a:	6a 74                	push   $0x74
  80042c:	e8 b2 02 00 00       	call   8006e3 <cprintf_colored>
  800431:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800434:	8b 45 10             	mov    0x10(%ebp),%eax
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	ff 75 f4             	pushl  -0xc(%ebp)
  80043d:	50                   	push   %eax
  80043e:	e8 04 02 00 00       	call   800647 <vcprintf>
  800443:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800446:	83 ec 08             	sub    $0x8,%esp
  800449:	6a 00                	push   $0x0
  80044b:	68 50 33 80 00       	push   $0x803350
  800450:	e8 f2 01 00 00       	call   800647 <vcprintf>
  800455:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800458:	e8 7d ff ff ff       	call   8003da <exit>

	// should not return here
	while (1) ;
  80045d:	eb fe                	jmp    80045d <_panic+0x75>

0080045f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80045f:	55                   	push   %ebp
  800460:	89 e5                	mov    %esp,%ebp
  800462:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800465:	a1 20 40 80 00       	mov    0x804020,%eax
  80046a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800470:	8b 45 0c             	mov    0xc(%ebp),%eax
  800473:	39 c2                	cmp    %eax,%edx
  800475:	74 14                	je     80048b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800477:	83 ec 04             	sub    $0x4,%esp
  80047a:	68 54 33 80 00       	push   $0x803354
  80047f:	6a 26                	push   $0x26
  800481:	68 a0 33 80 00       	push   $0x8033a0
  800486:	e8 5d ff ff ff       	call   8003e8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80048b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800492:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800499:	e9 c5 00 00 00       	jmp    800563 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80049e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004a1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ab:	01 d0                	add    %edx,%eax
  8004ad:	8b 00                	mov    (%eax),%eax
  8004af:	85 c0                	test   %eax,%eax
  8004b1:	75 08                	jne    8004bb <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004b3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004b6:	e9 a5 00 00 00       	jmp    800560 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004bb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004c2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004c9:	eb 69                	jmp    800534 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004cb:	a1 20 40 80 00       	mov    0x804020,%eax
  8004d0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004d6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004d9:	89 d0                	mov    %edx,%eax
  8004db:	01 c0                	add    %eax,%eax
  8004dd:	01 d0                	add    %edx,%eax
  8004df:	c1 e0 03             	shl    $0x3,%eax
  8004e2:	01 c8                	add    %ecx,%eax
  8004e4:	8a 40 04             	mov    0x4(%eax),%al
  8004e7:	84 c0                	test   %al,%al
  8004e9:	75 46                	jne    800531 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004eb:	a1 20 40 80 00       	mov    0x804020,%eax
  8004f0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004f6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004f9:	89 d0                	mov    %edx,%eax
  8004fb:	01 c0                	add    %eax,%eax
  8004fd:	01 d0                	add    %edx,%eax
  8004ff:	c1 e0 03             	shl    $0x3,%eax
  800502:	01 c8                	add    %ecx,%eax
  800504:	8b 00                	mov    (%eax),%eax
  800506:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800509:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80050c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800511:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800513:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800516:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80051d:	8b 45 08             	mov    0x8(%ebp),%eax
  800520:	01 c8                	add    %ecx,%eax
  800522:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800524:	39 c2                	cmp    %eax,%edx
  800526:	75 09                	jne    800531 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800528:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80052f:	eb 15                	jmp    800546 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800531:	ff 45 e8             	incl   -0x18(%ebp)
  800534:	a1 20 40 80 00       	mov    0x804020,%eax
  800539:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80053f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800542:	39 c2                	cmp    %eax,%edx
  800544:	77 85                	ja     8004cb <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800546:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80054a:	75 14                	jne    800560 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80054c:	83 ec 04             	sub    $0x4,%esp
  80054f:	68 ac 33 80 00       	push   $0x8033ac
  800554:	6a 3a                	push   $0x3a
  800556:	68 a0 33 80 00       	push   $0x8033a0
  80055b:	e8 88 fe ff ff       	call   8003e8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800560:	ff 45 f0             	incl   -0x10(%ebp)
  800563:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800566:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800569:	0f 8c 2f ff ff ff    	jl     80049e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80056f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800576:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80057d:	eb 26                	jmp    8005a5 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80057f:	a1 20 40 80 00       	mov    0x804020,%eax
  800584:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80058a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80058d:	89 d0                	mov    %edx,%eax
  80058f:	01 c0                	add    %eax,%eax
  800591:	01 d0                	add    %edx,%eax
  800593:	c1 e0 03             	shl    $0x3,%eax
  800596:	01 c8                	add    %ecx,%eax
  800598:	8a 40 04             	mov    0x4(%eax),%al
  80059b:	3c 01                	cmp    $0x1,%al
  80059d:	75 03                	jne    8005a2 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80059f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005a2:	ff 45 e0             	incl   -0x20(%ebp)
  8005a5:	a1 20 40 80 00       	mov    0x804020,%eax
  8005aa:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005b3:	39 c2                	cmp    %eax,%edx
  8005b5:	77 c8                	ja     80057f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005ba:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005bd:	74 14                	je     8005d3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005bf:	83 ec 04             	sub    $0x4,%esp
  8005c2:	68 00 34 80 00       	push   $0x803400
  8005c7:	6a 44                	push   $0x44
  8005c9:	68 a0 33 80 00       	push   $0x8033a0
  8005ce:	e8 15 fe ff ff       	call   8003e8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005d3:	90                   	nop
  8005d4:	c9                   	leave  
  8005d5:	c3                   	ret    

008005d6 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005d6:	55                   	push   %ebp
  8005d7:	89 e5                	mov    %esp,%ebp
  8005d9:	53                   	push   %ebx
  8005da:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e0:	8b 00                	mov    (%eax),%eax
  8005e2:	8d 48 01             	lea    0x1(%eax),%ecx
  8005e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005e8:	89 0a                	mov    %ecx,(%edx)
  8005ea:	8b 55 08             	mov    0x8(%ebp),%edx
  8005ed:	88 d1                	mov    %dl,%cl
  8005ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005f2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f9:	8b 00                	mov    (%eax),%eax
  8005fb:	3d ff 00 00 00       	cmp    $0xff,%eax
  800600:	75 30                	jne    800632 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800602:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800608:	a0 40 40 80 00       	mov    0x804040,%al
  80060d:	0f b6 c0             	movzbl %al,%eax
  800610:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800613:	8b 09                	mov    (%ecx),%ecx
  800615:	89 cb                	mov    %ecx,%ebx
  800617:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80061a:	83 c1 08             	add    $0x8,%ecx
  80061d:	52                   	push   %edx
  80061e:	50                   	push   %eax
  80061f:	53                   	push   %ebx
  800620:	51                   	push   %ecx
  800621:	e8 79 17 00 00       	call   801d9f <sys_cputs>
  800626:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800629:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800632:	8b 45 0c             	mov    0xc(%ebp),%eax
  800635:	8b 40 04             	mov    0x4(%eax),%eax
  800638:	8d 50 01             	lea    0x1(%eax),%edx
  80063b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80063e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800641:	90                   	nop
  800642:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800645:	c9                   	leave  
  800646:	c3                   	ret    

00800647 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800647:	55                   	push   %ebp
  800648:	89 e5                	mov    %esp,%ebp
  80064a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800650:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800657:	00 00 00 
	b.cnt = 0;
  80065a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800661:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800664:	ff 75 0c             	pushl  0xc(%ebp)
  800667:	ff 75 08             	pushl  0x8(%ebp)
  80066a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800670:	50                   	push   %eax
  800671:	68 d6 05 80 00       	push   $0x8005d6
  800676:	e8 5a 02 00 00       	call   8008d5 <vprintfmt>
  80067b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80067e:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800684:	a0 40 40 80 00       	mov    0x804040,%al
  800689:	0f b6 c0             	movzbl %al,%eax
  80068c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800692:	52                   	push   %edx
  800693:	50                   	push   %eax
  800694:	51                   	push   %ecx
  800695:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80069b:	83 c0 08             	add    $0x8,%eax
  80069e:	50                   	push   %eax
  80069f:	e8 fb 16 00 00       	call   801d9f <sys_cputs>
  8006a4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006a7:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8006ae:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006b4:	c9                   	leave  
  8006b5:	c3                   	ret    

008006b6 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006b6:	55                   	push   %ebp
  8006b7:	89 e5                	mov    %esp,%ebp
  8006b9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006bc:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8006c3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cc:	83 ec 08             	sub    $0x8,%esp
  8006cf:	ff 75 f4             	pushl  -0xc(%ebp)
  8006d2:	50                   	push   %eax
  8006d3:	e8 6f ff ff ff       	call   800647 <vcprintf>
  8006d8:	83 c4 10             	add    $0x10,%esp
  8006db:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006de:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006e1:	c9                   	leave  
  8006e2:	c3                   	ret    

008006e3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006e3:	55                   	push   %ebp
  8006e4:	89 e5                	mov    %esp,%ebp
  8006e6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006e9:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f3:	c1 e0 08             	shl    $0x8,%eax
  8006f6:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  8006fb:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006fe:	83 c0 04             	add    $0x4,%eax
  800701:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800704:	8b 45 0c             	mov    0xc(%ebp),%eax
  800707:	83 ec 08             	sub    $0x8,%esp
  80070a:	ff 75 f4             	pushl  -0xc(%ebp)
  80070d:	50                   	push   %eax
  80070e:	e8 34 ff ff ff       	call   800647 <vcprintf>
  800713:	83 c4 10             	add    $0x10,%esp
  800716:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800719:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800720:	07 00 00 

	return cnt;
  800723:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800726:	c9                   	leave  
  800727:	c3                   	ret    

00800728 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800728:	55                   	push   %ebp
  800729:	89 e5                	mov    %esp,%ebp
  80072b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80072e:	e8 b0 16 00 00       	call   801de3 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800733:	8d 45 0c             	lea    0xc(%ebp),%eax
  800736:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800739:	8b 45 08             	mov    0x8(%ebp),%eax
  80073c:	83 ec 08             	sub    $0x8,%esp
  80073f:	ff 75 f4             	pushl  -0xc(%ebp)
  800742:	50                   	push   %eax
  800743:	e8 ff fe ff ff       	call   800647 <vcprintf>
  800748:	83 c4 10             	add    $0x10,%esp
  80074b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80074e:	e8 aa 16 00 00       	call   801dfd <sys_unlock_cons>
	return cnt;
  800753:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800756:	c9                   	leave  
  800757:	c3                   	ret    

00800758 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800758:	55                   	push   %ebp
  800759:	89 e5                	mov    %esp,%ebp
  80075b:	53                   	push   %ebx
  80075c:	83 ec 14             	sub    $0x14,%esp
  80075f:	8b 45 10             	mov    0x10(%ebp),%eax
  800762:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800765:	8b 45 14             	mov    0x14(%ebp),%eax
  800768:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80076b:	8b 45 18             	mov    0x18(%ebp),%eax
  80076e:	ba 00 00 00 00       	mov    $0x0,%edx
  800773:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800776:	77 55                	ja     8007cd <printnum+0x75>
  800778:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80077b:	72 05                	jb     800782 <printnum+0x2a>
  80077d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800780:	77 4b                	ja     8007cd <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800782:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800785:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800788:	8b 45 18             	mov    0x18(%ebp),%eax
  80078b:	ba 00 00 00 00       	mov    $0x0,%edx
  800790:	52                   	push   %edx
  800791:	50                   	push   %eax
  800792:	ff 75 f4             	pushl  -0xc(%ebp)
  800795:	ff 75 f0             	pushl  -0x10(%ebp)
  800798:	e8 53 26 00 00       	call   802df0 <__udivdi3>
  80079d:	83 c4 10             	add    $0x10,%esp
  8007a0:	83 ec 04             	sub    $0x4,%esp
  8007a3:	ff 75 20             	pushl  0x20(%ebp)
  8007a6:	53                   	push   %ebx
  8007a7:	ff 75 18             	pushl  0x18(%ebp)
  8007aa:	52                   	push   %edx
  8007ab:	50                   	push   %eax
  8007ac:	ff 75 0c             	pushl  0xc(%ebp)
  8007af:	ff 75 08             	pushl  0x8(%ebp)
  8007b2:	e8 a1 ff ff ff       	call   800758 <printnum>
  8007b7:	83 c4 20             	add    $0x20,%esp
  8007ba:	eb 1a                	jmp    8007d6 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007bc:	83 ec 08             	sub    $0x8,%esp
  8007bf:	ff 75 0c             	pushl  0xc(%ebp)
  8007c2:	ff 75 20             	pushl  0x20(%ebp)
  8007c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c8:	ff d0                	call   *%eax
  8007ca:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007cd:	ff 4d 1c             	decl   0x1c(%ebp)
  8007d0:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007d4:	7f e6                	jg     8007bc <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007d6:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007d9:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007e1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007e4:	53                   	push   %ebx
  8007e5:	51                   	push   %ecx
  8007e6:	52                   	push   %edx
  8007e7:	50                   	push   %eax
  8007e8:	e8 13 27 00 00       	call   802f00 <__umoddi3>
  8007ed:	83 c4 10             	add    $0x10,%esp
  8007f0:	05 74 36 80 00       	add    $0x803674,%eax
  8007f5:	8a 00                	mov    (%eax),%al
  8007f7:	0f be c0             	movsbl %al,%eax
  8007fa:	83 ec 08             	sub    $0x8,%esp
  8007fd:	ff 75 0c             	pushl  0xc(%ebp)
  800800:	50                   	push   %eax
  800801:	8b 45 08             	mov    0x8(%ebp),%eax
  800804:	ff d0                	call   *%eax
  800806:	83 c4 10             	add    $0x10,%esp
}
  800809:	90                   	nop
  80080a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80080d:	c9                   	leave  
  80080e:	c3                   	ret    

0080080f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80080f:	55                   	push   %ebp
  800810:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800812:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800816:	7e 1c                	jle    800834 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800818:	8b 45 08             	mov    0x8(%ebp),%eax
  80081b:	8b 00                	mov    (%eax),%eax
  80081d:	8d 50 08             	lea    0x8(%eax),%edx
  800820:	8b 45 08             	mov    0x8(%ebp),%eax
  800823:	89 10                	mov    %edx,(%eax)
  800825:	8b 45 08             	mov    0x8(%ebp),%eax
  800828:	8b 00                	mov    (%eax),%eax
  80082a:	83 e8 08             	sub    $0x8,%eax
  80082d:	8b 50 04             	mov    0x4(%eax),%edx
  800830:	8b 00                	mov    (%eax),%eax
  800832:	eb 40                	jmp    800874 <getuint+0x65>
	else if (lflag)
  800834:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800838:	74 1e                	je     800858 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80083a:	8b 45 08             	mov    0x8(%ebp),%eax
  80083d:	8b 00                	mov    (%eax),%eax
  80083f:	8d 50 04             	lea    0x4(%eax),%edx
  800842:	8b 45 08             	mov    0x8(%ebp),%eax
  800845:	89 10                	mov    %edx,(%eax)
  800847:	8b 45 08             	mov    0x8(%ebp),%eax
  80084a:	8b 00                	mov    (%eax),%eax
  80084c:	83 e8 04             	sub    $0x4,%eax
  80084f:	8b 00                	mov    (%eax),%eax
  800851:	ba 00 00 00 00       	mov    $0x0,%edx
  800856:	eb 1c                	jmp    800874 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800858:	8b 45 08             	mov    0x8(%ebp),%eax
  80085b:	8b 00                	mov    (%eax),%eax
  80085d:	8d 50 04             	lea    0x4(%eax),%edx
  800860:	8b 45 08             	mov    0x8(%ebp),%eax
  800863:	89 10                	mov    %edx,(%eax)
  800865:	8b 45 08             	mov    0x8(%ebp),%eax
  800868:	8b 00                	mov    (%eax),%eax
  80086a:	83 e8 04             	sub    $0x4,%eax
  80086d:	8b 00                	mov    (%eax),%eax
  80086f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800874:	5d                   	pop    %ebp
  800875:	c3                   	ret    

00800876 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800876:	55                   	push   %ebp
  800877:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800879:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80087d:	7e 1c                	jle    80089b <getint+0x25>
		return va_arg(*ap, long long);
  80087f:	8b 45 08             	mov    0x8(%ebp),%eax
  800882:	8b 00                	mov    (%eax),%eax
  800884:	8d 50 08             	lea    0x8(%eax),%edx
  800887:	8b 45 08             	mov    0x8(%ebp),%eax
  80088a:	89 10                	mov    %edx,(%eax)
  80088c:	8b 45 08             	mov    0x8(%ebp),%eax
  80088f:	8b 00                	mov    (%eax),%eax
  800891:	83 e8 08             	sub    $0x8,%eax
  800894:	8b 50 04             	mov    0x4(%eax),%edx
  800897:	8b 00                	mov    (%eax),%eax
  800899:	eb 38                	jmp    8008d3 <getint+0x5d>
	else if (lflag)
  80089b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80089f:	74 1a                	je     8008bb <getint+0x45>
		return va_arg(*ap, long);
  8008a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a4:	8b 00                	mov    (%eax),%eax
  8008a6:	8d 50 04             	lea    0x4(%eax),%edx
  8008a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ac:	89 10                	mov    %edx,(%eax)
  8008ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b1:	8b 00                	mov    (%eax),%eax
  8008b3:	83 e8 04             	sub    $0x4,%eax
  8008b6:	8b 00                	mov    (%eax),%eax
  8008b8:	99                   	cltd   
  8008b9:	eb 18                	jmp    8008d3 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008be:	8b 00                	mov    (%eax),%eax
  8008c0:	8d 50 04             	lea    0x4(%eax),%edx
  8008c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c6:	89 10                	mov    %edx,(%eax)
  8008c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cb:	8b 00                	mov    (%eax),%eax
  8008cd:	83 e8 04             	sub    $0x4,%eax
  8008d0:	8b 00                	mov    (%eax),%eax
  8008d2:	99                   	cltd   
}
  8008d3:	5d                   	pop    %ebp
  8008d4:	c3                   	ret    

008008d5 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008d5:	55                   	push   %ebp
  8008d6:	89 e5                	mov    %esp,%ebp
  8008d8:	56                   	push   %esi
  8008d9:	53                   	push   %ebx
  8008da:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008dd:	eb 17                	jmp    8008f6 <vprintfmt+0x21>
			if (ch == '\0')
  8008df:	85 db                	test   %ebx,%ebx
  8008e1:	0f 84 c1 03 00 00    	je     800ca8 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008e7:	83 ec 08             	sub    $0x8,%esp
  8008ea:	ff 75 0c             	pushl  0xc(%ebp)
  8008ed:	53                   	push   %ebx
  8008ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f1:	ff d0                	call   *%eax
  8008f3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8008f9:	8d 50 01             	lea    0x1(%eax),%edx
  8008fc:	89 55 10             	mov    %edx,0x10(%ebp)
  8008ff:	8a 00                	mov    (%eax),%al
  800901:	0f b6 d8             	movzbl %al,%ebx
  800904:	83 fb 25             	cmp    $0x25,%ebx
  800907:	75 d6                	jne    8008df <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800909:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80090d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800914:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80091b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800922:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800929:	8b 45 10             	mov    0x10(%ebp),%eax
  80092c:	8d 50 01             	lea    0x1(%eax),%edx
  80092f:	89 55 10             	mov    %edx,0x10(%ebp)
  800932:	8a 00                	mov    (%eax),%al
  800934:	0f b6 d8             	movzbl %al,%ebx
  800937:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80093a:	83 f8 5b             	cmp    $0x5b,%eax
  80093d:	0f 87 3d 03 00 00    	ja     800c80 <vprintfmt+0x3ab>
  800943:	8b 04 85 98 36 80 00 	mov    0x803698(,%eax,4),%eax
  80094a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80094c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800950:	eb d7                	jmp    800929 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800952:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800956:	eb d1                	jmp    800929 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800958:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80095f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800962:	89 d0                	mov    %edx,%eax
  800964:	c1 e0 02             	shl    $0x2,%eax
  800967:	01 d0                	add    %edx,%eax
  800969:	01 c0                	add    %eax,%eax
  80096b:	01 d8                	add    %ebx,%eax
  80096d:	83 e8 30             	sub    $0x30,%eax
  800970:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800973:	8b 45 10             	mov    0x10(%ebp),%eax
  800976:	8a 00                	mov    (%eax),%al
  800978:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80097b:	83 fb 2f             	cmp    $0x2f,%ebx
  80097e:	7e 3e                	jle    8009be <vprintfmt+0xe9>
  800980:	83 fb 39             	cmp    $0x39,%ebx
  800983:	7f 39                	jg     8009be <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800985:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800988:	eb d5                	jmp    80095f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80098a:	8b 45 14             	mov    0x14(%ebp),%eax
  80098d:	83 c0 04             	add    $0x4,%eax
  800990:	89 45 14             	mov    %eax,0x14(%ebp)
  800993:	8b 45 14             	mov    0x14(%ebp),%eax
  800996:	83 e8 04             	sub    $0x4,%eax
  800999:	8b 00                	mov    (%eax),%eax
  80099b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80099e:	eb 1f                	jmp    8009bf <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8009a0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009a4:	79 83                	jns    800929 <vprintfmt+0x54>
				width = 0;
  8009a6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009ad:	e9 77 ff ff ff       	jmp    800929 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009b2:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009b9:	e9 6b ff ff ff       	jmp    800929 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009be:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009bf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c3:	0f 89 60 ff ff ff    	jns    800929 <vprintfmt+0x54>
				width = precision, precision = -1;
  8009c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009cc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009cf:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009d6:	e9 4e ff ff ff       	jmp    800929 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009db:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009de:	e9 46 ff ff ff       	jmp    800929 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009e6:	83 c0 04             	add    $0x4,%eax
  8009e9:	89 45 14             	mov    %eax,0x14(%ebp)
  8009ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ef:	83 e8 04             	sub    $0x4,%eax
  8009f2:	8b 00                	mov    (%eax),%eax
  8009f4:	83 ec 08             	sub    $0x8,%esp
  8009f7:	ff 75 0c             	pushl  0xc(%ebp)
  8009fa:	50                   	push   %eax
  8009fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fe:	ff d0                	call   *%eax
  800a00:	83 c4 10             	add    $0x10,%esp
			break;
  800a03:	e9 9b 02 00 00       	jmp    800ca3 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a08:	8b 45 14             	mov    0x14(%ebp),%eax
  800a0b:	83 c0 04             	add    $0x4,%eax
  800a0e:	89 45 14             	mov    %eax,0x14(%ebp)
  800a11:	8b 45 14             	mov    0x14(%ebp),%eax
  800a14:	83 e8 04             	sub    $0x4,%eax
  800a17:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a19:	85 db                	test   %ebx,%ebx
  800a1b:	79 02                	jns    800a1f <vprintfmt+0x14a>
				err = -err;
  800a1d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a1f:	83 fb 64             	cmp    $0x64,%ebx
  800a22:	7f 0b                	jg     800a2f <vprintfmt+0x15a>
  800a24:	8b 34 9d e0 34 80 00 	mov    0x8034e0(,%ebx,4),%esi
  800a2b:	85 f6                	test   %esi,%esi
  800a2d:	75 19                	jne    800a48 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a2f:	53                   	push   %ebx
  800a30:	68 85 36 80 00       	push   $0x803685
  800a35:	ff 75 0c             	pushl  0xc(%ebp)
  800a38:	ff 75 08             	pushl  0x8(%ebp)
  800a3b:	e8 70 02 00 00       	call   800cb0 <printfmt>
  800a40:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a43:	e9 5b 02 00 00       	jmp    800ca3 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a48:	56                   	push   %esi
  800a49:	68 8e 36 80 00       	push   $0x80368e
  800a4e:	ff 75 0c             	pushl  0xc(%ebp)
  800a51:	ff 75 08             	pushl  0x8(%ebp)
  800a54:	e8 57 02 00 00       	call   800cb0 <printfmt>
  800a59:	83 c4 10             	add    $0x10,%esp
			break;
  800a5c:	e9 42 02 00 00       	jmp    800ca3 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a61:	8b 45 14             	mov    0x14(%ebp),%eax
  800a64:	83 c0 04             	add    $0x4,%eax
  800a67:	89 45 14             	mov    %eax,0x14(%ebp)
  800a6a:	8b 45 14             	mov    0x14(%ebp),%eax
  800a6d:	83 e8 04             	sub    $0x4,%eax
  800a70:	8b 30                	mov    (%eax),%esi
  800a72:	85 f6                	test   %esi,%esi
  800a74:	75 05                	jne    800a7b <vprintfmt+0x1a6>
				p = "(null)";
  800a76:	be 91 36 80 00       	mov    $0x803691,%esi
			if (width > 0 && padc != '-')
  800a7b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a7f:	7e 6d                	jle    800aee <vprintfmt+0x219>
  800a81:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a85:	74 67                	je     800aee <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a87:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a8a:	83 ec 08             	sub    $0x8,%esp
  800a8d:	50                   	push   %eax
  800a8e:	56                   	push   %esi
  800a8f:	e8 1e 03 00 00       	call   800db2 <strnlen>
  800a94:	83 c4 10             	add    $0x10,%esp
  800a97:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a9a:	eb 16                	jmp    800ab2 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a9c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800aa0:	83 ec 08             	sub    $0x8,%esp
  800aa3:	ff 75 0c             	pushl  0xc(%ebp)
  800aa6:	50                   	push   %eax
  800aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aaa:	ff d0                	call   *%eax
  800aac:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800aaf:	ff 4d e4             	decl   -0x1c(%ebp)
  800ab2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ab6:	7f e4                	jg     800a9c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ab8:	eb 34                	jmp    800aee <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800aba:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800abe:	74 1c                	je     800adc <vprintfmt+0x207>
  800ac0:	83 fb 1f             	cmp    $0x1f,%ebx
  800ac3:	7e 05                	jle    800aca <vprintfmt+0x1f5>
  800ac5:	83 fb 7e             	cmp    $0x7e,%ebx
  800ac8:	7e 12                	jle    800adc <vprintfmt+0x207>
					putch('?', putdat);
  800aca:	83 ec 08             	sub    $0x8,%esp
  800acd:	ff 75 0c             	pushl  0xc(%ebp)
  800ad0:	6a 3f                	push   $0x3f
  800ad2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad5:	ff d0                	call   *%eax
  800ad7:	83 c4 10             	add    $0x10,%esp
  800ada:	eb 0f                	jmp    800aeb <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800adc:	83 ec 08             	sub    $0x8,%esp
  800adf:	ff 75 0c             	pushl  0xc(%ebp)
  800ae2:	53                   	push   %ebx
  800ae3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae6:	ff d0                	call   *%eax
  800ae8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aeb:	ff 4d e4             	decl   -0x1c(%ebp)
  800aee:	89 f0                	mov    %esi,%eax
  800af0:	8d 70 01             	lea    0x1(%eax),%esi
  800af3:	8a 00                	mov    (%eax),%al
  800af5:	0f be d8             	movsbl %al,%ebx
  800af8:	85 db                	test   %ebx,%ebx
  800afa:	74 24                	je     800b20 <vprintfmt+0x24b>
  800afc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b00:	78 b8                	js     800aba <vprintfmt+0x1e5>
  800b02:	ff 4d e0             	decl   -0x20(%ebp)
  800b05:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b09:	79 af                	jns    800aba <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b0b:	eb 13                	jmp    800b20 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b0d:	83 ec 08             	sub    $0x8,%esp
  800b10:	ff 75 0c             	pushl  0xc(%ebp)
  800b13:	6a 20                	push   $0x20
  800b15:	8b 45 08             	mov    0x8(%ebp),%eax
  800b18:	ff d0                	call   *%eax
  800b1a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b1d:	ff 4d e4             	decl   -0x1c(%ebp)
  800b20:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b24:	7f e7                	jg     800b0d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b26:	e9 78 01 00 00       	jmp    800ca3 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b2b:	83 ec 08             	sub    $0x8,%esp
  800b2e:	ff 75 e8             	pushl  -0x18(%ebp)
  800b31:	8d 45 14             	lea    0x14(%ebp),%eax
  800b34:	50                   	push   %eax
  800b35:	e8 3c fd ff ff       	call   800876 <getint>
  800b3a:	83 c4 10             	add    $0x10,%esp
  800b3d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b40:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b46:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b49:	85 d2                	test   %edx,%edx
  800b4b:	79 23                	jns    800b70 <vprintfmt+0x29b>
				putch('-', putdat);
  800b4d:	83 ec 08             	sub    $0x8,%esp
  800b50:	ff 75 0c             	pushl  0xc(%ebp)
  800b53:	6a 2d                	push   $0x2d
  800b55:	8b 45 08             	mov    0x8(%ebp),%eax
  800b58:	ff d0                	call   *%eax
  800b5a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b60:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b63:	f7 d8                	neg    %eax
  800b65:	83 d2 00             	adc    $0x0,%edx
  800b68:	f7 da                	neg    %edx
  800b6a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b6d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b70:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b77:	e9 bc 00 00 00       	jmp    800c38 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b7c:	83 ec 08             	sub    $0x8,%esp
  800b7f:	ff 75 e8             	pushl  -0x18(%ebp)
  800b82:	8d 45 14             	lea    0x14(%ebp),%eax
  800b85:	50                   	push   %eax
  800b86:	e8 84 fc ff ff       	call   80080f <getuint>
  800b8b:	83 c4 10             	add    $0x10,%esp
  800b8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b91:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b94:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b9b:	e9 98 00 00 00       	jmp    800c38 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ba0:	83 ec 08             	sub    $0x8,%esp
  800ba3:	ff 75 0c             	pushl  0xc(%ebp)
  800ba6:	6a 58                	push   $0x58
  800ba8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bab:	ff d0                	call   *%eax
  800bad:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bb0:	83 ec 08             	sub    $0x8,%esp
  800bb3:	ff 75 0c             	pushl  0xc(%ebp)
  800bb6:	6a 58                	push   $0x58
  800bb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbb:	ff d0                	call   *%eax
  800bbd:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bc0:	83 ec 08             	sub    $0x8,%esp
  800bc3:	ff 75 0c             	pushl  0xc(%ebp)
  800bc6:	6a 58                	push   $0x58
  800bc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcb:	ff d0                	call   *%eax
  800bcd:	83 c4 10             	add    $0x10,%esp
			break;
  800bd0:	e9 ce 00 00 00       	jmp    800ca3 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bd5:	83 ec 08             	sub    $0x8,%esp
  800bd8:	ff 75 0c             	pushl  0xc(%ebp)
  800bdb:	6a 30                	push   $0x30
  800bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800be0:	ff d0                	call   *%eax
  800be2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800be5:	83 ec 08             	sub    $0x8,%esp
  800be8:	ff 75 0c             	pushl  0xc(%ebp)
  800beb:	6a 78                	push   $0x78
  800bed:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf0:	ff d0                	call   *%eax
  800bf2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bf5:	8b 45 14             	mov    0x14(%ebp),%eax
  800bf8:	83 c0 04             	add    $0x4,%eax
  800bfb:	89 45 14             	mov    %eax,0x14(%ebp)
  800bfe:	8b 45 14             	mov    0x14(%ebp),%eax
  800c01:	83 e8 04             	sub    $0x4,%eax
  800c04:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c06:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c09:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c10:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c17:	eb 1f                	jmp    800c38 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c19:	83 ec 08             	sub    $0x8,%esp
  800c1c:	ff 75 e8             	pushl  -0x18(%ebp)
  800c1f:	8d 45 14             	lea    0x14(%ebp),%eax
  800c22:	50                   	push   %eax
  800c23:	e8 e7 fb ff ff       	call   80080f <getuint>
  800c28:	83 c4 10             	add    $0x10,%esp
  800c2b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c2e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c31:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c38:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c3f:	83 ec 04             	sub    $0x4,%esp
  800c42:	52                   	push   %edx
  800c43:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c46:	50                   	push   %eax
  800c47:	ff 75 f4             	pushl  -0xc(%ebp)
  800c4a:	ff 75 f0             	pushl  -0x10(%ebp)
  800c4d:	ff 75 0c             	pushl  0xc(%ebp)
  800c50:	ff 75 08             	pushl  0x8(%ebp)
  800c53:	e8 00 fb ff ff       	call   800758 <printnum>
  800c58:	83 c4 20             	add    $0x20,%esp
			break;
  800c5b:	eb 46                	jmp    800ca3 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c5d:	83 ec 08             	sub    $0x8,%esp
  800c60:	ff 75 0c             	pushl  0xc(%ebp)
  800c63:	53                   	push   %ebx
  800c64:	8b 45 08             	mov    0x8(%ebp),%eax
  800c67:	ff d0                	call   *%eax
  800c69:	83 c4 10             	add    $0x10,%esp
			break;
  800c6c:	eb 35                	jmp    800ca3 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c6e:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800c75:	eb 2c                	jmp    800ca3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c77:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800c7e:	eb 23                	jmp    800ca3 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c80:	83 ec 08             	sub    $0x8,%esp
  800c83:	ff 75 0c             	pushl  0xc(%ebp)
  800c86:	6a 25                	push   $0x25
  800c88:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8b:	ff d0                	call   *%eax
  800c8d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c90:	ff 4d 10             	decl   0x10(%ebp)
  800c93:	eb 03                	jmp    800c98 <vprintfmt+0x3c3>
  800c95:	ff 4d 10             	decl   0x10(%ebp)
  800c98:	8b 45 10             	mov    0x10(%ebp),%eax
  800c9b:	48                   	dec    %eax
  800c9c:	8a 00                	mov    (%eax),%al
  800c9e:	3c 25                	cmp    $0x25,%al
  800ca0:	75 f3                	jne    800c95 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ca2:	90                   	nop
		}
	}
  800ca3:	e9 35 fc ff ff       	jmp    8008dd <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ca8:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ca9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800cac:	5b                   	pop    %ebx
  800cad:	5e                   	pop    %esi
  800cae:	5d                   	pop    %ebp
  800caf:	c3                   	ret    

00800cb0 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800cb0:	55                   	push   %ebp
  800cb1:	89 e5                	mov    %esp,%ebp
  800cb3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cb6:	8d 45 10             	lea    0x10(%ebp),%eax
  800cb9:	83 c0 04             	add    $0x4,%eax
  800cbc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800cbf:	8b 45 10             	mov    0x10(%ebp),%eax
  800cc2:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc5:	50                   	push   %eax
  800cc6:	ff 75 0c             	pushl  0xc(%ebp)
  800cc9:	ff 75 08             	pushl  0x8(%ebp)
  800ccc:	e8 04 fc ff ff       	call   8008d5 <vprintfmt>
  800cd1:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cd4:	90                   	nop
  800cd5:	c9                   	leave  
  800cd6:	c3                   	ret    

00800cd7 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cd7:	55                   	push   %ebp
  800cd8:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdd:	8b 40 08             	mov    0x8(%eax),%eax
  800ce0:	8d 50 01             	lea    0x1(%eax),%edx
  800ce3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ce9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cec:	8b 10                	mov    (%eax),%edx
  800cee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf1:	8b 40 04             	mov    0x4(%eax),%eax
  800cf4:	39 c2                	cmp    %eax,%edx
  800cf6:	73 12                	jae    800d0a <sprintputch+0x33>
		*b->buf++ = ch;
  800cf8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cfb:	8b 00                	mov    (%eax),%eax
  800cfd:	8d 48 01             	lea    0x1(%eax),%ecx
  800d00:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d03:	89 0a                	mov    %ecx,(%edx)
  800d05:	8b 55 08             	mov    0x8(%ebp),%edx
  800d08:	88 10                	mov    %dl,(%eax)
}
  800d0a:	90                   	nop
  800d0b:	5d                   	pop    %ebp
  800d0c:	c3                   	ret    

00800d0d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d0d:	55                   	push   %ebp
  800d0e:	89 e5                	mov    %esp,%ebp
  800d10:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d13:	8b 45 08             	mov    0x8(%ebp),%eax
  800d16:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d22:	01 d0                	add    %edx,%eax
  800d24:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d27:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d2e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d32:	74 06                	je     800d3a <vsnprintf+0x2d>
  800d34:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d38:	7f 07                	jg     800d41 <vsnprintf+0x34>
		return -E_INVAL;
  800d3a:	b8 03 00 00 00       	mov    $0x3,%eax
  800d3f:	eb 20                	jmp    800d61 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d41:	ff 75 14             	pushl  0x14(%ebp)
  800d44:	ff 75 10             	pushl  0x10(%ebp)
  800d47:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d4a:	50                   	push   %eax
  800d4b:	68 d7 0c 80 00       	push   $0x800cd7
  800d50:	e8 80 fb ff ff       	call   8008d5 <vprintfmt>
  800d55:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d58:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d5b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d61:	c9                   	leave  
  800d62:	c3                   	ret    

00800d63 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d63:	55                   	push   %ebp
  800d64:	89 e5                	mov    %esp,%ebp
  800d66:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d69:	8d 45 10             	lea    0x10(%ebp),%eax
  800d6c:	83 c0 04             	add    $0x4,%eax
  800d6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d72:	8b 45 10             	mov    0x10(%ebp),%eax
  800d75:	ff 75 f4             	pushl  -0xc(%ebp)
  800d78:	50                   	push   %eax
  800d79:	ff 75 0c             	pushl  0xc(%ebp)
  800d7c:	ff 75 08             	pushl  0x8(%ebp)
  800d7f:	e8 89 ff ff ff       	call   800d0d <vsnprintf>
  800d84:	83 c4 10             	add    $0x10,%esp
  800d87:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d8d:	c9                   	leave  
  800d8e:	c3                   	ret    

00800d8f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d8f:	55                   	push   %ebp
  800d90:	89 e5                	mov    %esp,%ebp
  800d92:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d95:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d9c:	eb 06                	jmp    800da4 <strlen+0x15>
		n++;
  800d9e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800da1:	ff 45 08             	incl   0x8(%ebp)
  800da4:	8b 45 08             	mov    0x8(%ebp),%eax
  800da7:	8a 00                	mov    (%eax),%al
  800da9:	84 c0                	test   %al,%al
  800dab:	75 f1                	jne    800d9e <strlen+0xf>
		n++;
	return n;
  800dad:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800db0:	c9                   	leave  
  800db1:	c3                   	ret    

00800db2 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800db2:	55                   	push   %ebp
  800db3:	89 e5                	mov    %esp,%ebp
  800db5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800db8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dbf:	eb 09                	jmp    800dca <strnlen+0x18>
		n++;
  800dc1:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dc4:	ff 45 08             	incl   0x8(%ebp)
  800dc7:	ff 4d 0c             	decl   0xc(%ebp)
  800dca:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dce:	74 09                	je     800dd9 <strnlen+0x27>
  800dd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd3:	8a 00                	mov    (%eax),%al
  800dd5:	84 c0                	test   %al,%al
  800dd7:	75 e8                	jne    800dc1 <strnlen+0xf>
		n++;
	return n;
  800dd9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ddc:	c9                   	leave  
  800ddd:	c3                   	ret    

00800dde <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800dde:	55                   	push   %ebp
  800ddf:	89 e5                	mov    %esp,%ebp
  800de1:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800de4:	8b 45 08             	mov    0x8(%ebp),%eax
  800de7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800dea:	90                   	nop
  800deb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dee:	8d 50 01             	lea    0x1(%eax),%edx
  800df1:	89 55 08             	mov    %edx,0x8(%ebp)
  800df4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800df7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dfa:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dfd:	8a 12                	mov    (%edx),%dl
  800dff:	88 10                	mov    %dl,(%eax)
  800e01:	8a 00                	mov    (%eax),%al
  800e03:	84 c0                	test   %al,%al
  800e05:	75 e4                	jne    800deb <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e07:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e0a:	c9                   	leave  
  800e0b:	c3                   	ret    

00800e0c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e0c:	55                   	push   %ebp
  800e0d:	89 e5                	mov    %esp,%ebp
  800e0f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e12:	8b 45 08             	mov    0x8(%ebp),%eax
  800e15:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e18:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e1f:	eb 1f                	jmp    800e40 <strncpy+0x34>
		*dst++ = *src;
  800e21:	8b 45 08             	mov    0x8(%ebp),%eax
  800e24:	8d 50 01             	lea    0x1(%eax),%edx
  800e27:	89 55 08             	mov    %edx,0x8(%ebp)
  800e2a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e2d:	8a 12                	mov    (%edx),%dl
  800e2f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e31:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e34:	8a 00                	mov    (%eax),%al
  800e36:	84 c0                	test   %al,%al
  800e38:	74 03                	je     800e3d <strncpy+0x31>
			src++;
  800e3a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e3d:	ff 45 fc             	incl   -0x4(%ebp)
  800e40:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e43:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e46:	72 d9                	jb     800e21 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e48:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e4b:	c9                   	leave  
  800e4c:	c3                   	ret    

00800e4d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e4d:	55                   	push   %ebp
  800e4e:	89 e5                	mov    %esp,%ebp
  800e50:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e53:	8b 45 08             	mov    0x8(%ebp),%eax
  800e56:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e59:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e5d:	74 30                	je     800e8f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e5f:	eb 16                	jmp    800e77 <strlcpy+0x2a>
			*dst++ = *src++;
  800e61:	8b 45 08             	mov    0x8(%ebp),%eax
  800e64:	8d 50 01             	lea    0x1(%eax),%edx
  800e67:	89 55 08             	mov    %edx,0x8(%ebp)
  800e6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e6d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e70:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e73:	8a 12                	mov    (%edx),%dl
  800e75:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e77:	ff 4d 10             	decl   0x10(%ebp)
  800e7a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e7e:	74 09                	je     800e89 <strlcpy+0x3c>
  800e80:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e83:	8a 00                	mov    (%eax),%al
  800e85:	84 c0                	test   %al,%al
  800e87:	75 d8                	jne    800e61 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e89:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e8f:	8b 55 08             	mov    0x8(%ebp),%edx
  800e92:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e95:	29 c2                	sub    %eax,%edx
  800e97:	89 d0                	mov    %edx,%eax
}
  800e99:	c9                   	leave  
  800e9a:	c3                   	ret    

00800e9b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e9b:	55                   	push   %ebp
  800e9c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e9e:	eb 06                	jmp    800ea6 <strcmp+0xb>
		p++, q++;
  800ea0:	ff 45 08             	incl   0x8(%ebp)
  800ea3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ea6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea9:	8a 00                	mov    (%eax),%al
  800eab:	84 c0                	test   %al,%al
  800ead:	74 0e                	je     800ebd <strcmp+0x22>
  800eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb2:	8a 10                	mov    (%eax),%dl
  800eb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb7:	8a 00                	mov    (%eax),%al
  800eb9:	38 c2                	cmp    %al,%dl
  800ebb:	74 e3                	je     800ea0 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec0:	8a 00                	mov    (%eax),%al
  800ec2:	0f b6 d0             	movzbl %al,%edx
  800ec5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec8:	8a 00                	mov    (%eax),%al
  800eca:	0f b6 c0             	movzbl %al,%eax
  800ecd:	29 c2                	sub    %eax,%edx
  800ecf:	89 d0                	mov    %edx,%eax
}
  800ed1:	5d                   	pop    %ebp
  800ed2:	c3                   	ret    

00800ed3 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ed3:	55                   	push   %ebp
  800ed4:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ed6:	eb 09                	jmp    800ee1 <strncmp+0xe>
		n--, p++, q++;
  800ed8:	ff 4d 10             	decl   0x10(%ebp)
  800edb:	ff 45 08             	incl   0x8(%ebp)
  800ede:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ee1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee5:	74 17                	je     800efe <strncmp+0x2b>
  800ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eea:	8a 00                	mov    (%eax),%al
  800eec:	84 c0                	test   %al,%al
  800eee:	74 0e                	je     800efe <strncmp+0x2b>
  800ef0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef3:	8a 10                	mov    (%eax),%dl
  800ef5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef8:	8a 00                	mov    (%eax),%al
  800efa:	38 c2                	cmp    %al,%dl
  800efc:	74 da                	je     800ed8 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800efe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f02:	75 07                	jne    800f0b <strncmp+0x38>
		return 0;
  800f04:	b8 00 00 00 00       	mov    $0x0,%eax
  800f09:	eb 14                	jmp    800f1f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0e:	8a 00                	mov    (%eax),%al
  800f10:	0f b6 d0             	movzbl %al,%edx
  800f13:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f16:	8a 00                	mov    (%eax),%al
  800f18:	0f b6 c0             	movzbl %al,%eax
  800f1b:	29 c2                	sub    %eax,%edx
  800f1d:	89 d0                	mov    %edx,%eax
}
  800f1f:	5d                   	pop    %ebp
  800f20:	c3                   	ret    

00800f21 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f21:	55                   	push   %ebp
  800f22:	89 e5                	mov    %esp,%ebp
  800f24:	83 ec 04             	sub    $0x4,%esp
  800f27:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f2d:	eb 12                	jmp    800f41 <strchr+0x20>
		if (*s == c)
  800f2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f32:	8a 00                	mov    (%eax),%al
  800f34:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f37:	75 05                	jne    800f3e <strchr+0x1d>
			return (char *) s;
  800f39:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3c:	eb 11                	jmp    800f4f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f3e:	ff 45 08             	incl   0x8(%ebp)
  800f41:	8b 45 08             	mov    0x8(%ebp),%eax
  800f44:	8a 00                	mov    (%eax),%al
  800f46:	84 c0                	test   %al,%al
  800f48:	75 e5                	jne    800f2f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f4a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f4f:	c9                   	leave  
  800f50:	c3                   	ret    

00800f51 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f51:	55                   	push   %ebp
  800f52:	89 e5                	mov    %esp,%ebp
  800f54:	83 ec 04             	sub    $0x4,%esp
  800f57:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f5d:	eb 0d                	jmp    800f6c <strfind+0x1b>
		if (*s == c)
  800f5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f62:	8a 00                	mov    (%eax),%al
  800f64:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f67:	74 0e                	je     800f77 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f69:	ff 45 08             	incl   0x8(%ebp)
  800f6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6f:	8a 00                	mov    (%eax),%al
  800f71:	84 c0                	test   %al,%al
  800f73:	75 ea                	jne    800f5f <strfind+0xe>
  800f75:	eb 01                	jmp    800f78 <strfind+0x27>
		if (*s == c)
			break;
  800f77:	90                   	nop
	return (char *) s;
  800f78:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f7b:	c9                   	leave  
  800f7c:	c3                   	ret    

00800f7d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f7d:	55                   	push   %ebp
  800f7e:	89 e5                	mov    %esp,%ebp
  800f80:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f83:	8b 45 08             	mov    0x8(%ebp),%eax
  800f86:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f89:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f8d:	76 63                	jbe    800ff2 <memset+0x75>
		uint64 data_block = c;
  800f8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f92:	99                   	cltd   
  800f93:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f96:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f9f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fa3:	c1 e0 08             	shl    $0x8,%eax
  800fa6:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fa9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800faf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb2:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fb6:	c1 e0 10             	shl    $0x10,%eax
  800fb9:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fbc:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fbf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc5:	89 c2                	mov    %eax,%edx
  800fc7:	b8 00 00 00 00       	mov    $0x0,%eax
  800fcc:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fcf:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fd2:	eb 18                	jmp    800fec <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fd4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fd7:	8d 41 08             	lea    0x8(%ecx),%eax
  800fda:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe3:	89 01                	mov    %eax,(%ecx)
  800fe5:	89 51 04             	mov    %edx,0x4(%ecx)
  800fe8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fec:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff0:	77 e2                	ja     800fd4 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ff2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ff6:	74 23                	je     80101b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800ff8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ffb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ffe:	eb 0e                	jmp    80100e <memset+0x91>
			*p8++ = (uint8)c;
  801000:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801003:	8d 50 01             	lea    0x1(%eax),%edx
  801006:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801009:	8b 55 0c             	mov    0xc(%ebp),%edx
  80100c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80100e:	8b 45 10             	mov    0x10(%ebp),%eax
  801011:	8d 50 ff             	lea    -0x1(%eax),%edx
  801014:	89 55 10             	mov    %edx,0x10(%ebp)
  801017:	85 c0                	test   %eax,%eax
  801019:	75 e5                	jne    801000 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80101b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80101e:	c9                   	leave  
  80101f:	c3                   	ret    

00801020 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801020:	55                   	push   %ebp
  801021:	89 e5                	mov    %esp,%ebp
  801023:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801026:	8b 45 0c             	mov    0xc(%ebp),%eax
  801029:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80102c:	8b 45 08             	mov    0x8(%ebp),%eax
  80102f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801032:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801036:	76 24                	jbe    80105c <memcpy+0x3c>
		while(n >= 8){
  801038:	eb 1c                	jmp    801056 <memcpy+0x36>
			*d64 = *s64;
  80103a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80103d:	8b 50 04             	mov    0x4(%eax),%edx
  801040:	8b 00                	mov    (%eax),%eax
  801042:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801045:	89 01                	mov    %eax,(%ecx)
  801047:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80104a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80104e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801052:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801056:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80105a:	77 de                	ja     80103a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80105c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801060:	74 31                	je     801093 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801062:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801065:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801068:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80106b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80106e:	eb 16                	jmp    801086 <memcpy+0x66>
			*d8++ = *s8++;
  801070:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801073:	8d 50 01             	lea    0x1(%eax),%edx
  801076:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801079:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80107f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801082:	8a 12                	mov    (%edx),%dl
  801084:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801086:	8b 45 10             	mov    0x10(%ebp),%eax
  801089:	8d 50 ff             	lea    -0x1(%eax),%edx
  80108c:	89 55 10             	mov    %edx,0x10(%ebp)
  80108f:	85 c0                	test   %eax,%eax
  801091:	75 dd                	jne    801070 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801093:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801096:	c9                   	leave  
  801097:	c3                   	ret    

00801098 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801098:	55                   	push   %ebp
  801099:	89 e5                	mov    %esp,%ebp
  80109b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80109e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ad:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010b0:	73 50                	jae    801102 <memmove+0x6a>
  8010b2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b8:	01 d0                	add    %edx,%eax
  8010ba:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010bd:	76 43                	jbe    801102 <memmove+0x6a>
		s += n;
  8010bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c2:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c8:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010cb:	eb 10                	jmp    8010dd <memmove+0x45>
			*--d = *--s;
  8010cd:	ff 4d f8             	decl   -0x8(%ebp)
  8010d0:	ff 4d fc             	decl   -0x4(%ebp)
  8010d3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d6:	8a 10                	mov    (%eax),%dl
  8010d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010db:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010e3:	89 55 10             	mov    %edx,0x10(%ebp)
  8010e6:	85 c0                	test   %eax,%eax
  8010e8:	75 e3                	jne    8010cd <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010ea:	eb 23                	jmp    80110f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010ec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ef:	8d 50 01             	lea    0x1(%eax),%edx
  8010f2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010f5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010f8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010fb:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010fe:	8a 12                	mov    (%edx),%dl
  801100:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801102:	8b 45 10             	mov    0x10(%ebp),%eax
  801105:	8d 50 ff             	lea    -0x1(%eax),%edx
  801108:	89 55 10             	mov    %edx,0x10(%ebp)
  80110b:	85 c0                	test   %eax,%eax
  80110d:	75 dd                	jne    8010ec <memmove+0x54>
			*d++ = *s++;

	return dst;
  80110f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801112:	c9                   	leave  
  801113:	c3                   	ret    

00801114 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801114:	55                   	push   %ebp
  801115:	89 e5                	mov    %esp,%ebp
  801117:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80111a:	8b 45 08             	mov    0x8(%ebp),%eax
  80111d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801120:	8b 45 0c             	mov    0xc(%ebp),%eax
  801123:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801126:	eb 2a                	jmp    801152 <memcmp+0x3e>
		if (*s1 != *s2)
  801128:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80112b:	8a 10                	mov    (%eax),%dl
  80112d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801130:	8a 00                	mov    (%eax),%al
  801132:	38 c2                	cmp    %al,%dl
  801134:	74 16                	je     80114c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801136:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801139:	8a 00                	mov    (%eax),%al
  80113b:	0f b6 d0             	movzbl %al,%edx
  80113e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801141:	8a 00                	mov    (%eax),%al
  801143:	0f b6 c0             	movzbl %al,%eax
  801146:	29 c2                	sub    %eax,%edx
  801148:	89 d0                	mov    %edx,%eax
  80114a:	eb 18                	jmp    801164 <memcmp+0x50>
		s1++, s2++;
  80114c:	ff 45 fc             	incl   -0x4(%ebp)
  80114f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801152:	8b 45 10             	mov    0x10(%ebp),%eax
  801155:	8d 50 ff             	lea    -0x1(%eax),%edx
  801158:	89 55 10             	mov    %edx,0x10(%ebp)
  80115b:	85 c0                	test   %eax,%eax
  80115d:	75 c9                	jne    801128 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80115f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801164:	c9                   	leave  
  801165:	c3                   	ret    

00801166 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801166:	55                   	push   %ebp
  801167:	89 e5                	mov    %esp,%ebp
  801169:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80116c:	8b 55 08             	mov    0x8(%ebp),%edx
  80116f:	8b 45 10             	mov    0x10(%ebp),%eax
  801172:	01 d0                	add    %edx,%eax
  801174:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801177:	eb 15                	jmp    80118e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801179:	8b 45 08             	mov    0x8(%ebp),%eax
  80117c:	8a 00                	mov    (%eax),%al
  80117e:	0f b6 d0             	movzbl %al,%edx
  801181:	8b 45 0c             	mov    0xc(%ebp),%eax
  801184:	0f b6 c0             	movzbl %al,%eax
  801187:	39 c2                	cmp    %eax,%edx
  801189:	74 0d                	je     801198 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80118b:	ff 45 08             	incl   0x8(%ebp)
  80118e:	8b 45 08             	mov    0x8(%ebp),%eax
  801191:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801194:	72 e3                	jb     801179 <memfind+0x13>
  801196:	eb 01                	jmp    801199 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801198:	90                   	nop
	return (void *) s;
  801199:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80119c:	c9                   	leave  
  80119d:	c3                   	ret    

0080119e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80119e:	55                   	push   %ebp
  80119f:	89 e5                	mov    %esp,%ebp
  8011a1:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011a4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011ab:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011b2:	eb 03                	jmp    8011b7 <strtol+0x19>
		s++;
  8011b4:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ba:	8a 00                	mov    (%eax),%al
  8011bc:	3c 20                	cmp    $0x20,%al
  8011be:	74 f4                	je     8011b4 <strtol+0x16>
  8011c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c3:	8a 00                	mov    (%eax),%al
  8011c5:	3c 09                	cmp    $0x9,%al
  8011c7:	74 eb                	je     8011b4 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cc:	8a 00                	mov    (%eax),%al
  8011ce:	3c 2b                	cmp    $0x2b,%al
  8011d0:	75 05                	jne    8011d7 <strtol+0x39>
		s++;
  8011d2:	ff 45 08             	incl   0x8(%ebp)
  8011d5:	eb 13                	jmp    8011ea <strtol+0x4c>
	else if (*s == '-')
  8011d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011da:	8a 00                	mov    (%eax),%al
  8011dc:	3c 2d                	cmp    $0x2d,%al
  8011de:	75 0a                	jne    8011ea <strtol+0x4c>
		s++, neg = 1;
  8011e0:	ff 45 08             	incl   0x8(%ebp)
  8011e3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011ea:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ee:	74 06                	je     8011f6 <strtol+0x58>
  8011f0:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011f4:	75 20                	jne    801216 <strtol+0x78>
  8011f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f9:	8a 00                	mov    (%eax),%al
  8011fb:	3c 30                	cmp    $0x30,%al
  8011fd:	75 17                	jne    801216 <strtol+0x78>
  8011ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801202:	40                   	inc    %eax
  801203:	8a 00                	mov    (%eax),%al
  801205:	3c 78                	cmp    $0x78,%al
  801207:	75 0d                	jne    801216 <strtol+0x78>
		s += 2, base = 16;
  801209:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80120d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801214:	eb 28                	jmp    80123e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801216:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80121a:	75 15                	jne    801231 <strtol+0x93>
  80121c:	8b 45 08             	mov    0x8(%ebp),%eax
  80121f:	8a 00                	mov    (%eax),%al
  801221:	3c 30                	cmp    $0x30,%al
  801223:	75 0c                	jne    801231 <strtol+0x93>
		s++, base = 8;
  801225:	ff 45 08             	incl   0x8(%ebp)
  801228:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80122f:	eb 0d                	jmp    80123e <strtol+0xa0>
	else if (base == 0)
  801231:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801235:	75 07                	jne    80123e <strtol+0xa0>
		base = 10;
  801237:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80123e:	8b 45 08             	mov    0x8(%ebp),%eax
  801241:	8a 00                	mov    (%eax),%al
  801243:	3c 2f                	cmp    $0x2f,%al
  801245:	7e 19                	jle    801260 <strtol+0xc2>
  801247:	8b 45 08             	mov    0x8(%ebp),%eax
  80124a:	8a 00                	mov    (%eax),%al
  80124c:	3c 39                	cmp    $0x39,%al
  80124e:	7f 10                	jg     801260 <strtol+0xc2>
			dig = *s - '0';
  801250:	8b 45 08             	mov    0x8(%ebp),%eax
  801253:	8a 00                	mov    (%eax),%al
  801255:	0f be c0             	movsbl %al,%eax
  801258:	83 e8 30             	sub    $0x30,%eax
  80125b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80125e:	eb 42                	jmp    8012a2 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801260:	8b 45 08             	mov    0x8(%ebp),%eax
  801263:	8a 00                	mov    (%eax),%al
  801265:	3c 60                	cmp    $0x60,%al
  801267:	7e 19                	jle    801282 <strtol+0xe4>
  801269:	8b 45 08             	mov    0x8(%ebp),%eax
  80126c:	8a 00                	mov    (%eax),%al
  80126e:	3c 7a                	cmp    $0x7a,%al
  801270:	7f 10                	jg     801282 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801272:	8b 45 08             	mov    0x8(%ebp),%eax
  801275:	8a 00                	mov    (%eax),%al
  801277:	0f be c0             	movsbl %al,%eax
  80127a:	83 e8 57             	sub    $0x57,%eax
  80127d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801280:	eb 20                	jmp    8012a2 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801282:	8b 45 08             	mov    0x8(%ebp),%eax
  801285:	8a 00                	mov    (%eax),%al
  801287:	3c 40                	cmp    $0x40,%al
  801289:	7e 39                	jle    8012c4 <strtol+0x126>
  80128b:	8b 45 08             	mov    0x8(%ebp),%eax
  80128e:	8a 00                	mov    (%eax),%al
  801290:	3c 5a                	cmp    $0x5a,%al
  801292:	7f 30                	jg     8012c4 <strtol+0x126>
			dig = *s - 'A' + 10;
  801294:	8b 45 08             	mov    0x8(%ebp),%eax
  801297:	8a 00                	mov    (%eax),%al
  801299:	0f be c0             	movsbl %al,%eax
  80129c:	83 e8 37             	sub    $0x37,%eax
  80129f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a5:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012a8:	7d 19                	jge    8012c3 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012aa:	ff 45 08             	incl   0x8(%ebp)
  8012ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012b0:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012b4:	89 c2                	mov    %eax,%edx
  8012b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012b9:	01 d0                	add    %edx,%eax
  8012bb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012be:	e9 7b ff ff ff       	jmp    80123e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012c3:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012c4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012c8:	74 08                	je     8012d2 <strtol+0x134>
		*endptr = (char *) s;
  8012ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cd:	8b 55 08             	mov    0x8(%ebp),%edx
  8012d0:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012d2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012d6:	74 07                	je     8012df <strtol+0x141>
  8012d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012db:	f7 d8                	neg    %eax
  8012dd:	eb 03                	jmp    8012e2 <strtol+0x144>
  8012df:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012e2:	c9                   	leave  
  8012e3:	c3                   	ret    

008012e4 <ltostr>:

void
ltostr(long value, char *str)
{
  8012e4:	55                   	push   %ebp
  8012e5:	89 e5                	mov    %esp,%ebp
  8012e7:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012ea:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012f1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012f8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012fc:	79 13                	jns    801311 <ltostr+0x2d>
	{
		neg = 1;
  8012fe:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801305:	8b 45 0c             	mov    0xc(%ebp),%eax
  801308:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80130b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80130e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801311:	8b 45 08             	mov    0x8(%ebp),%eax
  801314:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801319:	99                   	cltd   
  80131a:	f7 f9                	idiv   %ecx
  80131c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80131f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801322:	8d 50 01             	lea    0x1(%eax),%edx
  801325:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801328:	89 c2                	mov    %eax,%edx
  80132a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132d:	01 d0                	add    %edx,%eax
  80132f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801332:	83 c2 30             	add    $0x30,%edx
  801335:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801337:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80133a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80133f:	f7 e9                	imul   %ecx
  801341:	c1 fa 02             	sar    $0x2,%edx
  801344:	89 c8                	mov    %ecx,%eax
  801346:	c1 f8 1f             	sar    $0x1f,%eax
  801349:	29 c2                	sub    %eax,%edx
  80134b:	89 d0                	mov    %edx,%eax
  80134d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801350:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801354:	75 bb                	jne    801311 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801356:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80135d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801360:	48                   	dec    %eax
  801361:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801364:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801368:	74 3d                	je     8013a7 <ltostr+0xc3>
		start = 1 ;
  80136a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801371:	eb 34                	jmp    8013a7 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801373:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801376:	8b 45 0c             	mov    0xc(%ebp),%eax
  801379:	01 d0                	add    %edx,%eax
  80137b:	8a 00                	mov    (%eax),%al
  80137d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801380:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801383:	8b 45 0c             	mov    0xc(%ebp),%eax
  801386:	01 c2                	add    %eax,%edx
  801388:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80138b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138e:	01 c8                	add    %ecx,%eax
  801390:	8a 00                	mov    (%eax),%al
  801392:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801394:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801397:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139a:	01 c2                	add    %eax,%edx
  80139c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80139f:	88 02                	mov    %al,(%edx)
		start++ ;
  8013a1:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013a4:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013aa:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013ad:	7c c4                	jl     801373 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013af:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b5:	01 d0                	add    %edx,%eax
  8013b7:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013ba:	90                   	nop
  8013bb:	c9                   	leave  
  8013bc:	c3                   	ret    

008013bd <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013bd:	55                   	push   %ebp
  8013be:	89 e5                	mov    %esp,%ebp
  8013c0:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013c3:	ff 75 08             	pushl  0x8(%ebp)
  8013c6:	e8 c4 f9 ff ff       	call   800d8f <strlen>
  8013cb:	83 c4 04             	add    $0x4,%esp
  8013ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013d1:	ff 75 0c             	pushl  0xc(%ebp)
  8013d4:	e8 b6 f9 ff ff       	call   800d8f <strlen>
  8013d9:	83 c4 04             	add    $0x4,%esp
  8013dc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013df:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013e6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013ed:	eb 17                	jmp    801406 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013ef:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f5:	01 c2                	add    %eax,%edx
  8013f7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fd:	01 c8                	add    %ecx,%eax
  8013ff:	8a 00                	mov    (%eax),%al
  801401:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801403:	ff 45 fc             	incl   -0x4(%ebp)
  801406:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801409:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80140c:	7c e1                	jl     8013ef <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80140e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801415:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80141c:	eb 1f                	jmp    80143d <strcconcat+0x80>
		final[s++] = str2[i] ;
  80141e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801421:	8d 50 01             	lea    0x1(%eax),%edx
  801424:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801427:	89 c2                	mov    %eax,%edx
  801429:	8b 45 10             	mov    0x10(%ebp),%eax
  80142c:	01 c2                	add    %eax,%edx
  80142e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801431:	8b 45 0c             	mov    0xc(%ebp),%eax
  801434:	01 c8                	add    %ecx,%eax
  801436:	8a 00                	mov    (%eax),%al
  801438:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80143a:	ff 45 f8             	incl   -0x8(%ebp)
  80143d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801440:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801443:	7c d9                	jl     80141e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801445:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801448:	8b 45 10             	mov    0x10(%ebp),%eax
  80144b:	01 d0                	add    %edx,%eax
  80144d:	c6 00 00             	movb   $0x0,(%eax)
}
  801450:	90                   	nop
  801451:	c9                   	leave  
  801452:	c3                   	ret    

00801453 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801453:	55                   	push   %ebp
  801454:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801456:	8b 45 14             	mov    0x14(%ebp),%eax
  801459:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80145f:	8b 45 14             	mov    0x14(%ebp),%eax
  801462:	8b 00                	mov    (%eax),%eax
  801464:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80146b:	8b 45 10             	mov    0x10(%ebp),%eax
  80146e:	01 d0                	add    %edx,%eax
  801470:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801476:	eb 0c                	jmp    801484 <strsplit+0x31>
			*string++ = 0;
  801478:	8b 45 08             	mov    0x8(%ebp),%eax
  80147b:	8d 50 01             	lea    0x1(%eax),%edx
  80147e:	89 55 08             	mov    %edx,0x8(%ebp)
  801481:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801484:	8b 45 08             	mov    0x8(%ebp),%eax
  801487:	8a 00                	mov    (%eax),%al
  801489:	84 c0                	test   %al,%al
  80148b:	74 18                	je     8014a5 <strsplit+0x52>
  80148d:	8b 45 08             	mov    0x8(%ebp),%eax
  801490:	8a 00                	mov    (%eax),%al
  801492:	0f be c0             	movsbl %al,%eax
  801495:	50                   	push   %eax
  801496:	ff 75 0c             	pushl  0xc(%ebp)
  801499:	e8 83 fa ff ff       	call   800f21 <strchr>
  80149e:	83 c4 08             	add    $0x8,%esp
  8014a1:	85 c0                	test   %eax,%eax
  8014a3:	75 d3                	jne    801478 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a8:	8a 00                	mov    (%eax),%al
  8014aa:	84 c0                	test   %al,%al
  8014ac:	74 5a                	je     801508 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8014b1:	8b 00                	mov    (%eax),%eax
  8014b3:	83 f8 0f             	cmp    $0xf,%eax
  8014b6:	75 07                	jne    8014bf <strsplit+0x6c>
		{
			return 0;
  8014b8:	b8 00 00 00 00       	mov    $0x0,%eax
  8014bd:	eb 66                	jmp    801525 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c2:	8b 00                	mov    (%eax),%eax
  8014c4:	8d 48 01             	lea    0x1(%eax),%ecx
  8014c7:	8b 55 14             	mov    0x14(%ebp),%edx
  8014ca:	89 0a                	mov    %ecx,(%edx)
  8014cc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d6:	01 c2                	add    %eax,%edx
  8014d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014db:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014dd:	eb 03                	jmp    8014e2 <strsplit+0x8f>
			string++;
  8014df:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e5:	8a 00                	mov    (%eax),%al
  8014e7:	84 c0                	test   %al,%al
  8014e9:	74 8b                	je     801476 <strsplit+0x23>
  8014eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ee:	8a 00                	mov    (%eax),%al
  8014f0:	0f be c0             	movsbl %al,%eax
  8014f3:	50                   	push   %eax
  8014f4:	ff 75 0c             	pushl  0xc(%ebp)
  8014f7:	e8 25 fa ff ff       	call   800f21 <strchr>
  8014fc:	83 c4 08             	add    $0x8,%esp
  8014ff:	85 c0                	test   %eax,%eax
  801501:	74 dc                	je     8014df <strsplit+0x8c>
			string++;
	}
  801503:	e9 6e ff ff ff       	jmp    801476 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801508:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801509:	8b 45 14             	mov    0x14(%ebp),%eax
  80150c:	8b 00                	mov    (%eax),%eax
  80150e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801515:	8b 45 10             	mov    0x10(%ebp),%eax
  801518:	01 d0                	add    %edx,%eax
  80151a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801520:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801525:	c9                   	leave  
  801526:	c3                   	ret    

00801527 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801527:	55                   	push   %ebp
  801528:	89 e5                	mov    %esp,%ebp
  80152a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80152d:	8b 45 08             	mov    0x8(%ebp),%eax
  801530:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801533:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80153a:	eb 4a                	jmp    801586 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80153c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80153f:	8b 45 08             	mov    0x8(%ebp),%eax
  801542:	01 c2                	add    %eax,%edx
  801544:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801547:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154a:	01 c8                	add    %ecx,%eax
  80154c:	8a 00                	mov    (%eax),%al
  80154e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801550:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801553:	8b 45 0c             	mov    0xc(%ebp),%eax
  801556:	01 d0                	add    %edx,%eax
  801558:	8a 00                	mov    (%eax),%al
  80155a:	3c 40                	cmp    $0x40,%al
  80155c:	7e 25                	jle    801583 <str2lower+0x5c>
  80155e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801561:	8b 45 0c             	mov    0xc(%ebp),%eax
  801564:	01 d0                	add    %edx,%eax
  801566:	8a 00                	mov    (%eax),%al
  801568:	3c 5a                	cmp    $0x5a,%al
  80156a:	7f 17                	jg     801583 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80156c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80156f:	8b 45 08             	mov    0x8(%ebp),%eax
  801572:	01 d0                	add    %edx,%eax
  801574:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801577:	8b 55 08             	mov    0x8(%ebp),%edx
  80157a:	01 ca                	add    %ecx,%edx
  80157c:	8a 12                	mov    (%edx),%dl
  80157e:	83 c2 20             	add    $0x20,%edx
  801581:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801583:	ff 45 fc             	incl   -0x4(%ebp)
  801586:	ff 75 0c             	pushl  0xc(%ebp)
  801589:	e8 01 f8 ff ff       	call   800d8f <strlen>
  80158e:	83 c4 04             	add    $0x4,%esp
  801591:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801594:	7f a6                	jg     80153c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801596:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801599:	c9                   	leave  
  80159a:	c3                   	ret    

0080159b <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80159b:	55                   	push   %ebp
  80159c:	89 e5                	mov    %esp,%ebp
  80159e:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015a1:	a1 10 40 80 00       	mov    0x804010,%eax
  8015a6:	85 c0                	test   %eax,%eax
  8015a8:	74 2d                	je     8015d7 <uheap_init+0x3c>
	{
		buddy_init();
  8015aa:	e8 38 0d 00 00       	call   8022e7 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015af:	e8 e2 0b 00 00       	call   802196 <sys_get_uheap_strategy>
  8015b4:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  8015b9:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  8015c0:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015c3:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  8015ca:	00 00 80 
		__firstTimeFlag = 0;
  8015cd:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  8015d4:	00 00 00 
	}
}
  8015d7:	90                   	nop
  8015d8:	c9                   	leave  
  8015d9:	c3                   	ret    

008015da <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8015da:	55                   	push   %ebp
  8015db:	89 e5                	mov    %esp,%ebp
  8015dd:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8015e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8015e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015e9:	05 00 00 00 80       	add    $0x80000000,%eax
  8015ee:	c1 e8 0c             	shr    $0xc,%eax
  8015f1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8015f4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015f7:	c9                   	leave  
  8015f8:	c3                   	ret    

008015f9 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8015f9:	55                   	push   %ebp
  8015fa:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8015fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ff:	05 00 00 08 00       	add    $0x80000,%eax
  801604:	c1 e0 0c             	shl    $0xc,%eax
}
  801607:	5d                   	pop    %ebp
  801608:	c3                   	ret    

00801609 <uremgap>:

void uremgap(uint32 curgap)
{
  801609:	55                   	push   %ebp
  80160a:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  80160c:	8b 45 08             	mov    0x8(%ebp),%eax
  80160f:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801616:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80161b:	74 1d                	je     80163a <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  80161d:	8b 45 08             	mov    0x8(%ebp),%eax
  801620:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801627:	8b 55 08             	mov    0x8(%ebp),%edx
  80162a:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801631:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801638:	eb 0f                	jmp    801649 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80163a:	8b 45 08             	mov    0x8(%ebp),%eax
  80163d:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801644:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801649:	8b 45 08             	mov    0x8(%ebp),%eax
  80164c:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801653:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801658:	74 1d                	je     801677 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80165a:	8b 45 08             	mov    0x8(%ebp),%eax
  80165d:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801664:	8b 55 08             	mov    0x8(%ebp),%edx
  801667:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  80166e:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  801675:	eb 0f                	jmp    801686 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801677:	8b 45 08             	mov    0x8(%ebp),%eax
  80167a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801681:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801686:	8b 45 08             	mov    0x8(%ebp),%eax
  801689:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  801690:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801694:	8b 45 08             	mov    0x8(%ebp),%eax
  801697:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  80169e:	00 00 00 a0 
}
  8016a2:	90                   	nop
  8016a3:	5d                   	pop    %ebp
  8016a4:	c3                   	ret    

008016a5 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8016a5:	55                   	push   %ebp
  8016a6:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8016a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8016ae:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  8016b5:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016bc:	75 1a                	jne    8016d8 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016be:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8016c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c7:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  8016ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d1:	a3 08 40 80 00       	mov    %eax,0x804008
  8016d6:	eb 21                	jmp    8016f9 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8016d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016db:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  8016e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e5:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  8016ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016f2:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8016f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016fc:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801703:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801708:	74 16                	je     801720 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80170a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80170d:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801714:	8b 55 0c             	mov    0xc(%ebp),%edx
  801717:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  80171e:	eb 08                	jmp    801728 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801720:	8b 45 0c             	mov    0xc(%ebp),%eax
  801723:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801728:	90                   	nop
  801729:	5d                   	pop    %ebp
  80172a:	c3                   	ret    

0080172b <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
  80172e:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801731:	83 ec 0c             	sub    $0xc,%esp
  801734:	68 00 10 00 00       	push   $0x1000
  801739:	e8 6a 00 00 00       	call   8017a8 <malloc>
  80173e:	83 c4 10             	add    $0x10,%esp
  801741:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801744:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801748:	75 07                	jne    801751 <create_buddy_space+0x26>
  80174a:	b8 00 00 00 00       	mov    $0x0,%eax
  80174f:	eb 22                	jmp    801773 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801751:	83 ec 0c             	sub    $0xc,%esp
  801754:	ff 75 f4             	pushl  -0xc(%ebp)
  801757:	e8 7e fe ff ff       	call   8015da <ugetindex>
  80175c:	83 c4 10             	add    $0x10,%esp
  80175f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801762:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801765:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  80176c:	01 00 00 00 
	return va;
  801770:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801773:	c9                   	leave  
  801774:	c3                   	ret    

00801775 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801775:	55                   	push   %ebp
  801776:	89 e5                	mov    %esp,%ebp
  801778:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80177b:	ff 75 08             	pushl  0x8(%ebp)
  80177e:	e8 57 fe ff ff       	call   8015da <ugetindex>
  801783:	83 c4 04             	add    $0x4,%esp
  801786:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801789:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80178c:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  801793:	00 00 00 00 
	free(va);
  801797:	83 ec 0c             	sub    $0xc,%esp
  80179a:	ff 75 08             	pushl  0x8(%ebp)
  80179d:	e8 4c 02 00 00       	call   8019ee <free>
  8017a2:	83 c4 10             	add    $0x10,%esp
}
  8017a5:	90                   	nop
  8017a6:	c9                   	leave  
  8017a7:	c3                   	ret    

008017a8 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017a8:	55                   	push   %ebp
  8017a9:	89 e5                	mov    %esp,%ebp
  8017ab:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017ae:	e8 e8 fd ff ff       	call   80159b <uheap_init>
	if (size == 0) return NULL ;
  8017b3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017b7:	75 0a                	jne    8017c3 <malloc+0x1b>
  8017b9:	b8 00 00 00 00       	mov    $0x0,%eax
  8017be:	e9 29 02 00 00       	jmp    8019ec <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017c3:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8017ca:	77 13                	ja     8017df <malloc+0x37>
  8017cc:	83 ec 0c             	sub    $0xc,%esp
  8017cf:	ff 75 08             	pushl  0x8(%ebp)
  8017d2:	e8 ca 0b 00 00       	call   8023a1 <alloc_block>
  8017d7:	83 c4 10             	add    $0x10,%esp
  8017da:	e9 0d 02 00 00       	jmp    8019ec <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8017df:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8017e6:	76 0a                	jbe    8017f2 <malloc+0x4a>
  8017e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8017ed:	e9 fa 01 00 00       	jmp    8019ec <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8017f2:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8017f9:	8b 55 08             	mov    0x8(%ebp),%edx
  8017fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017ff:	01 d0                	add    %edx,%eax
  801801:	48                   	dec    %eax
  801802:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801805:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801808:	ba 00 00 00 00       	mov    $0x0,%edx
  80180d:	f7 75 ec             	divl   -0x14(%ebp)
  801810:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801813:	29 d0                	sub    %edx,%eax
  801815:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801818:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80181f:	a1 08 40 80 00       	mov    0x804008,%eax
  801824:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801827:	eb 4b                	jmp    801874 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801829:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80182c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801833:	3b 45 08             	cmp    0x8(%ebp),%eax
  801836:	75 08                	jne    801840 <malloc+0x98>
			mx = cur;
  801838:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80183b:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80183e:	eb 3d                	jmp    80187d <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801840:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801847:	74 18                	je     801861 <malloc+0xb9>
  801849:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80184c:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801853:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801856:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80185d:	39 c2                	cmp    %eax,%edx
  80185f:	73 06                	jae    801867 <malloc+0xbf>
  801861:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801864:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801867:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801871:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801874:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80187b:	75 ac                	jne    801829 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  80187d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801884:	0f 84 a3 00 00 00    	je     80192d <malloc+0x185>
  80188a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80188d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801894:	3b 45 08             	cmp    0x8(%ebp),%eax
  801897:	0f 86 90 00 00 00    	jbe    80192d <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  80189d:	83 ec 0c             	sub    $0xc,%esp
  8018a0:	ff 75 f0             	pushl  -0x10(%ebp)
  8018a3:	e8 51 fd ff ff       	call   8015f9 <ugetaddr>
  8018a8:	83 c4 10             	add    $0x10,%esp
  8018ab:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b1:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018b8:	2b 45 08             	sub    0x8(%ebp),%eax
  8018bb:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018be:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c1:	c1 e8 0c             	shr    $0xc,%eax
  8018c4:	89 c2                	mov    %eax,%edx
  8018c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c9:	01 d0                	add    %edx,%eax
  8018cb:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d1:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8018d8:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8018db:	83 ec 0c             	sub    $0xc,%esp
  8018de:	ff 75 f0             	pushl  -0x10(%ebp)
  8018e1:	e8 23 fd ff ff       	call   801609 <uremgap>
  8018e6:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ec:	8b 55 08             	mov    0x8(%ebp),%edx
  8018ef:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  8018f6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018f9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8018fc:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  801903:	83 ec 08             	sub    $0x8,%esp
  801906:	ff 75 dc             	pushl  -0x24(%ebp)
  801909:	ff 75 d8             	pushl  -0x28(%ebp)
  80190c:	e8 94 fd ff ff       	call   8016a5 <uaddgap>
  801911:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801914:	83 ec 08             	sub    $0x8,%esp
  801917:	ff 75 08             	pushl  0x8(%ebp)
  80191a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80191d:	e8 a9 09 00 00       	call   8022cb <sys_allocate_user_mem>
  801922:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801925:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801928:	e9 bf 00 00 00       	jmp    8019ec <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80192d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801934:	74 51                	je     801987 <malloc+0x1df>
  801936:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801939:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801940:	3b 45 08             	cmp    0x8(%ebp),%eax
  801943:	75 42                	jne    801987 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801945:	83 ec 0c             	sub    $0xc,%esp
  801948:	ff 75 f0             	pushl  -0x10(%ebp)
  80194b:	e8 a9 fc ff ff       	call   8015f9 <ugetaddr>
  801950:	83 c4 10             	add    $0x10,%esp
  801953:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801956:	83 ec 0c             	sub    $0xc,%esp
  801959:	ff 75 f0             	pushl  -0x10(%ebp)
  80195c:	e8 a8 fc ff ff       	call   801609 <uremgap>
  801961:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801964:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801967:	8b 55 08             	mov    0x8(%ebp),%edx
  80196a:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801971:	83 ec 08             	sub    $0x8,%esp
  801974:	ff 75 08             	pushl  0x8(%ebp)
  801977:	ff 75 d4             	pushl  -0x2c(%ebp)
  80197a:	e8 4c 09 00 00       	call   8022cb <sys_allocate_user_mem>
  80197f:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801982:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801985:	eb 65                	jmp    8019ec <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801987:	a1 4c 40 80 00       	mov    0x80404c,%eax
  80198c:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801991:	29 c2                	sub    %eax,%edx
  801993:	89 d0                	mov    %edx,%eax
  801995:	3b 45 08             	cmp    0x8(%ebp),%eax
  801998:	73 07                	jae    8019a1 <malloc+0x1f9>
  80199a:	b8 00 00 00 00       	mov    $0x0,%eax
  80199f:	eb 4b                	jmp    8019ec <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8019a1:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019a6:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019a9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019ac:	83 ec 0c             	sub    $0xc,%esp
  8019af:	50                   	push   %eax
  8019b0:	e8 25 fc ff ff       	call   8015da <ugetindex>
  8019b5:	83 c4 10             	add    $0x10,%esp
  8019b8:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019bb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019be:	8b 55 08             	mov    0x8(%ebp),%edx
  8019c1:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  8019c8:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8019ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d1:	01 d0                	add    %edx,%eax
  8019d3:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  8019d8:	83 ec 08             	sub    $0x8,%esp
  8019db:	ff 75 08             	pushl  0x8(%ebp)
  8019de:	ff 75 d0             	pushl  -0x30(%ebp)
  8019e1:	e8 e5 08 00 00       	call   8022cb <sys_allocate_user_mem>
  8019e6:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019e9:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8019ec:	c9                   	leave  
  8019ed:	c3                   	ret    

008019ee <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8019ee:	55                   	push   %ebp
  8019ef:	89 e5                	mov    %esp,%ebp
  8019f1:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8019f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f7:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8019fa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019fd:	85 c0                	test   %eax,%eax
  8019ff:	0f 89 fd 01 00 00    	jns    801c02 <free+0x214>
  801a05:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a0a:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a0d:	0f 83 ef 01 00 00    	jae    801c02 <free+0x214>
  801a13:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a17:	0f 84 e5 01 00 00    	je     801c02 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a1d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a20:	50                   	push   %eax
  801a21:	e8 b4 fb ff ff       	call   8015da <ugetindex>
  801a26:	83 c4 04             	add    $0x4,%esp
  801a29:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a2c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a2f:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801a36:	85 c0                	test   %eax,%eax
  801a38:	74 13                	je     801a4d <free+0x5f>
		free_block(virtual_address);
  801a3a:	83 ec 0c             	sub    $0xc,%esp
  801a3d:	ff 75 08             	pushl  0x8(%ebp)
  801a40:	e8 12 0e 00 00       	call   802857 <free_block>
  801a45:	83 c4 10             	add    $0x10,%esp
		return;
  801a48:	e9 b9 01 00 00       	jmp    801c06 <free+0x218>
	}
	uint32 size = usz[index];
  801a4d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a50:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a57:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a5a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a5d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a60:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a67:	a1 08 40 80 00       	mov    0x804008,%eax
  801a6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a6f:	eb 1b                	jmp    801a8c <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a71:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a74:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a77:	73 1e                	jae    801a97 <free+0xa9>
  801a79:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a7f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a82:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a89:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a8c:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801a93:	75 dc                	jne    801a71 <free+0x83>
  801a95:	eb 01                	jmp    801a98 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801a97:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801a98:	83 ec 08             	sub    $0x8,%esp
  801a9b:	ff 75 e0             	pushl  -0x20(%ebp)
  801a9e:	ff 75 f0             	pushl  -0x10(%ebp)
  801aa1:	e8 ff fb ff ff       	call   8016a5 <uaddgap>
  801aa6:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801aa9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801aac:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ab3:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801ab6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ab9:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ac0:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801ac3:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801aca:	74 55                	je     801b21 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801acc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801acf:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ad6:	c1 e8 0c             	shr    $0xc,%eax
  801ad9:	89 c2                	mov    %eax,%edx
  801adb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ade:	01 d0                	add    %edx,%eax
  801ae0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ae3:	75 3c                	jne    801b21 <free+0x133>
			usz[cur] += usz[nxt];
  801ae5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae8:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801aef:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801af2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801af9:	01 c2                	add    %eax,%edx
  801afb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801afe:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801b05:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b08:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b0f:	00 00 00 00 
			uremgap(nxt);
  801b13:	83 ec 0c             	sub    $0xc,%esp
  801b16:	ff 75 dc             	pushl  -0x24(%ebp)
  801b19:	e8 eb fa ff ff       	call   801609 <uremgap>
  801b1e:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b21:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b28:	74 5b                	je     801b85 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b2a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b2d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b34:	c1 e8 0c             	shr    $0xc,%eax
  801b37:	89 c2                	mov    %eax,%edx
  801b39:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b3c:	01 d0                	add    %edx,%eax
  801b3e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b41:	75 42                	jne    801b85 <free+0x197>
			usz[prv] += usz[cur];
  801b43:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b46:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b4d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b50:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b57:	01 c2                	add    %eax,%edx
  801b59:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b5c:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801b63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b66:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b6d:	00 00 00 00 
			uremgap(cur);
  801b71:	83 ec 0c             	sub    $0xc,%esp
  801b74:	ff 75 e0             	pushl  -0x20(%ebp)
  801b77:	e8 8d fa ff ff       	call   801609 <uremgap>
  801b7c:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801b7f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b82:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801b85:	83 ec 08             	sub    $0x8,%esp
  801b88:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b8b:	ff 75 ec             	pushl  -0x14(%ebp)
  801b8e:	e8 1c 07 00 00       	call   8022af <sys_free_user_mem>
  801b93:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801b96:	eb 5c                	jmp    801bf4 <free+0x206>
		uint32 tmp = ULastGap;
  801b98:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b9d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801ba0:	83 ec 0c             	sub    $0xc,%esp
  801ba3:	ff 75 d4             	pushl  -0x2c(%ebp)
  801ba6:	e8 4e fa ff ff       	call   8015f9 <ugetaddr>
  801bab:	83 c4 10             	add    $0x10,%esp
  801bae:	89 c2                	mov    %eax,%edx
  801bb0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bb3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bba:	01 c2                	add    %eax,%edx
  801bbc:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801bc1:	39 c2                	cmp    %eax,%edx
  801bc3:	75 40                	jne    801c05 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801bc5:	83 ec 0c             	sub    $0xc,%esp
  801bc8:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bcb:	e8 29 fa ff ff       	call   8015f9 <ugetaddr>
  801bd0:	83 c4 10             	add    $0x10,%esp
  801bd3:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801bd8:	83 ec 0c             	sub    $0xc,%esp
  801bdb:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bde:	e8 26 fa ff ff       	call   801609 <uremgap>
  801be3:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801be6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801be9:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bf0:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801bf4:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bf9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801bfe:	75 98                	jne    801b98 <free+0x1aa>
  801c00:	eb 04                	jmp    801c06 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c02:	90                   	nop
  801c03:	eb 01                	jmp    801c06 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c05:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c06:	c9                   	leave  
  801c07:	c3                   	ret    

00801c08 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c08:	55                   	push   %ebp
  801c09:	89 e5                	mov    %esp,%ebp
  801c0b:	83 ec 38             	sub    $0x38,%esp
  801c0e:	8b 45 10             	mov    0x10(%ebp),%eax
  801c11:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c14:	e8 82 f9 ff ff       	call   80159b <uheap_init>
	if (size == 0) return NULL ;
  801c19:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c1d:	75 0a                	jne    801c29 <smalloc+0x21>
  801c1f:	b8 00 00 00 00       	mov    $0x0,%eax
  801c24:	e9 87 00 00 00       	jmp    801cb0 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c29:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c30:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c36:	01 d0                	add    %edx,%eax
  801c38:	48                   	dec    %eax
  801c39:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c3f:	ba 00 00 00 00       	mov    $0x0,%edx
  801c44:	f7 75 f4             	divl   -0xc(%ebp)
  801c47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c4a:	29 d0                	sub    %edx,%eax
  801c4c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c4f:	83 ec 0c             	sub    $0xc,%esp
  801c52:	ff 75 ec             	pushl  -0x14(%ebp)
  801c55:	e8 4e fb ff ff       	call   8017a8 <malloc>
  801c5a:	83 c4 10             	add    $0x10,%esp
  801c5d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c60:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c64:	75 07                	jne    801c6d <smalloc+0x65>
  801c66:	b8 00 00 00 00       	mov    $0x0,%eax
  801c6b:	eb 43                	jmp    801cb0 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c6d:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c71:	ff 75 e8             	pushl  -0x18(%ebp)
  801c74:	50                   	push   %eax
  801c75:	ff 75 0c             	pushl  0xc(%ebp)
  801c78:	ff 75 08             	pushl  0x8(%ebp)
  801c7b:	e8 eb 02 00 00       	call   801f6b <sys_create_shared_object>
  801c80:	83 c4 10             	add    $0x10,%esp
  801c83:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801c86:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801c8a:	74 0c                	je     801c98 <smalloc+0x90>
  801c8c:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801c90:	74 06                	je     801c98 <smalloc+0x90>
  801c92:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801c96:	75 15                	jne    801cad <smalloc+0xa5>
		free(va);
  801c98:	83 ec 0c             	sub    $0xc,%esp
  801c9b:	ff 75 e8             	pushl  -0x18(%ebp)
  801c9e:	e8 4b fd ff ff       	call   8019ee <free>
  801ca3:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801ca6:	b8 00 00 00 00       	mov    $0x0,%eax
  801cab:	eb 03                	jmp    801cb0 <smalloc+0xa8>
	}
	return va;
  801cad:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cb0:	c9                   	leave  
  801cb1:	c3                   	ret    

00801cb2 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cb2:	55                   	push   %ebp
  801cb3:	89 e5                	mov    %esp,%ebp
  801cb5:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cb8:	e8 de f8 ff ff       	call   80159b <uheap_init>
	//==============================================================
	int size = 0;
  801cbd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801cc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc7:	83 ec 04             	sub    $0x4,%esp
  801cca:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801ccd:	52                   	push   %edx
  801cce:	ff 75 0c             	pushl  0xc(%ebp)
  801cd1:	50                   	push   %eax
  801cd2:	e8 be 02 00 00       	call   801f95 <sys_get_share_info>
  801cd7:	83 c4 10             	add    $0x10,%esp
  801cda:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801cdd:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801ce1:	75 07                	jne    801cea <sget+0x38>
  801ce3:	b8 00 00 00 00       	mov    $0x0,%eax
  801ce8:	eb 6b                	jmp    801d55 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801cea:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801cf1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cf4:	89 c2                	mov    %eax,%edx
  801cf6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cf9:	01 d0                	add    %edx,%eax
  801cfb:	48                   	dec    %eax
  801cfc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801cff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d02:	ba 00 00 00 00       	mov    $0x0,%edx
  801d07:	f7 75 f0             	divl   -0x10(%ebp)
  801d0a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d0d:	29 d0                	sub    %edx,%eax
  801d0f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d12:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d15:	83 ec 0c             	sub    $0xc,%esp
  801d18:	50                   	push   %eax
  801d19:	e8 8a fa ff ff       	call   8017a8 <malloc>
  801d1e:	83 c4 10             	add    $0x10,%esp
  801d21:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d24:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d28:	75 07                	jne    801d31 <sget+0x7f>
  801d2a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d2f:	eb 24                	jmp    801d55 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d31:	83 ec 08             	sub    $0x8,%esp
  801d34:	ff 75 e8             	pushl  -0x18(%ebp)
  801d37:	ff 75 f4             	pushl  -0xc(%ebp)
  801d3a:	e8 74 02 00 00       	call   801fb3 <sys_get_shared_object>
  801d3f:	83 c4 10             	add    $0x10,%esp
  801d42:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d45:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d49:	75 05                	jne    801d50 <sget+0x9e>
  801d4b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d4e:	eb 05                	jmp    801d55 <sget+0xa3>
	else return NULL;
  801d50:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d55:	c9                   	leave  
  801d56:	c3                   	ret    

00801d57 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d57:	55                   	push   %ebp
  801d58:	89 e5                	mov    %esp,%ebp
  801d5a:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d5d:	83 ec 04             	sub    $0x4,%esp
  801d60:	68 08 38 80 00       	push   $0x803808
  801d65:	68 0f 01 00 00       	push   $0x10f
  801d6a:	68 2c 38 80 00       	push   $0x80382c
  801d6f:	e8 74 e6 ff ff       	call   8003e8 <_panic>

00801d74 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d74:	55                   	push   %ebp
  801d75:	89 e5                	mov    %esp,%ebp
  801d77:	57                   	push   %edi
  801d78:	56                   	push   %esi
  801d79:	53                   	push   %ebx
  801d7a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d7d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d80:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d83:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d86:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d89:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d8c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d8f:	cd 30                	int    $0x30
  801d91:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d94:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d97:	83 c4 10             	add    $0x10,%esp
  801d9a:	5b                   	pop    %ebx
  801d9b:	5e                   	pop    %esi
  801d9c:	5f                   	pop    %edi
  801d9d:	5d                   	pop    %ebp
  801d9e:	c3                   	ret    

00801d9f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d9f:	55                   	push   %ebp
  801da0:	89 e5                	mov    %esp,%ebp
  801da2:	83 ec 04             	sub    $0x4,%esp
  801da5:	8b 45 10             	mov    0x10(%ebp),%eax
  801da8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801dab:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801dae:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801db2:	8b 45 08             	mov    0x8(%ebp),%eax
  801db5:	6a 00                	push   $0x0
  801db7:	51                   	push   %ecx
  801db8:	52                   	push   %edx
  801db9:	ff 75 0c             	pushl  0xc(%ebp)
  801dbc:	50                   	push   %eax
  801dbd:	6a 00                	push   $0x0
  801dbf:	e8 b0 ff ff ff       	call   801d74 <syscall>
  801dc4:	83 c4 18             	add    $0x18,%esp
}
  801dc7:	90                   	nop
  801dc8:	c9                   	leave  
  801dc9:	c3                   	ret    

00801dca <sys_cgetc>:

int
sys_cgetc(void)
{
  801dca:	55                   	push   %ebp
  801dcb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801dcd:	6a 00                	push   $0x0
  801dcf:	6a 00                	push   $0x0
  801dd1:	6a 00                	push   $0x0
  801dd3:	6a 00                	push   $0x0
  801dd5:	6a 00                	push   $0x0
  801dd7:	6a 02                	push   $0x2
  801dd9:	e8 96 ff ff ff       	call   801d74 <syscall>
  801dde:	83 c4 18             	add    $0x18,%esp
}
  801de1:	c9                   	leave  
  801de2:	c3                   	ret    

00801de3 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801de3:	55                   	push   %ebp
  801de4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801de6:	6a 00                	push   $0x0
  801de8:	6a 00                	push   $0x0
  801dea:	6a 00                	push   $0x0
  801dec:	6a 00                	push   $0x0
  801dee:	6a 00                	push   $0x0
  801df0:	6a 03                	push   $0x3
  801df2:	e8 7d ff ff ff       	call   801d74 <syscall>
  801df7:	83 c4 18             	add    $0x18,%esp
}
  801dfa:	90                   	nop
  801dfb:	c9                   	leave  
  801dfc:	c3                   	ret    

00801dfd <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801dfd:	55                   	push   %ebp
  801dfe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e00:	6a 00                	push   $0x0
  801e02:	6a 00                	push   $0x0
  801e04:	6a 00                	push   $0x0
  801e06:	6a 00                	push   $0x0
  801e08:	6a 00                	push   $0x0
  801e0a:	6a 04                	push   $0x4
  801e0c:	e8 63 ff ff ff       	call   801d74 <syscall>
  801e11:	83 c4 18             	add    $0x18,%esp
}
  801e14:	90                   	nop
  801e15:	c9                   	leave  
  801e16:	c3                   	ret    

00801e17 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e17:	55                   	push   %ebp
  801e18:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e1a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e20:	6a 00                	push   $0x0
  801e22:	6a 00                	push   $0x0
  801e24:	6a 00                	push   $0x0
  801e26:	52                   	push   %edx
  801e27:	50                   	push   %eax
  801e28:	6a 08                	push   $0x8
  801e2a:	e8 45 ff ff ff       	call   801d74 <syscall>
  801e2f:	83 c4 18             	add    $0x18,%esp
}
  801e32:	c9                   	leave  
  801e33:	c3                   	ret    

00801e34 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e34:	55                   	push   %ebp
  801e35:	89 e5                	mov    %esp,%ebp
  801e37:	56                   	push   %esi
  801e38:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e39:	8b 75 18             	mov    0x18(%ebp),%esi
  801e3c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e3f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e42:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e45:	8b 45 08             	mov    0x8(%ebp),%eax
  801e48:	56                   	push   %esi
  801e49:	53                   	push   %ebx
  801e4a:	51                   	push   %ecx
  801e4b:	52                   	push   %edx
  801e4c:	50                   	push   %eax
  801e4d:	6a 09                	push   $0x9
  801e4f:	e8 20 ff ff ff       	call   801d74 <syscall>
  801e54:	83 c4 18             	add    $0x18,%esp
}
  801e57:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e5a:	5b                   	pop    %ebx
  801e5b:	5e                   	pop    %esi
  801e5c:	5d                   	pop    %ebp
  801e5d:	c3                   	ret    

00801e5e <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e5e:	55                   	push   %ebp
  801e5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e61:	6a 00                	push   $0x0
  801e63:	6a 00                	push   $0x0
  801e65:	6a 00                	push   $0x0
  801e67:	6a 00                	push   $0x0
  801e69:	ff 75 08             	pushl  0x8(%ebp)
  801e6c:	6a 0a                	push   $0xa
  801e6e:	e8 01 ff ff ff       	call   801d74 <syscall>
  801e73:	83 c4 18             	add    $0x18,%esp
}
  801e76:	c9                   	leave  
  801e77:	c3                   	ret    

00801e78 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e78:	55                   	push   %ebp
  801e79:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e7b:	6a 00                	push   $0x0
  801e7d:	6a 00                	push   $0x0
  801e7f:	6a 00                	push   $0x0
  801e81:	ff 75 0c             	pushl  0xc(%ebp)
  801e84:	ff 75 08             	pushl  0x8(%ebp)
  801e87:	6a 0b                	push   $0xb
  801e89:	e8 e6 fe ff ff       	call   801d74 <syscall>
  801e8e:	83 c4 18             	add    $0x18,%esp
}
  801e91:	c9                   	leave  
  801e92:	c3                   	ret    

00801e93 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e93:	55                   	push   %ebp
  801e94:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e96:	6a 00                	push   $0x0
  801e98:	6a 00                	push   $0x0
  801e9a:	6a 00                	push   $0x0
  801e9c:	6a 00                	push   $0x0
  801e9e:	6a 00                	push   $0x0
  801ea0:	6a 0c                	push   $0xc
  801ea2:	e8 cd fe ff ff       	call   801d74 <syscall>
  801ea7:	83 c4 18             	add    $0x18,%esp
}
  801eaa:	c9                   	leave  
  801eab:	c3                   	ret    

00801eac <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801eac:	55                   	push   %ebp
  801ead:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801eaf:	6a 00                	push   $0x0
  801eb1:	6a 00                	push   $0x0
  801eb3:	6a 00                	push   $0x0
  801eb5:	6a 00                	push   $0x0
  801eb7:	6a 00                	push   $0x0
  801eb9:	6a 0d                	push   $0xd
  801ebb:	e8 b4 fe ff ff       	call   801d74 <syscall>
  801ec0:	83 c4 18             	add    $0x18,%esp
}
  801ec3:	c9                   	leave  
  801ec4:	c3                   	ret    

00801ec5 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801ec5:	55                   	push   %ebp
  801ec6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801ec8:	6a 00                	push   $0x0
  801eca:	6a 00                	push   $0x0
  801ecc:	6a 00                	push   $0x0
  801ece:	6a 00                	push   $0x0
  801ed0:	6a 00                	push   $0x0
  801ed2:	6a 0e                	push   $0xe
  801ed4:	e8 9b fe ff ff       	call   801d74 <syscall>
  801ed9:	83 c4 18             	add    $0x18,%esp
}
  801edc:	c9                   	leave  
  801edd:	c3                   	ret    

00801ede <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ede:	55                   	push   %ebp
  801edf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ee1:	6a 00                	push   $0x0
  801ee3:	6a 00                	push   $0x0
  801ee5:	6a 00                	push   $0x0
  801ee7:	6a 00                	push   $0x0
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 0f                	push   $0xf
  801eed:	e8 82 fe ff ff       	call   801d74 <syscall>
  801ef2:	83 c4 18             	add    $0x18,%esp
}
  801ef5:	c9                   	leave  
  801ef6:	c3                   	ret    

00801ef7 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801ef7:	55                   	push   %ebp
  801ef8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801efa:	6a 00                	push   $0x0
  801efc:	6a 00                	push   $0x0
  801efe:	6a 00                	push   $0x0
  801f00:	6a 00                	push   $0x0
  801f02:	ff 75 08             	pushl  0x8(%ebp)
  801f05:	6a 10                	push   $0x10
  801f07:	e8 68 fe ff ff       	call   801d74 <syscall>
  801f0c:	83 c4 18             	add    $0x18,%esp
}
  801f0f:	c9                   	leave  
  801f10:	c3                   	ret    

00801f11 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f11:	55                   	push   %ebp
  801f12:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f14:	6a 00                	push   $0x0
  801f16:	6a 00                	push   $0x0
  801f18:	6a 00                	push   $0x0
  801f1a:	6a 00                	push   $0x0
  801f1c:	6a 00                	push   $0x0
  801f1e:	6a 11                	push   $0x11
  801f20:	e8 4f fe ff ff       	call   801d74 <syscall>
  801f25:	83 c4 18             	add    $0x18,%esp
}
  801f28:	90                   	nop
  801f29:	c9                   	leave  
  801f2a:	c3                   	ret    

00801f2b <sys_cputc>:

void
sys_cputc(const char c)
{
  801f2b:	55                   	push   %ebp
  801f2c:	89 e5                	mov    %esp,%ebp
  801f2e:	83 ec 04             	sub    $0x4,%esp
  801f31:	8b 45 08             	mov    0x8(%ebp),%eax
  801f34:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f37:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f3b:	6a 00                	push   $0x0
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 00                	push   $0x0
  801f41:	6a 00                	push   $0x0
  801f43:	50                   	push   %eax
  801f44:	6a 01                	push   $0x1
  801f46:	e8 29 fe ff ff       	call   801d74 <syscall>
  801f4b:	83 c4 18             	add    $0x18,%esp
}
  801f4e:	90                   	nop
  801f4f:	c9                   	leave  
  801f50:	c3                   	ret    

00801f51 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f51:	55                   	push   %ebp
  801f52:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f54:	6a 00                	push   $0x0
  801f56:	6a 00                	push   $0x0
  801f58:	6a 00                	push   $0x0
  801f5a:	6a 00                	push   $0x0
  801f5c:	6a 00                	push   $0x0
  801f5e:	6a 14                	push   $0x14
  801f60:	e8 0f fe ff ff       	call   801d74 <syscall>
  801f65:	83 c4 18             	add    $0x18,%esp
}
  801f68:	90                   	nop
  801f69:	c9                   	leave  
  801f6a:	c3                   	ret    

00801f6b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f6b:	55                   	push   %ebp
  801f6c:	89 e5                	mov    %esp,%ebp
  801f6e:	83 ec 04             	sub    $0x4,%esp
  801f71:	8b 45 10             	mov    0x10(%ebp),%eax
  801f74:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f77:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f7a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f81:	6a 00                	push   $0x0
  801f83:	51                   	push   %ecx
  801f84:	52                   	push   %edx
  801f85:	ff 75 0c             	pushl  0xc(%ebp)
  801f88:	50                   	push   %eax
  801f89:	6a 15                	push   $0x15
  801f8b:	e8 e4 fd ff ff       	call   801d74 <syscall>
  801f90:	83 c4 18             	add    $0x18,%esp
}
  801f93:	c9                   	leave  
  801f94:	c3                   	ret    

00801f95 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f95:	55                   	push   %ebp
  801f96:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f98:	8b 55 10             	mov    0x10(%ebp),%edx
  801f9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f9e:	6a 00                	push   $0x0
  801fa0:	6a 00                	push   $0x0
  801fa2:	52                   	push   %edx
  801fa3:	50                   	push   %eax
  801fa4:	ff 75 08             	pushl  0x8(%ebp)
  801fa7:	6a 16                	push   $0x16
  801fa9:	e8 c6 fd ff ff       	call   801d74 <syscall>
  801fae:	83 c4 18             	add    $0x18,%esp
}
  801fb1:	c9                   	leave  
  801fb2:	c3                   	ret    

00801fb3 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801fb3:	55                   	push   %ebp
  801fb4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fb6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fb9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbc:	6a 00                	push   $0x0
  801fbe:	6a 00                	push   $0x0
  801fc0:	6a 00                	push   $0x0
  801fc2:	52                   	push   %edx
  801fc3:	50                   	push   %eax
  801fc4:	6a 17                	push   $0x17
  801fc6:	e8 a9 fd ff ff       	call   801d74 <syscall>
  801fcb:	83 c4 18             	add    $0x18,%esp
}
  801fce:	c9                   	leave  
  801fcf:	c3                   	ret    

00801fd0 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fd0:	55                   	push   %ebp
  801fd1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fd3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fd6:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd9:	6a 00                	push   $0x0
  801fdb:	6a 00                	push   $0x0
  801fdd:	6a 00                	push   $0x0
  801fdf:	52                   	push   %edx
  801fe0:	50                   	push   %eax
  801fe1:	6a 18                	push   $0x18
  801fe3:	e8 8c fd ff ff       	call   801d74 <syscall>
  801fe8:	83 c4 18             	add    $0x18,%esp
}
  801feb:	c9                   	leave  
  801fec:	c3                   	ret    

00801fed <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801fed:	55                   	push   %ebp
  801fee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801ff0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff3:	6a 00                	push   $0x0
  801ff5:	ff 75 14             	pushl  0x14(%ebp)
  801ff8:	ff 75 10             	pushl  0x10(%ebp)
  801ffb:	ff 75 0c             	pushl  0xc(%ebp)
  801ffe:	50                   	push   %eax
  801fff:	6a 19                	push   $0x19
  802001:	e8 6e fd ff ff       	call   801d74 <syscall>
  802006:	83 c4 18             	add    $0x18,%esp
}
  802009:	c9                   	leave  
  80200a:	c3                   	ret    

0080200b <sys_run_env>:

void sys_run_env(int32 envId)
{
  80200b:	55                   	push   %ebp
  80200c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80200e:	8b 45 08             	mov    0x8(%ebp),%eax
  802011:	6a 00                	push   $0x0
  802013:	6a 00                	push   $0x0
  802015:	6a 00                	push   $0x0
  802017:	6a 00                	push   $0x0
  802019:	50                   	push   %eax
  80201a:	6a 1a                	push   $0x1a
  80201c:	e8 53 fd ff ff       	call   801d74 <syscall>
  802021:	83 c4 18             	add    $0x18,%esp
}
  802024:	90                   	nop
  802025:	c9                   	leave  
  802026:	c3                   	ret    

00802027 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802027:	55                   	push   %ebp
  802028:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80202a:	8b 45 08             	mov    0x8(%ebp),%eax
  80202d:	6a 00                	push   $0x0
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	50                   	push   %eax
  802036:	6a 1b                	push   $0x1b
  802038:	e8 37 fd ff ff       	call   801d74 <syscall>
  80203d:	83 c4 18             	add    $0x18,%esp
}
  802040:	c9                   	leave  
  802041:	c3                   	ret    

00802042 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802042:	55                   	push   %ebp
  802043:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802045:	6a 00                	push   $0x0
  802047:	6a 00                	push   $0x0
  802049:	6a 00                	push   $0x0
  80204b:	6a 00                	push   $0x0
  80204d:	6a 00                	push   $0x0
  80204f:	6a 05                	push   $0x5
  802051:	e8 1e fd ff ff       	call   801d74 <syscall>
  802056:	83 c4 18             	add    $0x18,%esp
}
  802059:	c9                   	leave  
  80205a:	c3                   	ret    

0080205b <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80205b:	55                   	push   %ebp
  80205c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80205e:	6a 00                	push   $0x0
  802060:	6a 00                	push   $0x0
  802062:	6a 00                	push   $0x0
  802064:	6a 00                	push   $0x0
  802066:	6a 00                	push   $0x0
  802068:	6a 06                	push   $0x6
  80206a:	e8 05 fd ff ff       	call   801d74 <syscall>
  80206f:	83 c4 18             	add    $0x18,%esp
}
  802072:	c9                   	leave  
  802073:	c3                   	ret    

00802074 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802074:	55                   	push   %ebp
  802075:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802077:	6a 00                	push   $0x0
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	6a 00                	push   $0x0
  80207f:	6a 00                	push   $0x0
  802081:	6a 07                	push   $0x7
  802083:	e8 ec fc ff ff       	call   801d74 <syscall>
  802088:	83 c4 18             	add    $0x18,%esp
}
  80208b:	c9                   	leave  
  80208c:	c3                   	ret    

0080208d <sys_exit_env>:


void sys_exit_env(void)
{
  80208d:	55                   	push   %ebp
  80208e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802090:	6a 00                	push   $0x0
  802092:	6a 00                	push   $0x0
  802094:	6a 00                	push   $0x0
  802096:	6a 00                	push   $0x0
  802098:	6a 00                	push   $0x0
  80209a:	6a 1c                	push   $0x1c
  80209c:	e8 d3 fc ff ff       	call   801d74 <syscall>
  8020a1:	83 c4 18             	add    $0x18,%esp
}
  8020a4:	90                   	nop
  8020a5:	c9                   	leave  
  8020a6:	c3                   	ret    

008020a7 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020a7:	55                   	push   %ebp
  8020a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020aa:	6a 00                	push   $0x0
  8020ac:	6a 00                	push   $0x0
  8020ae:	ff 75 10             	pushl  0x10(%ebp)
  8020b1:	ff 75 0c             	pushl  0xc(%ebp)
  8020b4:	ff 75 08             	pushl  0x8(%ebp)
  8020b7:	6a 13                	push   $0x13
  8020b9:	e8 b6 fc ff ff       	call   801d74 <syscall>
  8020be:	83 c4 18             	add    $0x18,%esp
	return ;
  8020c1:	90                   	nop
}
  8020c2:	c9                   	leave  
  8020c3:	c3                   	ret    

008020c4 <sys_rcr2>:
uint32 sys_rcr2()
{
  8020c4:	55                   	push   %ebp
  8020c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020c7:	6a 00                	push   $0x0
  8020c9:	6a 00                	push   $0x0
  8020cb:	6a 00                	push   $0x0
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 00                	push   $0x0
  8020d1:	6a 1e                	push   $0x1e
  8020d3:	e8 9c fc ff ff       	call   801d74 <syscall>
  8020d8:	83 c4 18             	add    $0x18,%esp
}
  8020db:	c9                   	leave  
  8020dc:	c3                   	ret    

008020dd <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020dd:	55                   	push   %ebp
  8020de:	89 e5                	mov    %esp,%ebp
  8020e0:	83 ec 04             	sub    $0x4,%esp
  8020e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020e9:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020ed:	6a 00                	push   $0x0
  8020ef:	6a 00                	push   $0x0
  8020f1:	6a 00                	push   $0x0
  8020f3:	6a 00                	push   $0x0
  8020f5:	50                   	push   %eax
  8020f6:	6a 1f                	push   $0x1f
  8020f8:	e8 77 fc ff ff       	call   801d74 <syscall>
  8020fd:	83 c4 18             	add    $0x18,%esp
	return ;
  802100:	90                   	nop
}
  802101:	c9                   	leave  
  802102:	c3                   	ret    

00802103 <rsttst>:
void rsttst()
{
  802103:	55                   	push   %ebp
  802104:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802106:	6a 00                	push   $0x0
  802108:	6a 00                	push   $0x0
  80210a:	6a 00                	push   $0x0
  80210c:	6a 00                	push   $0x0
  80210e:	6a 00                	push   $0x0
  802110:	6a 21                	push   $0x21
  802112:	e8 5d fc ff ff       	call   801d74 <syscall>
  802117:	83 c4 18             	add    $0x18,%esp
	return ;
  80211a:	90                   	nop
}
  80211b:	c9                   	leave  
  80211c:	c3                   	ret    

0080211d <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80211d:	55                   	push   %ebp
  80211e:	89 e5                	mov    %esp,%ebp
  802120:	83 ec 04             	sub    $0x4,%esp
  802123:	8b 45 14             	mov    0x14(%ebp),%eax
  802126:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802129:	8b 55 18             	mov    0x18(%ebp),%edx
  80212c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802130:	52                   	push   %edx
  802131:	50                   	push   %eax
  802132:	ff 75 10             	pushl  0x10(%ebp)
  802135:	ff 75 0c             	pushl  0xc(%ebp)
  802138:	ff 75 08             	pushl  0x8(%ebp)
  80213b:	6a 20                	push   $0x20
  80213d:	e8 32 fc ff ff       	call   801d74 <syscall>
  802142:	83 c4 18             	add    $0x18,%esp
	return ;
  802145:	90                   	nop
}
  802146:	c9                   	leave  
  802147:	c3                   	ret    

00802148 <chktst>:
void chktst(uint32 n)
{
  802148:	55                   	push   %ebp
  802149:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80214b:	6a 00                	push   $0x0
  80214d:	6a 00                	push   $0x0
  80214f:	6a 00                	push   $0x0
  802151:	6a 00                	push   $0x0
  802153:	ff 75 08             	pushl  0x8(%ebp)
  802156:	6a 22                	push   $0x22
  802158:	e8 17 fc ff ff       	call   801d74 <syscall>
  80215d:	83 c4 18             	add    $0x18,%esp
	return ;
  802160:	90                   	nop
}
  802161:	c9                   	leave  
  802162:	c3                   	ret    

00802163 <inctst>:

void inctst()
{
  802163:	55                   	push   %ebp
  802164:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802166:	6a 00                	push   $0x0
  802168:	6a 00                	push   $0x0
  80216a:	6a 00                	push   $0x0
  80216c:	6a 00                	push   $0x0
  80216e:	6a 00                	push   $0x0
  802170:	6a 23                	push   $0x23
  802172:	e8 fd fb ff ff       	call   801d74 <syscall>
  802177:	83 c4 18             	add    $0x18,%esp
	return ;
  80217a:	90                   	nop
}
  80217b:	c9                   	leave  
  80217c:	c3                   	ret    

0080217d <gettst>:
uint32 gettst()
{
  80217d:	55                   	push   %ebp
  80217e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802180:	6a 00                	push   $0x0
  802182:	6a 00                	push   $0x0
  802184:	6a 00                	push   $0x0
  802186:	6a 00                	push   $0x0
  802188:	6a 00                	push   $0x0
  80218a:	6a 24                	push   $0x24
  80218c:	e8 e3 fb ff ff       	call   801d74 <syscall>
  802191:	83 c4 18             	add    $0x18,%esp
}
  802194:	c9                   	leave  
  802195:	c3                   	ret    

00802196 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802196:	55                   	push   %ebp
  802197:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802199:	6a 00                	push   $0x0
  80219b:	6a 00                	push   $0x0
  80219d:	6a 00                	push   $0x0
  80219f:	6a 00                	push   $0x0
  8021a1:	6a 00                	push   $0x0
  8021a3:	6a 25                	push   $0x25
  8021a5:	e8 ca fb ff ff       	call   801d74 <syscall>
  8021aa:	83 c4 18             	add    $0x18,%esp
  8021ad:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8021b2:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021b7:	c9                   	leave  
  8021b8:	c3                   	ret    

008021b9 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021b9:	55                   	push   %ebp
  8021ba:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8021bf:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021c4:	6a 00                	push   $0x0
  8021c6:	6a 00                	push   $0x0
  8021c8:	6a 00                	push   $0x0
  8021ca:	6a 00                	push   $0x0
  8021cc:	ff 75 08             	pushl  0x8(%ebp)
  8021cf:	6a 26                	push   $0x26
  8021d1:	e8 9e fb ff ff       	call   801d74 <syscall>
  8021d6:	83 c4 18             	add    $0x18,%esp
	return ;
  8021d9:	90                   	nop
}
  8021da:	c9                   	leave  
  8021db:	c3                   	ret    

008021dc <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021dc:	55                   	push   %ebp
  8021dd:	89 e5                	mov    %esp,%ebp
  8021df:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021e0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021e3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ec:	6a 00                	push   $0x0
  8021ee:	53                   	push   %ebx
  8021ef:	51                   	push   %ecx
  8021f0:	52                   	push   %edx
  8021f1:	50                   	push   %eax
  8021f2:	6a 27                	push   $0x27
  8021f4:	e8 7b fb ff ff       	call   801d74 <syscall>
  8021f9:	83 c4 18             	add    $0x18,%esp
}
  8021fc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8021ff:	c9                   	leave  
  802200:	c3                   	ret    

00802201 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802201:	55                   	push   %ebp
  802202:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802204:	8b 55 0c             	mov    0xc(%ebp),%edx
  802207:	8b 45 08             	mov    0x8(%ebp),%eax
  80220a:	6a 00                	push   $0x0
  80220c:	6a 00                	push   $0x0
  80220e:	6a 00                	push   $0x0
  802210:	52                   	push   %edx
  802211:	50                   	push   %eax
  802212:	6a 28                	push   $0x28
  802214:	e8 5b fb ff ff       	call   801d74 <syscall>
  802219:	83 c4 18             	add    $0x18,%esp
}
  80221c:	c9                   	leave  
  80221d:	c3                   	ret    

0080221e <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80221e:	55                   	push   %ebp
  80221f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802221:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802224:	8b 55 0c             	mov    0xc(%ebp),%edx
  802227:	8b 45 08             	mov    0x8(%ebp),%eax
  80222a:	6a 00                	push   $0x0
  80222c:	51                   	push   %ecx
  80222d:	ff 75 10             	pushl  0x10(%ebp)
  802230:	52                   	push   %edx
  802231:	50                   	push   %eax
  802232:	6a 29                	push   $0x29
  802234:	e8 3b fb ff ff       	call   801d74 <syscall>
  802239:	83 c4 18             	add    $0x18,%esp
}
  80223c:	c9                   	leave  
  80223d:	c3                   	ret    

0080223e <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80223e:	55                   	push   %ebp
  80223f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802241:	6a 00                	push   $0x0
  802243:	6a 00                	push   $0x0
  802245:	ff 75 10             	pushl  0x10(%ebp)
  802248:	ff 75 0c             	pushl  0xc(%ebp)
  80224b:	ff 75 08             	pushl  0x8(%ebp)
  80224e:	6a 12                	push   $0x12
  802250:	e8 1f fb ff ff       	call   801d74 <syscall>
  802255:	83 c4 18             	add    $0x18,%esp
	return ;
  802258:	90                   	nop
}
  802259:	c9                   	leave  
  80225a:	c3                   	ret    

0080225b <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80225b:	55                   	push   %ebp
  80225c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80225e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802261:	8b 45 08             	mov    0x8(%ebp),%eax
  802264:	6a 00                	push   $0x0
  802266:	6a 00                	push   $0x0
  802268:	6a 00                	push   $0x0
  80226a:	52                   	push   %edx
  80226b:	50                   	push   %eax
  80226c:	6a 2a                	push   $0x2a
  80226e:	e8 01 fb ff ff       	call   801d74 <syscall>
  802273:	83 c4 18             	add    $0x18,%esp
	return;
  802276:	90                   	nop
}
  802277:	c9                   	leave  
  802278:	c3                   	ret    

00802279 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802279:	55                   	push   %ebp
  80227a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80227c:	6a 00                	push   $0x0
  80227e:	6a 00                	push   $0x0
  802280:	6a 00                	push   $0x0
  802282:	6a 00                	push   $0x0
  802284:	6a 00                	push   $0x0
  802286:	6a 2b                	push   $0x2b
  802288:	e8 e7 fa ff ff       	call   801d74 <syscall>
  80228d:	83 c4 18             	add    $0x18,%esp
}
  802290:	c9                   	leave  
  802291:	c3                   	ret    

00802292 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802292:	55                   	push   %ebp
  802293:	89 e5                	mov    %esp,%ebp
  802295:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802298:	83 ec 04             	sub    $0x4,%esp
  80229b:	68 38 38 80 00       	push   $0x803838
  8022a0:	68 0a 01 00 00       	push   $0x10a
  8022a5:	68 48 38 80 00       	push   $0x803848
  8022aa:	e8 39 e1 ff ff       	call   8003e8 <_panic>

008022af <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022af:	55                   	push   %ebp
  8022b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022b2:	6a 00                	push   $0x0
  8022b4:	6a 00                	push   $0x0
  8022b6:	6a 00                	push   $0x0
  8022b8:	ff 75 0c             	pushl  0xc(%ebp)
  8022bb:	ff 75 08             	pushl  0x8(%ebp)
  8022be:	6a 33                	push   $0x33
  8022c0:	e8 af fa ff ff       	call   801d74 <syscall>
  8022c5:	83 c4 18             	add    $0x18,%esp
	return;
  8022c8:	90                   	nop
}
  8022c9:	c9                   	leave  
  8022ca:	c3                   	ret    

008022cb <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022cb:	55                   	push   %ebp
  8022cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022ce:	6a 00                	push   $0x0
  8022d0:	6a 00                	push   $0x0
  8022d2:	6a 00                	push   $0x0
  8022d4:	ff 75 0c             	pushl  0xc(%ebp)
  8022d7:	ff 75 08             	pushl  0x8(%ebp)
  8022da:	6a 34                	push   $0x34
  8022dc:	e8 93 fa ff ff       	call   801d74 <syscall>
  8022e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8022e4:	90                   	nop
}
  8022e5:	c9                   	leave  
  8022e6:	c3                   	ret    

008022e7 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022e7:	55                   	push   %ebp
  8022e8:	89 e5                	mov    %esp,%ebp
  8022ea:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022ed:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022f4:	eb 36                	jmp    80232c <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022f9:	c1 e0 04             	shl    $0x4,%eax
  8022fc:	05 60 40 80 00       	add    $0x804060,%eax
  802301:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802307:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80230a:	c1 e0 04             	shl    $0x4,%eax
  80230d:	05 64 40 80 00       	add    $0x804064,%eax
  802312:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802318:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80231b:	c1 e0 04             	shl    $0x4,%eax
  80231e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802323:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802329:	ff 45 fc             	incl   -0x4(%ebp)
  80232c:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802330:	7e c4                	jle    8022f6 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802332:	90                   	nop
  802333:	c9                   	leave  
  802334:	c3                   	ret    

00802335 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802335:	55                   	push   %ebp
  802336:	89 e5                	mov    %esp,%ebp
  802338:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80233b:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802342:	eb 24                	jmp    802368 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802344:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802347:	c1 e0 04             	shl    $0x4,%eax
  80234a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80234f:	8b 00                	mov    (%eax),%eax
  802351:	83 ec 04             	sub    $0x4,%esp
  802354:	50                   	push   %eax
  802355:	ff 75 f4             	pushl  -0xc(%ebp)
  802358:	68 58 38 80 00       	push   $0x803858
  80235d:	e8 54 e3 ff ff       	call   8006b6 <cprintf>
  802362:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802365:	ff 45 f4             	incl   -0xc(%ebp)
  802368:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80236c:	7e d6                	jle    802344 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80236e:	90                   	nop
  80236f:	c9                   	leave  
  802370:	c3                   	ret    

00802371 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802371:	55                   	push   %ebp
  802372:	89 e5                	mov    %esp,%ebp
  802374:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802377:	8b 45 08             	mov    0x8(%ebp),%eax
  80237a:	83 e8 0a             	sub    $0xa,%eax
  80237d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802380:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802383:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802386:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802389:	8a 00                	mov    (%eax),%al
  80238b:	0f b6 c0             	movzbl %al,%eax
  80238e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802391:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802394:	ba 01 00 00 00       	mov    $0x1,%edx
  802399:	88 c1                	mov    %al,%cl
  80239b:	d3 e2                	shl    %cl,%edx
  80239d:	89 d0                	mov    %edx,%eax

}
  80239f:	c9                   	leave  
  8023a0:	c3                   	ret    

008023a1 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023a1:	55                   	push   %ebp
  8023a2:	89 e5                	mov    %esp,%ebp
  8023a4:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8023a7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023ab:	75 0a                	jne    8023b7 <alloc_block+0x16>
  8023ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8023b2:	e9 9e 04 00 00       	jmp    802855 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ba:	83 c0 0a             	add    $0xa,%eax
  8023bd:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023c0:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8023c7:	eb 1e                	jmp    8023e7 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8023c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023cc:	ba 01 00 00 00       	mov    $0x1,%edx
  8023d1:	88 c1                	mov    %al,%cl
  8023d3:	d3 e2                	shl    %cl,%edx
  8023d5:	89 d0                	mov    %edx,%eax
  8023d7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023da:	72 08                	jb     8023e4 <alloc_block+0x43>
			level=i;
  8023dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023df:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8023e2:	eb 09                	jmp    8023ed <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023e4:	ff 45 f0             	incl   -0x10(%ebp)
  8023e7:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023eb:	7e dc                	jle    8023c9 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8023ed:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8023f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023f7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8023fa:	eb 23                	jmp    80241f <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8023fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023ff:	c1 e0 04             	shl    $0x4,%eax
  802402:	05 6c 40 80 00       	add    $0x80406c,%eax
  802407:	8b 00                	mov    (%eax),%eax
  802409:	85 c0                	test   %eax,%eax
  80240b:	74 0f                	je     80241c <alloc_block+0x7b>
			found = 1;
  80240d:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802414:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802417:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80241a:	eb 09                	jmp    802425 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80241c:	ff 45 e4             	incl   -0x1c(%ebp)
  80241f:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802423:	7e d7                	jle    8023fc <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802425:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802429:	0f 85 4e 03 00 00    	jne    80277d <alloc_block+0x3dc>

		void *address = create_buddy_space();
  80242f:	e8 f7 f2 ff ff       	call   80172b <create_buddy_space>
  802434:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802437:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80243b:	75 0a                	jne    802447 <alloc_block+0xa6>
  80243d:	b8 00 00 00 00       	mov    $0x0,%eax
  802442:	e9 0e 04 00 00       	jmp    802855 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802447:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80244a:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80244d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802450:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802453:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802456:	05 00 08 00 00       	add    $0x800,%eax
  80245b:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80245e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802461:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802464:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802467:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80246b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80246e:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802471:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802474:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802478:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80247b:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80247e:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802482:	75 14                	jne    802498 <alloc_block+0xf7>
  802484:	83 ec 04             	sub    $0x4,%esp
  802487:	68 68 38 80 00       	push   $0x803868
  80248c:	6a 5a                	push   $0x5a
  80248e:	68 8b 38 80 00       	push   $0x80388b
  802493:	e8 50 df ff ff       	call   8003e8 <_panic>
  802498:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80249e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024a1:	89 50 02             	mov    %edx,0x2(%eax)
  8024a4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024a7:	8b 40 02             	mov    0x2(%eax),%eax
  8024aa:	85 c0                	test   %eax,%eax
  8024ac:	74 0d                	je     8024bb <alloc_block+0x11a>
  8024ae:	a1 10 41 80 00       	mov    0x804110,%eax
  8024b3:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024b6:	89 50 06             	mov    %edx,0x6(%eax)
  8024b9:	eb 08                	jmp    8024c3 <alloc_block+0x122>
  8024bb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024be:	a3 14 41 80 00       	mov    %eax,0x804114
  8024c3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024c6:	a3 10 41 80 00       	mov    %eax,0x804110
  8024cb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024ce:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024d5:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8024da:	40                   	inc    %eax
  8024db:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8024e0:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024e4:	75 14                	jne    8024fa <alloc_block+0x159>
  8024e6:	83 ec 04             	sub    $0x4,%esp
  8024e9:	68 68 38 80 00       	push   $0x803868
  8024ee:	6a 5b                	push   $0x5b
  8024f0:	68 8b 38 80 00       	push   $0x80388b
  8024f5:	e8 ee de ff ff       	call   8003e8 <_panic>
  8024fa:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802500:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802503:	89 50 02             	mov    %edx,0x2(%eax)
  802506:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802509:	8b 40 02             	mov    0x2(%eax),%eax
  80250c:	85 c0                	test   %eax,%eax
  80250e:	74 0d                	je     80251d <alloc_block+0x17c>
  802510:	a1 10 41 80 00       	mov    0x804110,%eax
  802515:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802518:	89 50 06             	mov    %edx,0x6(%eax)
  80251b:	eb 08                	jmp    802525 <alloc_block+0x184>
  80251d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802520:	a3 14 41 80 00       	mov    %eax,0x804114
  802525:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802528:	a3 10 41 80 00       	mov    %eax,0x804110
  80252d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802530:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802537:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80253c:	40                   	inc    %eax
  80253d:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802542:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802549:	e9 2f 02 00 00       	jmp    80277d <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80254e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802551:	c1 e0 04             	shl    $0x4,%eax
  802554:	05 60 40 80 00       	add    $0x804060,%eax
  802559:	8b 00                	mov    (%eax),%eax
  80255b:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80255e:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802562:	75 14                	jne    802578 <alloc_block+0x1d7>
  802564:	83 ec 04             	sub    $0x4,%esp
  802567:	68 a3 38 80 00       	push   $0x8038a3
  80256c:	6a 62                	push   $0x62
  80256e:	68 8b 38 80 00       	push   $0x80388b
  802573:	e8 70 de ff ff       	call   8003e8 <_panic>
  802578:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80257b:	8b 40 02             	mov    0x2(%eax),%eax
  80257e:	85 c0                	test   %eax,%eax
  802580:	74 11                	je     802593 <alloc_block+0x1f2>
  802582:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802585:	8b 40 02             	mov    0x2(%eax),%eax
  802588:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80258b:	8b 52 06             	mov    0x6(%edx),%edx
  80258e:	89 50 06             	mov    %edx,0x6(%eax)
  802591:	eb 14                	jmp    8025a7 <alloc_block+0x206>
  802593:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802596:	8b 40 06             	mov    0x6(%eax),%eax
  802599:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80259c:	c1 e2 04             	shl    $0x4,%edx
  80259f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8025a5:	89 02                	mov    %eax,(%edx)
  8025a7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025aa:	8b 40 06             	mov    0x6(%eax),%eax
  8025ad:	85 c0                	test   %eax,%eax
  8025af:	74 11                	je     8025c2 <alloc_block+0x221>
  8025b1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025b4:	8b 40 06             	mov    0x6(%eax),%eax
  8025b7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025ba:	8b 52 02             	mov    0x2(%edx),%edx
  8025bd:	89 50 02             	mov    %edx,0x2(%eax)
  8025c0:	eb 14                	jmp    8025d6 <alloc_block+0x235>
  8025c2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025c5:	8b 40 02             	mov    0x2(%eax),%eax
  8025c8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025cb:	c1 e2 04             	shl    $0x4,%edx
  8025ce:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8025d4:	89 02                	mov    %eax,(%edx)
  8025d6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025d9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025e0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025e3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025ea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ed:	c1 e0 04             	shl    $0x4,%eax
  8025f0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025f5:	8b 00                	mov    (%eax),%eax
  8025f7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025fa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025fd:	c1 e0 04             	shl    $0x4,%eax
  802600:	05 6c 40 80 00       	add    $0x80406c,%eax
  802605:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802607:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80260a:	48                   	dec    %eax
  80260b:	ba 01 00 00 00       	mov    $0x1,%edx
  802610:	88 c1                	mov    %al,%cl
  802612:	d3 e2                	shl    %cl,%edx
  802614:	89 d0                	mov    %edx,%eax
  802616:	89 c2                	mov    %eax,%edx
  802618:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80261b:	31 d0                	xor    %edx,%eax
  80261d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802620:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802623:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802626:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802629:	8d 50 ff             	lea    -0x1(%eax),%edx
  80262c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80262f:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802631:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802634:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802638:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80263b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  80263f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802642:	8d 50 ff             	lea    -0x1(%eax),%edx
  802645:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802648:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80264a:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80264e:	75 14                	jne    802664 <alloc_block+0x2c3>
  802650:	83 ec 04             	sub    $0x4,%esp
  802653:	68 68 38 80 00       	push   $0x803868
  802658:	6a 69                	push   $0x69
  80265a:	68 8b 38 80 00       	push   $0x80388b
  80265f:	e8 84 dd ff ff       	call   8003e8 <_panic>
  802664:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802667:	48                   	dec    %eax
  802668:	c1 e0 04             	shl    $0x4,%eax
  80266b:	05 60 40 80 00       	add    $0x804060,%eax
  802670:	8b 10                	mov    (%eax),%edx
  802672:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802675:	89 50 02             	mov    %edx,0x2(%eax)
  802678:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80267b:	8b 40 02             	mov    0x2(%eax),%eax
  80267e:	85 c0                	test   %eax,%eax
  802680:	74 16                	je     802698 <alloc_block+0x2f7>
  802682:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802685:	48                   	dec    %eax
  802686:	c1 e0 04             	shl    $0x4,%eax
  802689:	05 60 40 80 00       	add    $0x804060,%eax
  80268e:	8b 00                	mov    (%eax),%eax
  802690:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802693:	89 50 06             	mov    %edx,0x6(%eax)
  802696:	eb 12                	jmp    8026aa <alloc_block+0x309>
  802698:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80269b:	48                   	dec    %eax
  80269c:	c1 e0 04             	shl    $0x4,%eax
  80269f:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8026a5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026a8:	89 02                	mov    %eax,(%edx)
  8026aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ad:	48                   	dec    %eax
  8026ae:	c1 e0 04             	shl    $0x4,%eax
  8026b1:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8026b7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026ba:	89 02                	mov    %eax,(%edx)
  8026bc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026bf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026c9:	48                   	dec    %eax
  8026ca:	89 c2                	mov    %eax,%edx
  8026cc:	c1 e2 04             	shl    $0x4,%edx
  8026cf:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8026d5:	8b 12                	mov    (%edx),%edx
  8026d7:	42                   	inc    %edx
  8026d8:	c1 e0 04             	shl    $0x4,%eax
  8026db:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026e0:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8026e2:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8026e6:	75 14                	jne    8026fc <alloc_block+0x35b>
  8026e8:	83 ec 04             	sub    $0x4,%esp
  8026eb:	68 68 38 80 00       	push   $0x803868
  8026f0:	6a 6a                	push   $0x6a
  8026f2:	68 8b 38 80 00       	push   $0x80388b
  8026f7:	e8 ec dc ff ff       	call   8003e8 <_panic>
  8026fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ff:	48                   	dec    %eax
  802700:	c1 e0 04             	shl    $0x4,%eax
  802703:	05 60 40 80 00       	add    $0x804060,%eax
  802708:	8b 10                	mov    (%eax),%edx
  80270a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80270d:	89 50 02             	mov    %edx,0x2(%eax)
  802710:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802713:	8b 40 02             	mov    0x2(%eax),%eax
  802716:	85 c0                	test   %eax,%eax
  802718:	74 16                	je     802730 <alloc_block+0x38f>
  80271a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80271d:	48                   	dec    %eax
  80271e:	c1 e0 04             	shl    $0x4,%eax
  802721:	05 60 40 80 00       	add    $0x804060,%eax
  802726:	8b 00                	mov    (%eax),%eax
  802728:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80272b:	89 50 06             	mov    %edx,0x6(%eax)
  80272e:	eb 12                	jmp    802742 <alloc_block+0x3a1>
  802730:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802733:	48                   	dec    %eax
  802734:	c1 e0 04             	shl    $0x4,%eax
  802737:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80273d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802740:	89 02                	mov    %eax,(%edx)
  802742:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802745:	48                   	dec    %eax
  802746:	c1 e0 04             	shl    $0x4,%eax
  802749:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80274f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802752:	89 02                	mov    %eax,(%edx)
  802754:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802757:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80275e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802761:	48                   	dec    %eax
  802762:	89 c2                	mov    %eax,%edx
  802764:	c1 e2 04             	shl    $0x4,%edx
  802767:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80276d:	8b 12                	mov    (%edx),%edx
  80276f:	42                   	inc    %edx
  802770:	c1 e0 04             	shl    $0x4,%eax
  802773:	05 6c 40 80 00       	add    $0x80406c,%eax
  802778:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80277a:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80277d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802780:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802783:	0f 87 c5 fd ff ff    	ja     80254e <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802789:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80278c:	c1 e0 04             	shl    $0x4,%eax
  80278f:	05 60 40 80 00       	add    $0x804060,%eax
  802794:	8b 00                	mov    (%eax),%eax
  802796:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802799:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80279d:	75 14                	jne    8027b3 <alloc_block+0x412>
  80279f:	83 ec 04             	sub    $0x4,%esp
  8027a2:	68 a3 38 80 00       	push   $0x8038a3
  8027a7:	6a 6e                	push   $0x6e
  8027a9:	68 8b 38 80 00       	push   $0x80388b
  8027ae:	e8 35 dc ff ff       	call   8003e8 <_panic>
  8027b3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027b6:	8b 40 02             	mov    0x2(%eax),%eax
  8027b9:	85 c0                	test   %eax,%eax
  8027bb:	74 11                	je     8027ce <alloc_block+0x42d>
  8027bd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027c0:	8b 40 02             	mov    0x2(%eax),%eax
  8027c3:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027c6:	8b 52 06             	mov    0x6(%edx),%edx
  8027c9:	89 50 06             	mov    %edx,0x6(%eax)
  8027cc:	eb 14                	jmp    8027e2 <alloc_block+0x441>
  8027ce:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027d1:	8b 40 06             	mov    0x6(%eax),%eax
  8027d4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027d7:	c1 e2 04             	shl    $0x4,%edx
  8027da:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8027e0:	89 02                	mov    %eax,(%edx)
  8027e2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027e5:	8b 40 06             	mov    0x6(%eax),%eax
  8027e8:	85 c0                	test   %eax,%eax
  8027ea:	74 11                	je     8027fd <alloc_block+0x45c>
  8027ec:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027ef:	8b 40 06             	mov    0x6(%eax),%eax
  8027f2:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027f5:	8b 52 02             	mov    0x2(%edx),%edx
  8027f8:	89 50 02             	mov    %edx,0x2(%eax)
  8027fb:	eb 14                	jmp    802811 <alloc_block+0x470>
  8027fd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802800:	8b 40 02             	mov    0x2(%eax),%eax
  802803:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802806:	c1 e2 04             	shl    $0x4,%edx
  802809:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80280f:	89 02                	mov    %eax,(%edx)
  802811:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802814:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80281b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80281e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802825:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802828:	c1 e0 04             	shl    $0x4,%eax
  80282b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802830:	8b 00                	mov    (%eax),%eax
  802832:	8d 50 ff             	lea    -0x1(%eax),%edx
  802835:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802838:	c1 e0 04             	shl    $0x4,%eax
  80283b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802840:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802842:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802845:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802849:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80284c:	83 c0 0a             	add    $0xa,%eax
  80284f:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802852:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802855:	c9                   	leave  
  802856:	c3                   	ret    

00802857 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802857:	55                   	push   %ebp
  802858:	89 e5                	mov    %esp,%ebp
  80285a:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80285d:	8b 45 08             	mov    0x8(%ebp),%eax
  802860:	83 e8 0a             	sub    $0xa,%eax
  802863:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802866:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802869:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80286c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80286f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802873:	e9 1a 01 00 00       	jmp    802992 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802878:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80287b:	83 c0 0a             	add    $0xa,%eax
  80287e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802881:	ff 75 ec             	pushl  -0x14(%ebp)
  802884:	e8 e8 fa ff ff       	call   802371 <get_block_size>
  802889:	83 c4 04             	add    $0x4,%esp
  80288c:	33 45 f4             	xor    -0xc(%ebp),%eax
  80288f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802892:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802895:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802898:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80289b:	8a 40 01             	mov    0x1(%eax),%al
  80289e:	3c 01                	cmp    $0x1,%al
  8028a0:	0f 85 f9 00 00 00    	jne    80299f <free_block+0x148>
  8028a6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028a9:	8a 10                	mov    (%eax),%dl
  8028ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028ae:	8a 00                	mov    (%eax),%al
  8028b0:	38 c2                	cmp    %al,%dl
  8028b2:	0f 85 e7 00 00 00    	jne    80299f <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8028b8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028bb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028be:	73 06                	jae    8028c6 <free_block+0x6f>
  8028c0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8028c6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028ca:	75 17                	jne    8028e3 <free_block+0x8c>
  8028cc:	83 ec 04             	sub    $0x4,%esp
  8028cf:	68 a3 38 80 00       	push   $0x8038a3
  8028d4:	68 83 00 00 00       	push   $0x83
  8028d9:	68 8b 38 80 00       	push   $0x80388b
  8028de:	e8 05 db ff ff       	call   8003e8 <_panic>
  8028e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028e6:	8b 40 02             	mov    0x2(%eax),%eax
  8028e9:	85 c0                	test   %eax,%eax
  8028eb:	74 11                	je     8028fe <free_block+0xa7>
  8028ed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f0:	8b 40 02             	mov    0x2(%eax),%eax
  8028f3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028f6:	8b 52 06             	mov    0x6(%edx),%edx
  8028f9:	89 50 06             	mov    %edx,0x6(%eax)
  8028fc:	eb 19                	jmp    802917 <free_block+0xc0>
  8028fe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802901:	8a 00                	mov    (%eax),%al
  802903:	0f b6 d0             	movzbl %al,%edx
  802906:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802909:	8b 40 06             	mov    0x6(%eax),%eax
  80290c:	c1 e2 04             	shl    $0x4,%edx
  80290f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802915:	89 02                	mov    %eax,(%edx)
  802917:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80291a:	8b 40 06             	mov    0x6(%eax),%eax
  80291d:	85 c0                	test   %eax,%eax
  80291f:	74 11                	je     802932 <free_block+0xdb>
  802921:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802924:	8b 40 06             	mov    0x6(%eax),%eax
  802927:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80292a:	8b 52 02             	mov    0x2(%edx),%edx
  80292d:	89 50 02             	mov    %edx,0x2(%eax)
  802930:	eb 19                	jmp    80294b <free_block+0xf4>
  802932:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802935:	8a 00                	mov    (%eax),%al
  802937:	0f b6 d0             	movzbl %al,%edx
  80293a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80293d:	8b 40 02             	mov    0x2(%eax),%eax
  802940:	c1 e2 04             	shl    $0x4,%edx
  802943:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802949:	89 02                	mov    %eax,(%edx)
  80294b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802955:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802958:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80295f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802962:	8a 00                	mov    (%eax),%al
  802964:	0f b6 c0             	movzbl %al,%eax
  802967:	89 c2                	mov    %eax,%edx
  802969:	c1 e2 04             	shl    $0x4,%edx
  80296c:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802972:	8b 12                	mov    (%edx),%edx
  802974:	4a                   	dec    %edx
  802975:	c1 e0 04             	shl    $0x4,%eax
  802978:	05 6c 40 80 00       	add    $0x80406c,%eax
  80297d:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80297f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802982:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802985:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802988:	8a 00                	mov    (%eax),%al
  80298a:	8d 50 01             	lea    0x1(%eax),%edx
  80298d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802990:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802992:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802995:	8a 00                	mov    (%eax),%al
  802997:	3c 0b                	cmp    $0xb,%al
  802999:	0f 86 d9 fe ff ff    	jbe    802878 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80299f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a2:	8a 00                	mov    (%eax),%al
  8029a4:	3c 0b                	cmp    $0xb,%al
  8029a6:	76 1c                	jbe    8029c4 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029ab:	83 c0 0a             	add    $0xa,%eax
  8029ae:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8029b1:	83 ec 0c             	sub    $0xc,%esp
  8029b4:	ff 75 e0             	pushl  -0x20(%ebp)
  8029b7:	e8 b9 ed ff ff       	call   801775 <delete_buddy_space>
  8029bc:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8029bf:	e9 af 00 00 00       	jmp    802a73 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8029c4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029c8:	75 17                	jne    8029e1 <free_block+0x18a>
  8029ca:	83 ec 04             	sub    $0x4,%esp
  8029cd:	68 68 38 80 00       	push   $0x803868
  8029d2:	68 8d 00 00 00       	push   $0x8d
  8029d7:	68 8b 38 80 00       	push   $0x80388b
  8029dc:	e8 07 da ff ff       	call   8003e8 <_panic>
  8029e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e4:	8a 00                	mov    (%eax),%al
  8029e6:	0f b6 c0             	movzbl %al,%eax
  8029e9:	c1 e0 04             	shl    $0x4,%eax
  8029ec:	05 60 40 80 00       	add    $0x804060,%eax
  8029f1:	8b 10                	mov    (%eax),%edx
  8029f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f6:	89 50 02             	mov    %edx,0x2(%eax)
  8029f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fc:	8b 40 02             	mov    0x2(%eax),%eax
  8029ff:	85 c0                	test   %eax,%eax
  802a01:	74 1a                	je     802a1d <free_block+0x1c6>
  802a03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a06:	8a 00                	mov    (%eax),%al
  802a08:	0f b6 c0             	movzbl %al,%eax
  802a0b:	c1 e0 04             	shl    $0x4,%eax
  802a0e:	05 60 40 80 00       	add    $0x804060,%eax
  802a13:	8b 00                	mov    (%eax),%eax
  802a15:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a18:	89 50 06             	mov    %edx,0x6(%eax)
  802a1b:	eb 16                	jmp    802a33 <free_block+0x1dc>
  802a1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a20:	8a 00                	mov    (%eax),%al
  802a22:	0f b6 c0             	movzbl %al,%eax
  802a25:	c1 e0 04             	shl    $0x4,%eax
  802a28:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a31:	89 02                	mov    %eax,(%edx)
  802a33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a36:	8a 00                	mov    (%eax),%al
  802a38:	0f b6 c0             	movzbl %al,%eax
  802a3b:	c1 e0 04             	shl    $0x4,%eax
  802a3e:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a44:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a47:	89 02                	mov    %eax,(%edx)
  802a49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a4c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a56:	8a 00                	mov    (%eax),%al
  802a58:	0f b6 c0             	movzbl %al,%eax
  802a5b:	89 c2                	mov    %eax,%edx
  802a5d:	c1 e2 04             	shl    $0x4,%edx
  802a60:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a66:	8b 12                	mov    (%edx),%edx
  802a68:	42                   	inc    %edx
  802a69:	c1 e0 04             	shl    $0x4,%eax
  802a6c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a71:	89 10                	mov    %edx,(%eax)
}
  802a73:	90                   	nop
  802a74:	c9                   	leave  
  802a75:	c3                   	ret    

00802a76 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a76:	55                   	push   %ebp
  802a77:	89 e5                	mov    %esp,%ebp
  802a79:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  802a7c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7f:	83 e8 0a             	sub    $0xa,%eax
  802a82:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802a85:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a88:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802a8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a8e:	83 c0 0a             	add    $0xa,%eax
  802a91:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802a94:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a9b:	eb 1e                	jmp    802abb <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  802a9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa0:	ba 01 00 00 00       	mov    $0x1,%edx
  802aa5:	88 c1                	mov    %al,%cl
  802aa7:	d3 e2                	shl    %cl,%edx
  802aa9:	89 d0                	mov    %edx,%eax
  802aab:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802aae:	72 08                	jb     802ab8 <realloc_block+0x42>
			needed_level=i;
  802ab0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802ab6:	eb 09                	jmp    802ac1 <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802ab8:	ff 45 f0             	incl   -0x10(%ebp)
  802abb:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802abf:	7e dc                	jle    802a9d <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  802ac1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ac4:	8a 00                	mov    (%eax),%al
  802ac6:	0f b6 c0             	movzbl %al,%eax
  802ac9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802acc:	0f 8c 0b 01 00 00    	jl     802bdd <realloc_block+0x167>
		while(cur->level>needed_level){
  802ad2:	e9 ed 00 00 00       	jmp    802bc4 <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  802ad7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ada:	8a 00                	mov    (%eax),%al
  802adc:	0f b6 c0             	movzbl %al,%eax
  802adf:	48                   	dec    %eax
  802ae0:	ba 01 00 00 00       	mov    $0x1,%edx
  802ae5:	88 c1                	mov    %al,%cl
  802ae7:	d3 e2                	shl    %cl,%edx
  802ae9:	89 d0                	mov    %edx,%eax
  802aeb:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802aee:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802af1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802af4:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802af7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802afa:	8a 00                	mov    (%eax),%al
  802afc:	8d 50 ff             	lea    -0x1(%eax),%edx
  802aff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b02:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802b04:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b07:	8a 10                	mov    (%eax),%dl
  802b09:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b0c:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802b0e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b11:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802b15:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b19:	75 17                	jne    802b32 <realloc_block+0xbc>
  802b1b:	83 ec 04             	sub    $0x4,%esp
  802b1e:	68 68 38 80 00       	push   $0x803868
  802b23:	68 ae 00 00 00       	push   $0xae
  802b28:	68 8b 38 80 00       	push   $0x80388b
  802b2d:	e8 b6 d8 ff ff       	call   8003e8 <_panic>
  802b32:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b35:	8a 00                	mov    (%eax),%al
  802b37:	0f b6 c0             	movzbl %al,%eax
  802b3a:	c1 e0 04             	shl    $0x4,%eax
  802b3d:	05 60 40 80 00       	add    $0x804060,%eax
  802b42:	8b 10                	mov    (%eax),%edx
  802b44:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b47:	89 50 02             	mov    %edx,0x2(%eax)
  802b4a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b4d:	8b 40 02             	mov    0x2(%eax),%eax
  802b50:	85 c0                	test   %eax,%eax
  802b52:	74 1a                	je     802b6e <realloc_block+0xf8>
  802b54:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b57:	8a 00                	mov    (%eax),%al
  802b59:	0f b6 c0             	movzbl %al,%eax
  802b5c:	c1 e0 04             	shl    $0x4,%eax
  802b5f:	05 60 40 80 00       	add    $0x804060,%eax
  802b64:	8b 00                	mov    (%eax),%eax
  802b66:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b69:	89 50 06             	mov    %edx,0x6(%eax)
  802b6c:	eb 16                	jmp    802b84 <realloc_block+0x10e>
  802b6e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b71:	8a 00                	mov    (%eax),%al
  802b73:	0f b6 c0             	movzbl %al,%eax
  802b76:	c1 e0 04             	shl    $0x4,%eax
  802b79:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b7f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b82:	89 02                	mov    %eax,(%edx)
  802b84:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b87:	8a 00                	mov    (%eax),%al
  802b89:	0f b6 c0             	movzbl %al,%eax
  802b8c:	c1 e0 04             	shl    $0x4,%eax
  802b8f:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b95:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b98:	89 02                	mov    %eax,(%edx)
  802b9a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b9d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ba4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba7:	8a 00                	mov    (%eax),%al
  802ba9:	0f b6 c0             	movzbl %al,%eax
  802bac:	89 c2                	mov    %eax,%edx
  802bae:	c1 e2 04             	shl    $0x4,%edx
  802bb1:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bb7:	8b 12                	mov    (%edx),%edx
  802bb9:	42                   	inc    %edx
  802bba:	c1 e0 04             	shl    $0x4,%eax
  802bbd:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bc2:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802bc4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bc7:	8a 00                	mov    (%eax),%al
  802bc9:	0f b6 c0             	movzbl %al,%eax
  802bcc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bcf:	0f 8f 02 ff ff ff    	jg     802ad7 <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802bd5:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd8:	e9 11 02 00 00       	jmp    802dee <realloc_block+0x378>
	}
	uint32 check_address=address;
  802bdd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802be0:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802be3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802be6:	8a 00                	mov    (%eax),%al
  802be8:	0f b6 c0             	movzbl %al,%eax
  802beb:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802bee:	eb 42                	jmp    802c32 <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802bf0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802bf3:	ba 01 00 00 00       	mov    $0x1,%edx
  802bf8:	88 c1                	mov    %al,%cl
  802bfa:	d3 e2                	shl    %cl,%edx
  802bfc:	89 d0                	mov    %edx,%eax
  802bfe:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c01:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c04:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c07:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802c0a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c0d:	8a 40 01             	mov    0x1(%eax),%al
  802c10:	3c 01                	cmp    $0x1,%al
  802c12:	75 26                	jne    802c3a <realloc_block+0x1c4>
  802c14:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c17:	8a 00                	mov    (%eax),%al
  802c19:	0f b6 c0             	movzbl %al,%eax
  802c1c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802c1f:	75 19                	jne    802c3a <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  802c21:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c24:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c27:	73 06                	jae    802c2f <realloc_block+0x1b9>
  802c29:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c2c:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c2f:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802c32:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c35:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c38:	7c b6                	jl     802bf0 <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802c3a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c3d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c40:	0f 85 56 01 00 00    	jne    802d9c <realloc_block+0x326>
		check_address=address;
  802c46:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c49:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802c4c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c4f:	8a 00                	mov    (%eax),%al
  802c51:	0f b6 c0             	movzbl %al,%eax
  802c54:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802c57:	e9 e4 00 00 00       	jmp    802d40 <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c5c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c5f:	ba 01 00 00 00       	mov    $0x1,%edx
  802c64:	88 c1                	mov    %al,%cl
  802c66:	d3 e2                	shl    %cl,%edx
  802c68:	89 d0                	mov    %edx,%eax
  802c6a:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c6d:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c70:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c73:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802c76:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802c7a:	75 17                	jne    802c93 <realloc_block+0x21d>
  802c7c:	83 ec 04             	sub    $0x4,%esp
  802c7f:	68 a3 38 80 00       	push   $0x8038a3
  802c84:	68 c4 00 00 00       	push   $0xc4
  802c89:	68 8b 38 80 00       	push   $0x80388b
  802c8e:	e8 55 d7 ff ff       	call   8003e8 <_panic>
  802c93:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c96:	8b 40 02             	mov    0x2(%eax),%eax
  802c99:	85 c0                	test   %eax,%eax
  802c9b:	74 11                	je     802cae <realloc_block+0x238>
  802c9d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ca0:	8b 40 02             	mov    0x2(%eax),%eax
  802ca3:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802ca6:	8b 52 06             	mov    0x6(%edx),%edx
  802ca9:	89 50 06             	mov    %edx,0x6(%eax)
  802cac:	eb 19                	jmp    802cc7 <realloc_block+0x251>
  802cae:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cb1:	8a 00                	mov    (%eax),%al
  802cb3:	0f b6 d0             	movzbl %al,%edx
  802cb6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cb9:	8b 40 06             	mov    0x6(%eax),%eax
  802cbc:	c1 e2 04             	shl    $0x4,%edx
  802cbf:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802cc5:	89 02                	mov    %eax,(%edx)
  802cc7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cca:	8b 40 06             	mov    0x6(%eax),%eax
  802ccd:	85 c0                	test   %eax,%eax
  802ccf:	74 11                	je     802ce2 <realloc_block+0x26c>
  802cd1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cd4:	8b 40 06             	mov    0x6(%eax),%eax
  802cd7:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802cda:	8b 52 02             	mov    0x2(%edx),%edx
  802cdd:	89 50 02             	mov    %edx,0x2(%eax)
  802ce0:	eb 19                	jmp    802cfb <realloc_block+0x285>
  802ce2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ce5:	8a 00                	mov    (%eax),%al
  802ce7:	0f b6 d0             	movzbl %al,%edx
  802cea:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ced:	8b 40 02             	mov    0x2(%eax),%eax
  802cf0:	c1 e2 04             	shl    $0x4,%edx
  802cf3:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802cf9:	89 02                	mov    %eax,(%edx)
  802cfb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cfe:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d05:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d08:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d0f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d12:	8a 00                	mov    (%eax),%al
  802d14:	0f b6 c0             	movzbl %al,%eax
  802d17:	89 c2                	mov    %eax,%edx
  802d19:	c1 e2 04             	shl    $0x4,%edx
  802d1c:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d22:	8b 12                	mov    (%edx),%edx
  802d24:	4a                   	dec    %edx
  802d25:	c1 e0 04             	shl    $0x4,%eax
  802d28:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d2d:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802d2f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d32:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d35:	73 06                	jae    802d3d <realloc_block+0x2c7>
  802d37:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d3a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d3d:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802d40:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d43:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d46:	0f 8c 10 ff ff ff    	jl     802c5c <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802d4c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4f:	83 c0 0a             	add    $0xa,%eax
  802d52:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802d55:	8b 45 08             	mov    0x8(%ebp),%eax
  802d58:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802d5b:	74 23                	je     802d80 <realloc_block+0x30a>
  802d5d:	83 ec 0c             	sub    $0xc,%esp
  802d60:	ff 75 08             	pushl  0x8(%ebp)
  802d63:	e8 09 f6 ff ff       	call   802371 <get_block_size>
  802d68:	83 c4 10             	add    $0x10,%esp
  802d6b:	83 e8 0a             	sub    $0xa,%eax
  802d6e:	83 ec 04             	sub    $0x4,%esp
  802d71:	50                   	push   %eax
  802d72:	ff 75 08             	pushl  0x8(%ebp)
  802d75:	ff 75 c0             	pushl  -0x40(%ebp)
  802d78:	e8 1b e3 ff ff       	call   801098 <memmove>
  802d7d:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802d80:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d83:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802d86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d89:	88 c2                	mov    %al,%dl
  802d8b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d8e:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802d90:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d93:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802d97:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d9a:	eb 52                	jmp    802dee <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  802d9c:	83 ec 0c             	sub    $0xc,%esp
  802d9f:	ff 75 0c             	pushl  0xc(%ebp)
  802da2:	e8 fa f5 ff ff       	call   8023a1 <alloc_block>
  802da7:	83 c4 10             	add    $0x10,%esp
  802daa:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802dad:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802db1:	74 36                	je     802de9 <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802db3:	83 ec 0c             	sub    $0xc,%esp
  802db6:	ff 75 08             	pushl  0x8(%ebp)
  802db9:	e8 b3 f5 ff ff       	call   802371 <get_block_size>
  802dbe:	83 c4 10             	add    $0x10,%esp
  802dc1:	83 e8 0a             	sub    $0xa,%eax
  802dc4:	83 ec 04             	sub    $0x4,%esp
  802dc7:	50                   	push   %eax
  802dc8:	ff 75 08             	pushl  0x8(%ebp)
  802dcb:	ff 75 b8             	pushl  -0x48(%ebp)
  802dce:	e8 4d e2 ff ff       	call   801020 <memcpy>
  802dd3:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802dd6:	83 ec 0c             	sub    $0xc,%esp
  802dd9:	ff 75 08             	pushl  0x8(%ebp)
  802ddc:	e8 76 fa ff ff       	call   802857 <free_block>
  802de1:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802de4:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802de7:	eb 05                	jmp    802dee <realloc_block+0x378>
	}
	return NULL;
  802de9:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802dee:	c9                   	leave  
  802def:	c3                   	ret    

00802df0 <__udivdi3>:
  802df0:	55                   	push   %ebp
  802df1:	57                   	push   %edi
  802df2:	56                   	push   %esi
  802df3:	53                   	push   %ebx
  802df4:	83 ec 1c             	sub    $0x1c,%esp
  802df7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802dfb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802dff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802e03:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802e07:	89 ca                	mov    %ecx,%edx
  802e09:	89 f8                	mov    %edi,%eax
  802e0b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802e0f:	85 f6                	test   %esi,%esi
  802e11:	75 2d                	jne    802e40 <__udivdi3+0x50>
  802e13:	39 cf                	cmp    %ecx,%edi
  802e15:	77 65                	ja     802e7c <__udivdi3+0x8c>
  802e17:	89 fd                	mov    %edi,%ebp
  802e19:	85 ff                	test   %edi,%edi
  802e1b:	75 0b                	jne    802e28 <__udivdi3+0x38>
  802e1d:	b8 01 00 00 00       	mov    $0x1,%eax
  802e22:	31 d2                	xor    %edx,%edx
  802e24:	f7 f7                	div    %edi
  802e26:	89 c5                	mov    %eax,%ebp
  802e28:	31 d2                	xor    %edx,%edx
  802e2a:	89 c8                	mov    %ecx,%eax
  802e2c:	f7 f5                	div    %ebp
  802e2e:	89 c1                	mov    %eax,%ecx
  802e30:	89 d8                	mov    %ebx,%eax
  802e32:	f7 f5                	div    %ebp
  802e34:	89 cf                	mov    %ecx,%edi
  802e36:	89 fa                	mov    %edi,%edx
  802e38:	83 c4 1c             	add    $0x1c,%esp
  802e3b:	5b                   	pop    %ebx
  802e3c:	5e                   	pop    %esi
  802e3d:	5f                   	pop    %edi
  802e3e:	5d                   	pop    %ebp
  802e3f:	c3                   	ret    
  802e40:	39 ce                	cmp    %ecx,%esi
  802e42:	77 28                	ja     802e6c <__udivdi3+0x7c>
  802e44:	0f bd fe             	bsr    %esi,%edi
  802e47:	83 f7 1f             	xor    $0x1f,%edi
  802e4a:	75 40                	jne    802e8c <__udivdi3+0x9c>
  802e4c:	39 ce                	cmp    %ecx,%esi
  802e4e:	72 0a                	jb     802e5a <__udivdi3+0x6a>
  802e50:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802e54:	0f 87 9e 00 00 00    	ja     802ef8 <__udivdi3+0x108>
  802e5a:	b8 01 00 00 00       	mov    $0x1,%eax
  802e5f:	89 fa                	mov    %edi,%edx
  802e61:	83 c4 1c             	add    $0x1c,%esp
  802e64:	5b                   	pop    %ebx
  802e65:	5e                   	pop    %esi
  802e66:	5f                   	pop    %edi
  802e67:	5d                   	pop    %ebp
  802e68:	c3                   	ret    
  802e69:	8d 76 00             	lea    0x0(%esi),%esi
  802e6c:	31 ff                	xor    %edi,%edi
  802e6e:	31 c0                	xor    %eax,%eax
  802e70:	89 fa                	mov    %edi,%edx
  802e72:	83 c4 1c             	add    $0x1c,%esp
  802e75:	5b                   	pop    %ebx
  802e76:	5e                   	pop    %esi
  802e77:	5f                   	pop    %edi
  802e78:	5d                   	pop    %ebp
  802e79:	c3                   	ret    
  802e7a:	66 90                	xchg   %ax,%ax
  802e7c:	89 d8                	mov    %ebx,%eax
  802e7e:	f7 f7                	div    %edi
  802e80:	31 ff                	xor    %edi,%edi
  802e82:	89 fa                	mov    %edi,%edx
  802e84:	83 c4 1c             	add    $0x1c,%esp
  802e87:	5b                   	pop    %ebx
  802e88:	5e                   	pop    %esi
  802e89:	5f                   	pop    %edi
  802e8a:	5d                   	pop    %ebp
  802e8b:	c3                   	ret    
  802e8c:	bd 20 00 00 00       	mov    $0x20,%ebp
  802e91:	89 eb                	mov    %ebp,%ebx
  802e93:	29 fb                	sub    %edi,%ebx
  802e95:	89 f9                	mov    %edi,%ecx
  802e97:	d3 e6                	shl    %cl,%esi
  802e99:	89 c5                	mov    %eax,%ebp
  802e9b:	88 d9                	mov    %bl,%cl
  802e9d:	d3 ed                	shr    %cl,%ebp
  802e9f:	89 e9                	mov    %ebp,%ecx
  802ea1:	09 f1                	or     %esi,%ecx
  802ea3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802ea7:	89 f9                	mov    %edi,%ecx
  802ea9:	d3 e0                	shl    %cl,%eax
  802eab:	89 c5                	mov    %eax,%ebp
  802ead:	89 d6                	mov    %edx,%esi
  802eaf:	88 d9                	mov    %bl,%cl
  802eb1:	d3 ee                	shr    %cl,%esi
  802eb3:	89 f9                	mov    %edi,%ecx
  802eb5:	d3 e2                	shl    %cl,%edx
  802eb7:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ebb:	88 d9                	mov    %bl,%cl
  802ebd:	d3 e8                	shr    %cl,%eax
  802ebf:	09 c2                	or     %eax,%edx
  802ec1:	89 d0                	mov    %edx,%eax
  802ec3:	89 f2                	mov    %esi,%edx
  802ec5:	f7 74 24 0c          	divl   0xc(%esp)
  802ec9:	89 d6                	mov    %edx,%esi
  802ecb:	89 c3                	mov    %eax,%ebx
  802ecd:	f7 e5                	mul    %ebp
  802ecf:	39 d6                	cmp    %edx,%esi
  802ed1:	72 19                	jb     802eec <__udivdi3+0xfc>
  802ed3:	74 0b                	je     802ee0 <__udivdi3+0xf0>
  802ed5:	89 d8                	mov    %ebx,%eax
  802ed7:	31 ff                	xor    %edi,%edi
  802ed9:	e9 58 ff ff ff       	jmp    802e36 <__udivdi3+0x46>
  802ede:	66 90                	xchg   %ax,%ax
  802ee0:	8b 54 24 08          	mov    0x8(%esp),%edx
  802ee4:	89 f9                	mov    %edi,%ecx
  802ee6:	d3 e2                	shl    %cl,%edx
  802ee8:	39 c2                	cmp    %eax,%edx
  802eea:	73 e9                	jae    802ed5 <__udivdi3+0xe5>
  802eec:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802eef:	31 ff                	xor    %edi,%edi
  802ef1:	e9 40 ff ff ff       	jmp    802e36 <__udivdi3+0x46>
  802ef6:	66 90                	xchg   %ax,%ax
  802ef8:	31 c0                	xor    %eax,%eax
  802efa:	e9 37 ff ff ff       	jmp    802e36 <__udivdi3+0x46>
  802eff:	90                   	nop

00802f00 <__umoddi3>:
  802f00:	55                   	push   %ebp
  802f01:	57                   	push   %edi
  802f02:	56                   	push   %esi
  802f03:	53                   	push   %ebx
  802f04:	83 ec 1c             	sub    $0x1c,%esp
  802f07:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802f0b:	8b 74 24 34          	mov    0x34(%esp),%esi
  802f0f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f13:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802f17:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802f1b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802f1f:	89 f3                	mov    %esi,%ebx
  802f21:	89 fa                	mov    %edi,%edx
  802f23:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802f27:	89 34 24             	mov    %esi,(%esp)
  802f2a:	85 c0                	test   %eax,%eax
  802f2c:	75 1a                	jne    802f48 <__umoddi3+0x48>
  802f2e:	39 f7                	cmp    %esi,%edi
  802f30:	0f 86 a2 00 00 00    	jbe    802fd8 <__umoddi3+0xd8>
  802f36:	89 c8                	mov    %ecx,%eax
  802f38:	89 f2                	mov    %esi,%edx
  802f3a:	f7 f7                	div    %edi
  802f3c:	89 d0                	mov    %edx,%eax
  802f3e:	31 d2                	xor    %edx,%edx
  802f40:	83 c4 1c             	add    $0x1c,%esp
  802f43:	5b                   	pop    %ebx
  802f44:	5e                   	pop    %esi
  802f45:	5f                   	pop    %edi
  802f46:	5d                   	pop    %ebp
  802f47:	c3                   	ret    
  802f48:	39 f0                	cmp    %esi,%eax
  802f4a:	0f 87 ac 00 00 00    	ja     802ffc <__umoddi3+0xfc>
  802f50:	0f bd e8             	bsr    %eax,%ebp
  802f53:	83 f5 1f             	xor    $0x1f,%ebp
  802f56:	0f 84 ac 00 00 00    	je     803008 <__umoddi3+0x108>
  802f5c:	bf 20 00 00 00       	mov    $0x20,%edi
  802f61:	29 ef                	sub    %ebp,%edi
  802f63:	89 fe                	mov    %edi,%esi
  802f65:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802f69:	89 e9                	mov    %ebp,%ecx
  802f6b:	d3 e0                	shl    %cl,%eax
  802f6d:	89 d7                	mov    %edx,%edi
  802f6f:	89 f1                	mov    %esi,%ecx
  802f71:	d3 ef                	shr    %cl,%edi
  802f73:	09 c7                	or     %eax,%edi
  802f75:	89 e9                	mov    %ebp,%ecx
  802f77:	d3 e2                	shl    %cl,%edx
  802f79:	89 14 24             	mov    %edx,(%esp)
  802f7c:	89 d8                	mov    %ebx,%eax
  802f7e:	d3 e0                	shl    %cl,%eax
  802f80:	89 c2                	mov    %eax,%edx
  802f82:	8b 44 24 08          	mov    0x8(%esp),%eax
  802f86:	d3 e0                	shl    %cl,%eax
  802f88:	89 44 24 04          	mov    %eax,0x4(%esp)
  802f8c:	8b 44 24 08          	mov    0x8(%esp),%eax
  802f90:	89 f1                	mov    %esi,%ecx
  802f92:	d3 e8                	shr    %cl,%eax
  802f94:	09 d0                	or     %edx,%eax
  802f96:	d3 eb                	shr    %cl,%ebx
  802f98:	89 da                	mov    %ebx,%edx
  802f9a:	f7 f7                	div    %edi
  802f9c:	89 d3                	mov    %edx,%ebx
  802f9e:	f7 24 24             	mull   (%esp)
  802fa1:	89 c6                	mov    %eax,%esi
  802fa3:	89 d1                	mov    %edx,%ecx
  802fa5:	39 d3                	cmp    %edx,%ebx
  802fa7:	0f 82 87 00 00 00    	jb     803034 <__umoddi3+0x134>
  802fad:	0f 84 91 00 00 00    	je     803044 <__umoddi3+0x144>
  802fb3:	8b 54 24 04          	mov    0x4(%esp),%edx
  802fb7:	29 f2                	sub    %esi,%edx
  802fb9:	19 cb                	sbb    %ecx,%ebx
  802fbb:	89 d8                	mov    %ebx,%eax
  802fbd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802fc1:	d3 e0                	shl    %cl,%eax
  802fc3:	89 e9                	mov    %ebp,%ecx
  802fc5:	d3 ea                	shr    %cl,%edx
  802fc7:	09 d0                	or     %edx,%eax
  802fc9:	89 e9                	mov    %ebp,%ecx
  802fcb:	d3 eb                	shr    %cl,%ebx
  802fcd:	89 da                	mov    %ebx,%edx
  802fcf:	83 c4 1c             	add    $0x1c,%esp
  802fd2:	5b                   	pop    %ebx
  802fd3:	5e                   	pop    %esi
  802fd4:	5f                   	pop    %edi
  802fd5:	5d                   	pop    %ebp
  802fd6:	c3                   	ret    
  802fd7:	90                   	nop
  802fd8:	89 fd                	mov    %edi,%ebp
  802fda:	85 ff                	test   %edi,%edi
  802fdc:	75 0b                	jne    802fe9 <__umoddi3+0xe9>
  802fde:	b8 01 00 00 00       	mov    $0x1,%eax
  802fe3:	31 d2                	xor    %edx,%edx
  802fe5:	f7 f7                	div    %edi
  802fe7:	89 c5                	mov    %eax,%ebp
  802fe9:	89 f0                	mov    %esi,%eax
  802feb:	31 d2                	xor    %edx,%edx
  802fed:	f7 f5                	div    %ebp
  802fef:	89 c8                	mov    %ecx,%eax
  802ff1:	f7 f5                	div    %ebp
  802ff3:	89 d0                	mov    %edx,%eax
  802ff5:	e9 44 ff ff ff       	jmp    802f3e <__umoddi3+0x3e>
  802ffa:	66 90                	xchg   %ax,%ax
  802ffc:	89 c8                	mov    %ecx,%eax
  802ffe:	89 f2                	mov    %esi,%edx
  803000:	83 c4 1c             	add    $0x1c,%esp
  803003:	5b                   	pop    %ebx
  803004:	5e                   	pop    %esi
  803005:	5f                   	pop    %edi
  803006:	5d                   	pop    %ebp
  803007:	c3                   	ret    
  803008:	3b 04 24             	cmp    (%esp),%eax
  80300b:	72 06                	jb     803013 <__umoddi3+0x113>
  80300d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803011:	77 0f                	ja     803022 <__umoddi3+0x122>
  803013:	89 f2                	mov    %esi,%edx
  803015:	29 f9                	sub    %edi,%ecx
  803017:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80301b:	89 14 24             	mov    %edx,(%esp)
  80301e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803022:	8b 44 24 04          	mov    0x4(%esp),%eax
  803026:	8b 14 24             	mov    (%esp),%edx
  803029:	83 c4 1c             	add    $0x1c,%esp
  80302c:	5b                   	pop    %ebx
  80302d:	5e                   	pop    %esi
  80302e:	5f                   	pop    %edi
  80302f:	5d                   	pop    %ebp
  803030:	c3                   	ret    
  803031:	8d 76 00             	lea    0x0(%esi),%esi
  803034:	2b 04 24             	sub    (%esp),%eax
  803037:	19 fa                	sbb    %edi,%edx
  803039:	89 d1                	mov    %edx,%ecx
  80303b:	89 c6                	mov    %eax,%esi
  80303d:	e9 71 ff ff ff       	jmp    802fb3 <__umoddi3+0xb3>
  803042:	66 90                	xchg   %ax,%ax
  803044:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803048:	72 ea                	jb     803034 <__umoddi3+0x134>
  80304a:	89 d9                	mov    %ebx,%ecx
  80304c:	e9 62 ff ff ff       	jmp    802fb3 <__umoddi3+0xb3>
