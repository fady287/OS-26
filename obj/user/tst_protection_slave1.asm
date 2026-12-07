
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
  80005e:	68 60 31 80 00       	push   $0x803160
  800063:	6a 0c                	push   $0xc
  800065:	68 7c 31 80 00       	push   $0x80317c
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
  8000c6:	e8 41 1b 00 00       	call   801c0c <smalloc>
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
  800106:	68 99 31 80 00       	push   $0x803199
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
  800141:	68 b7 31 80 00       	push   $0x8031b7
  800146:	68 c5 31 80 00       	push   $0x8031c5
  80014b:	6a 24                	push   $0x24
  80014d:	68 7c 31 80 00       	push   $0x80317c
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
  800163:	e8 9b 20 00 00       	call   802203 <inctst>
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
  800177:	e8 7f 1f 00 00       	call   8020fb <sys_getenvindex>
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
  8001e8:	bb 57 33 80 00       	mov    $0x803357,%ebx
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
  800220:	e8 d6 20 00 00       	call   8022fb <sys_utilities>
  800225:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800228:	e8 56 1c 00 00       	call   801e83 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80022d:	83 ec 0c             	sub    $0xc,%esp
  800230:	68 f4 31 80 00       	push   $0x8031f4
  800235:	e8 7c 04 00 00       	call   8006b6 <cprintf>
  80023a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80023d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800240:	85 c0                	test   %eax,%eax
  800242:	74 58                	je     80029c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800244:	e8 d0 20 00 00       	call   802319 <sys_get_optimal_num_faults>
  800249:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800252:	bb bb 33 80 00       	mov    $0x8033bb,%ebx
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
  80027f:	e8 77 20 00 00       	call   8022fb <sys_utilities>
  800284:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800287:	83 ec 08             	sub    $0x8,%esp
  80028a:	ff 75 dc             	pushl  -0x24(%ebp)
  80028d:	68 1c 32 80 00       	push   $0x80321c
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
  8002b7:	68 40 32 80 00       	push   $0x803240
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
  8002e8:	68 6c 32 80 00       	push   $0x80326c
  8002ed:	e8 c4 03 00 00       	call   8006b6 <cprintf>
  8002f2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002f5:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fa:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800300:	83 ec 08             	sub    $0x8,%esp
  800303:	50                   	push   %eax
  800304:	68 c9 32 80 00       	push   $0x8032c9
  800309:	e8 a8 03 00 00       	call   8006b6 <cprintf>
  80030e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800311:	83 ec 0c             	sub    $0xc,%esp
  800314:	68 e2 32 80 00       	push   $0x8032e2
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
  800343:	68 fe 32 80 00       	push   $0x8032fe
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
  80035c:	68 0d 33 80 00       	push   $0x80330d
  800361:	e8 50 03 00 00       	call   8006b6 <cprintf>
  800366:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800369:	a1 20 40 80 00       	mov    0x804020,%eax
  80036e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800374:	83 ec 08             	sub    $0x8,%esp
  800377:	50                   	push   %eax
  800378:	68 14 33 80 00       	push   $0x803314
  80037d:	e8 34 03 00 00       	call   8006b6 <cprintf>
  800382:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800385:	a1 20 40 80 00       	mov    0x804020,%eax
  80038a:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800390:	83 ec 08             	sub    $0x8,%esp
  800393:	50                   	push   %eax
  800394:	68 34 33 80 00       	push   $0x803334
  800399:	e8 18 03 00 00       	call   8006b6 <cprintf>
  80039e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003a1:	83 ec 0c             	sub    $0xc,%esp
  8003a4:	68 f4 31 80 00       	push   $0x8031f4
  8003a9:	e8 08 03 00 00       	call   8006b6 <cprintf>
  8003ae:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003b1:	e8 e7 1a 00 00       	call   801e9d <sys_unlock_cons>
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
  8003cf:	e8 f3 1c 00 00       	call   8020c7 <sys_destroy_env>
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
  8003e0:	e8 48 1d 00 00       	call   80212d <sys_exit_env>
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
  800409:	68 20 34 80 00       	push   $0x803420
  80040e:	e8 a3 02 00 00       	call   8006b6 <cprintf>
  800413:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800416:	a1 04 40 80 00       	mov    0x804004,%eax
  80041b:	83 ec 0c             	sub    $0xc,%esp
  80041e:	ff 75 0c             	pushl  0xc(%ebp)
  800421:	ff 75 08             	pushl  0x8(%ebp)
  800424:	50                   	push   %eax
  800425:	68 28 34 80 00       	push   $0x803428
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
  80044b:	68 50 34 80 00       	push   $0x803450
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
  80047a:	68 54 34 80 00       	push   $0x803454
  80047f:	6a 26                	push   $0x26
  800481:	68 a0 34 80 00       	push   $0x8034a0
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
  80054f:	68 ac 34 80 00       	push   $0x8034ac
  800554:	6a 3a                	push   $0x3a
  800556:	68 a0 34 80 00       	push   $0x8034a0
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
  8005c2:	68 00 35 80 00       	push   $0x803500
  8005c7:	6a 44                	push   $0x44
  8005c9:	68 a0 34 80 00       	push   $0x8034a0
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
  800621:	e8 19 18 00 00       	call   801e3f <sys_cputs>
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
  80069f:	e8 9b 17 00 00       	call   801e3f <sys_cputs>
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
  80072e:	e8 50 17 00 00       	call   801e83 <sys_lock_cons>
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
  80074e:	e8 4a 17 00 00       	call   801e9d <sys_unlock_cons>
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
  800798:	e8 43 27 00 00       	call   802ee0 <__udivdi3>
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
  8007e8:	e8 03 28 00 00       	call   802ff0 <__umoddi3>
  8007ed:	83 c4 10             	add    $0x10,%esp
  8007f0:	05 74 37 80 00       	add    $0x803774,%eax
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
  800943:	8b 04 85 98 37 80 00 	mov    0x803798(,%eax,4),%eax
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
  800a24:	8b 34 9d e0 35 80 00 	mov    0x8035e0(,%ebx,4),%esi
  800a2b:	85 f6                	test   %esi,%esi
  800a2d:	75 19                	jne    800a48 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a2f:	53                   	push   %ebx
  800a30:	68 85 37 80 00       	push   $0x803785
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
  800a49:	68 8e 37 80 00       	push   $0x80378e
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
  800a76:	be 91 37 80 00       	mov    $0x803791,%esi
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
  8015aa:	e8 d8 0d 00 00       	call   802387 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015af:	e8 82 0c 00 00       	call   802236 <sys_get_uheap_strategy>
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
  80160f:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801616:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80161b:	74 1d                	je     80163a <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  80161d:	8b 45 08             	mov    0x8(%ebp),%eax
  801620:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801627:	8b 55 08             	mov    0x8(%ebp),%edx
  80162a:	8b 14 95 a0 41 98 00 	mov    0x9841a0(,%edx,4),%edx
  801631:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
  801638:	eb 0f                	jmp    801649 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80163a:	8b 45 08             	mov    0x8(%ebp),%eax
  80163d:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801644:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801649:	8b 45 08             	mov    0x8(%ebp),%eax
  80164c:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801653:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801658:	74 1d                	je     801677 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80165a:	8b 45 08             	mov    0x8(%ebp),%eax
  80165d:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801664:	8b 55 08             	mov    0x8(%ebp),%edx
  801667:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  80166e:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801675:	eb 0f                	jmp    801686 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801677:	8b 45 08             	mov    0x8(%ebp),%eax
  80167a:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801681:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801686:	8b 45 08             	mov    0x8(%ebp),%eax
  801689:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  801690:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801694:	8b 45 08             	mov    0x8(%ebp),%eax
  801697:	c7 04 85 a0 41 98 00 	movl   $0xa0000000,0x9841a0(,%eax,4)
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
  8016ae:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)

    if (idxafter == UMAXXING)
  8016b5:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016bc:	75 1a                	jne    8016d8 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016be:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8016c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c7:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        UFirstGap = curgap;
  8016ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d1:	a3 08 40 80 00       	mov    %eax,0x804008
  8016d6:	eb 21                	jmp    8016f9 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8016d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016db:	8b 14 85 80 41 90 00 	mov    0x904180(,%eax,4),%edx
  8016e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e5:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        unext[idxafter] = curgap;
  8016ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016f2:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8016f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016fc:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801703:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801708:	74 16                	je     801720 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80170a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80170d:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801714:	8b 55 0c             	mov    0xc(%ebp),%edx
  801717:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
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
  801765:	c7 04 85 c0 41 a0 00 	movl   $0x1,0xa041c0(,%eax,4)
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
  80178c:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
  801793:	00 00 00 00 
	free(va);
  801797:	83 ec 0c             	sub    $0xc,%esp
  80179a:	ff 75 08             	pushl  0x8(%ebp)
  80179d:	e8 50 02 00 00       	call   8019f2 <free>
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
  8017be:	e9 2d 02 00 00       	jmp    8019f0 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c6:	83 c0 0a             	add    $0xa,%eax
  8017c9:	3d 00 08 00 00       	cmp    $0x800,%eax
  8017ce:	77 13                	ja     8017e3 <malloc+0x3b>
  8017d0:	83 ec 0c             	sub    $0xc,%esp
  8017d3:	ff 75 08             	pushl  0x8(%ebp)
  8017d6:	e8 66 0c 00 00       	call   802441 <alloc_block>
  8017db:	83 c4 10             	add    $0x10,%esp
  8017de:	e9 0d 02 00 00       	jmp    8019f0 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8017e3:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8017ea:	8b 55 08             	mov    0x8(%ebp),%edx
  8017ed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017f0:	01 d0                	add    %edx,%eax
  8017f2:	48                   	dec    %eax
  8017f3:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8017f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017f9:	ba 00 00 00 00       	mov    $0x0,%edx
  8017fe:	f7 75 ec             	divl   -0x14(%ebp)
  801801:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801804:	29 d0                	sub    %edx,%eax
  801806:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801809:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801810:	76 0a                	jbe    80181c <malloc+0x74>
  801812:	b8 00 00 00 00       	mov    $0x0,%eax
  801817:	e9 d4 01 00 00       	jmp    8019f0 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80181c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801823:	a1 08 40 80 00       	mov    0x804008,%eax
  801828:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80182b:	eb 4b                	jmp    801878 <malloc+0xd0>
	{
		if(usz[cur] == size){
  80182d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801830:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801837:	3b 45 08             	cmp    0x8(%ebp),%eax
  80183a:	75 08                	jne    801844 <malloc+0x9c>
			mx = cur;
  80183c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80183f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801842:	eb 3d                	jmp    801881 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801844:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80184b:	74 18                	je     801865 <malloc+0xbd>
  80184d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801850:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801857:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80185a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801861:	39 c2                	cmp    %eax,%edx
  801863:	73 06                	jae    80186b <malloc+0xc3>
  801865:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801868:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80186b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186e:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801875:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801878:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80187f:	75 ac                	jne    80182d <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801881:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801888:	0f 84 a3 00 00 00    	je     801931 <malloc+0x189>
  80188e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801891:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801898:	3b 45 08             	cmp    0x8(%ebp),%eax
  80189b:	0f 86 90 00 00 00    	jbe    801931 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8018a1:	83 ec 0c             	sub    $0xc,%esp
  8018a4:	ff 75 f0             	pushl  -0x10(%ebp)
  8018a7:	e8 4d fd ff ff       	call   8015f9 <ugetaddr>
  8018ac:	83 c4 10             	add    $0x10,%esp
  8018af:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b5:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018bc:	2b 45 08             	sub    0x8(%ebp),%eax
  8018bf:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c5:	c1 e8 0c             	shr    $0xc,%eax
  8018c8:	89 c2                	mov    %eax,%edx
  8018ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018cd:	01 d0                	add    %edx,%eax
  8018cf:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d5:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8018dc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8018df:	83 ec 0c             	sub    $0xc,%esp
  8018e2:	ff 75 f0             	pushl  -0x10(%ebp)
  8018e5:	e8 1f fd ff ff       	call   801609 <uremgap>
  8018ea:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f0:	8b 55 08             	mov    0x8(%ebp),%edx
  8018f3:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  8018fa:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018fd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801900:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uaddgap(prv, newadd);
  801907:	83 ec 08             	sub    $0x8,%esp
  80190a:	ff 75 dc             	pushl  -0x24(%ebp)
  80190d:	ff 75 d8             	pushl  -0x28(%ebp)
  801910:	e8 90 fd ff ff       	call   8016a5 <uaddgap>
  801915:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801918:	83 ec 08             	sub    $0x8,%esp
  80191b:	ff 75 08             	pushl  0x8(%ebp)
  80191e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801921:	e8 45 0a 00 00       	call   80236b <sys_allocate_user_mem>
  801926:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801929:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80192c:	e9 bf 00 00 00       	jmp    8019f0 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801931:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801938:	74 51                	je     80198b <malloc+0x1e3>
  80193a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80193d:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801944:	3b 45 08             	cmp    0x8(%ebp),%eax
  801947:	75 42                	jne    80198b <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801949:	83 ec 0c             	sub    $0xc,%esp
  80194c:	ff 75 f0             	pushl  -0x10(%ebp)
  80194f:	e8 a5 fc ff ff       	call   8015f9 <ugetaddr>
  801954:	83 c4 10             	add    $0x10,%esp
  801957:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80195a:	83 ec 0c             	sub    $0xc,%esp
  80195d:	ff 75 f0             	pushl  -0x10(%ebp)
  801960:	e8 a4 fc ff ff       	call   801609 <uremgap>
  801965:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801968:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80196b:	8b 55 08             	mov    0x8(%ebp),%edx
  80196e:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801975:	83 ec 08             	sub    $0x8,%esp
  801978:	ff 75 08             	pushl  0x8(%ebp)
  80197b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80197e:	e8 e8 09 00 00       	call   80236b <sys_allocate_user_mem>
  801983:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801986:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801989:	eb 65                	jmp    8019f0 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80198b:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801990:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801995:	29 c2                	sub    %eax,%edx
  801997:	89 d0                	mov    %edx,%eax
  801999:	3b 45 08             	cmp    0x8(%ebp),%eax
  80199c:	73 07                	jae    8019a5 <malloc+0x1fd>
  80199e:	b8 00 00 00 00       	mov    $0x0,%eax
  8019a3:	eb 4b                	jmp    8019f0 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8019a5:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019aa:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019ad:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019b0:	83 ec 0c             	sub    $0xc,%esp
  8019b3:	50                   	push   %eax
  8019b4:	e8 21 fc ff ff       	call   8015da <ugetindex>
  8019b9:	83 c4 10             	add    $0x10,%esp
  8019bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019bf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019c2:	8b 55 08             	mov    0x8(%ebp),%edx
  8019c5:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  8019cc:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8019d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d5:	01 d0                	add    %edx,%eax
  8019d7:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  8019dc:	83 ec 08             	sub    $0x8,%esp
  8019df:	ff 75 08             	pushl  0x8(%ebp)
  8019e2:	ff 75 d0             	pushl  -0x30(%ebp)
  8019e5:	e8 81 09 00 00       	call   80236b <sys_allocate_user_mem>
  8019ea:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019ed:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8019f0:	c9                   	leave  
  8019f1:	c3                   	ret    

008019f2 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8019f2:	55                   	push   %ebp
  8019f3:	89 e5                	mov    %esp,%ebp
  8019f5:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8019f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fb:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8019fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a01:	85 c0                	test   %eax,%eax
  801a03:	0f 89 fd 01 00 00    	jns    801c06 <free+0x214>
  801a09:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a0e:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a11:	0f 83 ef 01 00 00    	jae    801c06 <free+0x214>
  801a17:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a1b:	0f 84 e5 01 00 00    	je     801c06 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a21:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a24:	50                   	push   %eax
  801a25:	e8 b0 fb ff ff       	call   8015da <ugetindex>
  801a2a:	83 c4 04             	add    $0x4,%esp
  801a2d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a30:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a33:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  801a3a:	85 c0                	test   %eax,%eax
  801a3c:	74 13                	je     801a51 <free+0x5f>
		free_block(virtual_address);
  801a3e:	83 ec 0c             	sub    $0xc,%esp
  801a41:	ff 75 08             	pushl  0x8(%ebp)
  801a44:	e8 ae 0e 00 00       	call   8028f7 <free_block>
  801a49:	83 c4 10             	add    $0x10,%esp
		return;
  801a4c:	e9 b9 01 00 00       	jmp    801c0a <free+0x218>
	}
	uint32 size = usz[index];
  801a51:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a54:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a5b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a5e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a61:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a64:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a6b:	a1 08 40 80 00       	mov    0x804008,%eax
  801a70:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a73:	eb 1b                	jmp    801a90 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a75:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a78:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a7b:	73 1e                	jae    801a9b <free+0xa9>
  801a7d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a80:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a86:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801a8d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a90:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801a97:	75 dc                	jne    801a75 <free+0x83>
  801a99:	eb 01                	jmp    801a9c <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801a9b:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801a9c:	83 ec 08             	sub    $0x8,%esp
  801a9f:	ff 75 e0             	pushl  -0x20(%ebp)
  801aa2:	ff 75 f0             	pushl  -0x10(%ebp)
  801aa5:	e8 fb fb ff ff       	call   8016a5 <uaddgap>
  801aaa:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801aad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ab0:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ab7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801aba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801abd:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801ac4:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801ac7:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801ace:	74 55                	je     801b25 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801ad0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad3:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ada:	c1 e8 0c             	shr    $0xc,%eax
  801add:	89 c2                	mov    %eax,%edx
  801adf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae2:	01 d0                	add    %edx,%eax
  801ae4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ae7:	75 3c                	jne    801b25 <free+0x133>
			usz[cur] += usz[nxt];
  801ae9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801aec:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801af3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801af6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801afd:	01 c2                	add    %eax,%edx
  801aff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b02:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  801b09:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b0c:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801b13:	00 00 00 00 
			uremgap(nxt);
  801b17:	83 ec 0c             	sub    $0xc,%esp
  801b1a:	ff 75 dc             	pushl  -0x24(%ebp)
  801b1d:	e8 e7 fa ff ff       	call   801609 <uremgap>
  801b22:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b25:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b2c:	74 5b                	je     801b89 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b2e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b31:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b38:	c1 e8 0c             	shr    $0xc,%eax
  801b3b:	89 c2                	mov    %eax,%edx
  801b3d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b40:	01 d0                	add    %edx,%eax
  801b42:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b45:	75 42                	jne    801b89 <free+0x197>
			usz[prv] += usz[cur];
  801b47:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b4a:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b51:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b54:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b5b:	01 c2                	add    %eax,%edx
  801b5d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b60:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801b67:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b6a:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801b71:	00 00 00 00 
			uremgap(cur);
  801b75:	83 ec 0c             	sub    $0xc,%esp
  801b78:	ff 75 e0             	pushl  -0x20(%ebp)
  801b7b:	e8 89 fa ff ff       	call   801609 <uremgap>
  801b80:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801b83:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b86:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801b89:	83 ec 08             	sub    $0x8,%esp
  801b8c:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b8f:	ff 75 ec             	pushl  -0x14(%ebp)
  801b92:	e8 b8 07 00 00       	call   80234f <sys_free_user_mem>
  801b97:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801b9a:	eb 5c                	jmp    801bf8 <free+0x206>
		uint32 tmp = ULastGap;
  801b9c:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801ba1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801ba4:	83 ec 0c             	sub    $0xc,%esp
  801ba7:	ff 75 d4             	pushl  -0x2c(%ebp)
  801baa:	e8 4a fa ff ff       	call   8015f9 <ugetaddr>
  801baf:	83 c4 10             	add    $0x10,%esp
  801bb2:	89 c2                	mov    %eax,%edx
  801bb4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bb7:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801bbe:	01 c2                	add    %eax,%edx
  801bc0:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801bc5:	39 c2                	cmp    %eax,%edx
  801bc7:	75 40                	jne    801c09 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801bc9:	83 ec 0c             	sub    $0xc,%esp
  801bcc:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bcf:	e8 25 fa ff ff       	call   8015f9 <ugetaddr>
  801bd4:	83 c4 10             	add    $0x10,%esp
  801bd7:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801bdc:	83 ec 0c             	sub    $0xc,%esp
  801bdf:	ff 75 d4             	pushl  -0x2c(%ebp)
  801be2:	e8 22 fa ff ff       	call   801609 <uremgap>
  801be7:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801bea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bed:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801bf4:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801bf8:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bfd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c02:	75 98                	jne    801b9c <free+0x1aa>
  801c04:	eb 04                	jmp    801c0a <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c06:	90                   	nop
  801c07:	eb 01                	jmp    801c0a <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c09:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c0a:	c9                   	leave  
  801c0b:	c3                   	ret    

00801c0c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c0c:	55                   	push   %ebp
  801c0d:	89 e5                	mov    %esp,%ebp
  801c0f:	83 ec 38             	sub    $0x38,%esp
  801c12:	8b 45 10             	mov    0x10(%ebp),%eax
  801c15:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c18:	e8 7e f9 ff ff       	call   80159b <uheap_init>
	if (size == 0) return NULL ;
  801c1d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c21:	75 0a                	jne    801c2d <smalloc+0x21>
  801c23:	b8 00 00 00 00       	mov    $0x0,%eax
  801c28:	e9 93 00 00 00       	jmp    801cc0 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c2d:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c34:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c37:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c3a:	01 d0                	add    %edx,%eax
  801c3c:	48                   	dec    %eax
  801c3d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c43:	ba 00 00 00 00       	mov    $0x0,%edx
  801c48:	f7 75 f4             	divl   -0xc(%ebp)
  801c4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c4e:	29 d0                	sub    %edx,%eax
  801c50:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c53:	83 ec 0c             	sub    $0xc,%esp
  801c56:	ff 75 ec             	pushl  -0x14(%ebp)
  801c59:	e8 4a fb ff ff       	call   8017a8 <malloc>
  801c5e:	83 c4 10             	add    $0x10,%esp
  801c61:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c64:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c68:	75 07                	jne    801c71 <smalloc+0x65>
  801c6a:	b8 00 00 00 00       	mov    $0x0,%eax
  801c6f:	eb 4f                	jmp    801cc0 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c71:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c75:	ff 75 e8             	pushl  -0x18(%ebp)
  801c78:	50                   	push   %eax
  801c79:	ff 75 0c             	pushl  0xc(%ebp)
  801c7c:	ff 75 08             	pushl  0x8(%ebp)
  801c7f:	e8 87 03 00 00       	call   80200b <sys_create_shared_object>
  801c84:	83 c4 10             	add    $0x10,%esp
  801c87:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801c8a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801c8e:	7f 15                	jg     801ca5 <smalloc+0x99>
		free(va);
  801c90:	83 ec 0c             	sub    $0xc,%esp
  801c93:	ff 75 e8             	pushl  -0x18(%ebp)
  801c96:	e8 57 fd ff ff       	call   8019f2 <free>
  801c9b:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801c9e:	b8 00 00 00 00       	mov    $0x0,%eax
  801ca3:	eb 1b                	jmp    801cc0 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801ca5:	83 ec 0c             	sub    $0xc,%esp
  801ca8:	ff 75 e8             	pushl  -0x18(%ebp)
  801cab:	e8 2a f9 ff ff       	call   8015da <ugetindex>
  801cb0:	83 c4 10             	add    $0x10,%esp
  801cb3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801cb6:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801cbd:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cc0:	c9                   	leave  
  801cc1:	c3                   	ret    

00801cc2 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cc2:	55                   	push   %ebp
  801cc3:	89 e5                	mov    %esp,%ebp
  801cc5:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cc8:	e8 ce f8 ff ff       	call   80159b <uheap_init>
	//==============================================================
	int size = 0;
  801ccd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801cd4:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd7:	83 ec 04             	sub    $0x4,%esp
  801cda:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801cdd:	52                   	push   %edx
  801cde:	ff 75 0c             	pushl  0xc(%ebp)
  801ce1:	50                   	push   %eax
  801ce2:	e8 4e 03 00 00       	call   802035 <sys_get_share_info>
  801ce7:	83 c4 10             	add    $0x10,%esp
  801cea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801ced:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cf1:	7f 0a                	jg     801cfd <sget+0x3b>
  801cf3:	b8 00 00 00 00       	mov    $0x0,%eax
  801cf8:	e9 91 00 00 00       	jmp    801d8e <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801cfd:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d04:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d07:	89 c2                	mov    %eax,%edx
  801d09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d0c:	01 d0                	add    %edx,%eax
  801d0e:	48                   	dec    %eax
  801d0f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d12:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d15:	ba 00 00 00 00       	mov    $0x0,%edx
  801d1a:	f7 75 f0             	divl   -0x10(%ebp)
  801d1d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d20:	29 d0                	sub    %edx,%eax
  801d22:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d25:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d28:	83 ec 0c             	sub    $0xc,%esp
  801d2b:	50                   	push   %eax
  801d2c:	e8 77 fa ff ff       	call   8017a8 <malloc>
  801d31:	83 c4 10             	add    $0x10,%esp
  801d34:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d37:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d3b:	75 07                	jne    801d44 <sget+0x82>
  801d3d:	b8 00 00 00 00       	mov    $0x0,%eax
  801d42:	eb 4a                	jmp    801d8e <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801d44:	83 ec 08             	sub    $0x8,%esp
  801d47:	ff 75 e8             	pushl  -0x18(%ebp)
  801d4a:	ff 75 f4             	pushl  -0xc(%ebp)
  801d4d:	e8 01 03 00 00       	call   802053 <sys_get_shared_object>
  801d52:	83 c4 10             	add    $0x10,%esp
  801d55:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801d58:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d5c:	74 15                	je     801d73 <sget+0xb1>
		free(va);
  801d5e:	83 ec 0c             	sub    $0xc,%esp
  801d61:	ff 75 e8             	pushl  -0x18(%ebp)
  801d64:	e8 89 fc ff ff       	call   8019f2 <free>
  801d69:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801d6c:	b8 00 00 00 00       	mov    $0x0,%eax
  801d71:	eb 1b                	jmp    801d8e <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801d73:	83 ec 0c             	sub    $0xc,%esp
  801d76:	ff 75 e8             	pushl  -0x18(%ebp)
  801d79:	e8 5c f8 ff ff       	call   8015da <ugetindex>
  801d7e:	83 c4 10             	add    $0x10,%esp
  801d81:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d84:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801d8b:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801d8e:	c9                   	leave  
  801d8f:	c3                   	ret    

00801d90 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d90:	55                   	push   %ebp
  801d91:	89 e5                	mov    %esp,%ebp
  801d93:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801d96:	8b 45 08             	mov    0x8(%ebp),%eax
  801d99:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801d9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d9f:	85 c0                	test   %eax,%eax
  801da1:	79 6b                	jns    801e0e <sfree+0x7e>
  801da3:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801da8:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801dab:	73 61                	jae    801e0e <sfree+0x7e>
  801dad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801db0:	25 ff 0f 00 00       	and    $0xfff,%eax
  801db5:	85 c0                	test   %eax,%eax
  801db7:	75 55                	jne    801e0e <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801db9:	ff 75 08             	pushl  0x8(%ebp)
  801dbc:	e8 19 f8 ff ff       	call   8015da <ugetindex>
  801dc1:	83 c4 04             	add    $0x4,%esp
  801dc4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801dc7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dca:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801dd1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801dd4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801dd8:	74 37                	je     801e11 <sfree+0x81>
  801dda:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ddd:	83 ec 08             	sub    $0x8,%esp
  801de0:	ff 75 08             	pushl  0x8(%ebp)
  801de3:	50                   	push   %eax
  801de4:	e8 87 02 00 00       	call   802070 <sys_delete_shared_object>
  801de9:	83 c4 10             	add    $0x10,%esp
  801dec:	85 c0                	test   %eax,%eax
  801dee:	75 21                	jne    801e11 <sfree+0x81>
	Shared_ID[i]=0;
  801df0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801df3:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801dfa:	00 00 00 00 
	free(virtual_address);
  801dfe:	83 ec 0c             	sub    $0xc,%esp
  801e01:	ff 75 08             	pushl  0x8(%ebp)
  801e04:	e8 e9 fb ff ff       	call   8019f2 <free>
  801e09:	83 c4 10             	add    $0x10,%esp
  801e0c:	eb 04                	jmp    801e12 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801e0e:	90                   	nop
  801e0f:	eb 01                	jmp    801e12 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801e11:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801e12:	c9                   	leave  
  801e13:	c3                   	ret    

00801e14 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801e14:	55                   	push   %ebp
  801e15:	89 e5                	mov    %esp,%ebp
  801e17:	57                   	push   %edi
  801e18:	56                   	push   %esi
  801e19:	53                   	push   %ebx
  801e1a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e20:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e23:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e26:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e29:	8b 7d 18             	mov    0x18(%ebp),%edi
  801e2c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801e2f:	cd 30                	int    $0x30
  801e31:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801e34:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e37:	83 c4 10             	add    $0x10,%esp
  801e3a:	5b                   	pop    %ebx
  801e3b:	5e                   	pop    %esi
  801e3c:	5f                   	pop    %edi
  801e3d:	5d                   	pop    %ebp
  801e3e:	c3                   	ret    

00801e3f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e3f:	55                   	push   %ebp
  801e40:	89 e5                	mov    %esp,%ebp
  801e42:	83 ec 04             	sub    $0x4,%esp
  801e45:	8b 45 10             	mov    0x10(%ebp),%eax
  801e48:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e4b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e4e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e52:	8b 45 08             	mov    0x8(%ebp),%eax
  801e55:	6a 00                	push   $0x0
  801e57:	51                   	push   %ecx
  801e58:	52                   	push   %edx
  801e59:	ff 75 0c             	pushl  0xc(%ebp)
  801e5c:	50                   	push   %eax
  801e5d:	6a 00                	push   $0x0
  801e5f:	e8 b0 ff ff ff       	call   801e14 <syscall>
  801e64:	83 c4 18             	add    $0x18,%esp
}
  801e67:	90                   	nop
  801e68:	c9                   	leave  
  801e69:	c3                   	ret    

