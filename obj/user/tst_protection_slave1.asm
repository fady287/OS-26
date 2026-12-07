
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
  8000c6:	e8 52 1b 00 00       	call   801c1d <smalloc>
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
  800163:	e8 ac 20 00 00       	call   802214 <inctst>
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
  800177:	e8 90 1f 00 00       	call   80210c <sys_getenvindex>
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
  800220:	e8 e7 20 00 00       	call   80230c <sys_utilities>
  800225:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800228:	e8 67 1c 00 00       	call   801e94 <sys_lock_cons>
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
  800244:	e8 e1 20 00 00       	call   80232a <sys_get_optimal_num_faults>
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
  80027f:	e8 88 20 00 00       	call   80230c <sys_utilities>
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
  8003b1:	e8 f8 1a 00 00       	call   801eae <sys_unlock_cons>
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
  8003cf:	e8 04 1d 00 00       	call   8020d8 <sys_destroy_env>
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
  8003e0:	e8 59 1d 00 00       	call   80213e <sys_exit_env>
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
  800621:	e8 2a 18 00 00       	call   801e50 <sys_cputs>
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
  80069f:	e8 ac 17 00 00       	call   801e50 <sys_cputs>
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
  80072e:	e8 61 17 00 00       	call   801e94 <sys_lock_cons>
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
  80074e:	e8 5b 17 00 00       	call   801eae <sys_unlock_cons>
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
  800798:	e8 53 27 00 00       	call   802ef0 <__udivdi3>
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
  8007e8:	e8 13 28 00 00       	call   803000 <__umoddi3>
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
  8015aa:	e8 e9 0d 00 00       	call   802398 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015af:	e8 93 0c 00 00       	call   802247 <sys_get_uheap_strategy>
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
  801739:	e8 7b 00 00 00       	call   8017b9 <malloc>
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  80177b:	8b 45 08             	mov    0x8(%ebp),%eax
  80177e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801781:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801784:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801789:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  80178c:	ff 75 08             	pushl  0x8(%ebp)
  80178f:	e8 46 fe ff ff       	call   8015da <ugetindex>
  801794:	83 c4 04             	add    $0x4,%esp
  801797:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  80179a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80179d:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
  8017a4:	00 00 00 00 
	free(va);
  8017a8:	83 ec 0c             	sub    $0xc,%esp
  8017ab:	ff 75 08             	pushl  0x8(%ebp)
  8017ae:	e8 50 02 00 00       	call   801a03 <free>
  8017b3:	83 c4 10             	add    $0x10,%esp
}
  8017b6:	90                   	nop
  8017b7:	c9                   	leave  
  8017b8:	c3                   	ret    

008017b9 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017b9:	55                   	push   %ebp
  8017ba:	89 e5                	mov    %esp,%ebp
  8017bc:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017bf:	e8 d7 fd ff ff       	call   80159b <uheap_init>
	if (size == 0) return NULL ;
  8017c4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017c8:	75 0a                	jne    8017d4 <malloc+0x1b>
  8017ca:	b8 00 00 00 00       	mov    $0x0,%eax
  8017cf:	e9 2d 02 00 00       	jmp    801a01 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d7:	83 c0 0a             	add    $0xa,%eax
  8017da:	3d 00 08 00 00       	cmp    $0x800,%eax
  8017df:	77 13                	ja     8017f4 <malloc+0x3b>
  8017e1:	83 ec 0c             	sub    $0xc,%esp
  8017e4:	ff 75 08             	pushl  0x8(%ebp)
  8017e7:	e8 66 0c 00 00       	call   802452 <alloc_block>
  8017ec:	83 c4 10             	add    $0x10,%esp
  8017ef:	e9 0d 02 00 00       	jmp    801a01 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8017f4:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8017fb:	8b 55 08             	mov    0x8(%ebp),%edx
  8017fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801801:	01 d0                	add    %edx,%eax
  801803:	48                   	dec    %eax
  801804:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801807:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80180a:	ba 00 00 00 00       	mov    $0x0,%edx
  80180f:	f7 75 ec             	divl   -0x14(%ebp)
  801812:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801815:	29 d0                	sub    %edx,%eax
  801817:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80181a:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801821:	76 0a                	jbe    80182d <malloc+0x74>
  801823:	b8 00 00 00 00       	mov    $0x0,%eax
  801828:	e9 d4 01 00 00       	jmp    801a01 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80182d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801834:	a1 08 40 80 00       	mov    0x804008,%eax
  801839:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80183c:	eb 4b                	jmp    801889 <malloc+0xd0>
	{
		if(usz[cur] == size){
  80183e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801841:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801848:	3b 45 08             	cmp    0x8(%ebp),%eax
  80184b:	75 08                	jne    801855 <malloc+0x9c>
			mx = cur;
  80184d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801850:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801853:	eb 3d                	jmp    801892 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801855:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80185c:	74 18                	je     801876 <malloc+0xbd>
  80185e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801861:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801868:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801872:	39 c2                	cmp    %eax,%edx
  801874:	73 06                	jae    80187c <malloc+0xc3>
  801876:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801879:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80187c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80187f:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801886:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801889:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801890:	75 ac                	jne    80183e <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801892:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801899:	0f 84 a3 00 00 00    	je     801942 <malloc+0x189>
  80189f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018a2:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018a9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018ac:	0f 86 90 00 00 00    	jbe    801942 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8018b2:	83 ec 0c             	sub    $0xc,%esp
  8018b5:	ff 75 f0             	pushl  -0x10(%ebp)
  8018b8:	e8 3c fd ff ff       	call   8015f9 <ugetaddr>
  8018bd:	83 c4 10             	add    $0x10,%esp
  8018c0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018cd:	2b 45 08             	sub    0x8(%ebp),%eax
  8018d0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d6:	c1 e8 0c             	shr    $0xc,%eax
  8018d9:	89 c2                	mov    %eax,%edx
  8018db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018de:	01 d0                	add    %edx,%eax
  8018e0:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018e6:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8018ed:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8018f0:	83 ec 0c             	sub    $0xc,%esp
  8018f3:	ff 75 f0             	pushl  -0x10(%ebp)
  8018f6:	e8 0e fd ff ff       	call   801609 <uremgap>
  8018fb:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801901:	8b 55 08             	mov    0x8(%ebp),%edx
  801904:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  80190b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80190e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801911:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uaddgap(prv, newadd);
  801918:	83 ec 08             	sub    $0x8,%esp
  80191b:	ff 75 dc             	pushl  -0x24(%ebp)
  80191e:	ff 75 d8             	pushl  -0x28(%ebp)
  801921:	e8 7f fd ff ff       	call   8016a5 <uaddgap>
  801926:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801929:	83 ec 08             	sub    $0x8,%esp
  80192c:	ff 75 08             	pushl  0x8(%ebp)
  80192f:	ff 75 e4             	pushl  -0x1c(%ebp)
  801932:	e8 45 0a 00 00       	call   80237c <sys_allocate_user_mem>
  801937:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80193a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80193d:	e9 bf 00 00 00       	jmp    801a01 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801942:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801949:	74 51                	je     80199c <malloc+0x1e3>
  80194b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80194e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801955:	3b 45 08             	cmp    0x8(%ebp),%eax
  801958:	75 42                	jne    80199c <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  80195a:	83 ec 0c             	sub    $0xc,%esp
  80195d:	ff 75 f0             	pushl  -0x10(%ebp)
  801960:	e8 94 fc ff ff       	call   8015f9 <ugetaddr>
  801965:	83 c4 10             	add    $0x10,%esp
  801968:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80196b:	83 ec 0c             	sub    $0xc,%esp
  80196e:	ff 75 f0             	pushl  -0x10(%ebp)
  801971:	e8 93 fc ff ff       	call   801609 <uremgap>
  801976:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801979:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80197c:	8b 55 08             	mov    0x8(%ebp),%edx
  80197f:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801986:	83 ec 08             	sub    $0x8,%esp
  801989:	ff 75 08             	pushl  0x8(%ebp)
  80198c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80198f:	e8 e8 09 00 00       	call   80237c <sys_allocate_user_mem>
  801994:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801997:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80199a:	eb 65                	jmp    801a01 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80199c:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019a1:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019a6:	29 c2                	sub    %eax,%edx
  8019a8:	89 d0                	mov    %edx,%eax
  8019aa:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019ad:	73 07                	jae    8019b6 <malloc+0x1fd>
  8019af:	b8 00 00 00 00       	mov    $0x0,%eax
  8019b4:	eb 4b                	jmp    801a01 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8019b6:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019bb:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019be:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019c1:	83 ec 0c             	sub    $0xc,%esp
  8019c4:	50                   	push   %eax
  8019c5:	e8 10 fc ff ff       	call   8015da <ugetindex>
  8019ca:	83 c4 10             	add    $0x10,%esp
  8019cd:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019d0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019d3:	8b 55 08             	mov    0x8(%ebp),%edx
  8019d6:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  8019dd:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8019e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e6:	01 d0                	add    %edx,%eax
  8019e8:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  8019ed:	83 ec 08             	sub    $0x8,%esp
  8019f0:	ff 75 08             	pushl  0x8(%ebp)
  8019f3:	ff 75 d0             	pushl  -0x30(%ebp)
  8019f6:	e8 81 09 00 00       	call   80237c <sys_allocate_user_mem>
  8019fb:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019fe:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a01:	c9                   	leave  
  801a02:	c3                   	ret    

00801a03 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a03:	55                   	push   %ebp
  801a04:	89 e5                	mov    %esp,%ebp
  801a06:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a09:	8b 45 08             	mov    0x8(%ebp),%eax
  801a0c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a0f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a12:	85 c0                	test   %eax,%eax
  801a14:	0f 89 fd 01 00 00    	jns    801c17 <free+0x214>
  801a1a:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a1f:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a22:	0f 83 ef 01 00 00    	jae    801c17 <free+0x214>
  801a28:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a2c:	0f 84 e5 01 00 00    	je     801c17 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a32:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a35:	50                   	push   %eax
  801a36:	e8 9f fb ff ff       	call   8015da <ugetindex>
  801a3b:	83 c4 04             	add    $0x4,%esp
  801a3e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a41:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a44:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  801a4b:	85 c0                	test   %eax,%eax
  801a4d:	74 13                	je     801a62 <free+0x5f>
		free_block(virtual_address);
  801a4f:	83 ec 0c             	sub    $0xc,%esp
  801a52:	ff 75 08             	pushl  0x8(%ebp)
  801a55:	e8 ae 0e 00 00       	call   802908 <free_block>
  801a5a:	83 c4 10             	add    $0x10,%esp
		return;
  801a5d:	e9 b9 01 00 00       	jmp    801c1b <free+0x218>
	}
	uint32 size = usz[index];
  801a62:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a65:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a6c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a6f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a72:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a75:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a7c:	a1 08 40 80 00       	mov    0x804008,%eax
  801a81:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a84:	eb 1b                	jmp    801aa1 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a89:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a8c:	73 1e                	jae    801aac <free+0xa9>
  801a8e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a91:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a94:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a97:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801a9e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801aa1:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801aa8:	75 dc                	jne    801a86 <free+0x83>
  801aaa:	eb 01                	jmp    801aad <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801aac:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801aad:	83 ec 08             	sub    $0x8,%esp
  801ab0:	ff 75 e0             	pushl  -0x20(%ebp)
  801ab3:	ff 75 f0             	pushl  -0x10(%ebp)
  801ab6:	e8 ea fb ff ff       	call   8016a5 <uaddgap>
  801abb:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801abe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ac1:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ac8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801acb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ace:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801ad5:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801ad8:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801adf:	74 55                	je     801b36 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801ae1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae4:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801aeb:	c1 e8 0c             	shr    $0xc,%eax
  801aee:	89 c2                	mov    %eax,%edx
  801af0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af3:	01 d0                	add    %edx,%eax
  801af5:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801af8:	75 3c                	jne    801b36 <free+0x133>
			usz[cur] += usz[nxt];
  801afa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801afd:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b04:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b07:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b0e:	01 c2                	add    %eax,%edx
  801b10:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b13:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  801b1a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b1d:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801b24:	00 00 00 00 
			uremgap(nxt);
  801b28:	83 ec 0c             	sub    $0xc,%esp
  801b2b:	ff 75 dc             	pushl  -0x24(%ebp)
  801b2e:	e8 d6 fa ff ff       	call   801609 <uremgap>
  801b33:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b36:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b3d:	74 5b                	je     801b9a <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b3f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b42:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b49:	c1 e8 0c             	shr    $0xc,%eax
  801b4c:	89 c2                	mov    %eax,%edx
  801b4e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b51:	01 d0                	add    %edx,%eax
  801b53:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b56:	75 42                	jne    801b9a <free+0x197>
			usz[prv] += usz[cur];
  801b58:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b5b:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b62:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b65:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b6c:	01 c2                	add    %eax,%edx
  801b6e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b71:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801b78:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b7b:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801b82:	00 00 00 00 
			uremgap(cur);
  801b86:	83 ec 0c             	sub    $0xc,%esp
  801b89:	ff 75 e0             	pushl  -0x20(%ebp)
  801b8c:	e8 78 fa ff ff       	call   801609 <uremgap>
  801b91:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801b94:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b97:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801b9a:	83 ec 08             	sub    $0x8,%esp
  801b9d:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ba0:	ff 75 ec             	pushl  -0x14(%ebp)
  801ba3:	e8 b8 07 00 00       	call   802360 <sys_free_user_mem>
  801ba8:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bab:	eb 5c                	jmp    801c09 <free+0x206>
		uint32 tmp = ULastGap;
  801bad:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bb2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801bb5:	83 ec 0c             	sub    $0xc,%esp
  801bb8:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bbb:	e8 39 fa ff ff       	call   8015f9 <ugetaddr>
  801bc0:	83 c4 10             	add    $0x10,%esp
  801bc3:	89 c2                	mov    %eax,%edx
  801bc5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bc8:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801bcf:	01 c2                	add    %eax,%edx
  801bd1:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801bd6:	39 c2                	cmp    %eax,%edx
  801bd8:	75 40                	jne    801c1a <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801bda:	83 ec 0c             	sub    $0xc,%esp
  801bdd:	ff 75 d4             	pushl  -0x2c(%ebp)
  801be0:	e8 14 fa ff ff       	call   8015f9 <ugetaddr>
  801be5:	83 c4 10             	add    $0x10,%esp
  801be8:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801bed:	83 ec 0c             	sub    $0xc,%esp
  801bf0:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bf3:	e8 11 fa ff ff       	call   801609 <uremgap>
  801bf8:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801bfb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bfe:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801c05:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c09:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c0e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c13:	75 98                	jne    801bad <free+0x1aa>
  801c15:	eb 04                	jmp    801c1b <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c17:	90                   	nop
  801c18:	eb 01                	jmp    801c1b <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c1a:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c1b:	c9                   	leave  
  801c1c:	c3                   	ret    

00801c1d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c1d:	55                   	push   %ebp
  801c1e:	89 e5                	mov    %esp,%ebp
  801c20:	83 ec 38             	sub    $0x38,%esp
  801c23:	8b 45 10             	mov    0x10(%ebp),%eax
  801c26:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c29:	e8 6d f9 ff ff       	call   80159b <uheap_init>
	if (size == 0) return NULL ;
  801c2e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c32:	75 0a                	jne    801c3e <smalloc+0x21>
  801c34:	b8 00 00 00 00       	mov    $0x0,%eax
  801c39:	e9 93 00 00 00       	jmp    801cd1 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c3e:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c45:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c48:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c4b:	01 d0                	add    %edx,%eax
  801c4d:	48                   	dec    %eax
  801c4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c54:	ba 00 00 00 00       	mov    $0x0,%edx
  801c59:	f7 75 f4             	divl   -0xc(%ebp)
  801c5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c5f:	29 d0                	sub    %edx,%eax
  801c61:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c64:	83 ec 0c             	sub    $0xc,%esp
  801c67:	ff 75 ec             	pushl  -0x14(%ebp)
  801c6a:	e8 4a fb ff ff       	call   8017b9 <malloc>
  801c6f:	83 c4 10             	add    $0x10,%esp
  801c72:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c75:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c79:	75 07                	jne    801c82 <smalloc+0x65>
  801c7b:	b8 00 00 00 00       	mov    $0x0,%eax
  801c80:	eb 4f                	jmp    801cd1 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c82:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c86:	ff 75 e8             	pushl  -0x18(%ebp)
  801c89:	50                   	push   %eax
  801c8a:	ff 75 0c             	pushl  0xc(%ebp)
  801c8d:	ff 75 08             	pushl  0x8(%ebp)
  801c90:	e8 87 03 00 00       	call   80201c <sys_create_shared_object>
  801c95:	83 c4 10             	add    $0x10,%esp
  801c98:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801c9b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801c9f:	7f 15                	jg     801cb6 <smalloc+0x99>
		free(va);
  801ca1:	83 ec 0c             	sub    $0xc,%esp
  801ca4:	ff 75 e8             	pushl  -0x18(%ebp)
  801ca7:	e8 57 fd ff ff       	call   801a03 <free>
  801cac:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801caf:	b8 00 00 00 00       	mov    $0x0,%eax
  801cb4:	eb 1b                	jmp    801cd1 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801cb6:	83 ec 0c             	sub    $0xc,%esp
  801cb9:	ff 75 e8             	pushl  -0x18(%ebp)
  801cbc:	e8 19 f9 ff ff       	call   8015da <ugetindex>
  801cc1:	83 c4 10             	add    $0x10,%esp
  801cc4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801cc7:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801cce:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cd1:	c9                   	leave  
  801cd2:	c3                   	ret    

00801cd3 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cd3:	55                   	push   %ebp
  801cd4:	89 e5                	mov    %esp,%ebp
  801cd6:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cd9:	e8 bd f8 ff ff       	call   80159b <uheap_init>
	//==============================================================
	int size = 0;
  801cde:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801ce5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce8:	83 ec 04             	sub    $0x4,%esp
  801ceb:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801cee:	52                   	push   %edx
  801cef:	ff 75 0c             	pushl  0xc(%ebp)
  801cf2:	50                   	push   %eax
  801cf3:	e8 4e 03 00 00       	call   802046 <sys_get_share_info>
  801cf8:	83 c4 10             	add    $0x10,%esp
  801cfb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801cfe:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d02:	7f 0a                	jg     801d0e <sget+0x3b>
  801d04:	b8 00 00 00 00       	mov    $0x0,%eax
  801d09:	e9 91 00 00 00       	jmp    801d9f <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801d0e:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d15:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d18:	89 c2                	mov    %eax,%edx
  801d1a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d1d:	01 d0                	add    %edx,%eax
  801d1f:	48                   	dec    %eax
  801d20:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d26:	ba 00 00 00 00       	mov    $0x0,%edx
  801d2b:	f7 75 f0             	divl   -0x10(%ebp)
  801d2e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d31:	29 d0                	sub    %edx,%eax
  801d33:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d36:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d39:	83 ec 0c             	sub    $0xc,%esp
  801d3c:	50                   	push   %eax
  801d3d:	e8 77 fa ff ff       	call   8017b9 <malloc>
  801d42:	83 c4 10             	add    $0x10,%esp
  801d45:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d48:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d4c:	75 07                	jne    801d55 <sget+0x82>
  801d4e:	b8 00 00 00 00       	mov    $0x0,%eax
  801d53:	eb 4a                	jmp    801d9f <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801d55:	83 ec 08             	sub    $0x8,%esp
  801d58:	ff 75 e8             	pushl  -0x18(%ebp)
  801d5b:	ff 75 f4             	pushl  -0xc(%ebp)
  801d5e:	e8 01 03 00 00       	call   802064 <sys_get_shared_object>
  801d63:	83 c4 10             	add    $0x10,%esp
  801d66:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801d69:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d6d:	74 15                	je     801d84 <sget+0xb1>
		free(va);
  801d6f:	83 ec 0c             	sub    $0xc,%esp
  801d72:	ff 75 e8             	pushl  -0x18(%ebp)
  801d75:	e8 89 fc ff ff       	call   801a03 <free>
  801d7a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801d7d:	b8 00 00 00 00       	mov    $0x0,%eax
  801d82:	eb 1b                	jmp    801d9f <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801d84:	83 ec 0c             	sub    $0xc,%esp
  801d87:	ff 75 e8             	pushl  -0x18(%ebp)
  801d8a:	e8 4b f8 ff ff       	call   8015da <ugetindex>
  801d8f:	83 c4 10             	add    $0x10,%esp
  801d92:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d95:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801d9c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801d9f:	c9                   	leave  
  801da0:	c3                   	ret    

00801da1 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801da1:	55                   	push   %ebp
  801da2:	89 e5                	mov    %esp,%ebp
  801da4:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801da7:	8b 45 08             	mov    0x8(%ebp),%eax
  801daa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801dad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801db0:	85 c0                	test   %eax,%eax
  801db2:	79 6b                	jns    801e1f <sfree+0x7e>
  801db4:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801db9:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801dbc:	73 61                	jae    801e1f <sfree+0x7e>
  801dbe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dc1:	25 ff 0f 00 00       	and    $0xfff,%eax
  801dc6:	85 c0                	test   %eax,%eax
  801dc8:	75 55                	jne    801e1f <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801dca:	ff 75 08             	pushl  0x8(%ebp)
  801dcd:	e8 08 f8 ff ff       	call   8015da <ugetindex>
  801dd2:	83 c4 04             	add    $0x4,%esp
  801dd5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801dd8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ddb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801de2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801de5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801de9:	74 37                	je     801e22 <sfree+0x81>
  801deb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dee:	83 ec 08             	sub    $0x8,%esp
  801df1:	ff 75 08             	pushl  0x8(%ebp)
  801df4:	50                   	push   %eax
  801df5:	e8 87 02 00 00       	call   802081 <sys_delete_shared_object>
  801dfa:	83 c4 10             	add    $0x10,%esp
  801dfd:	85 c0                	test   %eax,%eax
  801dff:	75 21                	jne    801e22 <sfree+0x81>
	Shared_ID[i]=0;
  801e01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e04:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801e0b:	00 00 00 00 
	free(virtual_address);
  801e0f:	83 ec 0c             	sub    $0xc,%esp
  801e12:	ff 75 08             	pushl  0x8(%ebp)
  801e15:	e8 e9 fb ff ff       	call   801a03 <free>
  801e1a:	83 c4 10             	add    $0x10,%esp
  801e1d:	eb 04                	jmp    801e23 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801e1f:	90                   	nop
  801e20:	eb 01                	jmp    801e23 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801e22:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801e23:	c9                   	leave  
  801e24:	c3                   	ret    

00801e25 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801e25:	55                   	push   %ebp
  801e26:	89 e5                	mov    %esp,%ebp
  801e28:	57                   	push   %edi
  801e29:	56                   	push   %esi
  801e2a:	53                   	push   %ebx
  801e2b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e31:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e34:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e37:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e3a:	8b 7d 18             	mov    0x18(%ebp),%edi
  801e3d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801e40:	cd 30                	int    $0x30
  801e42:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801e45:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e48:	83 c4 10             	add    $0x10,%esp
  801e4b:	5b                   	pop    %ebx
  801e4c:	5e                   	pop    %esi
  801e4d:	5f                   	pop    %edi
  801e4e:	5d                   	pop    %ebp
  801e4f:	c3                   	ret    

00801e50 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e50:	55                   	push   %ebp
  801e51:	89 e5                	mov    %esp,%ebp
  801e53:	83 ec 04             	sub    $0x4,%esp
  801e56:	8b 45 10             	mov    0x10(%ebp),%eax
  801e59:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e5c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e5f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e63:	8b 45 08             	mov    0x8(%ebp),%eax
  801e66:	6a 00                	push   $0x0
  801e68:	51                   	push   %ecx
  801e69:	52                   	push   %edx
  801e6a:	ff 75 0c             	pushl  0xc(%ebp)
  801e6d:	50                   	push   %eax
  801e6e:	6a 00                	push   $0x0
  801e70:	e8 b0 ff ff ff       	call   801e25 <syscall>
  801e75:	83 c4 18             	add    $0x18,%esp
}
  801e78:	90                   	nop
  801e79:	c9                   	leave  
  801e7a:	c3                   	ret    

00801e7b <sys_cgetc>:

int
sys_cgetc(void)
{
  801e7b:	55                   	push   %ebp
  801e7c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e7e:	6a 00                	push   $0x0
  801e80:	6a 00                	push   $0x0
  801e82:	6a 00                	push   $0x0
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	6a 02                	push   $0x2
  801e8a:	e8 96 ff ff ff       	call   801e25 <syscall>
  801e8f:	83 c4 18             	add    $0x18,%esp
}
  801e92:	c9                   	leave  
  801e93:	c3                   	ret    

00801e94 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e94:	55                   	push   %ebp
  801e95:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e97:	6a 00                	push   $0x0
  801e99:	6a 00                	push   $0x0
  801e9b:	6a 00                	push   $0x0
  801e9d:	6a 00                	push   $0x0
  801e9f:	6a 00                	push   $0x0
  801ea1:	6a 03                	push   $0x3
  801ea3:	e8 7d ff ff ff       	call   801e25 <syscall>
  801ea8:	83 c4 18             	add    $0x18,%esp
}
  801eab:	90                   	nop
  801eac:	c9                   	leave  
  801ead:	c3                   	ret    

00801eae <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801eae:	55                   	push   %ebp
  801eaf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801eb1:	6a 00                	push   $0x0
  801eb3:	6a 00                	push   $0x0
  801eb5:	6a 00                	push   $0x0
  801eb7:	6a 00                	push   $0x0
  801eb9:	6a 00                	push   $0x0
  801ebb:	6a 04                	push   $0x4
  801ebd:	e8 63 ff ff ff       	call   801e25 <syscall>
  801ec2:	83 c4 18             	add    $0x18,%esp
}
  801ec5:	90                   	nop
  801ec6:	c9                   	leave  
  801ec7:	c3                   	ret    

00801ec8 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801ec8:	55                   	push   %ebp
  801ec9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801ecb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ece:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed1:	6a 00                	push   $0x0
  801ed3:	6a 00                	push   $0x0
  801ed5:	6a 00                	push   $0x0
  801ed7:	52                   	push   %edx
  801ed8:	50                   	push   %eax
  801ed9:	6a 08                	push   $0x8
  801edb:	e8 45 ff ff ff       	call   801e25 <syscall>
  801ee0:	83 c4 18             	add    $0x18,%esp
}
  801ee3:	c9                   	leave  
  801ee4:	c3                   	ret    