00801e6a <sys_cgetc>:

int
sys_cgetc(void)
{
  801e6a:	55                   	push   %ebp
  801e6b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e6d:	6a 00                	push   $0x0
  801e6f:	6a 00                	push   $0x0
  801e71:	6a 00                	push   $0x0
  801e73:	6a 00                	push   $0x0
  801e75:	6a 00                	push   $0x0
  801e77:	6a 02                	push   $0x2
  801e79:	e8 96 ff ff ff       	call   801e14 <syscall>
  801e7e:	83 c4 18             	add    $0x18,%esp
}
  801e81:	c9                   	leave  
  801e82:	c3                   	ret    

00801e83 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e83:	55                   	push   %ebp
  801e84:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	6a 00                	push   $0x0
  801e8c:	6a 00                	push   $0x0
  801e8e:	6a 00                	push   $0x0
  801e90:	6a 03                	push   $0x3
  801e92:	e8 7d ff ff ff       	call   801e14 <syscall>
  801e97:	83 c4 18             	add    $0x18,%esp
}
  801e9a:	90                   	nop
  801e9b:	c9                   	leave  
  801e9c:	c3                   	ret    

00801e9d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e9d:	55                   	push   %ebp
  801e9e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801ea0:	6a 00                	push   $0x0
  801ea2:	6a 00                	push   $0x0
  801ea4:	6a 00                	push   $0x0
  801ea6:	6a 00                	push   $0x0
  801ea8:	6a 00                	push   $0x0
  801eaa:	6a 04                	push   $0x4
  801eac:	e8 63 ff ff ff       	call   801e14 <syscall>
  801eb1:	83 c4 18             	add    $0x18,%esp
}
  801eb4:	90                   	nop
  801eb5:	c9                   	leave  
  801eb6:	c3                   	ret    