00801ee5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801ee5:	55                   	push   %ebp
  801ee6:	89 e5                	mov    %esp,%ebp
  801ee8:	56                   	push   %esi
  801ee9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801eea:	8b 75 18             	mov    0x18(%ebp),%esi
  801eed:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ef0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ef3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ef6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef9:	56                   	push   %esi
  801efa:	53                   	push   %ebx
  801efb:	51                   	push   %ecx
  801efc:	52                   	push   %edx
  801efd:	50                   	push   %eax
  801efe:	6a 09                	push   $0x9
  801f00:	e8 20 ff ff ff       	call   801e25 <syscall>
  801f05:	83 c4 18             	add    $0x18,%esp
}
  801f08:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801f0b:	5b                   	pop    %ebx
  801f0c:	5e                   	pop    %esi
  801f0d:	5d                   	pop    %ebp
  801f0e:	c3                   	ret    

00801f0f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801f0f:	55                   	push   %ebp
  801f10:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801f12:	6a 00                	push   $0x0
  801f14:	6a 00                	push   $0x0
  801f16:	6a 00                	push   $0x0
  801f18:	6a 00                	push   $0x0
  801f1a:	ff 75 08             	pushl  0x8(%ebp)
  801f1d:	6a 0a                	push   $0xa
  801f1f:	e8 01 ff ff ff       	call   801e25 <syscall>
  801f24:	83 c4 18             	add    $0x18,%esp
}
  801f27:	c9                   	leave  
  801f28:	c3                   	ret    

00801f29 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801f29:	55                   	push   %ebp
  801f2a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801f2c:	6a 00                	push   $0x0
  801f2e:	6a 00                	push   $0x0
  801f30:	6a 00                	push   $0x0
  801f32:	ff 75 0c             	pushl  0xc(%ebp)
  801f35:	ff 75 08             	pushl  0x8(%ebp)
  801f38:	6a 0b                	push   $0xb
  801f3a:	e8 e6 fe ff ff       	call   801e25 <syscall>
  801f3f:	83 c4 18             	add    $0x18,%esp
}
  801f42:	c9                   	leave  
  801f43:	c3                   	ret    

00801f44 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801f44:	55                   	push   %ebp
  801f45:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801f47:	6a 00                	push   $0x0
  801f49:	6a 00                	push   $0x0
  801f4b:	6a 00                	push   $0x0
  801f4d:	6a 00                	push   $0x0
  801f4f:	6a 00                	push   $0x0
  801f51:	6a 0c                	push   $0xc
  801f53:	e8 cd fe ff ff       	call   801e25 <syscall>
  801f58:	83 c4 18             	add    $0x18,%esp
}
  801f5b:	c9                   	leave  
  801f5c:	c3                   	ret    

00801f5d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f5d:	55                   	push   %ebp
  801f5e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f60:	6a 00                	push   $0x0
  801f62:	6a 00                	push   $0x0
  801f64:	6a 00                	push   $0x0
  801f66:	6a 00                	push   $0x0
  801f68:	6a 00                	push   $0x0
  801f6a:	6a 0d                	push   $0xd
  801f6c:	e8 b4 fe ff ff       	call   801e25 <syscall>
  801f71:	83 c4 18             	add    $0x18,%esp
}
  801f74:	c9                   	leave  
  801f75:	c3                   	ret    

00801f76 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f76:	55                   	push   %ebp
  801f77:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f79:	6a 00                	push   $0x0
  801f7b:	6a 00                	push   $0x0
  801f7d:	6a 00                	push   $0x0
  801f7f:	6a 00                	push   $0x0
  801f81:	6a 00                	push   $0x0
  801f83:	6a 0e                	push   $0xe
  801f85:	e8 9b fe ff ff       	call   801e25 <syscall>
  801f8a:	83 c4 18             	add    $0x18,%esp
}
  801f8d:	c9                   	leave  
  801f8e:	c3                   	ret    

00801f8f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f8f:	55                   	push   %ebp
  801f90:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f92:	6a 00                	push   $0x0
  801f94:	6a 00                	push   $0x0
  801f96:	6a 00                	push   $0x0
  801f98:	6a 00                	push   $0x0
  801f9a:	6a 00                	push   $0x0
  801f9c:	6a 0f                	push   $0xf
  801f9e:	e8 82 fe ff ff       	call   801e25 <syscall>
  801fa3:	83 c4 18             	add    $0x18,%esp
}
  801fa6:	c9                   	leave  
  801fa7:	c3                   	ret    

00801fa8 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801fa8:	55                   	push   %ebp
  801fa9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801fab:	6a 00                	push   $0x0
  801fad:	6a 00                	push   $0x0
  801faf:	6a 00                	push   $0x0
  801fb1:	6a 00                	push   $0x0
  801fb3:	ff 75 08             	pushl  0x8(%ebp)
  801fb6:	6a 10                	push   $0x10
  801fb8:	e8 68 fe ff ff       	call   801e25 <syscall>
  801fbd:	83 c4 18             	add    $0x18,%esp
}
  801fc0:	c9                   	leave  
  801fc1:	c3                   	ret    

00801fc2 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801fc2:	55                   	push   %ebp
  801fc3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801fc5:	6a 00                	push   $0x0
  801fc7:	6a 00                	push   $0x0
  801fc9:	6a 00                	push   $0x0
  801fcb:	6a 00                	push   $0x0
  801fcd:	6a 00                	push   $0x0
  801fcf:	6a 11                	push   $0x11
  801fd1:	e8 4f fe ff ff       	call   801e25 <syscall>
  801fd6:	83 c4 18             	add    $0x18,%esp
}
  801fd9:	90                   	nop
  801fda:	c9                   	leave  
  801fdb:	c3                   	ret    

00801fdc <sys_cputc>:

void
sys_cputc(const char c)
{
  801fdc:	55                   	push   %ebp
  801fdd:	89 e5                	mov    %esp,%ebp
  801fdf:	83 ec 04             	sub    $0x4,%esp
  801fe2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801fe8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801fec:	6a 00                	push   $0x0
  801fee:	6a 00                	push   $0x0
  801ff0:	6a 00                	push   $0x0
  801ff2:	6a 00                	push   $0x0
  801ff4:	50                   	push   %eax
  801ff5:	6a 01                	push   $0x1
  801ff7:	e8 29 fe ff ff       	call   801e25 <syscall>
  801ffc:	83 c4 18             	add    $0x18,%esp
}
  801fff:	90                   	nop
  802000:	c9                   	leave  
  802001:	c3                   	ret    

00802002 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802002:	55                   	push   %ebp
  802003:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802005:	6a 00                	push   $0x0
  802007:	6a 00                	push   $0x0
  802009:	6a 00                	push   $0x0
  80200b:	6a 00                	push   $0x0
  80200d:	6a 00                	push   $0x0
  80200f:	6a 14                	push   $0x14
  802011:	e8 0f fe ff ff       	call   801e25 <syscall>
  802016:	83 c4 18             	add    $0x18,%esp
}
  802019:	90                   	nop
  80201a:	c9                   	leave  
  80201b:	c3                   	ret    

0080201c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80201c:	55                   	push   %ebp
  80201d:	89 e5                	mov    %esp,%ebp
  80201f:	83 ec 04             	sub    $0x4,%esp
  802022:	8b 45 10             	mov    0x10(%ebp),%eax
  802025:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802028:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80202b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80202f:	8b 45 08             	mov    0x8(%ebp),%eax
  802032:	6a 00                	push   $0x0
  802034:	51                   	push   %ecx
  802035:	52                   	push   %edx
  802036:	ff 75 0c             	pushl  0xc(%ebp)
  802039:	50                   	push   %eax
  80203a:	6a 15                	push   $0x15
  80203c:	e8 e4 fd ff ff       	call   801e25 <syscall>
  802041:	83 c4 18             	add    $0x18,%esp
}
  802044:	c9                   	leave  
  802045:	c3                   	ret    

00802046 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802046:	55                   	push   %ebp
  802047:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802049:	8b 55 10             	mov    0x10(%ebp),%edx
  80204c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80204f:	6a 00                	push   $0x0
  802051:	6a 00                	push   $0x0
  802053:	52                   	push   %edx
  802054:	50                   	push   %eax
  802055:	ff 75 08             	pushl  0x8(%ebp)
  802058:	6a 16                	push   $0x16
  80205a:	e8 c6 fd ff ff       	call   801e25 <syscall>
  80205f:	83 c4 18             	add    $0x18,%esp
}
  802062:	c9                   	leave  
  802063:	c3                   	ret    

00802064 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802064:	55                   	push   %ebp
  802065:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802067:	8b 55 0c             	mov    0xc(%ebp),%edx
  80206a:	8b 45 08             	mov    0x8(%ebp),%eax
  80206d:	6a 00                	push   $0x0
  80206f:	6a 00                	push   $0x0
  802071:	6a 00                	push   $0x0
  802073:	52                   	push   %edx
  802074:	50                   	push   %eax
  802075:	6a 17                	push   $0x17
  802077:	e8 a9 fd ff ff       	call   801e25 <syscall>
  80207c:	83 c4 18             	add    $0x18,%esp
}
  80207f:	c9                   	leave  
  802080:	c3                   	ret    

00802081 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802081:	55                   	push   %ebp
  802082:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802084:	8b 55 0c             	mov    0xc(%ebp),%edx
  802087:	8b 45 08             	mov    0x8(%ebp),%eax
  80208a:	6a 00                	push   $0x0
  80208c:	6a 00                	push   $0x0
  80208e:	6a 00                	push   $0x0
  802090:	52                   	push   %edx
  802091:	50                   	push   %eax
  802092:	6a 18                	push   $0x18
  802094:	e8 8c fd ff ff       	call   801e25 <syscall>
  802099:	83 c4 18             	add    $0x18,%esp
}
  80209c:	c9                   	leave  
  80209d:	c3                   	ret    

0080209e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80209e:	55                   	push   %ebp
  80209f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8020a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a4:	6a 00                	push   $0x0
  8020a6:	ff 75 14             	pushl  0x14(%ebp)
  8020a9:	ff 75 10             	pushl  0x10(%ebp)
  8020ac:	ff 75 0c             	pushl  0xc(%ebp)
  8020af:	50                   	push   %eax
  8020b0:	6a 19                	push   $0x19
  8020b2:	e8 6e fd ff ff       	call   801e25 <syscall>
  8020b7:	83 c4 18             	add    $0x18,%esp
}
  8020ba:	c9                   	leave  
  8020bb:	c3                   	ret    

008020bc <sys_run_env>:

void sys_run_env(int32 envId)
{
  8020bc:	55                   	push   %ebp
  8020bd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8020bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c2:	6a 00                	push   $0x0
  8020c4:	6a 00                	push   $0x0
  8020c6:	6a 00                	push   $0x0
  8020c8:	6a 00                	push   $0x0
  8020ca:	50                   	push   %eax
  8020cb:	6a 1a                	push   $0x1a
  8020cd:	e8 53 fd ff ff       	call   801e25 <syscall>
  8020d2:	83 c4 18             	add    $0x18,%esp
}
  8020d5:	90                   	nop
  8020d6:	c9                   	leave  
  8020d7:	c3                   	ret    

008020d8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8020d8:	55                   	push   %ebp
  8020d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8020db:	8b 45 08             	mov    0x8(%ebp),%eax
  8020de:	6a 00                	push   $0x0
  8020e0:	6a 00                	push   $0x0
  8020e2:	6a 00                	push   $0x0
  8020e4:	6a 00                	push   $0x0
  8020e6:	50                   	push   %eax
  8020e7:	6a 1b                	push   $0x1b
  8020e9:	e8 37 fd ff ff       	call   801e25 <syscall>
  8020ee:	83 c4 18             	add    $0x18,%esp
}
  8020f1:	c9                   	leave  
  8020f2:	c3                   	ret    

008020f3 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8020f3:	55                   	push   %ebp
  8020f4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8020f6:	6a 00                	push   $0x0
  8020f8:	6a 00                	push   $0x0
  8020fa:	6a 00                	push   $0x0
  8020fc:	6a 00                	push   $0x0
  8020fe:	6a 00                	push   $0x0
  802100:	6a 05                	push   $0x5
  802102:	e8 1e fd ff ff       	call   801e25 <syscall>
  802107:	83 c4 18             	add    $0x18,%esp
}
  80210a:	c9                   	leave  
  80210b:	c3                   	ret    

0080210c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80210c:	55                   	push   %ebp
  80210d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80210f:	6a 00                	push   $0x0
  802111:	6a 00                	push   $0x0
  802113:	6a 00                	push   $0x0
  802115:	6a 00                	push   $0x0
  802117:	6a 00                	push   $0x0
  802119:	6a 06                	push   $0x6
  80211b:	e8 05 fd ff ff       	call   801e25 <syscall>
  802120:	83 c4 18             	add    $0x18,%esp
}
  802123:	c9                   	leave  
  802124:	c3                   	ret    

00802125 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802125:	55                   	push   %ebp
  802126:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802128:	6a 00                	push   $0x0
  80212a:	6a 00                	push   $0x0
  80212c:	6a 00                	push   $0x0
  80212e:	6a 00                	push   $0x0
  802130:	6a 00                	push   $0x0
  802132:	6a 07                	push   $0x7
  802134:	e8 ec fc ff ff       	call   801e25 <syscall>
  802139:	83 c4 18             	add    $0x18,%esp
}
  80213c:	c9                   	leave  
  80213d:	c3                   	ret    

0080213e <sys_exit_env>:


void sys_exit_env(void)
{
  80213e:	55                   	push   %ebp
  80213f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802141:	6a 00                	push   $0x0
  802143:	6a 00                	push   $0x0
  802145:	6a 00                	push   $0x0
  802147:	6a 00                	push   $0x0
  802149:	6a 00                	push   $0x0
  80214b:	6a 1c                	push   $0x1c
  80214d:	e8 d3 fc ff ff       	call   801e25 <syscall>
  802152:	83 c4 18             	add    $0x18,%esp
}
  802155:	90                   	nop
  802156:	c9                   	leave  
  802157:	c3                   	ret    

00802158 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802158:	55                   	push   %ebp
  802159:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80215b:	6a 00                	push   $0x0
  80215d:	6a 00                	push   $0x0
  80215f:	ff 75 10             	pushl  0x10(%ebp)
  802162:	ff 75 0c             	pushl  0xc(%ebp)
  802165:	ff 75 08             	pushl  0x8(%ebp)
  802168:	6a 13                	push   $0x13
  80216a:	e8 b6 fc ff ff       	call   801e25 <syscall>
  80216f:	83 c4 18             	add    $0x18,%esp
	return ;
  802172:	90                   	nop
}
  802173:	c9                   	leave  
  802174:	c3                   	ret    

00802175 <sys_rcr2>:
uint32 sys_rcr2()
{
  802175:	55                   	push   %ebp
  802176:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802178:	6a 00                	push   $0x0
  80217a:	6a 00                	push   $0x0
  80217c:	6a 00                	push   $0x0
  80217e:	6a 00                	push   $0x0
  802180:	6a 00                	push   $0x0
  802182:	6a 1e                	push   $0x1e
  802184:	e8 9c fc ff ff       	call   801e25 <syscall>
  802189:	83 c4 18             	add    $0x18,%esp
}
  80218c:	c9                   	leave  
  80218d:	c3                   	ret    

0080218e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80218e:	55                   	push   %ebp
  80218f:	89 e5                	mov    %esp,%ebp
  802191:	83 ec 04             	sub    $0x4,%esp
  802194:	8b 45 08             	mov    0x8(%ebp),%eax
  802197:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80219a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80219e:	6a 00                	push   $0x0
  8021a0:	6a 00                	push   $0x0
  8021a2:	6a 00                	push   $0x0
  8021a4:	6a 00                	push   $0x0
  8021a6:	50                   	push   %eax
  8021a7:	6a 1f                	push   $0x1f
  8021a9:	e8 77 fc ff ff       	call   801e25 <syscall>
  8021ae:	83 c4 18             	add    $0x18,%esp
	return ;
  8021b1:	90                   	nop
}
  8021b2:	c9                   	leave  
  8021b3:	c3                   	ret    

008021b4 <rsttst>:
void rsttst()
{
  8021b4:	55                   	push   %ebp
  8021b5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8021b7:	6a 00                	push   $0x0
  8021b9:	6a 00                	push   $0x0
  8021bb:	6a 00                	push   $0x0
  8021bd:	6a 00                	push   $0x0
  8021bf:	6a 00                	push   $0x0
  8021c1:	6a 21                	push   $0x21
  8021c3:	e8 5d fc ff ff       	call   801e25 <syscall>
  8021c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8021cb:	90                   	nop
}
  8021cc:	c9                   	leave  
  8021cd:	c3                   	ret    

008021ce <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8021ce:	55                   	push   %ebp
  8021cf:	89 e5                	mov    %esp,%ebp
  8021d1:	83 ec 04             	sub    $0x4,%esp
  8021d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8021d7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8021da:	8b 55 18             	mov    0x18(%ebp),%edx
  8021dd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8021e1:	52                   	push   %edx
  8021e2:	50                   	push   %eax
  8021e3:	ff 75 10             	pushl  0x10(%ebp)
  8021e6:	ff 75 0c             	pushl  0xc(%ebp)
  8021e9:	ff 75 08             	pushl  0x8(%ebp)
  8021ec:	6a 20                	push   $0x20
  8021ee:	e8 32 fc ff ff       	call   801e25 <syscall>
  8021f3:	83 c4 18             	add    $0x18,%esp
	return ;
  8021f6:	90                   	nop
}
  8021f7:	c9                   	leave  
  8021f8:	c3                   	ret    

008021f9 <chktst>:
void chktst(uint32 n)
{
  8021f9:	55                   	push   %ebp
  8021fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8021fc:	6a 00                	push   $0x0
  8021fe:	6a 00                	push   $0x0
  802200:	6a 00                	push   $0x0
  802202:	6a 00                	push   $0x0
  802204:	ff 75 08             	pushl  0x8(%ebp)
  802207:	6a 22                	push   $0x22
  802209:	e8 17 fc ff ff       	call   801e25 <syscall>
  80220e:	83 c4 18             	add    $0x18,%esp
	return ;
  802211:	90                   	nop
}
  802212:	c9                   	leave  
  802213:	c3                   	ret    

00802214 <inctst>:

void inctst()
{
  802214:	55                   	push   %ebp
  802215:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802217:	6a 00                	push   $0x0
  802219:	6a 00                	push   $0x0
  80221b:	6a 00                	push   $0x0
  80221d:	6a 00                	push   $0x0
  80221f:	6a 00                	push   $0x0
  802221:	6a 23                	push   $0x23
  802223:	e8 fd fb ff ff       	call   801e25 <syscall>
  802228:	83 c4 18             	add    $0x18,%esp
	return ;
  80222b:	90                   	nop
}
  80222c:	c9                   	leave  
  80222d:	c3                   	ret    

0080222e <gettst>:
uint32 gettst()
{
  80222e:	55                   	push   %ebp
  80222f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802231:	6a 00                	push   $0x0
  802233:	6a 00                	push   $0x0
  802235:	6a 00                	push   $0x0
  802237:	6a 00                	push   $0x0
  802239:	6a 00                	push   $0x0
  80223b:	6a 24                	push   $0x24
  80223d:	e8 e3 fb ff ff       	call   801e25 <syscall>
  802242:	83 c4 18             	add    $0x18,%esp
}
  802245:	c9                   	leave  
  802246:	c3                   	ret    

00802247 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802247:	55                   	push   %ebp
  802248:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80224a:	6a 00                	push   $0x0
  80224c:	6a 00                	push   $0x0
  80224e:	6a 00                	push   $0x0
  802250:	6a 00                	push   $0x0
  802252:	6a 00                	push   $0x0
  802254:	6a 25                	push   $0x25
  802256:	e8 ca fb ff ff       	call   801e25 <syscall>
  80225b:	83 c4 18             	add    $0x18,%esp
  80225e:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802263:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802268:	c9                   	leave  
  802269:	c3                   	ret    

0080226a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80226a:	55                   	push   %ebp
  80226b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80226d:	8b 45 08             	mov    0x8(%ebp),%eax
  802270:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802275:	6a 00                	push   $0x0
  802277:	6a 00                	push   $0x0
  802279:	6a 00                	push   $0x0
  80227b:	6a 00                	push   $0x0
  80227d:	ff 75 08             	pushl  0x8(%ebp)
  802280:	6a 26                	push   $0x26
  802282:	e8 9e fb ff ff       	call   801e25 <syscall>
  802287:	83 c4 18             	add    $0x18,%esp
	return ;
  80228a:	90                   	nop
}
  80228b:	c9                   	leave  
  80228c:	c3                   	ret    

0080228d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80228d:	55                   	push   %ebp
  80228e:	89 e5                	mov    %esp,%ebp
  802290:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802291:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802294:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802297:	8b 55 0c             	mov    0xc(%ebp),%edx
  80229a:	8b 45 08             	mov    0x8(%ebp),%eax
  80229d:	6a 00                	push   $0x0
  80229f:	53                   	push   %ebx
  8022a0:	51                   	push   %ecx
  8022a1:	52                   	push   %edx
  8022a2:	50                   	push   %eax
  8022a3:	6a 27                	push   $0x27
  8022a5:	e8 7b fb ff ff       	call   801e25 <syscall>
  8022aa:	83 c4 18             	add    $0x18,%esp
}
  8022ad:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8022b0:	c9                   	leave  
  8022b1:	c3                   	ret    

008022b2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8022b2:	55                   	push   %ebp
  8022b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8022b5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022bb:	6a 00                	push   $0x0
  8022bd:	6a 00                	push   $0x0
  8022bf:	6a 00                	push   $0x0
  8022c1:	52                   	push   %edx
  8022c2:	50                   	push   %eax
  8022c3:	6a 28                	push   $0x28
  8022c5:	e8 5b fb ff ff       	call   801e25 <syscall>
  8022ca:	83 c4 18             	add    $0x18,%esp
}
  8022cd:	c9                   	leave  
  8022ce:	c3                   	ret    

008022cf <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8022cf:	55                   	push   %ebp
  8022d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8022d2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022db:	6a 00                	push   $0x0
  8022dd:	51                   	push   %ecx
  8022de:	ff 75 10             	pushl  0x10(%ebp)
  8022e1:	52                   	push   %edx
  8022e2:	50                   	push   %eax
  8022e3:	6a 29                	push   $0x29
  8022e5:	e8 3b fb ff ff       	call   801e25 <syscall>
  8022ea:	83 c4 18             	add    $0x18,%esp
}
  8022ed:	c9                   	leave  
  8022ee:	c3                   	ret    

008022ef <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8022ef:	55                   	push   %ebp
  8022f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8022f2:	6a 00                	push   $0x0
  8022f4:	6a 00                	push   $0x0
  8022f6:	ff 75 10             	pushl  0x10(%ebp)
  8022f9:	ff 75 0c             	pushl  0xc(%ebp)
  8022fc:	ff 75 08             	pushl  0x8(%ebp)
  8022ff:	6a 12                	push   $0x12
  802301:	e8 1f fb ff ff       	call   801e25 <syscall>
  802306:	83 c4 18             	add    $0x18,%esp
	return ;
  802309:	90                   	nop
}
  80230a:	c9                   	leave  
  80230b:	c3                   	ret    

0080230c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80230c:	55                   	push   %ebp
  80230d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80230f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802312:	8b 45 08             	mov    0x8(%ebp),%eax
  802315:	6a 00                	push   $0x0
  802317:	6a 00                	push   $0x0
  802319:	6a 00                	push   $0x0
  80231b:	52                   	push   %edx
  80231c:	50                   	push   %eax
  80231d:	6a 2a                	push   $0x2a
  80231f:	e8 01 fb ff ff       	call   801e25 <syscall>
  802324:	83 c4 18             	add    $0x18,%esp
	return;
  802327:	90                   	nop
}
  802328:	c9                   	leave  
  802329:	c3                   	ret    

0080232a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80232a:	55                   	push   %ebp
  80232b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80232d:	6a 00                	push   $0x0
  80232f:	6a 00                	push   $0x0
  802331:	6a 00                	push   $0x0
  802333:	6a 00                	push   $0x0
  802335:	6a 00                	push   $0x0
  802337:	6a 2b                	push   $0x2b
  802339:	e8 e7 fa ff ff       	call   801e25 <syscall>
  80233e:	83 c4 18             	add    $0x18,%esp
}
  802341:	c9                   	leave  
  802342:	c3                   	ret    

00802343 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802343:	55                   	push   %ebp
  802344:	89 e5                	mov    %esp,%ebp
  802346:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802349:	83 ec 04             	sub    $0x4,%esp
  80234c:	68 08 39 80 00       	push   $0x803908
  802351:	68 0a 01 00 00       	push   $0x10a
  802356:	68 18 39 80 00       	push   $0x803918
  80235b:	e8 88 e0 ff ff       	call   8003e8 <_panic>

00802360 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802360:	55                   	push   %ebp
  802361:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802363:	6a 00                	push   $0x0
  802365:	6a 00                	push   $0x0
  802367:	6a 00                	push   $0x0
  802369:	ff 75 0c             	pushl  0xc(%ebp)
  80236c:	ff 75 08             	pushl  0x8(%ebp)
  80236f:	6a 33                	push   $0x33
  802371:	e8 af fa ff ff       	call   801e25 <syscall>
  802376:	83 c4 18             	add    $0x18,%esp
	return;
  802379:	90                   	nop
}
  80237a:	c9                   	leave  
  80237b:	c3                   	ret    

0080237c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80237c:	55                   	push   %ebp
  80237d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80237f:	6a 00                	push   $0x0
  802381:	6a 00                	push   $0x0
  802383:	6a 00                	push   $0x0
  802385:	ff 75 0c             	pushl  0xc(%ebp)
  802388:	ff 75 08             	pushl  0x8(%ebp)
  80238b:	6a 34                	push   $0x34
  80238d:	e8 93 fa ff ff       	call   801e25 <syscall>
  802392:	83 c4 18             	add    $0x18,%esp
	return ;
  802395:	90                   	nop
}
  802396:	c9                   	leave  
  802397:	c3                   	ret    