00801eb7 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801eb7:	55                   	push   %ebp
  801eb8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801eba:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec0:	6a 00                	push   $0x0
  801ec2:	6a 00                	push   $0x0
  801ec4:	6a 00                	push   $0x0
  801ec6:	52                   	push   %edx
  801ec7:	50                   	push   %eax
  801ec8:	6a 08                	push   $0x8
  801eca:	e8 45 ff ff ff       	call   801e14 <syscall>
  801ecf:	83 c4 18             	add    $0x18,%esp
}
  801ed2:	c9                   	leave  
  801ed3:	c3                   	ret    

00801ed4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801ed4:	55                   	push   %ebp
  801ed5:	89 e5                	mov    %esp,%ebp
  801ed7:	56                   	push   %esi
  801ed8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801ed9:	8b 75 18             	mov    0x18(%ebp),%esi
  801edc:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801edf:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ee2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ee5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee8:	56                   	push   %esi
  801ee9:	53                   	push   %ebx
  801eea:	51                   	push   %ecx
  801eeb:	52                   	push   %edx
  801eec:	50                   	push   %eax
  801eed:	6a 09                	push   $0x9
  801eef:	e8 20 ff ff ff       	call   801e14 <syscall>
  801ef4:	83 c4 18             	add    $0x18,%esp
}
  801ef7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801efa:	5b                   	pop    %ebx
  801efb:	5e                   	pop    %esi
  801efc:	5d                   	pop    %ebp
  801efd:	c3                   	ret    

00801efe <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801efe:	55                   	push   %ebp
  801eff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801f01:	6a 00                	push   $0x0
  801f03:	6a 00                	push   $0x0
  801f05:	6a 00                	push   $0x0
  801f07:	6a 00                	push   $0x0
  801f09:	ff 75 08             	pushl  0x8(%ebp)
  801f0c:	6a 0a                	push   $0xa
  801f0e:	e8 01 ff ff ff       	call   801e14 <syscall>
  801f13:	83 c4 18             	add    $0x18,%esp
}
  801f16:	c9                   	leave  
  801f17:	c3                   	ret    

00801f18 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801f18:	55                   	push   %ebp
  801f19:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801f1b:	6a 00                	push   $0x0
  801f1d:	6a 00                	push   $0x0
  801f1f:	6a 00                	push   $0x0
  801f21:	ff 75 0c             	pushl  0xc(%ebp)
  801f24:	ff 75 08             	pushl  0x8(%ebp)
  801f27:	6a 0b                	push   $0xb
  801f29:	e8 e6 fe ff ff       	call   801e14 <syscall>
  801f2e:	83 c4 18             	add    $0x18,%esp
}
  801f31:	c9                   	leave  
  801f32:	c3                   	ret    

00801f33 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801f33:	55                   	push   %ebp
  801f34:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801f36:	6a 00                	push   $0x0
  801f38:	6a 00                	push   $0x0
  801f3a:	6a 00                	push   $0x0
  801f3c:	6a 00                	push   $0x0
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 0c                	push   $0xc
  801f42:	e8 cd fe ff ff       	call   801e14 <syscall>
  801f47:	83 c4 18             	add    $0x18,%esp
}
  801f4a:	c9                   	leave  
  801f4b:	c3                   	ret    

00801f4c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f4c:	55                   	push   %ebp
  801f4d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f4f:	6a 00                	push   $0x0
  801f51:	6a 00                	push   $0x0
  801f53:	6a 00                	push   $0x0
  801f55:	6a 00                	push   $0x0
  801f57:	6a 00                	push   $0x0
  801f59:	6a 0d                	push   $0xd
  801f5b:	e8 b4 fe ff ff       	call   801e14 <syscall>
  801f60:	83 c4 18             	add    $0x18,%esp
}
  801f63:	c9                   	leave  
  801f64:	c3                   	ret    

00801f65 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f65:	55                   	push   %ebp
  801f66:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f68:	6a 00                	push   $0x0
  801f6a:	6a 00                	push   $0x0
  801f6c:	6a 00                	push   $0x0
  801f6e:	6a 00                	push   $0x0
  801f70:	6a 00                	push   $0x0
  801f72:	6a 0e                	push   $0xe
  801f74:	e8 9b fe ff ff       	call   801e14 <syscall>
  801f79:	83 c4 18             	add    $0x18,%esp
}
  801f7c:	c9                   	leave  
  801f7d:	c3                   	ret    

00801f7e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f7e:	55                   	push   %ebp
  801f7f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f81:	6a 00                	push   $0x0
  801f83:	6a 00                	push   $0x0
  801f85:	6a 00                	push   $0x0
  801f87:	6a 00                	push   $0x0
  801f89:	6a 00                	push   $0x0
  801f8b:	6a 0f                	push   $0xf
  801f8d:	e8 82 fe ff ff       	call   801e14 <syscall>
  801f92:	83 c4 18             	add    $0x18,%esp
}
  801f95:	c9                   	leave  
  801f96:	c3                   	ret    

00801f97 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f97:	55                   	push   %ebp
  801f98:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f9a:	6a 00                	push   $0x0
  801f9c:	6a 00                	push   $0x0
  801f9e:	6a 00                	push   $0x0
  801fa0:	6a 00                	push   $0x0
  801fa2:	ff 75 08             	pushl  0x8(%ebp)
  801fa5:	6a 10                	push   $0x10
  801fa7:	e8 68 fe ff ff       	call   801e14 <syscall>
  801fac:	83 c4 18             	add    $0x18,%esp
}
  801faf:	c9                   	leave  
  801fb0:	c3                   	ret    

00801fb1 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801fb1:	55                   	push   %ebp
  801fb2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801fb4:	6a 00                	push   $0x0
  801fb6:	6a 00                	push   $0x0
  801fb8:	6a 00                	push   $0x0
  801fba:	6a 00                	push   $0x0
  801fbc:	6a 00                	push   $0x0
  801fbe:	6a 11                	push   $0x11
  801fc0:	e8 4f fe ff ff       	call   801e14 <syscall>
  801fc5:	83 c4 18             	add    $0x18,%esp
}
  801fc8:	90                   	nop
  801fc9:	c9                   	leave  
  801fca:	c3                   	ret    

00801fcb <sys_cputc>:

void
sys_cputc(const char c)
{
  801fcb:	55                   	push   %ebp
  801fcc:	89 e5                	mov    %esp,%ebp
  801fce:	83 ec 04             	sub    $0x4,%esp
  801fd1:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801fd7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801fdb:	6a 00                	push   $0x0
  801fdd:	6a 00                	push   $0x0
  801fdf:	6a 00                	push   $0x0
  801fe1:	6a 00                	push   $0x0
  801fe3:	50                   	push   %eax
  801fe4:	6a 01                	push   $0x1
  801fe6:	e8 29 fe ff ff       	call   801e14 <syscall>
  801feb:	83 c4 18             	add    $0x18,%esp
}
  801fee:	90                   	nop
  801fef:	c9                   	leave  
  801ff0:	c3                   	ret    

00801ff1 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801ff1:	55                   	push   %ebp
  801ff2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801ff4:	6a 00                	push   $0x0
  801ff6:	6a 00                	push   $0x0
  801ff8:	6a 00                	push   $0x0
  801ffa:	6a 00                	push   $0x0
  801ffc:	6a 00                	push   $0x0
  801ffe:	6a 14                	push   $0x14
  802000:	e8 0f fe ff ff       	call   801e14 <syscall>
  802005:	83 c4 18             	add    $0x18,%esp
}
  802008:	90                   	nop
  802009:	c9                   	leave  
  80200a:	c3                   	ret    

0080200b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80200b:	55                   	push   %ebp
  80200c:	89 e5                	mov    %esp,%ebp
  80200e:	83 ec 04             	sub    $0x4,%esp
  802011:	8b 45 10             	mov    0x10(%ebp),%eax
  802014:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802017:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80201a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80201e:	8b 45 08             	mov    0x8(%ebp),%eax
  802021:	6a 00                	push   $0x0
  802023:	51                   	push   %ecx
  802024:	52                   	push   %edx
  802025:	ff 75 0c             	pushl  0xc(%ebp)
  802028:	50                   	push   %eax
  802029:	6a 15                	push   $0x15
  80202b:	e8 e4 fd ff ff       	call   801e14 <syscall>
  802030:	83 c4 18             	add    $0x18,%esp
}
  802033:	c9                   	leave  
  802034:	c3                   	ret    

00802035 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802035:	55                   	push   %ebp
  802036:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802038:	8b 55 10             	mov    0x10(%ebp),%edx
  80203b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80203e:	6a 00                	push   $0x0
  802040:	6a 00                	push   $0x0
  802042:	52                   	push   %edx
  802043:	50                   	push   %eax
  802044:	ff 75 08             	pushl  0x8(%ebp)
  802047:	6a 16                	push   $0x16
  802049:	e8 c6 fd ff ff       	call   801e14 <syscall>
  80204e:	83 c4 18             	add    $0x18,%esp
}
  802051:	c9                   	leave  
  802052:	c3                   	ret    

00802053 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802053:	55                   	push   %ebp
  802054:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802056:	8b 55 0c             	mov    0xc(%ebp),%edx
  802059:	8b 45 08             	mov    0x8(%ebp),%eax
  80205c:	6a 00                	push   $0x0
  80205e:	6a 00                	push   $0x0
  802060:	6a 00                	push   $0x0
  802062:	52                   	push   %edx
  802063:	50                   	push   %eax
  802064:	6a 17                	push   $0x17
  802066:	e8 a9 fd ff ff       	call   801e14 <syscall>
  80206b:	83 c4 18             	add    $0x18,%esp
}
  80206e:	c9                   	leave  
  80206f:	c3                   	ret    