00802398 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802398:	55                   	push   %ebp
  802399:	89 e5                	mov    %esp,%ebp
  80239b:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80239e:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8023a5:	eb 36                	jmp    8023dd <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8023a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023aa:	c1 e0 04             	shl    $0x4,%eax
  8023ad:	05 60 40 80 00       	add    $0x804060,%eax
  8023b2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023b8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023bb:	c1 e0 04             	shl    $0x4,%eax
  8023be:	05 64 40 80 00       	add    $0x804064,%eax
  8023c3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023cc:	c1 e0 04             	shl    $0x4,%eax
  8023cf:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023d4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023da:	ff 45 fc             	incl   -0x4(%ebp)
  8023dd:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8023e1:	7e c4                	jle    8023a7 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8023e3:	90                   	nop
  8023e4:	c9                   	leave  
  8023e5:	c3                   	ret    

008023e6 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8023e6:	55                   	push   %ebp
  8023e7:	89 e5                	mov    %esp,%ebp
  8023e9:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023ec:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8023f3:	eb 24                	jmp    802419 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8023f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023f8:	c1 e0 04             	shl    $0x4,%eax
  8023fb:	05 6c 40 80 00       	add    $0x80406c,%eax
  802400:	8b 00                	mov    (%eax),%eax
  802402:	83 ec 04             	sub    $0x4,%esp
  802405:	50                   	push   %eax
  802406:	ff 75 f4             	pushl  -0xc(%ebp)
  802409:	68 28 39 80 00       	push   $0x803928
  80240e:	e8 a3 e2 ff ff       	call   8006b6 <cprintf>
  802413:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802416:	ff 45 f4             	incl   -0xc(%ebp)
  802419:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80241d:	7e d6                	jle    8023f5 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80241f:	90                   	nop
  802420:	c9                   	leave  
  802421:	c3                   	ret    

00802422 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802422:	55                   	push   %ebp
  802423:	89 e5                	mov    %esp,%ebp
  802425:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802428:	8b 45 08             	mov    0x8(%ebp),%eax
  80242b:	83 e8 0a             	sub    $0xa,%eax
  80242e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802431:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802434:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802437:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80243a:	8a 00                	mov    (%eax),%al
  80243c:	0f b6 c0             	movzbl %al,%eax
  80243f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802442:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802445:	ba 01 00 00 00       	mov    $0x1,%edx
  80244a:	88 c1                	mov    %al,%cl
  80244c:	d3 e2                	shl    %cl,%edx
  80244e:	89 d0                	mov    %edx,%eax

}
  802450:	c9                   	leave  
  802451:	c3                   	ret    

00802452 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802452:	55                   	push   %ebp
  802453:	89 e5                	mov    %esp,%ebp
  802455:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802458:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80245c:	75 0a                	jne    802468 <alloc_block+0x16>
  80245e:	b8 00 00 00 00       	mov    $0x0,%eax
  802463:	e9 9e 04 00 00       	jmp    802906 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802468:	8b 45 08             	mov    0x8(%ebp),%eax
  80246b:	83 c0 0a             	add    $0xa,%eax
  80246e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802471:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802478:	eb 1e                	jmp    802498 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80247a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80247d:	ba 01 00 00 00       	mov    $0x1,%edx
  802482:	88 c1                	mov    %al,%cl
  802484:	d3 e2                	shl    %cl,%edx
  802486:	89 d0                	mov    %edx,%eax
  802488:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80248b:	72 08                	jb     802495 <alloc_block+0x43>
			level=i;
  80248d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802490:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802493:	eb 09                	jmp    80249e <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802495:	ff 45 f0             	incl   -0x10(%ebp)
  802498:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80249c:	7e dc                	jle    80247a <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80249e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024a8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8024ab:	eb 23                	jmp    8024d0 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8024ad:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024b0:	c1 e0 04             	shl    $0x4,%eax
  8024b3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024b8:	8b 00                	mov    (%eax),%eax
  8024ba:	85 c0                	test   %eax,%eax
  8024bc:	74 0f                	je     8024cd <alloc_block+0x7b>
			found = 1;
  8024be:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8024c5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024c8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8024cb:	eb 09                	jmp    8024d6 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024cd:	ff 45 e4             	incl   -0x1c(%ebp)
  8024d0:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8024d4:	7e d7                	jle    8024ad <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8024d6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8024da:	0f 85 4e 03 00 00    	jne    80282e <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8024e0:	e8 46 f2 ff ff       	call   80172b <create_buddy_space>
  8024e5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8024e8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8024ec:	75 0a                	jne    8024f8 <alloc_block+0xa6>
  8024ee:	b8 00 00 00 00       	mov    $0x0,%eax
  8024f3:	e9 0e 04 00 00       	jmp    802906 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8024f8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024fb:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8024fe:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802501:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802504:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802507:	05 00 08 00 00       	add    $0x800,%eax
  80250c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80250f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802512:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802515:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802518:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80251c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80251f:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802522:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802525:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802529:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80252c:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80252f:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802533:	75 14                	jne    802549 <alloc_block+0xf7>
  802535:	83 ec 04             	sub    $0x4,%esp
  802538:	68 38 39 80 00       	push   $0x803938
  80253d:	6a 5a                	push   $0x5a
  80253f:	68 5b 39 80 00       	push   $0x80395b
  802544:	e8 9f de ff ff       	call   8003e8 <_panic>
  802549:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80254f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802552:	89 50 02             	mov    %edx,0x2(%eax)
  802555:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802558:	8b 40 02             	mov    0x2(%eax),%eax
  80255b:	85 c0                	test   %eax,%eax
  80255d:	74 0d                	je     80256c <alloc_block+0x11a>
  80255f:	a1 10 41 80 00       	mov    0x804110,%eax
  802564:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802567:	89 50 06             	mov    %edx,0x6(%eax)
  80256a:	eb 08                	jmp    802574 <alloc_block+0x122>
  80256c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80256f:	a3 14 41 80 00       	mov    %eax,0x804114
  802574:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802577:	a3 10 41 80 00       	mov    %eax,0x804110
  80257c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80257f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802586:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80258b:	40                   	inc    %eax
  80258c:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802591:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802595:	75 14                	jne    8025ab <alloc_block+0x159>
  802597:	83 ec 04             	sub    $0x4,%esp
  80259a:	68 38 39 80 00       	push   $0x803938
  80259f:	6a 5b                	push   $0x5b
  8025a1:	68 5b 39 80 00       	push   $0x80395b
  8025a6:	e8 3d de ff ff       	call   8003e8 <_panic>
  8025ab:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8025b1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025b4:	89 50 02             	mov    %edx,0x2(%eax)
  8025b7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025ba:	8b 40 02             	mov    0x2(%eax),%eax
  8025bd:	85 c0                	test   %eax,%eax
  8025bf:	74 0d                	je     8025ce <alloc_block+0x17c>
  8025c1:	a1 10 41 80 00       	mov    0x804110,%eax
  8025c6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025c9:	89 50 06             	mov    %edx,0x6(%eax)
  8025cc:	eb 08                	jmp    8025d6 <alloc_block+0x184>
  8025ce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025d1:	a3 14 41 80 00       	mov    %eax,0x804114
  8025d6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025d9:	a3 10 41 80 00       	mov    %eax,0x804110
  8025de:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025e1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025e8:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8025ed:	40                   	inc    %eax
  8025ee:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  8025f3:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8025fa:	e9 2f 02 00 00       	jmp    80282e <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  8025ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802602:	c1 e0 04             	shl    $0x4,%eax
  802605:	05 60 40 80 00       	add    $0x804060,%eax
  80260a:	8b 00                	mov    (%eax),%eax
  80260c:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80260f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802613:	75 14                	jne    802629 <alloc_block+0x1d7>
  802615:	83 ec 04             	sub    $0x4,%esp
  802618:	68 73 39 80 00       	push   $0x803973
  80261d:	6a 62                	push   $0x62
  80261f:	68 5b 39 80 00       	push   $0x80395b
  802624:	e8 bf dd ff ff       	call   8003e8 <_panic>
  802629:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80262c:	8b 40 02             	mov    0x2(%eax),%eax
  80262f:	85 c0                	test   %eax,%eax
  802631:	74 11                	je     802644 <alloc_block+0x1f2>
  802633:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802636:	8b 40 02             	mov    0x2(%eax),%eax
  802639:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80263c:	8b 52 06             	mov    0x6(%edx),%edx
  80263f:	89 50 06             	mov    %edx,0x6(%eax)
  802642:	eb 14                	jmp    802658 <alloc_block+0x206>
  802644:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802647:	8b 40 06             	mov    0x6(%eax),%eax
  80264a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80264d:	c1 e2 04             	shl    $0x4,%edx
  802650:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802656:	89 02                	mov    %eax,(%edx)
  802658:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80265b:	8b 40 06             	mov    0x6(%eax),%eax
  80265e:	85 c0                	test   %eax,%eax
  802660:	74 11                	je     802673 <alloc_block+0x221>
  802662:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802665:	8b 40 06             	mov    0x6(%eax),%eax
  802668:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80266b:	8b 52 02             	mov    0x2(%edx),%edx
  80266e:	89 50 02             	mov    %edx,0x2(%eax)
  802671:	eb 14                	jmp    802687 <alloc_block+0x235>
  802673:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802676:	8b 40 02             	mov    0x2(%eax),%eax
  802679:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80267c:	c1 e2 04             	shl    $0x4,%edx
  80267f:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802685:	89 02                	mov    %eax,(%edx)
  802687:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80268a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802691:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802694:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80269b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80269e:	c1 e0 04             	shl    $0x4,%eax
  8026a1:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026a6:	8b 00                	mov    (%eax),%eax
  8026a8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ae:	c1 e0 04             	shl    $0x4,%eax
  8026b1:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026b6:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8026b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026bb:	48                   	dec    %eax
  8026bc:	ba 01 00 00 00       	mov    $0x1,%edx
  8026c1:	88 c1                	mov    %al,%cl
  8026c3:	d3 e2                	shl    %cl,%edx
  8026c5:	89 d0                	mov    %edx,%eax
  8026c7:	89 c2                	mov    %eax,%edx
  8026c9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026cc:	31 d0                	xor    %edx,%eax
  8026ce:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8026d1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8026d4:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8026d7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026da:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026dd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026e0:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8026e2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026e5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8026e9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026ec:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8026f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026f3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026f6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026f9:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8026fb:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  8026ff:	75 14                	jne    802715 <alloc_block+0x2c3>
  802701:	83 ec 04             	sub    $0x4,%esp
  802704:	68 38 39 80 00       	push   $0x803938
  802709:	6a 69                	push   $0x69
  80270b:	68 5b 39 80 00       	push   $0x80395b
  802710:	e8 d3 dc ff ff       	call   8003e8 <_panic>
  802715:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802718:	48                   	dec    %eax
  802719:	c1 e0 04             	shl    $0x4,%eax
  80271c:	05 60 40 80 00       	add    $0x804060,%eax
  802721:	8b 10                	mov    (%eax),%edx
  802723:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802726:	89 50 02             	mov    %edx,0x2(%eax)
  802729:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80272c:	8b 40 02             	mov    0x2(%eax),%eax
  80272f:	85 c0                	test   %eax,%eax
  802731:	74 16                	je     802749 <alloc_block+0x2f7>
  802733:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802736:	48                   	dec    %eax
  802737:	c1 e0 04             	shl    $0x4,%eax
  80273a:	05 60 40 80 00       	add    $0x804060,%eax
  80273f:	8b 00                	mov    (%eax),%eax
  802741:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802744:	89 50 06             	mov    %edx,0x6(%eax)
  802747:	eb 12                	jmp    80275b <alloc_block+0x309>
  802749:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80274c:	48                   	dec    %eax
  80274d:	c1 e0 04             	shl    $0x4,%eax
  802750:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802756:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802759:	89 02                	mov    %eax,(%edx)
  80275b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80275e:	48                   	dec    %eax
  80275f:	c1 e0 04             	shl    $0x4,%eax
  802762:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802768:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80276b:	89 02                	mov    %eax,(%edx)
  80276d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802770:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802777:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277a:	48                   	dec    %eax
  80277b:	89 c2                	mov    %eax,%edx
  80277d:	c1 e2 04             	shl    $0x4,%edx
  802780:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802786:	8b 12                	mov    (%edx),%edx
  802788:	42                   	inc    %edx
  802789:	c1 e0 04             	shl    $0x4,%eax
  80278c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802791:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802793:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802797:	75 14                	jne    8027ad <alloc_block+0x35b>
  802799:	83 ec 04             	sub    $0x4,%esp
  80279c:	68 38 39 80 00       	push   $0x803938
  8027a1:	6a 6a                	push   $0x6a
  8027a3:	68 5b 39 80 00       	push   $0x80395b
  8027a8:	e8 3b dc ff ff       	call   8003e8 <_panic>
  8027ad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027b0:	48                   	dec    %eax
  8027b1:	c1 e0 04             	shl    $0x4,%eax
  8027b4:	05 60 40 80 00       	add    $0x804060,%eax
  8027b9:	8b 10                	mov    (%eax),%edx
  8027bb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027be:	89 50 02             	mov    %edx,0x2(%eax)
  8027c1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027c4:	8b 40 02             	mov    0x2(%eax),%eax
  8027c7:	85 c0                	test   %eax,%eax
  8027c9:	74 16                	je     8027e1 <alloc_block+0x38f>
  8027cb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027ce:	48                   	dec    %eax
  8027cf:	c1 e0 04             	shl    $0x4,%eax
  8027d2:	05 60 40 80 00       	add    $0x804060,%eax
  8027d7:	8b 00                	mov    (%eax),%eax
  8027d9:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8027dc:	89 50 06             	mov    %edx,0x6(%eax)
  8027df:	eb 12                	jmp    8027f3 <alloc_block+0x3a1>
  8027e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027e4:	48                   	dec    %eax
  8027e5:	c1 e0 04             	shl    $0x4,%eax
  8027e8:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8027ee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027f1:	89 02                	mov    %eax,(%edx)
  8027f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027f6:	48                   	dec    %eax
  8027f7:	c1 e0 04             	shl    $0x4,%eax
  8027fa:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802800:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802803:	89 02                	mov    %eax,(%edx)
  802805:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802808:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80280f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802812:	48                   	dec    %eax
  802813:	89 c2                	mov    %eax,%edx
  802815:	c1 e2 04             	shl    $0x4,%edx
  802818:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80281e:	8b 12                	mov    (%edx),%edx
  802820:	42                   	inc    %edx
  802821:	c1 e0 04             	shl    $0x4,%eax
  802824:	05 6c 40 80 00       	add    $0x80406c,%eax
  802829:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80282b:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80282e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802831:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802834:	0f 87 c5 fd ff ff    	ja     8025ff <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80283a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80283d:	c1 e0 04             	shl    $0x4,%eax
  802840:	05 60 40 80 00       	add    $0x804060,%eax
  802845:	8b 00                	mov    (%eax),%eax
  802847:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80284a:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80284e:	75 14                	jne    802864 <alloc_block+0x412>
  802850:	83 ec 04             	sub    $0x4,%esp
  802853:	68 73 39 80 00       	push   $0x803973
  802858:	6a 6e                	push   $0x6e
  80285a:	68 5b 39 80 00       	push   $0x80395b
  80285f:	e8 84 db ff ff       	call   8003e8 <_panic>
  802864:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802867:	8b 40 02             	mov    0x2(%eax),%eax
  80286a:	85 c0                	test   %eax,%eax
  80286c:	74 11                	je     80287f <alloc_block+0x42d>
  80286e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802871:	8b 40 02             	mov    0x2(%eax),%eax
  802874:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802877:	8b 52 06             	mov    0x6(%edx),%edx
  80287a:	89 50 06             	mov    %edx,0x6(%eax)
  80287d:	eb 14                	jmp    802893 <alloc_block+0x441>
  80287f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802882:	8b 40 06             	mov    0x6(%eax),%eax
  802885:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802888:	c1 e2 04             	shl    $0x4,%edx
  80288b:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802891:	89 02                	mov    %eax,(%edx)
  802893:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802896:	8b 40 06             	mov    0x6(%eax),%eax
  802899:	85 c0                	test   %eax,%eax
  80289b:	74 11                	je     8028ae <alloc_block+0x45c>
  80289d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028a0:	8b 40 06             	mov    0x6(%eax),%eax
  8028a3:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8028a6:	8b 52 02             	mov    0x2(%edx),%edx
  8028a9:	89 50 02             	mov    %edx,0x2(%eax)
  8028ac:	eb 14                	jmp    8028c2 <alloc_block+0x470>
  8028ae:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028b1:	8b 40 02             	mov    0x2(%eax),%eax
  8028b4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028b7:	c1 e2 04             	shl    $0x4,%edx
  8028ba:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8028c0:	89 02                	mov    %eax,(%edx)
  8028c2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028c5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028cc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028cf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028d9:	c1 e0 04             	shl    $0x4,%eax
  8028dc:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028e1:	8b 00                	mov    (%eax),%eax
  8028e3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e9:	c1 e0 04             	shl    $0x4,%eax
  8028ec:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028f1:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8028f3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028f6:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8028fa:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028fd:	83 c0 0a             	add    $0xa,%eax
  802900:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802903:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802906:	c9                   	leave  
  802907:	c3                   	ret    