00802070 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802070:	55                   	push   %ebp
  802071:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802073:	8b 55 0c             	mov    0xc(%ebp),%edx
  802076:	8b 45 08             	mov    0x8(%ebp),%eax
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	6a 00                	push   $0x0
  80207f:	52                   	push   %edx
  802080:	50                   	push   %eax
  802081:	6a 18                	push   $0x18
  802083:	e8 8c fd ff ff       	call   801e14 <syscall>
  802088:	83 c4 18             	add    $0x18,%esp
}
  80208b:	c9                   	leave  
  80208c:	c3                   	ret    

0080208d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80208d:	55                   	push   %ebp
  80208e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802090:	8b 45 08             	mov    0x8(%ebp),%eax
  802093:	6a 00                	push   $0x0
  802095:	ff 75 14             	pushl  0x14(%ebp)
  802098:	ff 75 10             	pushl  0x10(%ebp)
  80209b:	ff 75 0c             	pushl  0xc(%ebp)
  80209e:	50                   	push   %eax
  80209f:	6a 19                	push   $0x19
  8020a1:	e8 6e fd ff ff       	call   801e14 <syscall>
  8020a6:	83 c4 18             	add    $0x18,%esp
}
  8020a9:	c9                   	leave  
  8020aa:	c3                   	ret    

008020ab <sys_run_env>:

void sys_run_env(int32 envId)
{
  8020ab:	55                   	push   %ebp
  8020ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8020ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 00                	push   $0x0
  8020b9:	50                   	push   %eax
  8020ba:	6a 1a                	push   $0x1a
  8020bc:	e8 53 fd ff ff       	call   801e14 <syscall>
  8020c1:	83 c4 18             	add    $0x18,%esp
}
  8020c4:	90                   	nop
  8020c5:	c9                   	leave  
  8020c6:	c3                   	ret    

008020c7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8020c7:	55                   	push   %ebp
  8020c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8020ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 00                	push   $0x0
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 00                	push   $0x0
  8020d5:	50                   	push   %eax
  8020d6:	6a 1b                	push   $0x1b
  8020d8:	e8 37 fd ff ff       	call   801e14 <syscall>
  8020dd:	83 c4 18             	add    $0x18,%esp
}
  8020e0:	c9                   	leave  
  8020e1:	c3                   	ret    

008020e2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8020e2:	55                   	push   %ebp
  8020e3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8020e5:	6a 00                	push   $0x0
  8020e7:	6a 00                	push   $0x0
  8020e9:	6a 00                	push   $0x0
  8020eb:	6a 00                	push   $0x0
  8020ed:	6a 00                	push   $0x0
  8020ef:	6a 05                	push   $0x5
  8020f1:	e8 1e fd ff ff       	call   801e14 <syscall>
  8020f6:	83 c4 18             	add    $0x18,%esp
}
  8020f9:	c9                   	leave  
  8020fa:	c3                   	ret    

008020fb <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8020fb:	55                   	push   %ebp
  8020fc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8020fe:	6a 00                	push   $0x0
  802100:	6a 00                	push   $0x0
  802102:	6a 00                	push   $0x0
  802104:	6a 00                	push   $0x0
  802106:	6a 00                	push   $0x0
  802108:	6a 06                	push   $0x6
  80210a:	e8 05 fd ff ff       	call   801e14 <syscall>
  80210f:	83 c4 18             	add    $0x18,%esp
}
  802112:	c9                   	leave  
  802113:	c3                   	ret    

00802114 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802114:	55                   	push   %ebp
  802115:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802117:	6a 00                	push   $0x0
  802119:	6a 00                	push   $0x0
  80211b:	6a 00                	push   $0x0
  80211d:	6a 00                	push   $0x0
  80211f:	6a 00                	push   $0x0
  802121:	6a 07                	push   $0x7
  802123:	e8 ec fc ff ff       	call   801e14 <syscall>
  802128:	83 c4 18             	add    $0x18,%esp
}
  80212b:	c9                   	leave  
  80212c:	c3                   	ret    

0080212d <sys_exit_env>:


void sys_exit_env(void)
{
  80212d:	55                   	push   %ebp
  80212e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802130:	6a 00                	push   $0x0
  802132:	6a 00                	push   $0x0
  802134:	6a 00                	push   $0x0
  802136:	6a 00                	push   $0x0
  802138:	6a 00                	push   $0x0
  80213a:	6a 1c                	push   $0x1c
  80213c:	e8 d3 fc ff ff       	call   801e14 <syscall>
  802141:	83 c4 18             	add    $0x18,%esp
}
  802144:	90                   	nop
  802145:	c9                   	leave  
  802146:	c3                   	ret    

00802147 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802147:	55                   	push   %ebp
  802148:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80214a:	6a 00                	push   $0x0
  80214c:	6a 00                	push   $0x0
  80214e:	ff 75 10             	pushl  0x10(%ebp)
  802151:	ff 75 0c             	pushl  0xc(%ebp)
  802154:	ff 75 08             	pushl  0x8(%ebp)
  802157:	6a 13                	push   $0x13
  802159:	e8 b6 fc ff ff       	call   801e14 <syscall>
  80215e:	83 c4 18             	add    $0x18,%esp
	return ;
  802161:	90                   	nop
}
  802162:	c9                   	leave  
  802163:	c3                   	ret    

00802164 <sys_rcr2>:
uint32 sys_rcr2()
{
  802164:	55                   	push   %ebp
  802165:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802167:	6a 00                	push   $0x0
  802169:	6a 00                	push   $0x0
  80216b:	6a 00                	push   $0x0
  80216d:	6a 00                	push   $0x0
  80216f:	6a 00                	push   $0x0
  802171:	6a 1e                	push   $0x1e
  802173:	e8 9c fc ff ff       	call   801e14 <syscall>
  802178:	83 c4 18             	add    $0x18,%esp
}
  80217b:	c9                   	leave  
  80217c:	c3                   	ret    

0080217d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80217d:	55                   	push   %ebp
  80217e:	89 e5                	mov    %esp,%ebp
  802180:	83 ec 04             	sub    $0x4,%esp
  802183:	8b 45 08             	mov    0x8(%ebp),%eax
  802186:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802189:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80218d:	6a 00                	push   $0x0
  80218f:	6a 00                	push   $0x0
  802191:	6a 00                	push   $0x0
  802193:	6a 00                	push   $0x0
  802195:	50                   	push   %eax
  802196:	6a 1f                	push   $0x1f
  802198:	e8 77 fc ff ff       	call   801e14 <syscall>
  80219d:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a0:	90                   	nop
}
  8021a1:	c9                   	leave  
  8021a2:	c3                   	ret    

008021a3 <rsttst>:
void rsttst()
{
  8021a3:	55                   	push   %ebp
  8021a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8021a6:	6a 00                	push   $0x0
  8021a8:	6a 00                	push   $0x0
  8021aa:	6a 00                	push   $0x0
  8021ac:	6a 00                	push   $0x0
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 21                	push   $0x21
  8021b2:	e8 5d fc ff ff       	call   801e14 <syscall>
  8021b7:	83 c4 18             	add    $0x18,%esp
	return ;
  8021ba:	90                   	nop
}
  8021bb:	c9                   	leave  
  8021bc:	c3                   	ret    

008021bd <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8021bd:	55                   	push   %ebp
  8021be:	89 e5                	mov    %esp,%ebp
  8021c0:	83 ec 04             	sub    $0x4,%esp
  8021c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8021c6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8021c9:	8b 55 18             	mov    0x18(%ebp),%edx
  8021cc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8021d0:	52                   	push   %edx
  8021d1:	50                   	push   %eax
  8021d2:	ff 75 10             	pushl  0x10(%ebp)
  8021d5:	ff 75 0c             	pushl  0xc(%ebp)
  8021d8:	ff 75 08             	pushl  0x8(%ebp)
  8021db:	6a 20                	push   $0x20
  8021dd:	e8 32 fc ff ff       	call   801e14 <syscall>
  8021e2:	83 c4 18             	add    $0x18,%esp
	return ;
  8021e5:	90                   	nop
}
  8021e6:	c9                   	leave  
  8021e7:	c3                   	ret    

008021e8 <chktst>:
void chktst(uint32 n)
{
  8021e8:	55                   	push   %ebp
  8021e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8021eb:	6a 00                	push   $0x0
  8021ed:	6a 00                	push   $0x0
  8021ef:	6a 00                	push   $0x0
  8021f1:	6a 00                	push   $0x0
  8021f3:	ff 75 08             	pushl  0x8(%ebp)
  8021f6:	6a 22                	push   $0x22
  8021f8:	e8 17 fc ff ff       	call   801e14 <syscall>
  8021fd:	83 c4 18             	add    $0x18,%esp
	return ;
  802200:	90                   	nop
}
  802201:	c9                   	leave  
  802202:	c3                   	ret    

00802203 <inctst>:

void inctst()
{
  802203:	55                   	push   %ebp
  802204:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802206:	6a 00                	push   $0x0
  802208:	6a 00                	push   $0x0
  80220a:	6a 00                	push   $0x0
  80220c:	6a 00                	push   $0x0
  80220e:	6a 00                	push   $0x0
  802210:	6a 23                	push   $0x23
  802212:	e8 fd fb ff ff       	call   801e14 <syscall>
  802217:	83 c4 18             	add    $0x18,%esp
	return ;
  80221a:	90                   	nop
}
  80221b:	c9                   	leave  
  80221c:	c3                   	ret    

0080221d <gettst>:
uint32 gettst()
{
  80221d:	55                   	push   %ebp
  80221e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802220:	6a 00                	push   $0x0
  802222:	6a 00                	push   $0x0
  802224:	6a 00                	push   $0x0
  802226:	6a 00                	push   $0x0
  802228:	6a 00                	push   $0x0
  80222a:	6a 24                	push   $0x24
  80222c:	e8 e3 fb ff ff       	call   801e14 <syscall>
  802231:	83 c4 18             	add    $0x18,%esp
}
  802234:	c9                   	leave  
  802235:	c3                   	ret    

00802236 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802236:	55                   	push   %ebp
  802237:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802239:	6a 00                	push   $0x0
  80223b:	6a 00                	push   $0x0
  80223d:	6a 00                	push   $0x0
  80223f:	6a 00                	push   $0x0
  802241:	6a 00                	push   $0x0
  802243:	6a 25                	push   $0x25
  802245:	e8 ca fb ff ff       	call   801e14 <syscall>
  80224a:	83 c4 18             	add    $0x18,%esp
  80224d:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802252:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802257:	c9                   	leave  
  802258:	c3                   	ret    

00802259 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802259:	55                   	push   %ebp
  80225a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80225c:	8b 45 08             	mov    0x8(%ebp),%eax
  80225f:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802264:	6a 00                	push   $0x0
  802266:	6a 00                	push   $0x0
  802268:	6a 00                	push   $0x0
  80226a:	6a 00                	push   $0x0
  80226c:	ff 75 08             	pushl  0x8(%ebp)
  80226f:	6a 26                	push   $0x26
  802271:	e8 9e fb ff ff       	call   801e14 <syscall>
  802276:	83 c4 18             	add    $0x18,%esp
	return ;
  802279:	90                   	nop
}
  80227a:	c9                   	leave  
  80227b:	c3                   	ret    

0080227c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80227c:	55                   	push   %ebp
  80227d:	89 e5                	mov    %esp,%ebp
  80227f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802280:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802283:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802286:	8b 55 0c             	mov    0xc(%ebp),%edx
  802289:	8b 45 08             	mov    0x8(%ebp),%eax
  80228c:	6a 00                	push   $0x0
  80228e:	53                   	push   %ebx
  80228f:	51                   	push   %ecx
  802290:	52                   	push   %edx
  802291:	50                   	push   %eax
  802292:	6a 27                	push   $0x27
  802294:	e8 7b fb ff ff       	call   801e14 <syscall>
  802299:	83 c4 18             	add    $0x18,%esp
}
  80229c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80229f:	c9                   	leave  
  8022a0:	c3                   	ret    

008022a1 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8022a1:	55                   	push   %ebp
  8022a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8022a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022aa:	6a 00                	push   $0x0
  8022ac:	6a 00                	push   $0x0
  8022ae:	6a 00                	push   $0x0
  8022b0:	52                   	push   %edx
  8022b1:	50                   	push   %eax
  8022b2:	6a 28                	push   $0x28
  8022b4:	e8 5b fb ff ff       	call   801e14 <syscall>
  8022b9:	83 c4 18             	add    $0x18,%esp
}
  8022bc:	c9                   	leave  
  8022bd:	c3                   	ret    

008022be <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8022be:	55                   	push   %ebp
  8022bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8022c1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ca:	6a 00                	push   $0x0
  8022cc:	51                   	push   %ecx
  8022cd:	ff 75 10             	pushl  0x10(%ebp)
  8022d0:	52                   	push   %edx
  8022d1:	50                   	push   %eax
  8022d2:	6a 29                	push   $0x29
  8022d4:	e8 3b fb ff ff       	call   801e14 <syscall>
  8022d9:	83 c4 18             	add    $0x18,%esp
}
  8022dc:	c9                   	leave  
  8022dd:	c3                   	ret    

008022de <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8022de:	55                   	push   %ebp
  8022df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8022e1:	6a 00                	push   $0x0
  8022e3:	6a 00                	push   $0x0
  8022e5:	ff 75 10             	pushl  0x10(%ebp)
  8022e8:	ff 75 0c             	pushl  0xc(%ebp)
  8022eb:	ff 75 08             	pushl  0x8(%ebp)
  8022ee:	6a 12                	push   $0x12
  8022f0:	e8 1f fb ff ff       	call   801e14 <syscall>
  8022f5:	83 c4 18             	add    $0x18,%esp
	return ;
  8022f8:	90                   	nop
}
  8022f9:	c9                   	leave  
  8022fa:	c3                   	ret    