00802908 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802908:	55                   	push   %ebp
  802909:	89 e5                	mov    %esp,%ebp
  80290b:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80290e:	8b 45 08             	mov    0x8(%ebp),%eax
  802911:	83 e8 0a             	sub    $0xa,%eax
  802914:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802917:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80291a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80291d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802920:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802924:	e9 1a 01 00 00       	jmp    802a43 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802929:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80292c:	83 c0 0a             	add    $0xa,%eax
  80292f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802932:	ff 75 ec             	pushl  -0x14(%ebp)
  802935:	e8 e8 fa ff ff       	call   802422 <get_block_size>
  80293a:	83 c4 04             	add    $0x4,%esp
  80293d:	33 45 f4             	xor    -0xc(%ebp),%eax
  802940:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802943:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802946:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802949:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294c:	8a 40 01             	mov    0x1(%eax),%al
  80294f:	3c 01                	cmp    $0x1,%al
  802951:	0f 85 f9 00 00 00    	jne    802a50 <free_block+0x148>
  802957:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80295a:	8a 10                	mov    (%eax),%dl
  80295c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80295f:	8a 00                	mov    (%eax),%al
  802961:	38 c2                	cmp    %al,%dl
  802963:	0f 85 e7 00 00 00    	jne    802a50 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802969:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80296c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80296f:	73 06                	jae    802977 <free_block+0x6f>
  802971:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802974:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802977:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80297b:	75 17                	jne    802994 <free_block+0x8c>
  80297d:	83 ec 04             	sub    $0x4,%esp
  802980:	68 73 39 80 00       	push   $0x803973
  802985:	68 83 00 00 00       	push   $0x83
  80298a:	68 5b 39 80 00       	push   $0x80395b
  80298f:	e8 54 da ff ff       	call   8003e8 <_panic>
  802994:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802997:	8b 40 02             	mov    0x2(%eax),%eax
  80299a:	85 c0                	test   %eax,%eax
  80299c:	74 11                	je     8029af <free_block+0xa7>
  80299e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a1:	8b 40 02             	mov    0x2(%eax),%eax
  8029a4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029a7:	8b 52 06             	mov    0x6(%edx),%edx
  8029aa:	89 50 06             	mov    %edx,0x6(%eax)
  8029ad:	eb 19                	jmp    8029c8 <free_block+0xc0>
  8029af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029b2:	8a 00                	mov    (%eax),%al
  8029b4:	0f b6 d0             	movzbl %al,%edx
  8029b7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ba:	8b 40 06             	mov    0x6(%eax),%eax
  8029bd:	c1 e2 04             	shl    $0x4,%edx
  8029c0:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8029c6:	89 02                	mov    %eax,(%edx)
  8029c8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029cb:	8b 40 06             	mov    0x6(%eax),%eax
  8029ce:	85 c0                	test   %eax,%eax
  8029d0:	74 11                	je     8029e3 <free_block+0xdb>
  8029d2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029d5:	8b 40 06             	mov    0x6(%eax),%eax
  8029d8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029db:	8b 52 02             	mov    0x2(%edx),%edx
  8029de:	89 50 02             	mov    %edx,0x2(%eax)
  8029e1:	eb 19                	jmp    8029fc <free_block+0xf4>
  8029e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029e6:	8a 00                	mov    (%eax),%al
  8029e8:	0f b6 d0             	movzbl %al,%edx
  8029eb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ee:	8b 40 02             	mov    0x2(%eax),%eax
  8029f1:	c1 e2 04             	shl    $0x4,%edx
  8029f4:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8029fa:	89 02                	mov    %eax,(%edx)
  8029fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ff:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a06:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a09:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a10:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a13:	8a 00                	mov    (%eax),%al
  802a15:	0f b6 c0             	movzbl %al,%eax
  802a18:	89 c2                	mov    %eax,%edx
  802a1a:	c1 e2 04             	shl    $0x4,%edx
  802a1d:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a23:	8b 12                	mov    (%edx),%edx
  802a25:	4a                   	dec    %edx
  802a26:	c1 e0 04             	shl    $0x4,%eax
  802a29:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a2e:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802a30:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a33:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802a36:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a39:	8a 00                	mov    (%eax),%al
  802a3b:	8d 50 01             	lea    0x1(%eax),%edx
  802a3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a41:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802a43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a46:	8a 00                	mov    (%eax),%al
  802a48:	3c 0b                	cmp    $0xb,%al
  802a4a:	0f 86 d9 fe ff ff    	jbe    802929 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802a50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a53:	8a 00                	mov    (%eax),%al
  802a55:	3c 0b                	cmp    $0xb,%al
  802a57:	76 1c                	jbe    802a75 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802a59:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a5c:	83 c0 0a             	add    $0xa,%eax
  802a5f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802a62:	83 ec 0c             	sub    $0xc,%esp
  802a65:	ff 75 e0             	pushl  -0x20(%ebp)
  802a68:	e8 08 ed ff ff       	call   801775 <delete_buddy_space>
  802a6d:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802a70:	e9 af 00 00 00       	jmp    802b24 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802a75:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a79:	75 17                	jne    802a92 <free_block+0x18a>
  802a7b:	83 ec 04             	sub    $0x4,%esp
  802a7e:	68 38 39 80 00       	push   $0x803938
  802a83:	68 8d 00 00 00       	push   $0x8d
  802a88:	68 5b 39 80 00       	push   $0x80395b
  802a8d:	e8 56 d9 ff ff       	call   8003e8 <_panic>
  802a92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a95:	8a 00                	mov    (%eax),%al
  802a97:	0f b6 c0             	movzbl %al,%eax
  802a9a:	c1 e0 04             	shl    $0x4,%eax
  802a9d:	05 60 40 80 00       	add    $0x804060,%eax
  802aa2:	8b 10                	mov    (%eax),%edx
  802aa4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa7:	89 50 02             	mov    %edx,0x2(%eax)
  802aaa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aad:	8b 40 02             	mov    0x2(%eax),%eax
  802ab0:	85 c0                	test   %eax,%eax
  802ab2:	74 1a                	je     802ace <free_block+0x1c6>
  802ab4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab7:	8a 00                	mov    (%eax),%al
  802ab9:	0f b6 c0             	movzbl %al,%eax
  802abc:	c1 e0 04             	shl    $0x4,%eax
  802abf:	05 60 40 80 00       	add    $0x804060,%eax
  802ac4:	8b 00                	mov    (%eax),%eax
  802ac6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ac9:	89 50 06             	mov    %edx,0x6(%eax)
  802acc:	eb 16                	jmp    802ae4 <free_block+0x1dc>
  802ace:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad1:	8a 00                	mov    (%eax),%al
  802ad3:	0f b6 c0             	movzbl %al,%eax
  802ad6:	c1 e0 04             	shl    $0x4,%eax
  802ad9:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802adf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae2:	89 02                	mov    %eax,(%edx)
  802ae4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae7:	8a 00                	mov    (%eax),%al
  802ae9:	0f b6 c0             	movzbl %al,%eax
  802aec:	c1 e0 04             	shl    $0x4,%eax
  802aef:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802af5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af8:	89 02                	mov    %eax,(%edx)
  802afa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802afd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b07:	8a 00                	mov    (%eax),%al
  802b09:	0f b6 c0             	movzbl %al,%eax
  802b0c:	89 c2                	mov    %eax,%edx
  802b0e:	c1 e2 04             	shl    $0x4,%edx
  802b11:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b17:	8b 12                	mov    (%edx),%edx
  802b19:	42                   	inc    %edx
  802b1a:	c1 e0 04             	shl    $0x4,%eax
  802b1d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b22:	89 10                	mov    %edx,(%eax)
}
  802b24:	90                   	nop
  802b25:	c9                   	leave  
  802b26:	c3                   	ret    