008022fb <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8022fb:	55                   	push   %ebp
  8022fc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8022fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  802301:	8b 45 08             	mov    0x8(%ebp),%eax
  802304:	6a 00                	push   $0x0
  802306:	6a 00                	push   $0x0
  802308:	6a 00                	push   $0x0
  80230a:	52                   	push   %edx
  80230b:	50                   	push   %eax
  80230c:	6a 2a                	push   $0x2a
  80230e:	e8 01 fb ff ff       	call   801e14 <syscall>
  802313:	83 c4 18             	add    $0x18,%esp
	return;
  802316:	90                   	nop
}
  802317:	c9                   	leave  
  802318:	c3                   	ret    

00802319 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802319:	55                   	push   %ebp
  80231a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80231c:	6a 00                	push   $0x0
  80231e:	6a 00                	push   $0x0
  802320:	6a 00                	push   $0x0
  802322:	6a 00                	push   $0x0
  802324:	6a 00                	push   $0x0
  802326:	6a 2b                	push   $0x2b
  802328:	e8 e7 fa ff ff       	call   801e14 <syscall>
  80232d:	83 c4 18             	add    $0x18,%esp
}
  802330:	c9                   	leave  
  802331:	c3                   	ret    

00802332 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802332:	55                   	push   %ebp
  802333:	89 e5                	mov    %esp,%ebp
  802335:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802338:	83 ec 04             	sub    $0x4,%esp
  80233b:	68 08 39 80 00       	push   $0x803908
  802340:	68 0a 01 00 00       	push   $0x10a
  802345:	68 18 39 80 00       	push   $0x803918
  80234a:	e8 99 e0 ff ff       	call   8003e8 <_panic>

0080234f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80234f:	55                   	push   %ebp
  802350:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802352:	6a 00                	push   $0x0
  802354:	6a 00                	push   $0x0
  802356:	6a 00                	push   $0x0
  802358:	ff 75 0c             	pushl  0xc(%ebp)
  80235b:	ff 75 08             	pushl  0x8(%ebp)
  80235e:	6a 33                	push   $0x33
  802360:	e8 af fa ff ff       	call   801e14 <syscall>
  802365:	83 c4 18             	add    $0x18,%esp
	return;
  802368:	90                   	nop
}
  802369:	c9                   	leave  
  80236a:	c3                   	ret    

0080236b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80236b:	55                   	push   %ebp
  80236c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80236e:	6a 00                	push   $0x0
  802370:	6a 00                	push   $0x0
  802372:	6a 00                	push   $0x0
  802374:	ff 75 0c             	pushl  0xc(%ebp)
  802377:	ff 75 08             	pushl  0x8(%ebp)
  80237a:	6a 34                	push   $0x34
  80237c:	e8 93 fa ff ff       	call   801e14 <syscall>
  802381:	83 c4 18             	add    $0x18,%esp
	return ;
  802384:	90                   	nop
}
  802385:	c9                   	leave  
  802386:	c3                   	ret    

00802387 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802387:	55                   	push   %ebp
  802388:	89 e5                	mov    %esp,%ebp
  80238a:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80238d:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802394:	eb 36                	jmp    8023cc <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802396:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802399:	c1 e0 04             	shl    $0x4,%eax
  80239c:	05 60 40 80 00       	add    $0x804060,%eax
  8023a1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023aa:	c1 e0 04             	shl    $0x4,%eax
  8023ad:	05 64 40 80 00       	add    $0x804064,%eax
  8023b2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023b8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023bb:	c1 e0 04             	shl    $0x4,%eax
  8023be:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023c3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023c9:	ff 45 fc             	incl   -0x4(%ebp)
  8023cc:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8023d0:	7e c4                	jle    802396 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8023d2:	90                   	nop
  8023d3:	c9                   	leave  
  8023d4:	c3                   	ret    

008023d5 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8023d5:	55                   	push   %ebp
  8023d6:	89 e5                	mov    %esp,%ebp
  8023d8:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023db:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8023e2:	eb 24                	jmp    802408 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8023e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023e7:	c1 e0 04             	shl    $0x4,%eax
  8023ea:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023ef:	8b 00                	mov    (%eax),%eax
  8023f1:	83 ec 04             	sub    $0x4,%esp
  8023f4:	50                   	push   %eax
  8023f5:	ff 75 f4             	pushl  -0xc(%ebp)
  8023f8:	68 28 39 80 00       	push   $0x803928
  8023fd:	e8 b4 e2 ff ff       	call   8006b6 <cprintf>
  802402:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802405:	ff 45 f4             	incl   -0xc(%ebp)
  802408:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80240c:	7e d6                	jle    8023e4 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80240e:	90                   	nop
  80240f:	c9                   	leave  
  802410:	c3                   	ret    

00802411 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802411:	55                   	push   %ebp
  802412:	89 e5                	mov    %esp,%ebp
  802414:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802417:	8b 45 08             	mov    0x8(%ebp),%eax
  80241a:	83 e8 0a             	sub    $0xa,%eax
  80241d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802420:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802423:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802426:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802429:	8a 00                	mov    (%eax),%al
  80242b:	0f b6 c0             	movzbl %al,%eax
  80242e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802431:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802434:	ba 01 00 00 00       	mov    $0x1,%edx
  802439:	88 c1                	mov    %al,%cl
  80243b:	d3 e2                	shl    %cl,%edx
  80243d:	89 d0                	mov    %edx,%eax

}
  80243f:	c9                   	leave  
  802440:	c3                   	ret    

00802441 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802441:	55                   	push   %ebp
  802442:	89 e5                	mov    %esp,%ebp
  802444:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802447:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80244b:	75 0a                	jne    802457 <alloc_block+0x16>
  80244d:	b8 00 00 00 00       	mov    $0x0,%eax
  802452:	e9 9e 04 00 00       	jmp    8028f5 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802457:	8b 45 08             	mov    0x8(%ebp),%eax
  80245a:	83 c0 0a             	add    $0xa,%eax
  80245d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802460:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802467:	eb 1e                	jmp    802487 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802469:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80246c:	ba 01 00 00 00       	mov    $0x1,%edx
  802471:	88 c1                	mov    %al,%cl
  802473:	d3 e2                	shl    %cl,%edx
  802475:	89 d0                	mov    %edx,%eax
  802477:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80247a:	72 08                	jb     802484 <alloc_block+0x43>
			level=i;
  80247c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80247f:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802482:	eb 09                	jmp    80248d <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802484:	ff 45 f0             	incl   -0x10(%ebp)
  802487:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80248b:	7e dc                	jle    802469 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80248d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802494:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802497:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80249a:	eb 23                	jmp    8024bf <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80249c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80249f:	c1 e0 04             	shl    $0x4,%eax
  8024a2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024a7:	8b 00                	mov    (%eax),%eax
  8024a9:	85 c0                	test   %eax,%eax
  8024ab:	74 0f                	je     8024bc <alloc_block+0x7b>
			found = 1;
  8024ad:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8024b4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024b7:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8024ba:	eb 09                	jmp    8024c5 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024bc:	ff 45 e4             	incl   -0x1c(%ebp)
  8024bf:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8024c3:	7e d7                	jle    80249c <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8024c5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8024c9:	0f 85 4e 03 00 00    	jne    80281d <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8024cf:	e8 57 f2 ff ff       	call   80172b <create_buddy_space>
  8024d4:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8024d7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8024db:	75 0a                	jne    8024e7 <alloc_block+0xa6>
  8024dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8024e2:	e9 0e 04 00 00       	jmp    8028f5 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8024e7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024ea:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8024ed:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024f0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8024f3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8024f6:	05 00 08 00 00       	add    $0x800,%eax
  8024fb:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  8024fe:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802501:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802504:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802507:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80250b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80250e:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802511:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802514:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802518:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80251b:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80251e:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802522:	75 14                	jne    802538 <alloc_block+0xf7>
  802524:	83 ec 04             	sub    $0x4,%esp
  802527:	68 38 39 80 00       	push   $0x803938
  80252c:	6a 5a                	push   $0x5a
  80252e:	68 5b 39 80 00       	push   $0x80395b
  802533:	e8 b0 de ff ff       	call   8003e8 <_panic>
  802538:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80253e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802541:	89 50 02             	mov    %edx,0x2(%eax)
  802544:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802547:	8b 40 02             	mov    0x2(%eax),%eax
  80254a:	85 c0                	test   %eax,%eax
  80254c:	74 0d                	je     80255b <alloc_block+0x11a>
  80254e:	a1 10 41 80 00       	mov    0x804110,%eax
  802553:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802556:	89 50 06             	mov    %edx,0x6(%eax)
  802559:	eb 08                	jmp    802563 <alloc_block+0x122>
  80255b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80255e:	a3 14 41 80 00       	mov    %eax,0x804114
  802563:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802566:	a3 10 41 80 00       	mov    %eax,0x804110
  80256b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80256e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802575:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80257a:	40                   	inc    %eax
  80257b:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802580:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802584:	75 14                	jne    80259a <alloc_block+0x159>
  802586:	83 ec 04             	sub    $0x4,%esp
  802589:	68 38 39 80 00       	push   $0x803938
  80258e:	6a 5b                	push   $0x5b
  802590:	68 5b 39 80 00       	push   $0x80395b
  802595:	e8 4e de ff ff       	call   8003e8 <_panic>
  80259a:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8025a0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025a3:	89 50 02             	mov    %edx,0x2(%eax)
  8025a6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025a9:	8b 40 02             	mov    0x2(%eax),%eax
  8025ac:	85 c0                	test   %eax,%eax
  8025ae:	74 0d                	je     8025bd <alloc_block+0x17c>
  8025b0:	a1 10 41 80 00       	mov    0x804110,%eax
  8025b5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025b8:	89 50 06             	mov    %edx,0x6(%eax)
  8025bb:	eb 08                	jmp    8025c5 <alloc_block+0x184>
  8025bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025c0:	a3 14 41 80 00       	mov    %eax,0x804114
  8025c5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025c8:	a3 10 41 80 00       	mov    %eax,0x804110
  8025cd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025d0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025d7:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8025dc:	40                   	inc    %eax
  8025dd:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  8025e2:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8025e9:	e9 2f 02 00 00       	jmp    80281d <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8025ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f1:	c1 e0 04             	shl    $0x4,%eax
  8025f4:	05 60 40 80 00       	add    $0x804060,%eax
  8025f9:	8b 00                	mov    (%eax),%eax
  8025fb:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  8025fe:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802602:	75 14                	jne    802618 <alloc_block+0x1d7>
  802604:	83 ec 04             	sub    $0x4,%esp
  802607:	68 73 39 80 00       	push   $0x803973
  80260c:	6a 62                	push   $0x62
  80260e:	68 5b 39 80 00       	push   $0x80395b
  802613:	e8 d0 dd ff ff       	call   8003e8 <_panic>
  802618:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80261b:	8b 40 02             	mov    0x2(%eax),%eax
  80261e:	85 c0                	test   %eax,%eax
  802620:	74 11                	je     802633 <alloc_block+0x1f2>
  802622:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802625:	8b 40 02             	mov    0x2(%eax),%eax
  802628:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80262b:	8b 52 06             	mov    0x6(%edx),%edx
  80262e:	89 50 06             	mov    %edx,0x6(%eax)
  802631:	eb 14                	jmp    802647 <alloc_block+0x206>
  802633:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802636:	8b 40 06             	mov    0x6(%eax),%eax
  802639:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80263c:	c1 e2 04             	shl    $0x4,%edx
  80263f:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802645:	89 02                	mov    %eax,(%edx)
  802647:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80264a:	8b 40 06             	mov    0x6(%eax),%eax
  80264d:	85 c0                	test   %eax,%eax
  80264f:	74 11                	je     802662 <alloc_block+0x221>
  802651:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802654:	8b 40 06             	mov    0x6(%eax),%eax
  802657:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80265a:	8b 52 02             	mov    0x2(%edx),%edx
  80265d:	89 50 02             	mov    %edx,0x2(%eax)
  802660:	eb 14                	jmp    802676 <alloc_block+0x235>
  802662:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802665:	8b 40 02             	mov    0x2(%eax),%eax
  802668:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80266b:	c1 e2 04             	shl    $0x4,%edx
  80266e:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802674:	89 02                	mov    %eax,(%edx)
  802676:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802679:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802680:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802683:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80268a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268d:	c1 e0 04             	shl    $0x4,%eax
  802690:	05 6c 40 80 00       	add    $0x80406c,%eax
  802695:	8b 00                	mov    (%eax),%eax
  802697:	8d 50 ff             	lea    -0x1(%eax),%edx
  80269a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80269d:	c1 e0 04             	shl    $0x4,%eax
  8026a0:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026a5:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8026a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026aa:	48                   	dec    %eax
  8026ab:	ba 01 00 00 00       	mov    $0x1,%edx
  8026b0:	88 c1                	mov    %al,%cl
  8026b2:	d3 e2                	shl    %cl,%edx
  8026b4:	89 d0                	mov    %edx,%eax
  8026b6:	89 c2                	mov    %eax,%edx
  8026b8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026bb:	31 d0                	xor    %edx,%eax
  8026bd:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8026c0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8026c3:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8026c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026c9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026cc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026cf:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8026d1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026d4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8026d8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026db:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8026df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026e2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026e5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026e8:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8026ea:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8026ee:	75 14                	jne    802704 <alloc_block+0x2c3>
  8026f0:	83 ec 04             	sub    $0x4,%esp
  8026f3:	68 38 39 80 00       	push   $0x803938
  8026f8:	6a 69                	push   $0x69
  8026fa:	68 5b 39 80 00       	push   $0x80395b
  8026ff:	e8 e4 dc ff ff       	call   8003e8 <_panic>
  802704:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802707:	48                   	dec    %eax
  802708:	c1 e0 04             	shl    $0x4,%eax
  80270b:	05 60 40 80 00       	add    $0x804060,%eax
  802710:	8b 10                	mov    (%eax),%edx
  802712:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802715:	89 50 02             	mov    %edx,0x2(%eax)
  802718:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80271b:	8b 40 02             	mov    0x2(%eax),%eax
  80271e:	85 c0                	test   %eax,%eax
  802720:	74 16                	je     802738 <alloc_block+0x2f7>
  802722:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802725:	48                   	dec    %eax
  802726:	c1 e0 04             	shl    $0x4,%eax
  802729:	05 60 40 80 00       	add    $0x804060,%eax
  80272e:	8b 00                	mov    (%eax),%eax
  802730:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802733:	89 50 06             	mov    %edx,0x6(%eax)
  802736:	eb 12                	jmp    80274a <alloc_block+0x309>
  802738:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80273b:	48                   	dec    %eax
  80273c:	c1 e0 04             	shl    $0x4,%eax
  80273f:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802745:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802748:	89 02                	mov    %eax,(%edx)
  80274a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80274d:	48                   	dec    %eax
  80274e:	c1 e0 04             	shl    $0x4,%eax
  802751:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802757:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80275a:	89 02                	mov    %eax,(%edx)
  80275c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80275f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802766:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802769:	48                   	dec    %eax
  80276a:	89 c2                	mov    %eax,%edx
  80276c:	c1 e2 04             	shl    $0x4,%edx
  80276f:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802775:	8b 12                	mov    (%edx),%edx
  802777:	42                   	inc    %edx
  802778:	c1 e0 04             	shl    $0x4,%eax
  80277b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802780:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802782:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802786:	75 14                	jne    80279c <alloc_block+0x35b>
  802788:	83 ec 04             	sub    $0x4,%esp
  80278b:	68 38 39 80 00       	push   $0x803938
  802790:	6a 6a                	push   $0x6a
  802792:	68 5b 39 80 00       	push   $0x80395b
  802797:	e8 4c dc ff ff       	call   8003e8 <_panic>
  80279c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80279f:	48                   	dec    %eax
  8027a0:	c1 e0 04             	shl    $0x4,%eax
  8027a3:	05 60 40 80 00       	add    $0x804060,%eax
  8027a8:	8b 10                	mov    (%eax),%edx
  8027aa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027ad:	89 50 02             	mov    %edx,0x2(%eax)
  8027b0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027b3:	8b 40 02             	mov    0x2(%eax),%eax
  8027b6:	85 c0                	test   %eax,%eax
  8027b8:	74 16                	je     8027d0 <alloc_block+0x38f>
  8027ba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027bd:	48                   	dec    %eax
  8027be:	c1 e0 04             	shl    $0x4,%eax
  8027c1:	05 60 40 80 00       	add    $0x804060,%eax
  8027c6:	8b 00                	mov    (%eax),%eax
  8027c8:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8027cb:	89 50 06             	mov    %edx,0x6(%eax)
  8027ce:	eb 12                	jmp    8027e2 <alloc_block+0x3a1>
  8027d0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027d3:	48                   	dec    %eax
  8027d4:	c1 e0 04             	shl    $0x4,%eax
  8027d7:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8027dd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027e0:	89 02                	mov    %eax,(%edx)
  8027e2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027e5:	48                   	dec    %eax
  8027e6:	c1 e0 04             	shl    $0x4,%eax
  8027e9:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8027ef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027f2:	89 02                	mov    %eax,(%edx)
  8027f4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027f7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802801:	48                   	dec    %eax
  802802:	89 c2                	mov    %eax,%edx
  802804:	c1 e2 04             	shl    $0x4,%edx
  802807:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80280d:	8b 12                	mov    (%edx),%edx
  80280f:	42                   	inc    %edx
  802810:	c1 e0 04             	shl    $0x4,%eax
  802813:	05 6c 40 80 00       	add    $0x80406c,%eax
  802818:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80281a:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80281d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802820:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802823:	0f 87 c5 fd ff ff    	ja     8025ee <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802829:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80282c:	c1 e0 04             	shl    $0x4,%eax
  80282f:	05 60 40 80 00       	add    $0x804060,%eax
  802834:	8b 00                	mov    (%eax),%eax
  802836:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802839:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80283d:	75 14                	jne    802853 <alloc_block+0x412>
  80283f:	83 ec 04             	sub    $0x4,%esp
  802842:	68 73 39 80 00       	push   $0x803973
  802847:	6a 6e                	push   $0x6e
  802849:	68 5b 39 80 00       	push   $0x80395b
  80284e:	e8 95 db ff ff       	call   8003e8 <_panic>
  802853:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802856:	8b 40 02             	mov    0x2(%eax),%eax
  802859:	85 c0                	test   %eax,%eax
  80285b:	74 11                	je     80286e <alloc_block+0x42d>
  80285d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802860:	8b 40 02             	mov    0x2(%eax),%eax
  802863:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802866:	8b 52 06             	mov    0x6(%edx),%edx
  802869:	89 50 06             	mov    %edx,0x6(%eax)
  80286c:	eb 14                	jmp    802882 <alloc_block+0x441>
  80286e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802871:	8b 40 06             	mov    0x6(%eax),%eax
  802874:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802877:	c1 e2 04             	shl    $0x4,%edx
  80287a:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802880:	89 02                	mov    %eax,(%edx)
  802882:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802885:	8b 40 06             	mov    0x6(%eax),%eax
  802888:	85 c0                	test   %eax,%eax
  80288a:	74 11                	je     80289d <alloc_block+0x45c>
  80288c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80288f:	8b 40 06             	mov    0x6(%eax),%eax
  802892:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802895:	8b 52 02             	mov    0x2(%edx),%edx
  802898:	89 50 02             	mov    %edx,0x2(%eax)
  80289b:	eb 14                	jmp    8028b1 <alloc_block+0x470>
  80289d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028a0:	8b 40 02             	mov    0x2(%eax),%eax
  8028a3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028a6:	c1 e2 04             	shl    $0x4,%edx
  8028a9:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8028af:	89 02                	mov    %eax,(%edx)
  8028b1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028b4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028bb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028be:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028c8:	c1 e0 04             	shl    $0x4,%eax
  8028cb:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028d0:	8b 00                	mov    (%eax),%eax
  8028d2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028d8:	c1 e0 04             	shl    $0x4,%eax
  8028db:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028e0:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8028e2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028e5:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8028e9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028ec:	83 c0 0a             	add    $0xa,%eax
  8028ef:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8028f2:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8028f5:	c9                   	leave  
  8028f6:	c3                   	ret    

008028f7 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8028f7:	55                   	push   %ebp
  8028f8:	89 e5                	mov    %esp,%ebp
  8028fa:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8028fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802900:	83 e8 0a             	sub    $0xa,%eax
  802903:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802906:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802909:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80290c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80290f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802913:	e9 1a 01 00 00       	jmp    802a32 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802918:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80291b:	83 c0 0a             	add    $0xa,%eax
  80291e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802921:	ff 75 ec             	pushl  -0x14(%ebp)
  802924:	e8 e8 fa ff ff       	call   802411 <get_block_size>
  802929:	83 c4 04             	add    $0x4,%esp
  80292c:	33 45 f4             	xor    -0xc(%ebp),%eax
  80292f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802932:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802935:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802938:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80293b:	8a 40 01             	mov    0x1(%eax),%al
  80293e:	3c 01                	cmp    $0x1,%al
  802940:	0f 85 f9 00 00 00    	jne    802a3f <free_block+0x148>
  802946:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802949:	8a 10                	mov    (%eax),%dl
  80294b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80294e:	8a 00                	mov    (%eax),%al
  802950:	38 c2                	cmp    %al,%dl
  802952:	0f 85 e7 00 00 00    	jne    802a3f <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802958:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80295b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80295e:	73 06                	jae    802966 <free_block+0x6f>
  802960:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802963:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802966:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80296a:	75 17                	jne    802983 <free_block+0x8c>
  80296c:	83 ec 04             	sub    $0x4,%esp
  80296f:	68 73 39 80 00       	push   $0x803973
  802974:	68 83 00 00 00       	push   $0x83
  802979:	68 5b 39 80 00       	push   $0x80395b
  80297e:	e8 65 da ff ff       	call   8003e8 <_panic>
  802983:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802986:	8b 40 02             	mov    0x2(%eax),%eax
  802989:	85 c0                	test   %eax,%eax
  80298b:	74 11                	je     80299e <free_block+0xa7>
  80298d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802990:	8b 40 02             	mov    0x2(%eax),%eax
  802993:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802996:	8b 52 06             	mov    0x6(%edx),%edx
  802999:	89 50 06             	mov    %edx,0x6(%eax)
  80299c:	eb 19                	jmp    8029b7 <free_block+0xc0>
  80299e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a1:	8a 00                	mov    (%eax),%al
  8029a3:	0f b6 d0             	movzbl %al,%edx
  8029a6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a9:	8b 40 06             	mov    0x6(%eax),%eax
  8029ac:	c1 e2 04             	shl    $0x4,%edx
  8029af:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8029b5:	89 02                	mov    %eax,(%edx)
  8029b7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ba:	8b 40 06             	mov    0x6(%eax),%eax
  8029bd:	85 c0                	test   %eax,%eax
  8029bf:	74 11                	je     8029d2 <free_block+0xdb>
  8029c1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c4:	8b 40 06             	mov    0x6(%eax),%eax
  8029c7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029ca:	8b 52 02             	mov    0x2(%edx),%edx
  8029cd:	89 50 02             	mov    %edx,0x2(%eax)
  8029d0:	eb 19                	jmp    8029eb <free_block+0xf4>
  8029d2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029d5:	8a 00                	mov    (%eax),%al
  8029d7:	0f b6 d0             	movzbl %al,%edx
  8029da:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029dd:	8b 40 02             	mov    0x2(%eax),%eax
  8029e0:	c1 e2 04             	shl    $0x4,%edx
  8029e3:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8029e9:	89 02                	mov    %eax,(%edx)
  8029eb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ee:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8029f5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029f8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029ff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a02:	8a 00                	mov    (%eax),%al
  802a04:	0f b6 c0             	movzbl %al,%eax
  802a07:	89 c2                	mov    %eax,%edx
  802a09:	c1 e2 04             	shl    $0x4,%edx
  802a0c:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a12:	8b 12                	mov    (%edx),%edx
  802a14:	4a                   	dec    %edx
  802a15:	c1 e0 04             	shl    $0x4,%eax
  802a18:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a1d:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802a1f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a22:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802a25:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a28:	8a 00                	mov    (%eax),%al
  802a2a:	8d 50 01             	lea    0x1(%eax),%edx
  802a2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a30:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802a32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a35:	8a 00                	mov    (%eax),%al
  802a37:	3c 0b                	cmp    $0xb,%al
  802a39:	0f 86 d9 fe ff ff    	jbe    802918 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802a3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a42:	8a 00                	mov    (%eax),%al
  802a44:	3c 0b                	cmp    $0xb,%al
  802a46:	76 1c                	jbe    802a64 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802a48:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a4b:	83 c0 0a             	add    $0xa,%eax
  802a4e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802a51:	83 ec 0c             	sub    $0xc,%esp
  802a54:	ff 75 e0             	pushl  -0x20(%ebp)
  802a57:	e8 19 ed ff ff       	call   801775 <delete_buddy_space>
  802a5c:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802a5f:	e9 af 00 00 00       	jmp    802b13 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802a64:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a68:	75 17                	jne    802a81 <free_block+0x18a>
  802a6a:	83 ec 04             	sub    $0x4,%esp
  802a6d:	68 38 39 80 00       	push   $0x803938
  802a72:	68 8d 00 00 00       	push   $0x8d
  802a77:	68 5b 39 80 00       	push   $0x80395b
  802a7c:	e8 67 d9 ff ff       	call   8003e8 <_panic>
  802a81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a84:	8a 00                	mov    (%eax),%al
  802a86:	0f b6 c0             	movzbl %al,%eax
  802a89:	c1 e0 04             	shl    $0x4,%eax
  802a8c:	05 60 40 80 00       	add    $0x804060,%eax
  802a91:	8b 10                	mov    (%eax),%edx
  802a93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a96:	89 50 02             	mov    %edx,0x2(%eax)
  802a99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a9c:	8b 40 02             	mov    0x2(%eax),%eax
  802a9f:	85 c0                	test   %eax,%eax
  802aa1:	74 1a                	je     802abd <free_block+0x1c6>
  802aa3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa6:	8a 00                	mov    (%eax),%al
  802aa8:	0f b6 c0             	movzbl %al,%eax
  802aab:	c1 e0 04             	shl    $0x4,%eax
  802aae:	05 60 40 80 00       	add    $0x804060,%eax
  802ab3:	8b 00                	mov    (%eax),%eax
  802ab5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ab8:	89 50 06             	mov    %edx,0x6(%eax)
  802abb:	eb 16                	jmp    802ad3 <free_block+0x1dc>
  802abd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac0:	8a 00                	mov    (%eax),%al
  802ac2:	0f b6 c0             	movzbl %al,%eax
  802ac5:	c1 e0 04             	shl    $0x4,%eax
  802ac8:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802ace:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad1:	89 02                	mov    %eax,(%edx)
  802ad3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad6:	8a 00                	mov    (%eax),%al
  802ad8:	0f b6 c0             	movzbl %al,%eax
  802adb:	c1 e0 04             	shl    $0x4,%eax
  802ade:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802ae4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae7:	89 02                	mov    %eax,(%edx)
  802ae9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aec:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802af3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af6:	8a 00                	mov    (%eax),%al
  802af8:	0f b6 c0             	movzbl %al,%eax
  802afb:	89 c2                	mov    %eax,%edx
  802afd:	c1 e2 04             	shl    $0x4,%edx
  802b00:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b06:	8b 12                	mov    (%edx),%edx
  802b08:	42                   	inc    %edx
  802b09:	c1 e0 04             	shl    $0x4,%eax
  802b0c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b11:	89 10                	mov    %edx,(%eax)
}
  802b13:	90                   	nop
  802b14:	c9                   	leave  
  802b15:	c3                   	ret    