00802b27 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802b27:	55                   	push   %ebp
  802b28:	89 e5                	mov    %esp,%ebp
  802b2a:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802b2d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b31:	75 13                	jne    802b46 <realloc_block+0x1f>
  802b33:	83 ec 0c             	sub    $0xc,%esp
  802b36:	ff 75 0c             	pushl  0xc(%ebp)
  802b39:	e8 14 f9 ff ff       	call   802452 <alloc_block>
  802b3e:	83 c4 10             	add    $0x10,%esp
  802b41:	e9 a7 03 00 00       	jmp    802eed <realloc_block+0x3c6>
	if(newSize==0){
  802b46:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802b4a:	75 18                	jne    802b64 <realloc_block+0x3d>
		free_block(va);
  802b4c:	83 ec 0c             	sub    $0xc,%esp
  802b4f:	ff 75 08             	pushl  0x8(%ebp)
  802b52:	e8 b1 fd ff ff       	call   802908 <free_block>
  802b57:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802b5a:	b8 00 00 00 00       	mov    $0x0,%eax
  802b5f:	e9 89 03 00 00       	jmp    802eed <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802b64:	8b 45 08             	mov    0x8(%ebp),%eax
  802b67:	83 e8 0a             	sub    $0xa,%eax
  802b6a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802b6d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b70:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802b73:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b76:	83 c0 0a             	add    $0xa,%eax
  802b79:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802b7c:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802b83:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b8a:	eb 1e                	jmp    802baa <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802b8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b8f:	ba 01 00 00 00       	mov    $0x1,%edx
  802b94:	88 c1                	mov    %al,%cl
  802b96:	d3 e2                	shl    %cl,%edx
  802b98:	89 d0                	mov    %edx,%eax
  802b9a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802b9d:	72 08                	jb     802ba7 <realloc_block+0x80>
			needed_level=i;
  802b9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802ba5:	eb 09                	jmp    802bb0 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802ba7:	ff 45 f0             	incl   -0x10(%ebp)
  802baa:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802bae:	7e dc                	jle    802b8c <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802bb0:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802bb4:	75 0a                	jne    802bc0 <realloc_block+0x99>
  802bb6:	b8 00 00 00 00       	mov    $0x0,%eax
  802bbb:	e9 2d 03 00 00       	jmp    802eed <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802bc0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bc3:	8a 00                	mov    (%eax),%al
  802bc5:	0f b6 c0             	movzbl %al,%eax
  802bc8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bcb:	0f 8c 0b 01 00 00    	jl     802cdc <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802bd1:	e9 ed 00 00 00       	jmp    802cc3 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802bd6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bd9:	8a 00                	mov    (%eax),%al
  802bdb:	0f b6 c0             	movzbl %al,%eax
  802bde:	48                   	dec    %eax
  802bdf:	ba 01 00 00 00       	mov    $0x1,%edx
  802be4:	88 c1                	mov    %al,%cl
  802be6:	d3 e2                	shl    %cl,%edx
  802be8:	89 d0                	mov    %edx,%eax
  802bea:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802bed:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802bf0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802bf3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802bf6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bf9:	8a 00                	mov    (%eax),%al
  802bfb:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bfe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c01:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802c03:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c06:	8a 10                	mov    (%eax),%dl
  802c08:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c0b:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802c0d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c10:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802c14:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c18:	75 17                	jne    802c31 <realloc_block+0x10a>
  802c1a:	83 ec 04             	sub    $0x4,%esp
  802c1d:	68 38 39 80 00       	push   $0x803938
  802c22:	68 b4 00 00 00       	push   $0xb4
  802c27:	68 5b 39 80 00       	push   $0x80395b
  802c2c:	e8 b7 d7 ff ff       	call   8003e8 <_panic>
  802c31:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c34:	8a 00                	mov    (%eax),%al
  802c36:	0f b6 c0             	movzbl %al,%eax
  802c39:	c1 e0 04             	shl    $0x4,%eax
  802c3c:	05 60 40 80 00       	add    $0x804060,%eax
  802c41:	8b 10                	mov    (%eax),%edx
  802c43:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c46:	89 50 02             	mov    %edx,0x2(%eax)
  802c49:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c4c:	8b 40 02             	mov    0x2(%eax),%eax
  802c4f:	85 c0                	test   %eax,%eax
  802c51:	74 1a                	je     802c6d <realloc_block+0x146>
  802c53:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c56:	8a 00                	mov    (%eax),%al
  802c58:	0f b6 c0             	movzbl %al,%eax
  802c5b:	c1 e0 04             	shl    $0x4,%eax
  802c5e:	05 60 40 80 00       	add    $0x804060,%eax
  802c63:	8b 00                	mov    (%eax),%eax
  802c65:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c68:	89 50 06             	mov    %edx,0x6(%eax)
  802c6b:	eb 16                	jmp    802c83 <realloc_block+0x15c>
  802c6d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c70:	8a 00                	mov    (%eax),%al
  802c72:	0f b6 c0             	movzbl %al,%eax
  802c75:	c1 e0 04             	shl    $0x4,%eax
  802c78:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802c7e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c81:	89 02                	mov    %eax,(%edx)
  802c83:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c86:	8a 00                	mov    (%eax),%al
  802c88:	0f b6 c0             	movzbl %al,%eax
  802c8b:	c1 e0 04             	shl    $0x4,%eax
  802c8e:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802c94:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c97:	89 02                	mov    %eax,(%edx)
  802c99:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c9c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ca3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ca6:	8a 00                	mov    (%eax),%al
  802ca8:	0f b6 c0             	movzbl %al,%eax
  802cab:	89 c2                	mov    %eax,%edx
  802cad:	c1 e2 04             	shl    $0x4,%edx
  802cb0:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802cb6:	8b 12                	mov    (%edx),%edx
  802cb8:	42                   	inc    %edx
  802cb9:	c1 e0 04             	shl    $0x4,%eax
  802cbc:	05 6c 40 80 00       	add    $0x80406c,%eax
  802cc1:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802cc3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cc6:	8a 00                	mov    (%eax),%al
  802cc8:	0f b6 c0             	movzbl %al,%eax
  802ccb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802cce:	0f 8f 02 ff ff ff    	jg     802bd6 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802cd4:	8b 45 08             	mov    0x8(%ebp),%eax
  802cd7:	e9 11 02 00 00       	jmp    802eed <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802cdc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cdf:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802ce2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ce5:	8a 00                	mov    (%eax),%al
  802ce7:	0f b6 c0             	movzbl %al,%eax
  802cea:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802ced:	eb 42                	jmp    802d31 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802cef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cf2:	ba 01 00 00 00       	mov    $0x1,%edx
  802cf7:	88 c1                	mov    %al,%cl
  802cf9:	d3 e2                	shl    %cl,%edx
  802cfb:	89 d0                	mov    %edx,%eax
  802cfd:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d00:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d03:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d06:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802d09:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d0c:	8a 40 01             	mov    0x1(%eax),%al
  802d0f:	3c 01                	cmp    $0x1,%al
  802d11:	75 26                	jne    802d39 <realloc_block+0x212>
  802d13:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d16:	8a 00                	mov    (%eax),%al
  802d18:	0f b6 c0             	movzbl %al,%eax
  802d1b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802d1e:	75 19                	jne    802d39 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802d20:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d23:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d26:	73 06                	jae    802d2e <realloc_block+0x207>
  802d28:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d2b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d2e:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802d31:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d34:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d37:	7c b6                	jl     802cef <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802d39:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d3c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d3f:	0f 85 56 01 00 00    	jne    802e9b <realloc_block+0x374>
		check_address=address;
  802d45:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d48:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802d4b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d4e:	8a 00                	mov    (%eax),%al
  802d50:	0f b6 c0             	movzbl %al,%eax
  802d53:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802d56:	e9 e4 00 00 00       	jmp    802e3f <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d5b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d5e:	ba 01 00 00 00       	mov    $0x1,%edx
  802d63:	88 c1                	mov    %al,%cl
  802d65:	d3 e2                	shl    %cl,%edx
  802d67:	89 d0                	mov    %edx,%eax
  802d69:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d6c:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d6f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d72:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d75:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802d79:	75 17                	jne    802d92 <realloc_block+0x26b>
  802d7b:	83 ec 04             	sub    $0x4,%esp
  802d7e:	68 73 39 80 00       	push   $0x803973
  802d83:	68 ca 00 00 00       	push   $0xca
  802d88:	68 5b 39 80 00       	push   $0x80395b
  802d8d:	e8 56 d6 ff ff       	call   8003e8 <_panic>
  802d92:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d95:	8b 40 02             	mov    0x2(%eax),%eax
  802d98:	85 c0                	test   %eax,%eax
  802d9a:	74 11                	je     802dad <realloc_block+0x286>
  802d9c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d9f:	8b 40 02             	mov    0x2(%eax),%eax
  802da2:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802da5:	8b 52 06             	mov    0x6(%edx),%edx
  802da8:	89 50 06             	mov    %edx,0x6(%eax)
  802dab:	eb 19                	jmp    802dc6 <realloc_block+0x29f>
  802dad:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802db0:	8a 00                	mov    (%eax),%al
  802db2:	0f b6 d0             	movzbl %al,%edx
  802db5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802db8:	8b 40 06             	mov    0x6(%eax),%eax
  802dbb:	c1 e2 04             	shl    $0x4,%edx
  802dbe:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802dc4:	89 02                	mov    %eax,(%edx)
  802dc6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dc9:	8b 40 06             	mov    0x6(%eax),%eax
  802dcc:	85 c0                	test   %eax,%eax
  802dce:	74 11                	je     802de1 <realloc_block+0x2ba>
  802dd0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dd3:	8b 40 06             	mov    0x6(%eax),%eax
  802dd6:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802dd9:	8b 52 02             	mov    0x2(%edx),%edx
  802ddc:	89 50 02             	mov    %edx,0x2(%eax)
  802ddf:	eb 19                	jmp    802dfa <realloc_block+0x2d3>
  802de1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802de4:	8a 00                	mov    (%eax),%al
  802de6:	0f b6 d0             	movzbl %al,%edx
  802de9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dec:	8b 40 02             	mov    0x2(%eax),%eax
  802def:	c1 e2 04             	shl    $0x4,%edx
  802df2:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802df8:	89 02                	mov    %eax,(%edx)
  802dfa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dfd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e04:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e07:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e0e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e11:	8a 00                	mov    (%eax),%al
  802e13:	0f b6 c0             	movzbl %al,%eax
  802e16:	89 c2                	mov    %eax,%edx
  802e18:	c1 e2 04             	shl    $0x4,%edx
  802e1b:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802e21:	8b 12                	mov    (%edx),%edx
  802e23:	4a                   	dec    %edx
  802e24:	c1 e0 04             	shl    $0x4,%eax
  802e27:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e2c:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802e2e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e31:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e34:	73 06                	jae    802e3c <realloc_block+0x315>
  802e36:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e39:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802e3c:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802e3f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e42:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e45:	0f 8c 10 ff ff ff    	jl     802d5b <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802e4b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e4e:	83 c0 0a             	add    $0xa,%eax
  802e51:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e54:	8b 45 08             	mov    0x8(%ebp),%eax
  802e57:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802e5a:	74 23                	je     802e7f <realloc_block+0x358>
  802e5c:	83 ec 0c             	sub    $0xc,%esp
  802e5f:	ff 75 08             	pushl  0x8(%ebp)
  802e62:	e8 bb f5 ff ff       	call   802422 <get_block_size>
  802e67:	83 c4 10             	add    $0x10,%esp
  802e6a:	83 e8 0a             	sub    $0xa,%eax
  802e6d:	83 ec 04             	sub    $0x4,%esp
  802e70:	50                   	push   %eax
  802e71:	ff 75 08             	pushl  0x8(%ebp)
  802e74:	ff 75 c0             	pushl  -0x40(%ebp)
  802e77:	e8 1c e2 ff ff       	call   801098 <memmove>
  802e7c:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802e7f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e82:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802e85:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e88:	88 c2                	mov    %al,%dl
  802e8a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e8d:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802e8f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e92:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802e96:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e99:	eb 52                	jmp    802eed <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802e9b:	83 ec 0c             	sub    $0xc,%esp
  802e9e:	ff 75 0c             	pushl  0xc(%ebp)
  802ea1:	e8 ac f5 ff ff       	call   802452 <alloc_block>
  802ea6:	83 c4 10             	add    $0x10,%esp
  802ea9:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802eac:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802eb0:	74 36                	je     802ee8 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802eb2:	83 ec 0c             	sub    $0xc,%esp
  802eb5:	ff 75 08             	pushl  0x8(%ebp)
  802eb8:	e8 65 f5 ff ff       	call   802422 <get_block_size>
  802ebd:	83 c4 10             	add    $0x10,%esp
  802ec0:	83 e8 0a             	sub    $0xa,%eax
  802ec3:	83 ec 04             	sub    $0x4,%esp
  802ec6:	50                   	push   %eax
  802ec7:	ff 75 08             	pushl  0x8(%ebp)
  802eca:	ff 75 b8             	pushl  -0x48(%ebp)
  802ecd:	e8 4e e1 ff ff       	call   801020 <memcpy>
  802ed2:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802ed5:	83 ec 0c             	sub    $0xc,%esp
  802ed8:	ff 75 08             	pushl  0x8(%ebp)
  802edb:	e8 28 fa ff ff       	call   802908 <free_block>
  802ee0:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802ee3:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802ee6:	eb 05                	jmp    802eed <realloc_block+0x3c6>
	}
	return NULL;
  802ee8:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802eed:	c9                   	leave  
  802eee:	c3                   	ret    
  802eef:	90                   	nop