00802b16 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802b16:	55                   	push   %ebp
  802b17:	89 e5                	mov    %esp,%ebp
  802b19:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802b1c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b20:	75 13                	jne    802b35 <realloc_block+0x1f>
  802b22:	83 ec 0c             	sub    $0xc,%esp
  802b25:	ff 75 0c             	pushl  0xc(%ebp)
  802b28:	e8 14 f9 ff ff       	call   802441 <alloc_block>
  802b2d:	83 c4 10             	add    $0x10,%esp
  802b30:	e9 a7 03 00 00       	jmp    802edc <realloc_block+0x3c6>
	if(newSize==0){
  802b35:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802b39:	75 18                	jne    802b53 <realloc_block+0x3d>
		free_block(va);
  802b3b:	83 ec 0c             	sub    $0xc,%esp
  802b3e:	ff 75 08             	pushl  0x8(%ebp)
  802b41:	e8 b1 fd ff ff       	call   8028f7 <free_block>
  802b46:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802b49:	b8 00 00 00 00       	mov    $0x0,%eax
  802b4e:	e9 89 03 00 00       	jmp    802edc <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802b53:	8b 45 08             	mov    0x8(%ebp),%eax
  802b56:	83 e8 0a             	sub    $0xa,%eax
  802b59:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802b5c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b5f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802b62:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b65:	83 c0 0a             	add    $0xa,%eax
  802b68:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802b6b:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802b72:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b79:	eb 1e                	jmp    802b99 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802b7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b7e:	ba 01 00 00 00       	mov    $0x1,%edx
  802b83:	88 c1                	mov    %al,%cl
  802b85:	d3 e2                	shl    %cl,%edx
  802b87:	89 d0                	mov    %edx,%eax
  802b89:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802b8c:	72 08                	jb     802b96 <realloc_block+0x80>
			needed_level=i;
  802b8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b91:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802b94:	eb 09                	jmp    802b9f <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802b96:	ff 45 f0             	incl   -0x10(%ebp)
  802b99:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b9d:	7e dc                	jle    802b7b <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802b9f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802ba3:	75 0a                	jne    802baf <realloc_block+0x99>
  802ba5:	b8 00 00 00 00       	mov    $0x0,%eax
  802baa:	e9 2d 03 00 00       	jmp    802edc <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802baf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bb2:	8a 00                	mov    (%eax),%al
  802bb4:	0f b6 c0             	movzbl %al,%eax
  802bb7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bba:	0f 8c 0b 01 00 00    	jl     802ccb <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802bc0:	e9 ed 00 00 00       	jmp    802cb2 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802bc5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bc8:	8a 00                	mov    (%eax),%al
  802bca:	0f b6 c0             	movzbl %al,%eax
  802bcd:	48                   	dec    %eax
  802bce:	ba 01 00 00 00       	mov    $0x1,%edx
  802bd3:	88 c1                	mov    %al,%cl
  802bd5:	d3 e2                	shl    %cl,%edx
  802bd7:	89 d0                	mov    %edx,%eax
  802bd9:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802bdc:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802bdf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802be2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802be5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802be8:	8a 00                	mov    (%eax),%al
  802bea:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bf0:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802bf2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bf5:	8a 10                	mov    (%eax),%dl
  802bf7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bfa:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802bfc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bff:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802c03:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c07:	75 17                	jne    802c20 <realloc_block+0x10a>
  802c09:	83 ec 04             	sub    $0x4,%esp
  802c0c:	68 38 39 80 00       	push   $0x803938
  802c11:	68 b4 00 00 00       	push   $0xb4
  802c16:	68 5b 39 80 00       	push   $0x80395b
  802c1b:	e8 c8 d7 ff ff       	call   8003e8 <_panic>
  802c20:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c23:	8a 00                	mov    (%eax),%al
  802c25:	0f b6 c0             	movzbl %al,%eax
  802c28:	c1 e0 04             	shl    $0x4,%eax
  802c2b:	05 60 40 80 00       	add    $0x804060,%eax
  802c30:	8b 10                	mov    (%eax),%edx
  802c32:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c35:	89 50 02             	mov    %edx,0x2(%eax)
  802c38:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c3b:	8b 40 02             	mov    0x2(%eax),%eax
  802c3e:	85 c0                	test   %eax,%eax
  802c40:	74 1a                	je     802c5c <realloc_block+0x146>
  802c42:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c45:	8a 00                	mov    (%eax),%al
  802c47:	0f b6 c0             	movzbl %al,%eax
  802c4a:	c1 e0 04             	shl    $0x4,%eax
  802c4d:	05 60 40 80 00       	add    $0x804060,%eax
  802c52:	8b 00                	mov    (%eax),%eax
  802c54:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c57:	89 50 06             	mov    %edx,0x6(%eax)
  802c5a:	eb 16                	jmp    802c72 <realloc_block+0x15c>
  802c5c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c5f:	8a 00                	mov    (%eax),%al
  802c61:	0f b6 c0             	movzbl %al,%eax
  802c64:	c1 e0 04             	shl    $0x4,%eax
  802c67:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802c6d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c70:	89 02                	mov    %eax,(%edx)
  802c72:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c75:	8a 00                	mov    (%eax),%al
  802c77:	0f b6 c0             	movzbl %al,%eax
  802c7a:	c1 e0 04             	shl    $0x4,%eax
  802c7d:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802c83:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c86:	89 02                	mov    %eax,(%edx)
  802c88:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c8b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c92:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c95:	8a 00                	mov    (%eax),%al
  802c97:	0f b6 c0             	movzbl %al,%eax
  802c9a:	89 c2                	mov    %eax,%edx
  802c9c:	c1 e2 04             	shl    $0x4,%edx
  802c9f:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802ca5:	8b 12                	mov    (%edx),%edx
  802ca7:	42                   	inc    %edx
  802ca8:	c1 e0 04             	shl    $0x4,%eax
  802cab:	05 6c 40 80 00       	add    $0x80406c,%eax
  802cb0:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802cb2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cb5:	8a 00                	mov    (%eax),%al
  802cb7:	0f b6 c0             	movzbl %al,%eax
  802cba:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802cbd:	0f 8f 02 ff ff ff    	jg     802bc5 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  802cc6:	e9 11 02 00 00       	jmp    802edc <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802ccb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cce:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802cd1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cd4:	8a 00                	mov    (%eax),%al
  802cd6:	0f b6 c0             	movzbl %al,%eax
  802cd9:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802cdc:	eb 42                	jmp    802d20 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802cde:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ce1:	ba 01 00 00 00       	mov    $0x1,%edx
  802ce6:	88 c1                	mov    %al,%cl
  802ce8:	d3 e2                	shl    %cl,%edx
  802cea:	89 d0                	mov    %edx,%eax
  802cec:	33 45 ec             	xor    -0x14(%ebp),%eax
  802cef:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802cf2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802cf5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802cf8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802cfb:	8a 40 01             	mov    0x1(%eax),%al
  802cfe:	3c 01                	cmp    $0x1,%al
  802d00:	75 26                	jne    802d28 <realloc_block+0x212>
  802d02:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d05:	8a 00                	mov    (%eax),%al
  802d07:	0f b6 c0             	movzbl %al,%eax
  802d0a:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802d0d:	75 19                	jne    802d28 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802d0f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d12:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d15:	73 06                	jae    802d1d <realloc_block+0x207>
  802d17:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d1a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d1d:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802d20:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d23:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d26:	7c b6                	jl     802cde <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802d28:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d2b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d2e:	0f 85 56 01 00 00    	jne    802e8a <realloc_block+0x374>
		check_address=address;
  802d34:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d37:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802d3a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d3d:	8a 00                	mov    (%eax),%al
  802d3f:	0f b6 c0             	movzbl %al,%eax
  802d42:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802d45:	e9 e4 00 00 00       	jmp    802e2e <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d4a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d4d:	ba 01 00 00 00       	mov    $0x1,%edx
  802d52:	88 c1                	mov    %al,%cl
  802d54:	d3 e2                	shl    %cl,%edx
  802d56:	89 d0                	mov    %edx,%eax
  802d58:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d5b:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d5e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d61:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d64:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802d68:	75 17                	jne    802d81 <realloc_block+0x26b>
  802d6a:	83 ec 04             	sub    $0x4,%esp
  802d6d:	68 73 39 80 00       	push   $0x803973
  802d72:	68 ca 00 00 00       	push   $0xca
  802d77:	68 5b 39 80 00       	push   $0x80395b
  802d7c:	e8 67 d6 ff ff       	call   8003e8 <_panic>
  802d81:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d84:	8b 40 02             	mov    0x2(%eax),%eax
  802d87:	85 c0                	test   %eax,%eax
  802d89:	74 11                	je     802d9c <realloc_block+0x286>
  802d8b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d8e:	8b 40 02             	mov    0x2(%eax),%eax
  802d91:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d94:	8b 52 06             	mov    0x6(%edx),%edx
  802d97:	89 50 06             	mov    %edx,0x6(%eax)
  802d9a:	eb 19                	jmp    802db5 <realloc_block+0x29f>
  802d9c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d9f:	8a 00                	mov    (%eax),%al
  802da1:	0f b6 d0             	movzbl %al,%edx
  802da4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802da7:	8b 40 06             	mov    0x6(%eax),%eax
  802daa:	c1 e2 04             	shl    $0x4,%edx
  802dad:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802db3:	89 02                	mov    %eax,(%edx)
  802db5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802db8:	8b 40 06             	mov    0x6(%eax),%eax
  802dbb:	85 c0                	test   %eax,%eax
  802dbd:	74 11                	je     802dd0 <realloc_block+0x2ba>
  802dbf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dc2:	8b 40 06             	mov    0x6(%eax),%eax
  802dc5:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802dc8:	8b 52 02             	mov    0x2(%edx),%edx
  802dcb:	89 50 02             	mov    %edx,0x2(%eax)
  802dce:	eb 19                	jmp    802de9 <realloc_block+0x2d3>
  802dd0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dd3:	8a 00                	mov    (%eax),%al
  802dd5:	0f b6 d0             	movzbl %al,%edx
  802dd8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ddb:	8b 40 02             	mov    0x2(%eax),%eax
  802dde:	c1 e2 04             	shl    $0x4,%edx
  802de1:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802de7:	89 02                	mov    %eax,(%edx)
  802de9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dec:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802df3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802df6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dfd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e00:	8a 00                	mov    (%eax),%al
  802e02:	0f b6 c0             	movzbl %al,%eax
  802e05:	89 c2                	mov    %eax,%edx
  802e07:	c1 e2 04             	shl    $0x4,%edx
  802e0a:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802e10:	8b 12                	mov    (%edx),%edx
  802e12:	4a                   	dec    %edx
  802e13:	c1 e0 04             	shl    $0x4,%eax
  802e16:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e1b:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802e1d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e20:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e23:	73 06                	jae    802e2b <realloc_block+0x315>
  802e25:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e28:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802e2b:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802e2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e31:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e34:	0f 8c 10 ff ff ff    	jl     802d4a <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802e3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e3d:	83 c0 0a             	add    $0xa,%eax
  802e40:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e43:	8b 45 08             	mov    0x8(%ebp),%eax
  802e46:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802e49:	74 23                	je     802e6e <realloc_block+0x358>
  802e4b:	83 ec 0c             	sub    $0xc,%esp
  802e4e:	ff 75 08             	pushl  0x8(%ebp)
  802e51:	e8 bb f5 ff ff       	call   802411 <get_block_size>
  802e56:	83 c4 10             	add    $0x10,%esp
  802e59:	83 e8 0a             	sub    $0xa,%eax
  802e5c:	83 ec 04             	sub    $0x4,%esp
  802e5f:	50                   	push   %eax
  802e60:	ff 75 08             	pushl  0x8(%ebp)
  802e63:	ff 75 c0             	pushl  -0x40(%ebp)
  802e66:	e8 2d e2 ff ff       	call   801098 <memmove>
  802e6b:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802e6e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e71:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802e74:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e77:	88 c2                	mov    %al,%dl
  802e79:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e7c:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802e7e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e81:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802e85:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e88:	eb 52                	jmp    802edc <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802e8a:	83 ec 0c             	sub    $0xc,%esp
  802e8d:	ff 75 0c             	pushl  0xc(%ebp)
  802e90:	e8 ac f5 ff ff       	call   802441 <alloc_block>
  802e95:	83 c4 10             	add    $0x10,%esp
  802e98:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802e9b:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802e9f:	74 36                	je     802ed7 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802ea1:	83 ec 0c             	sub    $0xc,%esp
  802ea4:	ff 75 08             	pushl  0x8(%ebp)
  802ea7:	e8 65 f5 ff ff       	call   802411 <get_block_size>
  802eac:	83 c4 10             	add    $0x10,%esp
  802eaf:	83 e8 0a             	sub    $0xa,%eax
  802eb2:	83 ec 04             	sub    $0x4,%esp
  802eb5:	50                   	push   %eax
  802eb6:	ff 75 08             	pushl  0x8(%ebp)
  802eb9:	ff 75 b8             	pushl  -0x48(%ebp)
  802ebc:	e8 5f e1 ff ff       	call   801020 <memcpy>
  802ec1:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802ec4:	83 ec 0c             	sub    $0xc,%esp
  802ec7:	ff 75 08             	pushl  0x8(%ebp)
  802eca:	e8 28 fa ff ff       	call   8028f7 <free_block>
  802ecf:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802ed2:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802ed5:	eb 05                	jmp    802edc <realloc_block+0x3c6>
	}
	return NULL;
  802ed7:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802edc:	c9                   	leave  
  802edd:	c3                   	ret    
  802ede:	66 90                	xchg   %ax,%ax

00802ee0 <__udivdi3>:
  802ee0:	55                   	push   %ebp
  802ee1:	57                   	push   %edi
  802ee2:	56                   	push   %esi
  802ee3:	53                   	push   %ebx
  802ee4:	83 ec 1c             	sub    $0x1c,%esp
  802ee7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802eeb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802eef:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802ef3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802ef7:	89 ca                	mov    %ecx,%edx
  802ef9:	89 f8                	mov    %edi,%eax
  802efb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802eff:	85 f6                	test   %esi,%esi
  802f01:	75 2d                	jne    802f30 <__udivdi3+0x50>
  802f03:	39 cf                	cmp    %ecx,%edi
  802f05:	77 65                	ja     802f6c <__udivdi3+0x8c>
  802f07:	89 fd                	mov    %edi,%ebp
  802f09:	85 ff                	test   %edi,%edi
  802f0b:	75 0b                	jne    802f18 <__udivdi3+0x38>
  802f0d:	b8 01 00 00 00       	mov    $0x1,%eax
  802f12:	31 d2                	xor    %edx,%edx
  802f14:	f7 f7                	div    %edi
  802f16:	89 c5                	mov    %eax,%ebp
  802f18:	31 d2                	xor    %edx,%edx
  802f1a:	89 c8                	mov    %ecx,%eax
  802f1c:	f7 f5                	div    %ebp
  802f1e:	89 c1                	mov    %eax,%ecx
  802f20:	89 d8                	mov    %ebx,%eax
  802f22:	f7 f5                	div    %ebp
  802f24:	89 cf                	mov    %ecx,%edi
  802f26:	89 fa                	mov    %edi,%edx
  802f28:	83 c4 1c             	add    $0x1c,%esp
  802f2b:	5b                   	pop    %ebx
  802f2c:	5e                   	pop    %esi
  802f2d:	5f                   	pop    %edi
  802f2e:	5d                   	pop    %ebp
  802f2f:	c3                   	ret    
  802f30:	39 ce                	cmp    %ecx,%esi
  802f32:	77 28                	ja     802f5c <__udivdi3+0x7c>
  802f34:	0f bd fe             	bsr    %esi,%edi
  802f37:	83 f7 1f             	xor    $0x1f,%edi
  802f3a:	75 40                	jne    802f7c <__udivdi3+0x9c>
  802f3c:	39 ce                	cmp    %ecx,%esi
  802f3e:	72 0a                	jb     802f4a <__udivdi3+0x6a>
  802f40:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802f44:	0f 87 9e 00 00 00    	ja     802fe8 <__udivdi3+0x108>
  802f4a:	b8 01 00 00 00       	mov    $0x1,%eax
  802f4f:	89 fa                	mov    %edi,%edx
  802f51:	83 c4 1c             	add    $0x1c,%esp
  802f54:	5b                   	pop    %ebx
  802f55:	5e                   	pop    %esi
  802f56:	5f                   	pop    %edi
  802f57:	5d                   	pop    %ebp
  802f58:	c3                   	ret    
  802f59:	8d 76 00             	lea    0x0(%esi),%esi
  802f5c:	31 ff                	xor    %edi,%edi
  802f5e:	31 c0                	xor    %eax,%eax
  802f60:	89 fa                	mov    %edi,%edx
  802f62:	83 c4 1c             	add    $0x1c,%esp
  802f65:	5b                   	pop    %ebx
  802f66:	5e                   	pop    %esi
  802f67:	5f                   	pop    %edi
  802f68:	5d                   	pop    %ebp
  802f69:	c3                   	ret    
  802f6a:	66 90                	xchg   %ax,%ax
  802f6c:	89 d8                	mov    %ebx,%eax
  802f6e:	f7 f7                	div    %edi
  802f70:	31 ff                	xor    %edi,%edi
  802f72:	89 fa                	mov    %edi,%edx
  802f74:	83 c4 1c             	add    $0x1c,%esp
  802f77:	5b                   	pop    %ebx
  802f78:	5e                   	pop    %esi
  802f79:	5f                   	pop    %edi
  802f7a:	5d                   	pop    %ebp
  802f7b:	c3                   	ret    
  802f7c:	bd 20 00 00 00       	mov    $0x20,%ebp
  802f81:	89 eb                	mov    %ebp,%ebx
  802f83:	29 fb                	sub    %edi,%ebx
  802f85:	89 f9                	mov    %edi,%ecx
  802f87:	d3 e6                	shl    %cl,%esi
  802f89:	89 c5                	mov    %eax,%ebp
  802f8b:	88 d9                	mov    %bl,%cl
  802f8d:	d3 ed                	shr    %cl,%ebp
  802f8f:	89 e9                	mov    %ebp,%ecx
  802f91:	09 f1                	or     %esi,%ecx
  802f93:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802f97:	89 f9                	mov    %edi,%ecx
  802f99:	d3 e0                	shl    %cl,%eax
  802f9b:	89 c5                	mov    %eax,%ebp
  802f9d:	89 d6                	mov    %edx,%esi
  802f9f:	88 d9                	mov    %bl,%cl
  802fa1:	d3 ee                	shr    %cl,%esi
  802fa3:	89 f9                	mov    %edi,%ecx
  802fa5:	d3 e2                	shl    %cl,%edx
  802fa7:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fab:	88 d9                	mov    %bl,%cl
  802fad:	d3 e8                	shr    %cl,%eax
  802faf:	09 c2                	or     %eax,%edx
  802fb1:	89 d0                	mov    %edx,%eax
  802fb3:	89 f2                	mov    %esi,%edx
  802fb5:	f7 74 24 0c          	divl   0xc(%esp)
  802fb9:	89 d6                	mov    %edx,%esi
  802fbb:	89 c3                	mov    %eax,%ebx
  802fbd:	f7 e5                	mul    %ebp
  802fbf:	39 d6                	cmp    %edx,%esi
  802fc1:	72 19                	jb     802fdc <__udivdi3+0xfc>
  802fc3:	74 0b                	je     802fd0 <__udivdi3+0xf0>
  802fc5:	89 d8                	mov    %ebx,%eax
  802fc7:	31 ff                	xor    %edi,%edi
  802fc9:	e9 58 ff ff ff       	jmp    802f26 <__udivdi3+0x46>
  802fce:	66 90                	xchg   %ax,%ax
  802fd0:	8b 54 24 08          	mov    0x8(%esp),%edx
  802fd4:	89 f9                	mov    %edi,%ecx
  802fd6:	d3 e2                	shl    %cl,%edx
  802fd8:	39 c2                	cmp    %eax,%edx
  802fda:	73 e9                	jae    802fc5 <__udivdi3+0xe5>
  802fdc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802fdf:	31 ff                	xor    %edi,%edi
  802fe1:	e9 40 ff ff ff       	jmp    802f26 <__udivdi3+0x46>
  802fe6:	66 90                	xchg   %ax,%ax
  802fe8:	31 c0                	xor    %eax,%eax
  802fea:	e9 37 ff ff ff       	jmp    802f26 <__udivdi3+0x46>
  802fef:	90                   	nop

00802ff0 <__umoddi3>:
  802ff0:	55                   	push   %ebp
  802ff1:	57                   	push   %edi
  802ff2:	56                   	push   %esi
  802ff3:	53                   	push   %ebx
  802ff4:	83 ec 1c             	sub    $0x1c,%esp
  802ff7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802ffb:	8b 74 24 34          	mov    0x34(%esp),%esi
  802fff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803003:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803007:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80300b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80300f:	89 f3                	mov    %esi,%ebx
  803011:	89 fa                	mov    %edi,%edx
  803013:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803017:	89 34 24             	mov    %esi,(%esp)
  80301a:	85 c0                	test   %eax,%eax
  80301c:	75 1a                	jne    803038 <__umoddi3+0x48>
  80301e:	39 f7                	cmp    %esi,%edi
  803020:	0f 86 a2 00 00 00    	jbe    8030c8 <__umoddi3+0xd8>
  803026:	89 c8                	mov    %ecx,%eax
  803028:	89 f2                	mov    %esi,%edx
  80302a:	f7 f7                	div    %edi
  80302c:	89 d0                	mov    %edx,%eax
  80302e:	31 d2                	xor    %edx,%edx
  803030:	83 c4 1c             	add    $0x1c,%esp
  803033:	5b                   	pop    %ebx
  803034:	5e                   	pop    %esi
  803035:	5f                   	pop    %edi
  803036:	5d                   	pop    %ebp
  803037:	c3                   	ret    
  803038:	39 f0                	cmp    %esi,%eax
  80303a:	0f 87 ac 00 00 00    	ja     8030ec <__umoddi3+0xfc>
  803040:	0f bd e8             	bsr    %eax,%ebp
  803043:	83 f5 1f             	xor    $0x1f,%ebp
  803046:	0f 84 ac 00 00 00    	je     8030f8 <__umoddi3+0x108>
  80304c:	bf 20 00 00 00       	mov    $0x20,%edi
  803051:	29 ef                	sub    %ebp,%edi
  803053:	89 fe                	mov    %edi,%esi
  803055:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803059:	89 e9                	mov    %ebp,%ecx
  80305b:	d3 e0                	shl    %cl,%eax
  80305d:	89 d7                	mov    %edx,%edi
  80305f:	89 f1                	mov    %esi,%ecx
  803061:	d3 ef                	shr    %cl,%edi
  803063:	09 c7                	or     %eax,%edi
  803065:	89 e9                	mov    %ebp,%ecx
  803067:	d3 e2                	shl    %cl,%edx
  803069:	89 14 24             	mov    %edx,(%esp)
  80306c:	89 d8                	mov    %ebx,%eax
  80306e:	d3 e0                	shl    %cl,%eax
  803070:	89 c2                	mov    %eax,%edx
  803072:	8b 44 24 08          	mov    0x8(%esp),%eax
  803076:	d3 e0                	shl    %cl,%eax
  803078:	89 44 24 04          	mov    %eax,0x4(%esp)
  80307c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803080:	89 f1                	mov    %esi,%ecx
  803082:	d3 e8                	shr    %cl,%eax
  803084:	09 d0                	or     %edx,%eax
  803086:	d3 eb                	shr    %cl,%ebx
  803088:	89 da                	mov    %ebx,%edx
  80308a:	f7 f7                	div    %edi
  80308c:	89 d3                	mov    %edx,%ebx
  80308e:	f7 24 24             	mull   (%esp)
  803091:	89 c6                	mov    %eax,%esi
  803093:	89 d1                	mov    %edx,%ecx
  803095:	39 d3                	cmp    %edx,%ebx
  803097:	0f 82 87 00 00 00    	jb     803124 <__umoddi3+0x134>
  80309d:	0f 84 91 00 00 00    	je     803134 <__umoddi3+0x144>
  8030a3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8030a7:	29 f2                	sub    %esi,%edx
  8030a9:	19 cb                	sbb    %ecx,%ebx
  8030ab:	89 d8                	mov    %ebx,%eax
  8030ad:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8030b1:	d3 e0                	shl    %cl,%eax
  8030b3:	89 e9                	mov    %ebp,%ecx
  8030b5:	d3 ea                	shr    %cl,%edx
  8030b7:	09 d0                	or     %edx,%eax
  8030b9:	89 e9                	mov    %ebp,%ecx
  8030bb:	d3 eb                	shr    %cl,%ebx
  8030bd:	89 da                	mov    %ebx,%edx
  8030bf:	83 c4 1c             	add    $0x1c,%esp
  8030c2:	5b                   	pop    %ebx
  8030c3:	5e                   	pop    %esi
  8030c4:	5f                   	pop    %edi
  8030c5:	5d                   	pop    %ebp
  8030c6:	c3                   	ret    
  8030c7:	90                   	nop
  8030c8:	89 fd                	mov    %edi,%ebp
  8030ca:	85 ff                	test   %edi,%edi
  8030cc:	75 0b                	jne    8030d9 <__umoddi3+0xe9>
  8030ce:	b8 01 00 00 00       	mov    $0x1,%eax
  8030d3:	31 d2                	xor    %edx,%edx
  8030d5:	f7 f7                	div    %edi
  8030d7:	89 c5                	mov    %eax,%ebp
  8030d9:	89 f0                	mov    %esi,%eax
  8030db:	31 d2                	xor    %edx,%edx
  8030dd:	f7 f5                	div    %ebp
  8030df:	89 c8                	mov    %ecx,%eax
  8030e1:	f7 f5                	div    %ebp
  8030e3:	89 d0                	mov    %edx,%eax
  8030e5:	e9 44 ff ff ff       	jmp    80302e <__umoddi3+0x3e>
  8030ea:	66 90                	xchg   %ax,%ax
  8030ec:	89 c8                	mov    %ecx,%eax
  8030ee:	89 f2                	mov    %esi,%edx
  8030f0:	83 c4 1c             	add    $0x1c,%esp
  8030f3:	5b                   	pop    %ebx
  8030f4:	5e                   	pop    %esi
  8030f5:	5f                   	pop    %edi
  8030f6:	5d                   	pop    %ebp
  8030f7:	c3                   	ret    
  8030f8:	3b 04 24             	cmp    (%esp),%eax
  8030fb:	72 06                	jb     803103 <__umoddi3+0x113>
  8030fd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803101:	77 0f                	ja     803112 <__umoddi3+0x122>
  803103:	89 f2                	mov    %esi,%edx
  803105:	29 f9                	sub    %edi,%ecx
  803107:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80310b:	89 14 24             	mov    %edx,(%esp)
  80310e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803112:	8b 44 24 04          	mov    0x4(%esp),%eax
  803116:	8b 14 24             	mov    (%esp),%edx
  803119:	83 c4 1c             	add    $0x1c,%esp
  80311c:	5b                   	pop    %ebx
  80311d:	5e                   	pop    %esi
  80311e:	5f                   	pop    %edi
  80311f:	5d                   	pop    %ebp
  803120:	c3                   	ret    
  803121:	8d 76 00             	lea    0x0(%esi),%esi
  803124:	2b 04 24             	sub    (%esp),%eax
  803127:	19 fa                	sbb    %edi,%edx
  803129:	89 d1                	mov    %edx,%ecx
  80312b:	89 c6                	mov    %eax,%esi
  80312d:	e9 71 ff ff ff       	jmp    8030a3 <__umoddi3+0xb3>
  803132:	66 90                	xchg   %ax,%ax
  803134:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803138:	72 ea                	jb     803124 <__umoddi3+0x134>
  80313a:	89 d9                	mov    %ebx,%ecx
  80313c:	e9 62 ff ff ff       	jmp    8030a3 <__umoddi3+0xb3>