00802ef0 <__udivdi3>:
  802ef0:	55                   	push   %ebp
  802ef1:	57                   	push   %edi
  802ef2:	56                   	push   %esi
  802ef3:	53                   	push   %ebx
  802ef4:	83 ec 1c             	sub    $0x1c,%esp
  802ef7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802efb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802eff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f03:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802f07:	89 ca                	mov    %ecx,%edx
  802f09:	89 f8                	mov    %edi,%eax
  802f0b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802f0f:	85 f6                	test   %esi,%esi
  802f11:	75 2d                	jne    802f40 <__udivdi3+0x50>
  802f13:	39 cf                	cmp    %ecx,%edi
  802f15:	77 65                	ja     802f7c <__udivdi3+0x8c>
  802f17:	89 fd                	mov    %edi,%ebp
  802f19:	85 ff                	test   %edi,%edi
  802f1b:	75 0b                	jne    802f28 <__udivdi3+0x38>
  802f1d:	b8 01 00 00 00       	mov    $0x1,%eax
  802f22:	31 d2                	xor    %edx,%edx
  802f24:	f7 f7                	div    %edi
  802f26:	89 c5                	mov    %eax,%ebp
  802f28:	31 d2                	xor    %edx,%edx
  802f2a:	89 c8                	mov    %ecx,%eax
  802f2c:	f7 f5                	div    %ebp
  802f2e:	89 c1                	mov    %eax,%ecx
  802f30:	89 d8                	mov    %ebx,%eax
  802f32:	f7 f5                	div    %ebp
  802f34:	89 cf                	mov    %ecx,%edi
  802f36:	89 fa                	mov    %edi,%edx
  802f38:	83 c4 1c             	add    $0x1c,%esp
  802f3b:	5b                   	pop    %ebx
  802f3c:	5e                   	pop    %esi
  802f3d:	5f                   	pop    %edi
  802f3e:	5d                   	pop    %ebp
  802f3f:	c3                   	ret    
  802f40:	39 ce                	cmp    %ecx,%esi
  802f42:	77 28                	ja     802f6c <__udivdi3+0x7c>
  802f44:	0f bd fe             	bsr    %esi,%edi
  802f47:	83 f7 1f             	xor    $0x1f,%edi
  802f4a:	75 40                	jne    802f8c <__udivdi3+0x9c>
  802f4c:	39 ce                	cmp    %ecx,%esi
  802f4e:	72 0a                	jb     802f5a <__udivdi3+0x6a>
  802f50:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802f54:	0f 87 9e 00 00 00    	ja     802ff8 <__udivdi3+0x108>
  802f5a:	b8 01 00 00 00       	mov    $0x1,%eax
  802f5f:	89 fa                	mov    %edi,%edx
  802f61:	83 c4 1c             	add    $0x1c,%esp
  802f64:	5b                   	pop    %ebx
  802f65:	5e                   	pop    %esi
  802f66:	5f                   	pop    %edi
  802f67:	5d                   	pop    %ebp
  802f68:	c3                   	ret    
  802f69:	8d 76 00             	lea    0x0(%esi),%esi
  802f6c:	31 ff                	xor    %edi,%edi
  802f6e:	31 c0                	xor    %eax,%eax
  802f70:	89 fa                	mov    %edi,%edx
  802f72:	83 c4 1c             	add    $0x1c,%esp
  802f75:	5b                   	pop    %ebx
  802f76:	5e                   	pop    %esi
  802f77:	5f                   	pop    %edi
  802f78:	5d                   	pop    %ebp
  802f79:	c3                   	ret    
  802f7a:	66 90                	xchg   %ax,%ax
  802f7c:	89 d8                	mov    %ebx,%eax
  802f7e:	f7 f7                	div    %edi
  802f80:	31 ff                	xor    %edi,%edi
  802f82:	89 fa                	mov    %edi,%edx
  802f84:	83 c4 1c             	add    $0x1c,%esp
  802f87:	5b                   	pop    %ebx
  802f88:	5e                   	pop    %esi
  802f89:	5f                   	pop    %edi
  802f8a:	5d                   	pop    %ebp
  802f8b:	c3                   	ret    
  802f8c:	bd 20 00 00 00       	mov    $0x20,%ebp
  802f91:	89 eb                	mov    %ebp,%ebx
  802f93:	29 fb                	sub    %edi,%ebx
  802f95:	89 f9                	mov    %edi,%ecx
  802f97:	d3 e6                	shl    %cl,%esi
  802f99:	89 c5                	mov    %eax,%ebp
  802f9b:	88 d9                	mov    %bl,%cl
  802f9d:	d3 ed                	shr    %cl,%ebp
  802f9f:	89 e9                	mov    %ebp,%ecx
  802fa1:	09 f1                	or     %esi,%ecx
  802fa3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802fa7:	89 f9                	mov    %edi,%ecx
  802fa9:	d3 e0                	shl    %cl,%eax
  802fab:	89 c5                	mov    %eax,%ebp
  802fad:	89 d6                	mov    %edx,%esi
  802faf:	88 d9                	mov    %bl,%cl
  802fb1:	d3 ee                	shr    %cl,%esi
  802fb3:	89 f9                	mov    %edi,%ecx
  802fb5:	d3 e2                	shl    %cl,%edx
  802fb7:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fbb:	88 d9                	mov    %bl,%cl
  802fbd:	d3 e8                	shr    %cl,%eax
  802fbf:	09 c2                	or     %eax,%edx
  802fc1:	89 d0                	mov    %edx,%eax
  802fc3:	89 f2                	mov    %esi,%edx
  802fc5:	f7 74 24 0c          	divl   0xc(%esp)
  802fc9:	89 d6                	mov    %edx,%esi
  802fcb:	89 c3                	mov    %eax,%ebx
  802fcd:	f7 e5                	mul    %ebp
  802fcf:	39 d6                	cmp    %edx,%esi
  802fd1:	72 19                	jb     802fec <__udivdi3+0xfc>
  802fd3:	74 0b                	je     802fe0 <__udivdi3+0xf0>
  802fd5:	89 d8                	mov    %ebx,%eax
  802fd7:	31 ff                	xor    %edi,%edi
  802fd9:	e9 58 ff ff ff       	jmp    802f36 <__udivdi3+0x46>
  802fde:	66 90                	xchg   %ax,%ax
  802fe0:	8b 54 24 08          	mov    0x8(%esp),%edx
  802fe4:	89 f9                	mov    %edi,%ecx
  802fe6:	d3 e2                	shl    %cl,%edx
  802fe8:	39 c2                	cmp    %eax,%edx
  802fea:	73 e9                	jae    802fd5 <__udivdi3+0xe5>
  802fec:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802fef:	31 ff                	xor    %edi,%edi
  802ff1:	e9 40 ff ff ff       	jmp    802f36 <__udivdi3+0x46>
  802ff6:	66 90                	xchg   %ax,%ax
  802ff8:	31 c0                	xor    %eax,%eax
  802ffa:	e9 37 ff ff ff       	jmp    802f36 <__udivdi3+0x46>
  802fff:	90                   	nop

00803000 <__umoddi3>:
  803000:	55                   	push   %ebp
  803001:	57                   	push   %edi
  803002:	56                   	push   %esi
  803003:	53                   	push   %ebx
  803004:	83 ec 1c             	sub    $0x1c,%esp
  803007:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80300b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80300f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803013:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803017:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80301b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80301f:	89 f3                	mov    %esi,%ebx
  803021:	89 fa                	mov    %edi,%edx
  803023:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803027:	89 34 24             	mov    %esi,(%esp)
  80302a:	85 c0                	test   %eax,%eax
  80302c:	75 1a                	jne    803048 <__umoddi3+0x48>
  80302e:	39 f7                	cmp    %esi,%edi
  803030:	0f 86 a2 00 00 00    	jbe    8030d8 <__umoddi3+0xd8>
  803036:	89 c8                	mov    %ecx,%eax
  803038:	89 f2                	mov    %esi,%edx
  80303a:	f7 f7                	div    %edi
  80303c:	89 d0                	mov    %edx,%eax
  80303e:	31 d2                	xor    %edx,%edx
  803040:	83 c4 1c             	add    $0x1c,%esp
  803043:	5b                   	pop    %ebx
  803044:	5e                   	pop    %esi
  803045:	5f                   	pop    %edi
  803046:	5d                   	pop    %ebp
  803047:	c3                   	ret    
  803048:	39 f0                	cmp    %esi,%eax
  80304a:	0f 87 ac 00 00 00    	ja     8030fc <__umoddi3+0xfc>
  803050:	0f bd e8             	bsr    %eax,%ebp
  803053:	83 f5 1f             	xor    $0x1f,%ebp
  803056:	0f 84 ac 00 00 00    	je     803108 <__umoddi3+0x108>
  80305c:	bf 20 00 00 00       	mov    $0x20,%edi
  803061:	29 ef                	sub    %ebp,%edi
  803063:	89 fe                	mov    %edi,%esi
  803065:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803069:	89 e9                	mov    %ebp,%ecx
  80306b:	d3 e0                	shl    %cl,%eax
  80306d:	89 d7                	mov    %edx,%edi
  80306f:	89 f1                	mov    %esi,%ecx
  803071:	d3 ef                	shr    %cl,%edi
  803073:	09 c7                	or     %eax,%edi
  803075:	89 e9                	mov    %ebp,%ecx
  803077:	d3 e2                	shl    %cl,%edx
  803079:	89 14 24             	mov    %edx,(%esp)
  80307c:	89 d8                	mov    %ebx,%eax
  80307e:	d3 e0                	shl    %cl,%eax
  803080:	89 c2                	mov    %eax,%edx
  803082:	8b 44 24 08          	mov    0x8(%esp),%eax
  803086:	d3 e0                	shl    %cl,%eax
  803088:	89 44 24 04          	mov    %eax,0x4(%esp)
  80308c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803090:	89 f1                	mov    %esi,%ecx
  803092:	d3 e8                	shr    %cl,%eax
  803094:	09 d0                	or     %edx,%eax
  803096:	d3 eb                	shr    %cl,%ebx
  803098:	89 da                	mov    %ebx,%edx
  80309a:	f7 f7                	div    %edi
  80309c:	89 d3                	mov    %edx,%ebx
  80309e:	f7 24 24             	mull   (%esp)
  8030a1:	89 c6                	mov    %eax,%esi
  8030a3:	89 d1                	mov    %edx,%ecx
  8030a5:	39 d3                	cmp    %edx,%ebx
  8030a7:	0f 82 87 00 00 00    	jb     803134 <__umoddi3+0x134>
  8030ad:	0f 84 91 00 00 00    	je     803144 <__umoddi3+0x144>
  8030b3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8030b7:	29 f2                	sub    %esi,%edx
  8030b9:	19 cb                	sbb    %ecx,%ebx
  8030bb:	89 d8                	mov    %ebx,%eax
  8030bd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8030c1:	d3 e0                	shl    %cl,%eax
  8030c3:	89 e9                	mov    %ebp,%ecx
  8030c5:	d3 ea                	shr    %cl,%edx
  8030c7:	09 d0                	or     %edx,%eax
  8030c9:	89 e9                	mov    %ebp,%ecx
  8030cb:	d3 eb                	shr    %cl,%ebx
  8030cd:	89 da                	mov    %ebx,%edx
  8030cf:	83 c4 1c             	add    $0x1c,%esp
  8030d2:	5b                   	pop    %ebx
  8030d3:	5e                   	pop    %esi
  8030d4:	5f                   	pop    %edi
  8030d5:	5d                   	pop    %ebp
  8030d6:	c3                   	ret    
  8030d7:	90                   	nop
  8030d8:	89 fd                	mov    %edi,%ebp
  8030da:	85 ff                	test   %edi,%edi
  8030dc:	75 0b                	jne    8030e9 <__umoddi3+0xe9>
  8030de:	b8 01 00 00 00       	mov    $0x1,%eax
  8030e3:	31 d2                	xor    %edx,%edx
  8030e5:	f7 f7                	div    %edi
  8030e7:	89 c5                	mov    %eax,%ebp
  8030e9:	89 f0                	mov    %esi,%eax
  8030eb:	31 d2                	xor    %edx,%edx
  8030ed:	f7 f5                	div    %ebp
  8030ef:	89 c8                	mov    %ecx,%eax
  8030f1:	f7 f5                	div    %ebp
  8030f3:	89 d0                	mov    %edx,%eax
  8030f5:	e9 44 ff ff ff       	jmp    80303e <__umoddi3+0x3e>
  8030fa:	66 90                	xchg   %ax,%ax
  8030fc:	89 c8                	mov    %ecx,%eax
  8030fe:	89 f2                	mov    %esi,%edx
  803100:	83 c4 1c             	add    $0x1c,%esp
  803103:	5b                   	pop    %ebx
  803104:	5e                   	pop    %esi
  803105:	5f                   	pop    %edi
  803106:	5d                   	pop    %ebp
  803107:	c3                   	ret    
  803108:	3b 04 24             	cmp    (%esp),%eax
  80310b:	72 06                	jb     803113 <__umoddi3+0x113>
  80310d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803111:	77 0f                	ja     803122 <__umoddi3+0x122>
  803113:	89 f2                	mov    %esi,%edx
  803115:	29 f9                	sub    %edi,%ecx
  803117:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80311b:	89 14 24             	mov    %edx,(%esp)
  80311e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803122:	8b 44 24 04          	mov    0x4(%esp),%eax
  803126:	8b 14 24             	mov    (%esp),%edx
  803129:	83 c4 1c             	add    $0x1c,%esp
  80312c:	5b                   	pop    %ebx
  80312d:	5e                   	pop    %esi
  80312e:	5f                   	pop    %edi
  80312f:	5d                   	pop    %ebp
  803130:	c3                   	ret    
  803131:	8d 76 00             	lea    0x0(%esi),%esi
  803134:	2b 04 24             	sub    (%esp),%eax
  803137:	19 fa                	sbb    %edi,%edx
  803139:	89 d1                	mov    %edx,%ecx
  80313b:	89 c6                	mov    %eax,%esi
  80313d:	e9 71 ff ff ff       	jmp    8030b3 <__umoddi3+0xb3>
  803142:	66 90                	xchg   %ax,%ax
  803144:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803148:	72 ea                	jb     803134 <__umoddi3+0x134>
  80314a:	89 d9                	mov    %ebx,%ecx
  80314c:	e9 62 ff ff ff       	jmp    8030b3 <__umoddi3+0xb3>
