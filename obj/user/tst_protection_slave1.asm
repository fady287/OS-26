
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
  80005e:	68 c0 30 80 00       	push   $0x8030c0
  800063:	6a 0c                	push   $0xc
  800065:	68 dc 30 80 00       	push   $0x8030dc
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
  800106:	68 f9 30 80 00       	push   $0x8030f9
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
  800141:	68 17 31 80 00       	push   $0x803117
  800146:	68 25 31 80 00       	push   $0x803125
  80014b:	6a 24                	push   $0x24
  80014d:	68 dc 30 80 00       	push   $0x8030dc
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
  800163:	e8 ff 1f 00 00       	call   802167 <inctst>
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
  800177:	e8 e3 1e 00 00       	call   80205f <sys_getenvindex>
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
  8001e8:	bb b7 32 80 00       	mov    $0x8032b7,%ebx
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
  800220:	e8 3a 20 00 00       	call   80225f <sys_utilities>
  800225:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800228:	e8 ba 1b 00 00       	call   801de7 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80022d:	83 ec 0c             	sub    $0xc,%esp
  800230:	68 54 31 80 00       	push   $0x803154
  800235:	e8 7c 04 00 00       	call   8006b6 <cprintf>
  80023a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80023d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800240:	85 c0                	test   %eax,%eax
  800242:	74 58                	je     80029c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800244:	e8 34 20 00 00       	call   80227d <sys_get_optimal_num_faults>
  800249:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800252:	bb 1b 33 80 00       	mov    $0x80331b,%ebx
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
  80027f:	e8 db 1f 00 00       	call   80225f <sys_utilities>
  800284:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800287:	83 ec 08             	sub    $0x8,%esp
  80028a:	ff 75 dc             	pushl  -0x24(%ebp)
  80028d:	68 7c 31 80 00       	push   $0x80317c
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
  8002b7:	68 a0 31 80 00       	push   $0x8031a0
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
  8002e8:	68 cc 31 80 00       	push   $0x8031cc
  8002ed:	e8 c4 03 00 00       	call   8006b6 <cprintf>
  8002f2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002f5:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fa:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800300:	83 ec 08             	sub    $0x8,%esp
  800303:	50                   	push   %eax
  800304:	68 29 32 80 00       	push   $0x803229
  800309:	e8 a8 03 00 00       	call   8006b6 <cprintf>
  80030e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800311:	83 ec 0c             	sub    $0xc,%esp
  800314:	68 42 32 80 00       	push   $0x803242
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
  800343:	68 5e 32 80 00       	push   $0x80325e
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
  80035c:	68 6d 32 80 00       	push   $0x80326d
  800361:	e8 50 03 00 00       	call   8006b6 <cprintf>
  800366:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800369:	a1 20 40 80 00       	mov    0x804020,%eax
  80036e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800374:	83 ec 08             	sub    $0x8,%esp
  800377:	50                   	push   %eax
  800378:	68 74 32 80 00       	push   $0x803274
  80037d:	e8 34 03 00 00       	call   8006b6 <cprintf>
  800382:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800385:	a1 20 40 80 00       	mov    0x804020,%eax
  80038a:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800390:	83 ec 08             	sub    $0x8,%esp
  800393:	50                   	push   %eax
  800394:	68 94 32 80 00       	push   $0x803294
  800399:	e8 18 03 00 00       	call   8006b6 <cprintf>
  80039e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003a1:	83 ec 0c             	sub    $0xc,%esp
  8003a4:	68 54 31 80 00       	push   $0x803154
  8003a9:	e8 08 03 00 00       	call   8006b6 <cprintf>
  8003ae:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003b1:	e8 4b 1a 00 00       	call   801e01 <sys_unlock_cons>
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
  8003cf:	e8 57 1c 00 00       	call   80202b <sys_destroy_env>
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
  8003e0:	e8 ac 1c 00 00       	call   802091 <sys_exit_env>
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
  800409:	68 80 33 80 00       	push   $0x803380
  80040e:	e8 a3 02 00 00       	call   8006b6 <cprintf>
  800413:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800416:	a1 04 40 80 00       	mov    0x804004,%eax
  80041b:	83 ec 0c             	sub    $0xc,%esp
  80041e:	ff 75 0c             	pushl  0xc(%ebp)
  800421:	ff 75 08             	pushl  0x8(%ebp)
  800424:	50                   	push   %eax
  800425:	68 88 33 80 00       	push   $0x803388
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
  80044b:	68 b0 33 80 00       	push   $0x8033b0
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
  80047a:	68 b4 33 80 00       	push   $0x8033b4
  80047f:	6a 26                	push   $0x26
  800481:	68 00 34 80 00       	push   $0x803400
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
  80054f:	68 0c 34 80 00       	push   $0x80340c
  800554:	6a 3a                	push   $0x3a
  800556:	68 00 34 80 00       	push   $0x803400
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
  8005c2:	68 60 34 80 00       	push   $0x803460
  8005c7:	6a 44                	push   $0x44
  8005c9:	68 00 34 80 00       	push   $0x803400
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
  800621:	e8 7d 17 00 00       	call   801da3 <sys_cputs>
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
  80069f:	e8 ff 16 00 00       	call   801da3 <sys_cputs>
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
  80072e:	e8 b4 16 00 00       	call   801de7 <sys_lock_cons>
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
  80074e:	e8 ae 16 00 00       	call   801e01 <sys_unlock_cons>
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
  800798:	e8 a7 26 00 00       	call   802e44 <__udivdi3>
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
  8007e8:	e8 67 27 00 00       	call   802f54 <__umoddi3>
  8007ed:	83 c4 10             	add    $0x10,%esp
  8007f0:	05 d4 36 80 00       	add    $0x8036d4,%eax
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
  800943:	8b 04 85 f8 36 80 00 	mov    0x8036f8(,%eax,4),%eax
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
  800a24:	8b 34 9d 40 35 80 00 	mov    0x803540(,%ebx,4),%esi
  800a2b:	85 f6                	test   %esi,%esi
  800a2d:	75 19                	jne    800a48 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a2f:	53                   	push   %ebx
  800a30:	68 e5 36 80 00       	push   $0x8036e5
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
  800a49:	68 ee 36 80 00       	push   $0x8036ee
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
  800a76:	be f1 36 80 00       	mov    $0x8036f1,%esi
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
  8015aa:	e8 3c 0d 00 00       	call   8022eb <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015af:	e8 e6 0b 00 00       	call   80219a <sys_get_uheap_strategy>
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
  8017d6:	e8 ca 0b 00 00       	call   8023a5 <alloc_block>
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
  801830:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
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
  801850:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801857:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80185a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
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
  80186e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  801891:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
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
  8018b5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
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
  8018d5:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8018dc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8018df:	83 ec 0c             	sub    $0xc,%esp
  8018e2:	ff 75 f0             	pushl  -0x10(%ebp)
  8018e5:	e8 1f fd ff ff       	call   801609 <uremgap>
  8018ea:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f0:	8b 55 08             	mov    0x8(%ebp),%edx
  8018f3:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  8018fa:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018fd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801900:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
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
  801921:	e8 a9 09 00 00       	call   8022cf <sys_allocate_user_mem>
  801926:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801929:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80192c:	e9 bf 00 00 00       	jmp    8019f0 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801931:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801938:	74 51                	je     80198b <malloc+0x1e3>
  80193a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80193d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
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
  80196e:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801975:	83 ec 08             	sub    $0x8,%esp
  801978:	ff 75 08             	pushl  0x8(%ebp)
  80197b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80197e:	e8 4c 09 00 00       	call   8022cf <sys_allocate_user_mem>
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
  8019c5:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  8019cc:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8019d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d5:	01 d0                	add    %edx,%eax
  8019d7:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  8019dc:	83 ec 08             	sub    $0x8,%esp
  8019df:	ff 75 08             	pushl  0x8(%ebp)
  8019e2:	ff 75 d0             	pushl  -0x30(%ebp)
  8019e5:	e8 e5 08 00 00       	call   8022cf <sys_allocate_user_mem>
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
  801a33:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801a3a:	85 c0                	test   %eax,%eax
  801a3c:	74 13                	je     801a51 <free+0x5f>
		free_block(virtual_address);
  801a3e:	83 ec 0c             	sub    $0xc,%esp
  801a41:	ff 75 08             	pushl  0x8(%ebp)
  801a44:	e8 12 0e 00 00       	call   80285b <free_block>
  801a49:	83 c4 10             	add    $0x10,%esp
		return;
  801a4c:	e9 b9 01 00 00       	jmp    801c0a <free+0x218>
	}
	uint32 size = usz[index];
  801a51:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a54:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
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
  801a86:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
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
  801ab0:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ab7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801aba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801abd:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ac4:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801ac7:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801ace:	74 55                	je     801b25 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801ad0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ada:	c1 e8 0c             	shr    $0xc,%eax
  801add:	89 c2                	mov    %eax,%edx
  801adf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae2:	01 d0                	add    %edx,%eax
  801ae4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ae7:	75 3c                	jne    801b25 <free+0x133>
			usz[cur] += usz[nxt];
  801ae9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801aec:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801af3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801af6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801afd:	01 c2                	add    %eax,%edx
  801aff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b02:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801b09:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b0c:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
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
  801b31:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b38:	c1 e8 0c             	shr    $0xc,%eax
  801b3b:	89 c2                	mov    %eax,%edx
  801b3d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b40:	01 d0                	add    %edx,%eax
  801b42:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b45:	75 42                	jne    801b89 <free+0x197>
			usz[prv] += usz[cur];
  801b47:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b4a:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b51:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b54:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b5b:	01 c2                	add    %eax,%edx
  801b5d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b60:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801b67:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b6a:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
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
  801b92:	e8 1c 07 00 00       	call   8022b3 <sys_free_user_mem>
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
  801bb7:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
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
  801bed:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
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
  801c28:	e9 87 00 00 00       	jmp    801cb4 <smalloc+0xa8>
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
  801c6f:	eb 43                	jmp    801cb4 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c71:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c75:	ff 75 e8             	pushl  -0x18(%ebp)
  801c78:	50                   	push   %eax
  801c79:	ff 75 0c             	pushl  0xc(%ebp)
  801c7c:	ff 75 08             	pushl  0x8(%ebp)
  801c7f:	e8 eb 02 00 00       	call   801f6f <sys_create_shared_object>
  801c84:	83 c4 10             	add    $0x10,%esp
  801c87:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801c8a:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801c8e:	74 0c                	je     801c9c <smalloc+0x90>
  801c90:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801c94:	74 06                	je     801c9c <smalloc+0x90>
  801c96:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801c9a:	75 15                	jne    801cb1 <smalloc+0xa5>
		free(va);
  801c9c:	83 ec 0c             	sub    $0xc,%esp
  801c9f:	ff 75 e8             	pushl  -0x18(%ebp)
  801ca2:	e8 4b fd ff ff       	call   8019f2 <free>
  801ca7:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801caa:	b8 00 00 00 00       	mov    $0x0,%eax
  801caf:	eb 03                	jmp    801cb4 <smalloc+0xa8>
	}
	return va;
  801cb1:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cb4:	c9                   	leave  
  801cb5:	c3                   	ret    

00801cb6 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cb6:	55                   	push   %ebp
  801cb7:	89 e5                	mov    %esp,%ebp
  801cb9:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cbc:	e8 da f8 ff ff       	call   80159b <uheap_init>
	//==============================================================
	int size = 0;
  801cc1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ccb:	83 ec 04             	sub    $0x4,%esp
  801cce:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801cd1:	52                   	push   %edx
  801cd2:	ff 75 0c             	pushl  0xc(%ebp)
  801cd5:	50                   	push   %eax
  801cd6:	e8 be 02 00 00       	call   801f99 <sys_get_share_info>
  801cdb:	83 c4 10             	add    $0x10,%esp
  801cde:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801ce1:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801ce5:	75 07                	jne    801cee <sget+0x38>
  801ce7:	b8 00 00 00 00       	mov    $0x0,%eax
  801cec:	eb 6b                	jmp    801d59 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801cee:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801cf5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cf8:	89 c2                	mov    %eax,%edx
  801cfa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cfd:	01 d0                	add    %edx,%eax
  801cff:	48                   	dec    %eax
  801d00:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d03:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d06:	ba 00 00 00 00       	mov    $0x0,%edx
  801d0b:	f7 75 f0             	divl   -0x10(%ebp)
  801d0e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d11:	29 d0                	sub    %edx,%eax
  801d13:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d16:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d19:	83 ec 0c             	sub    $0xc,%esp
  801d1c:	50                   	push   %eax
  801d1d:	e8 86 fa ff ff       	call   8017a8 <malloc>
  801d22:	83 c4 10             	add    $0x10,%esp
  801d25:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d28:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d2c:	75 07                	jne    801d35 <sget+0x7f>
  801d2e:	b8 00 00 00 00       	mov    $0x0,%eax
  801d33:	eb 24                	jmp    801d59 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d35:	83 ec 08             	sub    $0x8,%esp
  801d38:	ff 75 e8             	pushl  -0x18(%ebp)
  801d3b:	ff 75 f4             	pushl  -0xc(%ebp)
  801d3e:	e8 74 02 00 00       	call   801fb7 <sys_get_shared_object>
  801d43:	83 c4 10             	add    $0x10,%esp
  801d46:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d49:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d4d:	75 05                	jne    801d54 <sget+0x9e>
  801d4f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d52:	eb 05                	jmp    801d59 <sget+0xa3>
	else return NULL;
  801d54:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d59:	c9                   	leave  
  801d5a:	c3                   	ret    

00801d5b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d5b:	55                   	push   %ebp
  801d5c:	89 e5                	mov    %esp,%ebp
  801d5e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d61:	83 ec 04             	sub    $0x4,%esp
  801d64:	68 68 38 80 00       	push   $0x803868
  801d69:	68 0f 01 00 00       	push   $0x10f
  801d6e:	68 8c 38 80 00       	push   $0x80388c
  801d73:	e8 70 e6 ff ff       	call   8003e8 <_panic>

00801d78 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d78:	55                   	push   %ebp
  801d79:	89 e5                	mov    %esp,%ebp
  801d7b:	57                   	push   %edi
  801d7c:	56                   	push   %esi
  801d7d:	53                   	push   %ebx
  801d7e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d81:	8b 45 08             	mov    0x8(%ebp),%eax
  801d84:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d87:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d8a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d8d:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d90:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d93:	cd 30                	int    $0x30
  801d95:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d98:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d9b:	83 c4 10             	add    $0x10,%esp
  801d9e:	5b                   	pop    %ebx
  801d9f:	5e                   	pop    %esi
  801da0:	5f                   	pop    %edi
  801da1:	5d                   	pop    %ebp
  801da2:	c3                   	ret    

00801da3 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801da3:	55                   	push   %ebp
  801da4:	89 e5                	mov    %esp,%ebp
  801da6:	83 ec 04             	sub    $0x4,%esp
  801da9:	8b 45 10             	mov    0x10(%ebp),%eax
  801dac:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801daf:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801db2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801db6:	8b 45 08             	mov    0x8(%ebp),%eax
  801db9:	6a 00                	push   $0x0
  801dbb:	51                   	push   %ecx
  801dbc:	52                   	push   %edx
  801dbd:	ff 75 0c             	pushl  0xc(%ebp)
  801dc0:	50                   	push   %eax
  801dc1:	6a 00                	push   $0x0
  801dc3:	e8 b0 ff ff ff       	call   801d78 <syscall>
  801dc8:	83 c4 18             	add    $0x18,%esp
}
  801dcb:	90                   	nop
  801dcc:	c9                   	leave  
  801dcd:	c3                   	ret    

00801dce <sys_cgetc>:

int
sys_cgetc(void)
{
  801dce:	55                   	push   %ebp
  801dcf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801dd1:	6a 00                	push   $0x0
  801dd3:	6a 00                	push   $0x0
  801dd5:	6a 00                	push   $0x0
  801dd7:	6a 00                	push   $0x0
  801dd9:	6a 00                	push   $0x0
  801ddb:	6a 02                	push   $0x2
  801ddd:	e8 96 ff ff ff       	call   801d78 <syscall>
  801de2:	83 c4 18             	add    $0x18,%esp
}
  801de5:	c9                   	leave  
  801de6:	c3                   	ret    

00801de7 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801de7:	55                   	push   %ebp
  801de8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801dea:	6a 00                	push   $0x0
  801dec:	6a 00                	push   $0x0
  801dee:	6a 00                	push   $0x0
  801df0:	6a 00                	push   $0x0
  801df2:	6a 00                	push   $0x0
  801df4:	6a 03                	push   $0x3
  801df6:	e8 7d ff ff ff       	call   801d78 <syscall>
  801dfb:	83 c4 18             	add    $0x18,%esp
}
  801dfe:	90                   	nop
  801dff:	c9                   	leave  
  801e00:	c3                   	ret    

00801e01 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e01:	55                   	push   %ebp
  801e02:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e04:	6a 00                	push   $0x0
  801e06:	6a 00                	push   $0x0
  801e08:	6a 00                	push   $0x0
  801e0a:	6a 00                	push   $0x0
  801e0c:	6a 00                	push   $0x0
  801e0e:	6a 04                	push   $0x4
  801e10:	e8 63 ff ff ff       	call   801d78 <syscall>
  801e15:	83 c4 18             	add    $0x18,%esp
}
  801e18:	90                   	nop
  801e19:	c9                   	leave  
  801e1a:	c3                   	ret    

00801e1b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e1b:	55                   	push   %ebp
  801e1c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e1e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e21:	8b 45 08             	mov    0x8(%ebp),%eax
  801e24:	6a 00                	push   $0x0
  801e26:	6a 00                	push   $0x0
  801e28:	6a 00                	push   $0x0
  801e2a:	52                   	push   %edx
  801e2b:	50                   	push   %eax
  801e2c:	6a 08                	push   $0x8
  801e2e:	e8 45 ff ff ff       	call   801d78 <syscall>
  801e33:	83 c4 18             	add    $0x18,%esp
}
  801e36:	c9                   	leave  
  801e37:	c3                   	ret    

00801e38 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e38:	55                   	push   %ebp
  801e39:	89 e5                	mov    %esp,%ebp
  801e3b:	56                   	push   %esi
  801e3c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e3d:	8b 75 18             	mov    0x18(%ebp),%esi
  801e40:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e43:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e46:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e49:	8b 45 08             	mov    0x8(%ebp),%eax
  801e4c:	56                   	push   %esi
  801e4d:	53                   	push   %ebx
  801e4e:	51                   	push   %ecx
  801e4f:	52                   	push   %edx
  801e50:	50                   	push   %eax
  801e51:	6a 09                	push   $0x9
  801e53:	e8 20 ff ff ff       	call   801d78 <syscall>
  801e58:	83 c4 18             	add    $0x18,%esp
}
  801e5b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e5e:	5b                   	pop    %ebx
  801e5f:	5e                   	pop    %esi
  801e60:	5d                   	pop    %ebp
  801e61:	c3                   	ret    

00801e62 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e62:	55                   	push   %ebp
  801e63:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e65:	6a 00                	push   $0x0
  801e67:	6a 00                	push   $0x0
  801e69:	6a 00                	push   $0x0
  801e6b:	6a 00                	push   $0x0
  801e6d:	ff 75 08             	pushl  0x8(%ebp)
  801e70:	6a 0a                	push   $0xa
  801e72:	e8 01 ff ff ff       	call   801d78 <syscall>
  801e77:	83 c4 18             	add    $0x18,%esp
}
  801e7a:	c9                   	leave  
  801e7b:	c3                   	ret    

00801e7c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e7c:	55                   	push   %ebp
  801e7d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e7f:	6a 00                	push   $0x0
  801e81:	6a 00                	push   $0x0
  801e83:	6a 00                	push   $0x0
  801e85:	ff 75 0c             	pushl  0xc(%ebp)
  801e88:	ff 75 08             	pushl  0x8(%ebp)
  801e8b:	6a 0b                	push   $0xb
  801e8d:	e8 e6 fe ff ff       	call   801d78 <syscall>
  801e92:	83 c4 18             	add    $0x18,%esp
}
  801e95:	c9                   	leave  
  801e96:	c3                   	ret    

00801e97 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e97:	55                   	push   %ebp
  801e98:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e9a:	6a 00                	push   $0x0
  801e9c:	6a 00                	push   $0x0
  801e9e:	6a 00                	push   $0x0
  801ea0:	6a 00                	push   $0x0
  801ea2:	6a 00                	push   $0x0
  801ea4:	6a 0c                	push   $0xc
  801ea6:	e8 cd fe ff ff       	call   801d78 <syscall>
  801eab:	83 c4 18             	add    $0x18,%esp
}
  801eae:	c9                   	leave  
  801eaf:	c3                   	ret    

00801eb0 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801eb0:	55                   	push   %ebp
  801eb1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801eb3:	6a 00                	push   $0x0
  801eb5:	6a 00                	push   $0x0
  801eb7:	6a 00                	push   $0x0
  801eb9:	6a 00                	push   $0x0
  801ebb:	6a 00                	push   $0x0
  801ebd:	6a 0d                	push   $0xd
  801ebf:	e8 b4 fe ff ff       	call   801d78 <syscall>
  801ec4:	83 c4 18             	add    $0x18,%esp
}
  801ec7:	c9                   	leave  
  801ec8:	c3                   	ret    

00801ec9 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801ec9:	55                   	push   %ebp
  801eca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801ecc:	6a 00                	push   $0x0
  801ece:	6a 00                	push   $0x0
  801ed0:	6a 00                	push   $0x0
  801ed2:	6a 00                	push   $0x0
  801ed4:	6a 00                	push   $0x0
  801ed6:	6a 0e                	push   $0xe
  801ed8:	e8 9b fe ff ff       	call   801d78 <syscall>
  801edd:	83 c4 18             	add    $0x18,%esp
}
  801ee0:	c9                   	leave  
  801ee1:	c3                   	ret    

00801ee2 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ee2:	55                   	push   %ebp
  801ee3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ee5:	6a 00                	push   $0x0
  801ee7:	6a 00                	push   $0x0
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 00                	push   $0x0
  801eed:	6a 00                	push   $0x0
  801eef:	6a 0f                	push   $0xf
  801ef1:	e8 82 fe ff ff       	call   801d78 <syscall>
  801ef6:	83 c4 18             	add    $0x18,%esp
}
  801ef9:	c9                   	leave  
  801efa:	c3                   	ret    

00801efb <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801efb:	55                   	push   %ebp
  801efc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801efe:	6a 00                	push   $0x0
  801f00:	6a 00                	push   $0x0
  801f02:	6a 00                	push   $0x0
  801f04:	6a 00                	push   $0x0
  801f06:	ff 75 08             	pushl  0x8(%ebp)
  801f09:	6a 10                	push   $0x10
  801f0b:	e8 68 fe ff ff       	call   801d78 <syscall>
  801f10:	83 c4 18             	add    $0x18,%esp
}
  801f13:	c9                   	leave  
  801f14:	c3                   	ret    

00801f15 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f15:	55                   	push   %ebp
  801f16:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f18:	6a 00                	push   $0x0
  801f1a:	6a 00                	push   $0x0
  801f1c:	6a 00                	push   $0x0
  801f1e:	6a 00                	push   $0x0
  801f20:	6a 00                	push   $0x0
  801f22:	6a 11                	push   $0x11
  801f24:	e8 4f fe ff ff       	call   801d78 <syscall>
  801f29:	83 c4 18             	add    $0x18,%esp
}
  801f2c:	90                   	nop
  801f2d:	c9                   	leave  
  801f2e:	c3                   	ret    

00801f2f <sys_cputc>:

void
sys_cputc(const char c)
{
  801f2f:	55                   	push   %ebp
  801f30:	89 e5                	mov    %esp,%ebp
  801f32:	83 ec 04             	sub    $0x4,%esp
  801f35:	8b 45 08             	mov    0x8(%ebp),%eax
  801f38:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f3b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f3f:	6a 00                	push   $0x0
  801f41:	6a 00                	push   $0x0
  801f43:	6a 00                	push   $0x0
  801f45:	6a 00                	push   $0x0
  801f47:	50                   	push   %eax
  801f48:	6a 01                	push   $0x1
  801f4a:	e8 29 fe ff ff       	call   801d78 <syscall>
  801f4f:	83 c4 18             	add    $0x18,%esp
}
  801f52:	90                   	nop
  801f53:	c9                   	leave  
  801f54:	c3                   	ret    

00801f55 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f55:	55                   	push   %ebp
  801f56:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f58:	6a 00                	push   $0x0
  801f5a:	6a 00                	push   $0x0
  801f5c:	6a 00                	push   $0x0
  801f5e:	6a 00                	push   $0x0
  801f60:	6a 00                	push   $0x0
  801f62:	6a 14                	push   $0x14
  801f64:	e8 0f fe ff ff       	call   801d78 <syscall>
  801f69:	83 c4 18             	add    $0x18,%esp
}
  801f6c:	90                   	nop
  801f6d:	c9                   	leave  
  801f6e:	c3                   	ret    

00801f6f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f6f:	55                   	push   %ebp
  801f70:	89 e5                	mov    %esp,%ebp
  801f72:	83 ec 04             	sub    $0x4,%esp
  801f75:	8b 45 10             	mov    0x10(%ebp),%eax
  801f78:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f7b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f7e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f82:	8b 45 08             	mov    0x8(%ebp),%eax
  801f85:	6a 00                	push   $0x0
  801f87:	51                   	push   %ecx
  801f88:	52                   	push   %edx
  801f89:	ff 75 0c             	pushl  0xc(%ebp)
  801f8c:	50                   	push   %eax
  801f8d:	6a 15                	push   $0x15
  801f8f:	e8 e4 fd ff ff       	call   801d78 <syscall>
  801f94:	83 c4 18             	add    $0x18,%esp
}
  801f97:	c9                   	leave  
  801f98:	c3                   	ret    

00801f99 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f99:	55                   	push   %ebp
  801f9a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f9c:	8b 55 10             	mov    0x10(%ebp),%edx
  801f9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fa2:	6a 00                	push   $0x0
  801fa4:	6a 00                	push   $0x0
  801fa6:	52                   	push   %edx
  801fa7:	50                   	push   %eax
  801fa8:	ff 75 08             	pushl  0x8(%ebp)
  801fab:	6a 16                	push   $0x16
  801fad:	e8 c6 fd ff ff       	call   801d78 <syscall>
  801fb2:	83 c4 18             	add    $0x18,%esp
}
  801fb5:	c9                   	leave  
  801fb6:	c3                   	ret    

00801fb7 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801fb7:	55                   	push   %ebp
  801fb8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fba:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fbd:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc0:	6a 00                	push   $0x0
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 00                	push   $0x0
  801fc6:	52                   	push   %edx
  801fc7:	50                   	push   %eax
  801fc8:	6a 17                	push   $0x17
  801fca:	e8 a9 fd ff ff       	call   801d78 <syscall>
  801fcf:	83 c4 18             	add    $0x18,%esp
}
  801fd2:	c9                   	leave  
  801fd3:	c3                   	ret    

00801fd4 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fd4:	55                   	push   %ebp
  801fd5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fd7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fda:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdd:	6a 00                	push   $0x0
  801fdf:	6a 00                	push   $0x0
  801fe1:	6a 00                	push   $0x0
  801fe3:	52                   	push   %edx
  801fe4:	50                   	push   %eax
  801fe5:	6a 18                	push   $0x18
  801fe7:	e8 8c fd ff ff       	call   801d78 <syscall>
  801fec:	83 c4 18             	add    $0x18,%esp
}
  801fef:	c9                   	leave  
  801ff0:	c3                   	ret    

00801ff1 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801ff1:	55                   	push   %ebp
  801ff2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801ff4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff7:	6a 00                	push   $0x0
  801ff9:	ff 75 14             	pushl  0x14(%ebp)
  801ffc:	ff 75 10             	pushl  0x10(%ebp)
  801fff:	ff 75 0c             	pushl  0xc(%ebp)
  802002:	50                   	push   %eax
  802003:	6a 19                	push   $0x19
  802005:	e8 6e fd ff ff       	call   801d78 <syscall>
  80200a:	83 c4 18             	add    $0x18,%esp
}
  80200d:	c9                   	leave  
  80200e:	c3                   	ret    

0080200f <sys_run_env>:

void sys_run_env(int32 envId)
{
  80200f:	55                   	push   %ebp
  802010:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802012:	8b 45 08             	mov    0x8(%ebp),%eax
  802015:	6a 00                	push   $0x0
  802017:	6a 00                	push   $0x0
  802019:	6a 00                	push   $0x0
  80201b:	6a 00                	push   $0x0
  80201d:	50                   	push   %eax
  80201e:	6a 1a                	push   $0x1a
  802020:	e8 53 fd ff ff       	call   801d78 <syscall>
  802025:	83 c4 18             	add    $0x18,%esp
}
  802028:	90                   	nop
  802029:	c9                   	leave  
  80202a:	c3                   	ret    

0080202b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80202b:	55                   	push   %ebp
  80202c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80202e:	8b 45 08             	mov    0x8(%ebp),%eax
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	6a 00                	push   $0x0
  802037:	6a 00                	push   $0x0
  802039:	50                   	push   %eax
  80203a:	6a 1b                	push   $0x1b
  80203c:	e8 37 fd ff ff       	call   801d78 <syscall>
  802041:	83 c4 18             	add    $0x18,%esp
}
  802044:	c9                   	leave  
  802045:	c3                   	ret    

00802046 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802046:	55                   	push   %ebp
  802047:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802049:	6a 00                	push   $0x0
  80204b:	6a 00                	push   $0x0
  80204d:	6a 00                	push   $0x0
  80204f:	6a 00                	push   $0x0
  802051:	6a 00                	push   $0x0
  802053:	6a 05                	push   $0x5
  802055:	e8 1e fd ff ff       	call   801d78 <syscall>
  80205a:	83 c4 18             	add    $0x18,%esp
}
  80205d:	c9                   	leave  
  80205e:	c3                   	ret    

0080205f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80205f:	55                   	push   %ebp
  802060:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802062:	6a 00                	push   $0x0
  802064:	6a 00                	push   $0x0
  802066:	6a 00                	push   $0x0
  802068:	6a 00                	push   $0x0
  80206a:	6a 00                	push   $0x0
  80206c:	6a 06                	push   $0x6
  80206e:	e8 05 fd ff ff       	call   801d78 <syscall>
  802073:	83 c4 18             	add    $0x18,%esp
}
  802076:	c9                   	leave  
  802077:	c3                   	ret    

00802078 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802078:	55                   	push   %ebp
  802079:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80207b:	6a 00                	push   $0x0
  80207d:	6a 00                	push   $0x0
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	6a 00                	push   $0x0
  802085:	6a 07                	push   $0x7
  802087:	e8 ec fc ff ff       	call   801d78 <syscall>
  80208c:	83 c4 18             	add    $0x18,%esp
}
  80208f:	c9                   	leave  
  802090:	c3                   	ret    

00802091 <sys_exit_env>:


void sys_exit_env(void)
{
  802091:	55                   	push   %ebp
  802092:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802094:	6a 00                	push   $0x0
  802096:	6a 00                	push   $0x0
  802098:	6a 00                	push   $0x0
  80209a:	6a 00                	push   $0x0
  80209c:	6a 00                	push   $0x0
  80209e:	6a 1c                	push   $0x1c
  8020a0:	e8 d3 fc ff ff       	call   801d78 <syscall>
  8020a5:	83 c4 18             	add    $0x18,%esp
}
  8020a8:	90                   	nop
  8020a9:	c9                   	leave  
  8020aa:	c3                   	ret    

008020ab <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020ab:	55                   	push   %ebp
  8020ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020ae:	6a 00                	push   $0x0
  8020b0:	6a 00                	push   $0x0
  8020b2:	ff 75 10             	pushl  0x10(%ebp)
  8020b5:	ff 75 0c             	pushl  0xc(%ebp)
  8020b8:	ff 75 08             	pushl  0x8(%ebp)
  8020bb:	6a 13                	push   $0x13
  8020bd:	e8 b6 fc ff ff       	call   801d78 <syscall>
  8020c2:	83 c4 18             	add    $0x18,%esp
	return ;
  8020c5:	90                   	nop
}
  8020c6:	c9                   	leave  
  8020c7:	c3                   	ret    

008020c8 <sys_rcr2>:
uint32 sys_rcr2()
{
  8020c8:	55                   	push   %ebp
  8020c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020cb:	6a 00                	push   $0x0
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 00                	push   $0x0
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 00                	push   $0x0
  8020d5:	6a 1e                	push   $0x1e
  8020d7:	e8 9c fc ff ff       	call   801d78 <syscall>
  8020dc:	83 c4 18             	add    $0x18,%esp
}
  8020df:	c9                   	leave  
  8020e0:	c3                   	ret    

008020e1 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020e1:	55                   	push   %ebp
  8020e2:	89 e5                	mov    %esp,%ebp
  8020e4:	83 ec 04             	sub    $0x4,%esp
  8020e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ea:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020ed:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020f1:	6a 00                	push   $0x0
  8020f3:	6a 00                	push   $0x0
  8020f5:	6a 00                	push   $0x0
  8020f7:	6a 00                	push   $0x0
  8020f9:	50                   	push   %eax
  8020fa:	6a 1f                	push   $0x1f
  8020fc:	e8 77 fc ff ff       	call   801d78 <syscall>
  802101:	83 c4 18             	add    $0x18,%esp
	return ;
  802104:	90                   	nop
}
  802105:	c9                   	leave  
  802106:	c3                   	ret    

00802107 <rsttst>:
void rsttst()
{
  802107:	55                   	push   %ebp
  802108:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80210a:	6a 00                	push   $0x0
  80210c:	6a 00                	push   $0x0
  80210e:	6a 00                	push   $0x0
  802110:	6a 00                	push   $0x0
  802112:	6a 00                	push   $0x0
  802114:	6a 21                	push   $0x21
  802116:	e8 5d fc ff ff       	call   801d78 <syscall>
  80211b:	83 c4 18             	add    $0x18,%esp
	return ;
  80211e:	90                   	nop
}
  80211f:	c9                   	leave  
  802120:	c3                   	ret    

00802121 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802121:	55                   	push   %ebp
  802122:	89 e5                	mov    %esp,%ebp
  802124:	83 ec 04             	sub    $0x4,%esp
  802127:	8b 45 14             	mov    0x14(%ebp),%eax
  80212a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80212d:	8b 55 18             	mov    0x18(%ebp),%edx
  802130:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802134:	52                   	push   %edx
  802135:	50                   	push   %eax
  802136:	ff 75 10             	pushl  0x10(%ebp)
  802139:	ff 75 0c             	pushl  0xc(%ebp)
  80213c:	ff 75 08             	pushl  0x8(%ebp)
  80213f:	6a 20                	push   $0x20
  802141:	e8 32 fc ff ff       	call   801d78 <syscall>
  802146:	83 c4 18             	add    $0x18,%esp
	return ;
  802149:	90                   	nop
}
  80214a:	c9                   	leave  
  80214b:	c3                   	ret    

0080214c <chktst>:
void chktst(uint32 n)
{
  80214c:	55                   	push   %ebp
  80214d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80214f:	6a 00                	push   $0x0
  802151:	6a 00                	push   $0x0
  802153:	6a 00                	push   $0x0
  802155:	6a 00                	push   $0x0
  802157:	ff 75 08             	pushl  0x8(%ebp)
  80215a:	6a 22                	push   $0x22
  80215c:	e8 17 fc ff ff       	call   801d78 <syscall>
  802161:	83 c4 18             	add    $0x18,%esp
	return ;
  802164:	90                   	nop
}
  802165:	c9                   	leave  
  802166:	c3                   	ret    

00802167 <inctst>:

void inctst()
{
  802167:	55                   	push   %ebp
  802168:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80216a:	6a 00                	push   $0x0
  80216c:	6a 00                	push   $0x0
  80216e:	6a 00                	push   $0x0
  802170:	6a 00                	push   $0x0
  802172:	6a 00                	push   $0x0
  802174:	6a 23                	push   $0x23
  802176:	e8 fd fb ff ff       	call   801d78 <syscall>
  80217b:	83 c4 18             	add    $0x18,%esp
	return ;
  80217e:	90                   	nop
}
  80217f:	c9                   	leave  
  802180:	c3                   	ret    

00802181 <gettst>:
uint32 gettst()
{
  802181:	55                   	push   %ebp
  802182:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802184:	6a 00                	push   $0x0
  802186:	6a 00                	push   $0x0
  802188:	6a 00                	push   $0x0
  80218a:	6a 00                	push   $0x0
  80218c:	6a 00                	push   $0x0
  80218e:	6a 24                	push   $0x24
  802190:	e8 e3 fb ff ff       	call   801d78 <syscall>
  802195:	83 c4 18             	add    $0x18,%esp
}
  802198:	c9                   	leave  
  802199:	c3                   	ret    

0080219a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80219a:	55                   	push   %ebp
  80219b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80219d:	6a 00                	push   $0x0
  80219f:	6a 00                	push   $0x0
  8021a1:	6a 00                	push   $0x0
  8021a3:	6a 00                	push   $0x0
  8021a5:	6a 00                	push   $0x0
  8021a7:	6a 25                	push   $0x25
  8021a9:	e8 ca fb ff ff       	call   801d78 <syscall>
  8021ae:	83 c4 18             	add    $0x18,%esp
  8021b1:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8021b6:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021bb:	c9                   	leave  
  8021bc:	c3                   	ret    

008021bd <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021bd:	55                   	push   %ebp
  8021be:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c3:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021c8:	6a 00                	push   $0x0
  8021ca:	6a 00                	push   $0x0
  8021cc:	6a 00                	push   $0x0
  8021ce:	6a 00                	push   $0x0
  8021d0:	ff 75 08             	pushl  0x8(%ebp)
  8021d3:	6a 26                	push   $0x26
  8021d5:	e8 9e fb ff ff       	call   801d78 <syscall>
  8021da:	83 c4 18             	add    $0x18,%esp
	return ;
  8021dd:	90                   	nop
}
  8021de:	c9                   	leave  
  8021df:	c3                   	ret    

008021e0 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021e0:	55                   	push   %ebp
  8021e1:	89 e5                	mov    %esp,%ebp
  8021e3:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021e4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021e7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f0:	6a 00                	push   $0x0
  8021f2:	53                   	push   %ebx
  8021f3:	51                   	push   %ecx
  8021f4:	52                   	push   %edx
  8021f5:	50                   	push   %eax
  8021f6:	6a 27                	push   $0x27
  8021f8:	e8 7b fb ff ff       	call   801d78 <syscall>
  8021fd:	83 c4 18             	add    $0x18,%esp
}
  802200:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802203:	c9                   	leave  
  802204:	c3                   	ret    

00802205 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802205:	55                   	push   %ebp
  802206:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802208:	8b 55 0c             	mov    0xc(%ebp),%edx
  80220b:	8b 45 08             	mov    0x8(%ebp),%eax
  80220e:	6a 00                	push   $0x0
  802210:	6a 00                	push   $0x0
  802212:	6a 00                	push   $0x0
  802214:	52                   	push   %edx
  802215:	50                   	push   %eax
  802216:	6a 28                	push   $0x28
  802218:	e8 5b fb ff ff       	call   801d78 <syscall>
  80221d:	83 c4 18             	add    $0x18,%esp
}
  802220:	c9                   	leave  
  802221:	c3                   	ret    

00802222 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802222:	55                   	push   %ebp
  802223:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802225:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802228:	8b 55 0c             	mov    0xc(%ebp),%edx
  80222b:	8b 45 08             	mov    0x8(%ebp),%eax
  80222e:	6a 00                	push   $0x0
  802230:	51                   	push   %ecx
  802231:	ff 75 10             	pushl  0x10(%ebp)
  802234:	52                   	push   %edx
  802235:	50                   	push   %eax
  802236:	6a 29                	push   $0x29
  802238:	e8 3b fb ff ff       	call   801d78 <syscall>
  80223d:	83 c4 18             	add    $0x18,%esp
}
  802240:	c9                   	leave  
  802241:	c3                   	ret    

00802242 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802242:	55                   	push   %ebp
  802243:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802245:	6a 00                	push   $0x0
  802247:	6a 00                	push   $0x0
  802249:	ff 75 10             	pushl  0x10(%ebp)
  80224c:	ff 75 0c             	pushl  0xc(%ebp)
  80224f:	ff 75 08             	pushl  0x8(%ebp)
  802252:	6a 12                	push   $0x12
  802254:	e8 1f fb ff ff       	call   801d78 <syscall>
  802259:	83 c4 18             	add    $0x18,%esp
	return ;
  80225c:	90                   	nop
}
  80225d:	c9                   	leave  
  80225e:	c3                   	ret    

0080225f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80225f:	55                   	push   %ebp
  802260:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802262:	8b 55 0c             	mov    0xc(%ebp),%edx
  802265:	8b 45 08             	mov    0x8(%ebp),%eax
  802268:	6a 00                	push   $0x0
  80226a:	6a 00                	push   $0x0
  80226c:	6a 00                	push   $0x0
  80226e:	52                   	push   %edx
  80226f:	50                   	push   %eax
  802270:	6a 2a                	push   $0x2a
  802272:	e8 01 fb ff ff       	call   801d78 <syscall>
  802277:	83 c4 18             	add    $0x18,%esp
	return;
  80227a:	90                   	nop
}
  80227b:	c9                   	leave  
  80227c:	c3                   	ret    

0080227d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80227d:	55                   	push   %ebp
  80227e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802280:	6a 00                	push   $0x0
  802282:	6a 00                	push   $0x0
  802284:	6a 00                	push   $0x0
  802286:	6a 00                	push   $0x0
  802288:	6a 00                	push   $0x0
  80228a:	6a 2b                	push   $0x2b
  80228c:	e8 e7 fa ff ff       	call   801d78 <syscall>
  802291:	83 c4 18             	add    $0x18,%esp
}
  802294:	c9                   	leave  
  802295:	c3                   	ret    

00802296 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802296:	55                   	push   %ebp
  802297:	89 e5                	mov    %esp,%ebp
  802299:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80229c:	83 ec 04             	sub    $0x4,%esp
  80229f:	68 98 38 80 00       	push   $0x803898
  8022a4:	68 0a 01 00 00       	push   $0x10a
  8022a9:	68 a8 38 80 00       	push   $0x8038a8
  8022ae:	e8 35 e1 ff ff       	call   8003e8 <_panic>

008022b3 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022b3:	55                   	push   %ebp
  8022b4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022b6:	6a 00                	push   $0x0
  8022b8:	6a 00                	push   $0x0
  8022ba:	6a 00                	push   $0x0
  8022bc:	ff 75 0c             	pushl  0xc(%ebp)
  8022bf:	ff 75 08             	pushl  0x8(%ebp)
  8022c2:	6a 33                	push   $0x33
  8022c4:	e8 af fa ff ff       	call   801d78 <syscall>
  8022c9:	83 c4 18             	add    $0x18,%esp
	return;
  8022cc:	90                   	nop
}
  8022cd:	c9                   	leave  
  8022ce:	c3                   	ret    

008022cf <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022cf:	55                   	push   %ebp
  8022d0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022d2:	6a 00                	push   $0x0
  8022d4:	6a 00                	push   $0x0
  8022d6:	6a 00                	push   $0x0
  8022d8:	ff 75 0c             	pushl  0xc(%ebp)
  8022db:	ff 75 08             	pushl  0x8(%ebp)
  8022de:	6a 34                	push   $0x34
  8022e0:	e8 93 fa ff ff       	call   801d78 <syscall>
  8022e5:	83 c4 18             	add    $0x18,%esp
	return ;
  8022e8:	90                   	nop
}
  8022e9:	c9                   	leave  
  8022ea:	c3                   	ret    

008022eb <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022eb:	55                   	push   %ebp
  8022ec:	89 e5                	mov    %esp,%ebp
  8022ee:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022f1:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022f8:	eb 36                	jmp    802330 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022fa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022fd:	c1 e0 04             	shl    $0x4,%eax
  802300:	05 60 40 80 00       	add    $0x804060,%eax
  802305:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80230b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80230e:	c1 e0 04             	shl    $0x4,%eax
  802311:	05 64 40 80 00       	add    $0x804064,%eax
  802316:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80231c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80231f:	c1 e0 04             	shl    $0x4,%eax
  802322:	05 6c 40 80 00       	add    $0x80406c,%eax
  802327:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80232d:	ff 45 fc             	incl   -0x4(%ebp)
  802330:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802334:	7e c4                	jle    8022fa <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802336:	90                   	nop
  802337:	c9                   	leave  
  802338:	c3                   	ret    

00802339 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802339:	55                   	push   %ebp
  80233a:	89 e5                	mov    %esp,%ebp
  80233c:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80233f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802346:	eb 24                	jmp    80236c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802348:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80234b:	c1 e0 04             	shl    $0x4,%eax
  80234e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802353:	8b 00                	mov    (%eax),%eax
  802355:	83 ec 04             	sub    $0x4,%esp
  802358:	50                   	push   %eax
  802359:	ff 75 f4             	pushl  -0xc(%ebp)
  80235c:	68 b8 38 80 00       	push   $0x8038b8
  802361:	e8 50 e3 ff ff       	call   8006b6 <cprintf>
  802366:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802369:	ff 45 f4             	incl   -0xc(%ebp)
  80236c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802370:	7e d6                	jle    802348 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802372:	90                   	nop
  802373:	c9                   	leave  
  802374:	c3                   	ret    

00802375 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802375:	55                   	push   %ebp
  802376:	89 e5                	mov    %esp,%ebp
  802378:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80237b:	8b 45 08             	mov    0x8(%ebp),%eax
  80237e:	83 e8 0a             	sub    $0xa,%eax
  802381:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802384:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802387:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80238a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80238d:	8a 00                	mov    (%eax),%al
  80238f:	0f b6 c0             	movzbl %al,%eax
  802392:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802395:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802398:	ba 01 00 00 00       	mov    $0x1,%edx
  80239d:	88 c1                	mov    %al,%cl
  80239f:	d3 e2                	shl    %cl,%edx
  8023a1:	89 d0                	mov    %edx,%eax

}
  8023a3:	c9                   	leave  
  8023a4:	c3                   	ret    

008023a5 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023a5:	55                   	push   %ebp
  8023a6:	89 e5                	mov    %esp,%ebp
  8023a8:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8023ab:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023af:	75 0a                	jne    8023bb <alloc_block+0x16>
  8023b1:	b8 00 00 00 00       	mov    $0x0,%eax
  8023b6:	e9 9e 04 00 00       	jmp    802859 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8023be:	83 c0 0a             	add    $0xa,%eax
  8023c1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023c4:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8023cb:	eb 1e                	jmp    8023eb <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8023cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d0:	ba 01 00 00 00       	mov    $0x1,%edx
  8023d5:	88 c1                	mov    %al,%cl
  8023d7:	d3 e2                	shl    %cl,%edx
  8023d9:	89 d0                	mov    %edx,%eax
  8023db:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023de:	72 08                	jb     8023e8 <alloc_block+0x43>
			level=i;
  8023e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8023e6:	eb 09                	jmp    8023f1 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023e8:	ff 45 f0             	incl   -0x10(%ebp)
  8023eb:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023ef:	7e dc                	jle    8023cd <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8023f1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8023f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023fb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8023fe:	eb 23                	jmp    802423 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802400:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802403:	c1 e0 04             	shl    $0x4,%eax
  802406:	05 6c 40 80 00       	add    $0x80406c,%eax
  80240b:	8b 00                	mov    (%eax),%eax
  80240d:	85 c0                	test   %eax,%eax
  80240f:	74 0f                	je     802420 <alloc_block+0x7b>
			found = 1;
  802411:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802418:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80241b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80241e:	eb 09                	jmp    802429 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802420:	ff 45 e4             	incl   -0x1c(%ebp)
  802423:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802427:	7e d7                	jle    802400 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802429:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80242d:	0f 85 4e 03 00 00    	jne    802781 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802433:	e8 f3 f2 ff ff       	call   80172b <create_buddy_space>
  802438:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80243b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80243f:	75 0a                	jne    80244b <alloc_block+0xa6>
  802441:	b8 00 00 00 00       	mov    $0x0,%eax
  802446:	e9 0e 04 00 00       	jmp    802859 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80244b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80244e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802451:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802454:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802457:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80245a:	05 00 08 00 00       	add    $0x800,%eax
  80245f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802462:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802465:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802468:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80246b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80246f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802472:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802475:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802478:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80247c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80247f:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802482:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802486:	75 14                	jne    80249c <alloc_block+0xf7>
  802488:	83 ec 04             	sub    $0x4,%esp
  80248b:	68 c8 38 80 00       	push   $0x8038c8
  802490:	6a 5a                	push   $0x5a
  802492:	68 eb 38 80 00       	push   $0x8038eb
  802497:	e8 4c df ff ff       	call   8003e8 <_panic>
  80249c:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8024a2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024a5:	89 50 02             	mov    %edx,0x2(%eax)
  8024a8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024ab:	8b 40 02             	mov    0x2(%eax),%eax
  8024ae:	85 c0                	test   %eax,%eax
  8024b0:	74 0d                	je     8024bf <alloc_block+0x11a>
  8024b2:	a1 10 41 80 00       	mov    0x804110,%eax
  8024b7:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024ba:	89 50 06             	mov    %edx,0x6(%eax)
  8024bd:	eb 08                	jmp    8024c7 <alloc_block+0x122>
  8024bf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024c2:	a3 14 41 80 00       	mov    %eax,0x804114
  8024c7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024ca:	a3 10 41 80 00       	mov    %eax,0x804110
  8024cf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024d2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024d9:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8024de:	40                   	inc    %eax
  8024df:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8024e4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024e8:	75 14                	jne    8024fe <alloc_block+0x159>
  8024ea:	83 ec 04             	sub    $0x4,%esp
  8024ed:	68 c8 38 80 00       	push   $0x8038c8
  8024f2:	6a 5b                	push   $0x5b
  8024f4:	68 eb 38 80 00       	push   $0x8038eb
  8024f9:	e8 ea de ff ff       	call   8003e8 <_panic>
  8024fe:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802504:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802507:	89 50 02             	mov    %edx,0x2(%eax)
  80250a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80250d:	8b 40 02             	mov    0x2(%eax),%eax
  802510:	85 c0                	test   %eax,%eax
  802512:	74 0d                	je     802521 <alloc_block+0x17c>
  802514:	a1 10 41 80 00       	mov    0x804110,%eax
  802519:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80251c:	89 50 06             	mov    %edx,0x6(%eax)
  80251f:	eb 08                	jmp    802529 <alloc_block+0x184>
  802521:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802524:	a3 14 41 80 00       	mov    %eax,0x804114
  802529:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80252c:	a3 10 41 80 00       	mov    %eax,0x804110
  802531:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802534:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80253b:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802540:	40                   	inc    %eax
  802541:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802546:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80254d:	e9 2f 02 00 00       	jmp    802781 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802552:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802555:	c1 e0 04             	shl    $0x4,%eax
  802558:	05 60 40 80 00       	add    $0x804060,%eax
  80255d:	8b 00                	mov    (%eax),%eax
  80255f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802562:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802566:	75 14                	jne    80257c <alloc_block+0x1d7>
  802568:	83 ec 04             	sub    $0x4,%esp
  80256b:	68 03 39 80 00       	push   $0x803903
  802570:	6a 62                	push   $0x62
  802572:	68 eb 38 80 00       	push   $0x8038eb
  802577:	e8 6c de ff ff       	call   8003e8 <_panic>
  80257c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80257f:	8b 40 02             	mov    0x2(%eax),%eax
  802582:	85 c0                	test   %eax,%eax
  802584:	74 11                	je     802597 <alloc_block+0x1f2>
  802586:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802589:	8b 40 02             	mov    0x2(%eax),%eax
  80258c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80258f:	8b 52 06             	mov    0x6(%edx),%edx
  802592:	89 50 06             	mov    %edx,0x6(%eax)
  802595:	eb 14                	jmp    8025ab <alloc_block+0x206>
  802597:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80259a:	8b 40 06             	mov    0x6(%eax),%eax
  80259d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025a0:	c1 e2 04             	shl    $0x4,%edx
  8025a3:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8025a9:	89 02                	mov    %eax,(%edx)
  8025ab:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ae:	8b 40 06             	mov    0x6(%eax),%eax
  8025b1:	85 c0                	test   %eax,%eax
  8025b3:	74 11                	je     8025c6 <alloc_block+0x221>
  8025b5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025b8:	8b 40 06             	mov    0x6(%eax),%eax
  8025bb:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025be:	8b 52 02             	mov    0x2(%edx),%edx
  8025c1:	89 50 02             	mov    %edx,0x2(%eax)
  8025c4:	eb 14                	jmp    8025da <alloc_block+0x235>
  8025c6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025c9:	8b 40 02             	mov    0x2(%eax),%eax
  8025cc:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025cf:	c1 e2 04             	shl    $0x4,%edx
  8025d2:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8025d8:	89 02                	mov    %eax,(%edx)
  8025da:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025dd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025e4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025e7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f1:	c1 e0 04             	shl    $0x4,%eax
  8025f4:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025f9:	8b 00                	mov    (%eax),%eax
  8025fb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802601:	c1 e0 04             	shl    $0x4,%eax
  802604:	05 6c 40 80 00       	add    $0x80406c,%eax
  802609:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80260b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80260e:	48                   	dec    %eax
  80260f:	ba 01 00 00 00       	mov    $0x1,%edx
  802614:	88 c1                	mov    %al,%cl
  802616:	d3 e2                	shl    %cl,%edx
  802618:	89 d0                	mov    %edx,%eax
  80261a:	89 c2                	mov    %eax,%edx
  80261c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80261f:	31 d0                	xor    %edx,%eax
  802621:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802624:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802627:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80262a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80262d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802630:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802633:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802635:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802638:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80263c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80263f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802643:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802646:	8d 50 ff             	lea    -0x1(%eax),%edx
  802649:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80264c:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80264e:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802652:	75 14                	jne    802668 <alloc_block+0x2c3>
  802654:	83 ec 04             	sub    $0x4,%esp
  802657:	68 c8 38 80 00       	push   $0x8038c8
  80265c:	6a 69                	push   $0x69
  80265e:	68 eb 38 80 00       	push   $0x8038eb
  802663:	e8 80 dd ff ff       	call   8003e8 <_panic>
  802668:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80266b:	48                   	dec    %eax
  80266c:	c1 e0 04             	shl    $0x4,%eax
  80266f:	05 60 40 80 00       	add    $0x804060,%eax
  802674:	8b 10                	mov    (%eax),%edx
  802676:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802679:	89 50 02             	mov    %edx,0x2(%eax)
  80267c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80267f:	8b 40 02             	mov    0x2(%eax),%eax
  802682:	85 c0                	test   %eax,%eax
  802684:	74 16                	je     80269c <alloc_block+0x2f7>
  802686:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802689:	48                   	dec    %eax
  80268a:	c1 e0 04             	shl    $0x4,%eax
  80268d:	05 60 40 80 00       	add    $0x804060,%eax
  802692:	8b 00                	mov    (%eax),%eax
  802694:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802697:	89 50 06             	mov    %edx,0x6(%eax)
  80269a:	eb 12                	jmp    8026ae <alloc_block+0x309>
  80269c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80269f:	48                   	dec    %eax
  8026a0:	c1 e0 04             	shl    $0x4,%eax
  8026a3:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8026a9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026ac:	89 02                	mov    %eax,(%edx)
  8026ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026b1:	48                   	dec    %eax
  8026b2:	c1 e0 04             	shl    $0x4,%eax
  8026b5:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8026bb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026be:	89 02                	mov    %eax,(%edx)
  8026c0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026c3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026ca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026cd:	48                   	dec    %eax
  8026ce:	89 c2                	mov    %eax,%edx
  8026d0:	c1 e2 04             	shl    $0x4,%edx
  8026d3:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8026d9:	8b 12                	mov    (%edx),%edx
  8026db:	42                   	inc    %edx
  8026dc:	c1 e0 04             	shl    $0x4,%eax
  8026df:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026e4:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8026e6:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8026ea:	75 14                	jne    802700 <alloc_block+0x35b>
  8026ec:	83 ec 04             	sub    $0x4,%esp
  8026ef:	68 c8 38 80 00       	push   $0x8038c8
  8026f4:	6a 6a                	push   $0x6a
  8026f6:	68 eb 38 80 00       	push   $0x8038eb
  8026fb:	e8 e8 dc ff ff       	call   8003e8 <_panic>
  802700:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802703:	48                   	dec    %eax
  802704:	c1 e0 04             	shl    $0x4,%eax
  802707:	05 60 40 80 00       	add    $0x804060,%eax
  80270c:	8b 10                	mov    (%eax),%edx
  80270e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802711:	89 50 02             	mov    %edx,0x2(%eax)
  802714:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802717:	8b 40 02             	mov    0x2(%eax),%eax
  80271a:	85 c0                	test   %eax,%eax
  80271c:	74 16                	je     802734 <alloc_block+0x38f>
  80271e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802721:	48                   	dec    %eax
  802722:	c1 e0 04             	shl    $0x4,%eax
  802725:	05 60 40 80 00       	add    $0x804060,%eax
  80272a:	8b 00                	mov    (%eax),%eax
  80272c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80272f:	89 50 06             	mov    %edx,0x6(%eax)
  802732:	eb 12                	jmp    802746 <alloc_block+0x3a1>
  802734:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802737:	48                   	dec    %eax
  802738:	c1 e0 04             	shl    $0x4,%eax
  80273b:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802741:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802744:	89 02                	mov    %eax,(%edx)
  802746:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802749:	48                   	dec    %eax
  80274a:	c1 e0 04             	shl    $0x4,%eax
  80274d:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802753:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802756:	89 02                	mov    %eax,(%edx)
  802758:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80275b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802762:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802765:	48                   	dec    %eax
  802766:	89 c2                	mov    %eax,%edx
  802768:	c1 e2 04             	shl    $0x4,%edx
  80276b:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802771:	8b 12                	mov    (%edx),%edx
  802773:	42                   	inc    %edx
  802774:	c1 e0 04             	shl    $0x4,%eax
  802777:	05 6c 40 80 00       	add    $0x80406c,%eax
  80277c:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80277e:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802781:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802784:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802787:	0f 87 c5 fd ff ff    	ja     802552 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80278d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802790:	c1 e0 04             	shl    $0x4,%eax
  802793:	05 60 40 80 00       	add    $0x804060,%eax
  802798:	8b 00                	mov    (%eax),%eax
  80279a:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80279d:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8027a1:	75 14                	jne    8027b7 <alloc_block+0x412>
  8027a3:	83 ec 04             	sub    $0x4,%esp
  8027a6:	68 03 39 80 00       	push   $0x803903
  8027ab:	6a 6e                	push   $0x6e
  8027ad:	68 eb 38 80 00       	push   $0x8038eb
  8027b2:	e8 31 dc ff ff       	call   8003e8 <_panic>
  8027b7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027ba:	8b 40 02             	mov    0x2(%eax),%eax
  8027bd:	85 c0                	test   %eax,%eax
  8027bf:	74 11                	je     8027d2 <alloc_block+0x42d>
  8027c1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027c4:	8b 40 02             	mov    0x2(%eax),%eax
  8027c7:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027ca:	8b 52 06             	mov    0x6(%edx),%edx
  8027cd:	89 50 06             	mov    %edx,0x6(%eax)
  8027d0:	eb 14                	jmp    8027e6 <alloc_block+0x441>
  8027d2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027d5:	8b 40 06             	mov    0x6(%eax),%eax
  8027d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027db:	c1 e2 04             	shl    $0x4,%edx
  8027de:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8027e4:	89 02                	mov    %eax,(%edx)
  8027e6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027e9:	8b 40 06             	mov    0x6(%eax),%eax
  8027ec:	85 c0                	test   %eax,%eax
  8027ee:	74 11                	je     802801 <alloc_block+0x45c>
  8027f0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027f3:	8b 40 06             	mov    0x6(%eax),%eax
  8027f6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027f9:	8b 52 02             	mov    0x2(%edx),%edx
  8027fc:	89 50 02             	mov    %edx,0x2(%eax)
  8027ff:	eb 14                	jmp    802815 <alloc_block+0x470>
  802801:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802804:	8b 40 02             	mov    0x2(%eax),%eax
  802807:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80280a:	c1 e2 04             	shl    $0x4,%edx
  80280d:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802813:	89 02                	mov    %eax,(%edx)
  802815:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802818:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80281f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802822:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802829:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80282c:	c1 e0 04             	shl    $0x4,%eax
  80282f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802834:	8b 00                	mov    (%eax),%eax
  802836:	8d 50 ff             	lea    -0x1(%eax),%edx
  802839:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80283c:	c1 e0 04             	shl    $0x4,%eax
  80283f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802844:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802846:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802849:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80284d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802850:	83 c0 0a             	add    $0xa,%eax
  802853:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802856:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802859:	c9                   	leave  
  80285a:	c3                   	ret    

0080285b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80285b:	55                   	push   %ebp
  80285c:	89 e5                	mov    %esp,%ebp
  80285e:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802861:	8b 45 08             	mov    0x8(%ebp),%eax
  802864:	83 e8 0a             	sub    $0xa,%eax
  802867:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80286a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80286d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802870:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802873:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802877:	e9 1a 01 00 00       	jmp    802996 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80287c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80287f:	83 c0 0a             	add    $0xa,%eax
  802882:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802885:	ff 75 ec             	pushl  -0x14(%ebp)
  802888:	e8 e8 fa ff ff       	call   802375 <get_block_size>
  80288d:	83 c4 04             	add    $0x4,%esp
  802890:	33 45 f4             	xor    -0xc(%ebp),%eax
  802893:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802896:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802899:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80289c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80289f:	8a 40 01             	mov    0x1(%eax),%al
  8028a2:	3c 01                	cmp    $0x1,%al
  8028a4:	0f 85 f9 00 00 00    	jne    8029a3 <free_block+0x148>
  8028aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ad:	8a 10                	mov    (%eax),%dl
  8028af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b2:	8a 00                	mov    (%eax),%al
  8028b4:	38 c2                	cmp    %al,%dl
  8028b6:	0f 85 e7 00 00 00    	jne    8029a3 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8028bc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028bf:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028c2:	73 06                	jae    8028ca <free_block+0x6f>
  8028c4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8028ca:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028ce:	75 17                	jne    8028e7 <free_block+0x8c>
  8028d0:	83 ec 04             	sub    $0x4,%esp
  8028d3:	68 03 39 80 00       	push   $0x803903
  8028d8:	68 83 00 00 00       	push   $0x83
  8028dd:	68 eb 38 80 00       	push   $0x8038eb
  8028e2:	e8 01 db ff ff       	call   8003e8 <_panic>
  8028e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ea:	8b 40 02             	mov    0x2(%eax),%eax
  8028ed:	85 c0                	test   %eax,%eax
  8028ef:	74 11                	je     802902 <free_block+0xa7>
  8028f1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f4:	8b 40 02             	mov    0x2(%eax),%eax
  8028f7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028fa:	8b 52 06             	mov    0x6(%edx),%edx
  8028fd:	89 50 06             	mov    %edx,0x6(%eax)
  802900:	eb 19                	jmp    80291b <free_block+0xc0>
  802902:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802905:	8a 00                	mov    (%eax),%al
  802907:	0f b6 d0             	movzbl %al,%edx
  80290a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80290d:	8b 40 06             	mov    0x6(%eax),%eax
  802910:	c1 e2 04             	shl    $0x4,%edx
  802913:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802919:	89 02                	mov    %eax,(%edx)
  80291b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80291e:	8b 40 06             	mov    0x6(%eax),%eax
  802921:	85 c0                	test   %eax,%eax
  802923:	74 11                	je     802936 <free_block+0xdb>
  802925:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802928:	8b 40 06             	mov    0x6(%eax),%eax
  80292b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80292e:	8b 52 02             	mov    0x2(%edx),%edx
  802931:	89 50 02             	mov    %edx,0x2(%eax)
  802934:	eb 19                	jmp    80294f <free_block+0xf4>
  802936:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802939:	8a 00                	mov    (%eax),%al
  80293b:	0f b6 d0             	movzbl %al,%edx
  80293e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802941:	8b 40 02             	mov    0x2(%eax),%eax
  802944:	c1 e2 04             	shl    $0x4,%edx
  802947:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80294d:	89 02                	mov    %eax,(%edx)
  80294f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802952:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802959:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80295c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802963:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802966:	8a 00                	mov    (%eax),%al
  802968:	0f b6 c0             	movzbl %al,%eax
  80296b:	89 c2                	mov    %eax,%edx
  80296d:	c1 e2 04             	shl    $0x4,%edx
  802970:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802976:	8b 12                	mov    (%edx),%edx
  802978:	4a                   	dec    %edx
  802979:	c1 e0 04             	shl    $0x4,%eax
  80297c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802981:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802983:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802986:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802989:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80298c:	8a 00                	mov    (%eax),%al
  80298e:	8d 50 01             	lea    0x1(%eax),%edx
  802991:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802994:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802996:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802999:	8a 00                	mov    (%eax),%al
  80299b:	3c 0b                	cmp    $0xb,%al
  80299d:	0f 86 d9 fe ff ff    	jbe    80287c <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8029a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a6:	8a 00                	mov    (%eax),%al
  8029a8:	3c 0b                	cmp    $0xb,%al
  8029aa:	76 1c                	jbe    8029c8 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029af:	83 c0 0a             	add    $0xa,%eax
  8029b2:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8029b5:	83 ec 0c             	sub    $0xc,%esp
  8029b8:	ff 75 e0             	pushl  -0x20(%ebp)
  8029bb:	e8 b5 ed ff ff       	call   801775 <delete_buddy_space>
  8029c0:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8029c3:	e9 af 00 00 00       	jmp    802a77 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8029c8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029cc:	75 17                	jne    8029e5 <free_block+0x18a>
  8029ce:	83 ec 04             	sub    $0x4,%esp
  8029d1:	68 c8 38 80 00       	push   $0x8038c8
  8029d6:	68 8d 00 00 00       	push   $0x8d
  8029db:	68 eb 38 80 00       	push   $0x8038eb
  8029e0:	e8 03 da ff ff       	call   8003e8 <_panic>
  8029e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e8:	8a 00                	mov    (%eax),%al
  8029ea:	0f b6 c0             	movzbl %al,%eax
  8029ed:	c1 e0 04             	shl    $0x4,%eax
  8029f0:	05 60 40 80 00       	add    $0x804060,%eax
  8029f5:	8b 10                	mov    (%eax),%edx
  8029f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fa:	89 50 02             	mov    %edx,0x2(%eax)
  8029fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a00:	8b 40 02             	mov    0x2(%eax),%eax
  802a03:	85 c0                	test   %eax,%eax
  802a05:	74 1a                	je     802a21 <free_block+0x1c6>
  802a07:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a0a:	8a 00                	mov    (%eax),%al
  802a0c:	0f b6 c0             	movzbl %al,%eax
  802a0f:	c1 e0 04             	shl    $0x4,%eax
  802a12:	05 60 40 80 00       	add    $0x804060,%eax
  802a17:	8b 00                	mov    (%eax),%eax
  802a19:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a1c:	89 50 06             	mov    %edx,0x6(%eax)
  802a1f:	eb 16                	jmp    802a37 <free_block+0x1dc>
  802a21:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a24:	8a 00                	mov    (%eax),%al
  802a26:	0f b6 c0             	movzbl %al,%eax
  802a29:	c1 e0 04             	shl    $0x4,%eax
  802a2c:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a35:	89 02                	mov    %eax,(%edx)
  802a37:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3a:	8a 00                	mov    (%eax),%al
  802a3c:	0f b6 c0             	movzbl %al,%eax
  802a3f:	c1 e0 04             	shl    $0x4,%eax
  802a42:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a4b:	89 02                	mov    %eax,(%edx)
  802a4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a50:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a57:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5a:	8a 00                	mov    (%eax),%al
  802a5c:	0f b6 c0             	movzbl %al,%eax
  802a5f:	89 c2                	mov    %eax,%edx
  802a61:	c1 e2 04             	shl    $0x4,%edx
  802a64:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a6a:	8b 12                	mov    (%edx),%edx
  802a6c:	42                   	inc    %edx
  802a6d:	c1 e0 04             	shl    $0x4,%eax
  802a70:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a75:	89 10                	mov    %edx,(%eax)
}
  802a77:	90                   	nop
  802a78:	c9                   	leave  
  802a79:	c3                   	ret    

00802a7a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a7a:	55                   	push   %ebp
  802a7b:	89 e5                	mov    %esp,%ebp
  802a7d:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802a80:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a84:	75 13                	jne    802a99 <realloc_block+0x1f>
  802a86:	83 ec 0c             	sub    $0xc,%esp
  802a89:	ff 75 0c             	pushl  0xc(%ebp)
  802a8c:	e8 14 f9 ff ff       	call   8023a5 <alloc_block>
  802a91:	83 c4 10             	add    $0x10,%esp
  802a94:	e9 a7 03 00 00       	jmp    802e40 <realloc_block+0x3c6>
	if(newSize==0){
  802a99:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802a9d:	75 18                	jne    802ab7 <realloc_block+0x3d>
		free_block(va);
  802a9f:	83 ec 0c             	sub    $0xc,%esp
  802aa2:	ff 75 08             	pushl  0x8(%ebp)
  802aa5:	e8 b1 fd ff ff       	call   80285b <free_block>
  802aaa:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802aad:	b8 00 00 00 00       	mov    $0x0,%eax
  802ab2:	e9 89 03 00 00       	jmp    802e40 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802ab7:	8b 45 08             	mov    0x8(%ebp),%eax
  802aba:	83 e8 0a             	sub    $0xa,%eax
  802abd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802ac0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ac3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802ac6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ac9:	83 c0 0a             	add    $0xa,%eax
  802acc:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802acf:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802ad6:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802add:	eb 1e                	jmp    802afd <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802adf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae2:	ba 01 00 00 00       	mov    $0x1,%edx
  802ae7:	88 c1                	mov    %al,%cl
  802ae9:	d3 e2                	shl    %cl,%edx
  802aeb:	89 d0                	mov    %edx,%eax
  802aed:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802af0:	72 08                	jb     802afa <realloc_block+0x80>
			needed_level=i;
  802af2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802af8:	eb 09                	jmp    802b03 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802afa:	ff 45 f0             	incl   -0x10(%ebp)
  802afd:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b01:	7e dc                	jle    802adf <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802b03:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802b07:	75 0a                	jne    802b13 <realloc_block+0x99>
  802b09:	b8 00 00 00 00       	mov    $0x0,%eax
  802b0e:	e9 2d 03 00 00       	jmp    802e40 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802b13:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b16:	8a 00                	mov    (%eax),%al
  802b18:	0f b6 c0             	movzbl %al,%eax
  802b1b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b1e:	0f 8c 0b 01 00 00    	jl     802c2f <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802b24:	e9 ed 00 00 00       	jmp    802c16 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802b29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b2c:	8a 00                	mov    (%eax),%al
  802b2e:	0f b6 c0             	movzbl %al,%eax
  802b31:	48                   	dec    %eax
  802b32:	ba 01 00 00 00       	mov    $0x1,%edx
  802b37:	88 c1                	mov    %al,%cl
  802b39:	d3 e2                	shl    %cl,%edx
  802b3b:	89 d0                	mov    %edx,%eax
  802b3d:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802b40:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802b43:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b46:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802b49:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b4c:	8a 00                	mov    (%eax),%al
  802b4e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b51:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b54:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802b56:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b59:	8a 10                	mov    (%eax),%dl
  802b5b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b5e:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802b60:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b63:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802b67:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b6b:	75 17                	jne    802b84 <realloc_block+0x10a>
  802b6d:	83 ec 04             	sub    $0x4,%esp
  802b70:	68 c8 38 80 00       	push   $0x8038c8
  802b75:	68 b4 00 00 00       	push   $0xb4
  802b7a:	68 eb 38 80 00       	push   $0x8038eb
  802b7f:	e8 64 d8 ff ff       	call   8003e8 <_panic>
  802b84:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b87:	8a 00                	mov    (%eax),%al
  802b89:	0f b6 c0             	movzbl %al,%eax
  802b8c:	c1 e0 04             	shl    $0x4,%eax
  802b8f:	05 60 40 80 00       	add    $0x804060,%eax
  802b94:	8b 10                	mov    (%eax),%edx
  802b96:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b99:	89 50 02             	mov    %edx,0x2(%eax)
  802b9c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b9f:	8b 40 02             	mov    0x2(%eax),%eax
  802ba2:	85 c0                	test   %eax,%eax
  802ba4:	74 1a                	je     802bc0 <realloc_block+0x146>
  802ba6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba9:	8a 00                	mov    (%eax),%al
  802bab:	0f b6 c0             	movzbl %al,%eax
  802bae:	c1 e0 04             	shl    $0x4,%eax
  802bb1:	05 60 40 80 00       	add    $0x804060,%eax
  802bb6:	8b 00                	mov    (%eax),%eax
  802bb8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bbb:	89 50 06             	mov    %edx,0x6(%eax)
  802bbe:	eb 16                	jmp    802bd6 <realloc_block+0x15c>
  802bc0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc3:	8a 00                	mov    (%eax),%al
  802bc5:	0f b6 c0             	movzbl %al,%eax
  802bc8:	c1 e0 04             	shl    $0x4,%eax
  802bcb:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bd1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd4:	89 02                	mov    %eax,(%edx)
  802bd6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd9:	8a 00                	mov    (%eax),%al
  802bdb:	0f b6 c0             	movzbl %al,%eax
  802bde:	c1 e0 04             	shl    $0x4,%eax
  802be1:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802be7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bea:	89 02                	mov    %eax,(%edx)
  802bec:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bef:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bf6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bf9:	8a 00                	mov    (%eax),%al
  802bfb:	0f b6 c0             	movzbl %al,%eax
  802bfe:	89 c2                	mov    %eax,%edx
  802c00:	c1 e2 04             	shl    $0x4,%edx
  802c03:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802c09:	8b 12                	mov    (%edx),%edx
  802c0b:	42                   	inc    %edx
  802c0c:	c1 e0 04             	shl    $0x4,%eax
  802c0f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c14:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802c16:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c19:	8a 00                	mov    (%eax),%al
  802c1b:	0f b6 c0             	movzbl %al,%eax
  802c1e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c21:	0f 8f 02 ff ff ff    	jg     802b29 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802c27:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2a:	e9 11 02 00 00       	jmp    802e40 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802c2f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c32:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802c35:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c38:	8a 00                	mov    (%eax),%al
  802c3a:	0f b6 c0             	movzbl %al,%eax
  802c3d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802c40:	eb 42                	jmp    802c84 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c42:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c45:	ba 01 00 00 00       	mov    $0x1,%edx
  802c4a:	88 c1                	mov    %al,%cl
  802c4c:	d3 e2                	shl    %cl,%edx
  802c4e:	89 d0                	mov    %edx,%eax
  802c50:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c53:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c56:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c59:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802c5c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c5f:	8a 40 01             	mov    0x1(%eax),%al
  802c62:	3c 01                	cmp    $0x1,%al
  802c64:	75 26                	jne    802c8c <realloc_block+0x212>
  802c66:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c69:	8a 00                	mov    (%eax),%al
  802c6b:	0f b6 c0             	movzbl %al,%eax
  802c6e:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802c71:	75 19                	jne    802c8c <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802c73:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c76:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c79:	73 06                	jae    802c81 <realloc_block+0x207>
  802c7b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c7e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c81:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802c84:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c87:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c8a:	7c b6                	jl     802c42 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802c8c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c8f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c92:	0f 85 56 01 00 00    	jne    802dee <realloc_block+0x374>
		check_address=address;
  802c98:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c9b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802c9e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ca1:	8a 00                	mov    (%eax),%al
  802ca3:	0f b6 c0             	movzbl %al,%eax
  802ca6:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802ca9:	e9 e4 00 00 00       	jmp    802d92 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802cae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cb1:	ba 01 00 00 00       	mov    $0x1,%edx
  802cb6:	88 c1                	mov    %al,%cl
  802cb8:	d3 e2                	shl    %cl,%edx
  802cba:	89 d0                	mov    %edx,%eax
  802cbc:	33 45 ec             	xor    -0x14(%ebp),%eax
  802cbf:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802cc2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cc5:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802cc8:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802ccc:	75 17                	jne    802ce5 <realloc_block+0x26b>
  802cce:	83 ec 04             	sub    $0x4,%esp
  802cd1:	68 03 39 80 00       	push   $0x803903
  802cd6:	68 ca 00 00 00       	push   $0xca
  802cdb:	68 eb 38 80 00       	push   $0x8038eb
  802ce0:	e8 03 d7 ff ff       	call   8003e8 <_panic>
  802ce5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ce8:	8b 40 02             	mov    0x2(%eax),%eax
  802ceb:	85 c0                	test   %eax,%eax
  802ced:	74 11                	je     802d00 <realloc_block+0x286>
  802cef:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cf2:	8b 40 02             	mov    0x2(%eax),%eax
  802cf5:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802cf8:	8b 52 06             	mov    0x6(%edx),%edx
  802cfb:	89 50 06             	mov    %edx,0x6(%eax)
  802cfe:	eb 19                	jmp    802d19 <realloc_block+0x29f>
  802d00:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d03:	8a 00                	mov    (%eax),%al
  802d05:	0f b6 d0             	movzbl %al,%edx
  802d08:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d0b:	8b 40 06             	mov    0x6(%eax),%eax
  802d0e:	c1 e2 04             	shl    $0x4,%edx
  802d11:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d17:	89 02                	mov    %eax,(%edx)
  802d19:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d1c:	8b 40 06             	mov    0x6(%eax),%eax
  802d1f:	85 c0                	test   %eax,%eax
  802d21:	74 11                	je     802d34 <realloc_block+0x2ba>
  802d23:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d26:	8b 40 06             	mov    0x6(%eax),%eax
  802d29:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d2c:	8b 52 02             	mov    0x2(%edx),%edx
  802d2f:	89 50 02             	mov    %edx,0x2(%eax)
  802d32:	eb 19                	jmp    802d4d <realloc_block+0x2d3>
  802d34:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d37:	8a 00                	mov    (%eax),%al
  802d39:	0f b6 d0             	movzbl %al,%edx
  802d3c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d3f:	8b 40 02             	mov    0x2(%eax),%eax
  802d42:	c1 e2 04             	shl    $0x4,%edx
  802d45:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d4b:	89 02                	mov    %eax,(%edx)
  802d4d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d50:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d57:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d5a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d61:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d64:	8a 00                	mov    (%eax),%al
  802d66:	0f b6 c0             	movzbl %al,%eax
  802d69:	89 c2                	mov    %eax,%edx
  802d6b:	c1 e2 04             	shl    $0x4,%edx
  802d6e:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d74:	8b 12                	mov    (%edx),%edx
  802d76:	4a                   	dec    %edx
  802d77:	c1 e0 04             	shl    $0x4,%eax
  802d7a:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d7f:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802d81:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d84:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d87:	73 06                	jae    802d8f <realloc_block+0x315>
  802d89:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d8c:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d8f:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802d92:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d95:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d98:	0f 8c 10 ff ff ff    	jl     802cae <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802d9e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da1:	83 c0 0a             	add    $0xa,%eax
  802da4:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802da7:	8b 45 08             	mov    0x8(%ebp),%eax
  802daa:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802dad:	74 23                	je     802dd2 <realloc_block+0x358>
  802daf:	83 ec 0c             	sub    $0xc,%esp
  802db2:	ff 75 08             	pushl  0x8(%ebp)
  802db5:	e8 bb f5 ff ff       	call   802375 <get_block_size>
  802dba:	83 c4 10             	add    $0x10,%esp
  802dbd:	83 e8 0a             	sub    $0xa,%eax
  802dc0:	83 ec 04             	sub    $0x4,%esp
  802dc3:	50                   	push   %eax
  802dc4:	ff 75 08             	pushl  0x8(%ebp)
  802dc7:	ff 75 c0             	pushl  -0x40(%ebp)
  802dca:	e8 c9 e2 ff ff       	call   801098 <memmove>
  802dcf:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802dd2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd5:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802dd8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ddb:	88 c2                	mov    %al,%dl
  802ddd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802de0:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802de2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802de5:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802de9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dec:	eb 52                	jmp    802e40 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802dee:	83 ec 0c             	sub    $0xc,%esp
  802df1:	ff 75 0c             	pushl  0xc(%ebp)
  802df4:	e8 ac f5 ff ff       	call   8023a5 <alloc_block>
  802df9:	83 c4 10             	add    $0x10,%esp
  802dfc:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802dff:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802e03:	74 36                	je     802e3b <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e05:	83 ec 0c             	sub    $0xc,%esp
  802e08:	ff 75 08             	pushl  0x8(%ebp)
  802e0b:	e8 65 f5 ff ff       	call   802375 <get_block_size>
  802e10:	83 c4 10             	add    $0x10,%esp
  802e13:	83 e8 0a             	sub    $0xa,%eax
  802e16:	83 ec 04             	sub    $0x4,%esp
  802e19:	50                   	push   %eax
  802e1a:	ff 75 08             	pushl  0x8(%ebp)
  802e1d:	ff 75 b8             	pushl  -0x48(%ebp)
  802e20:	e8 fb e1 ff ff       	call   801020 <memcpy>
  802e25:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802e28:	83 ec 0c             	sub    $0xc,%esp
  802e2b:	ff 75 08             	pushl  0x8(%ebp)
  802e2e:	e8 28 fa ff ff       	call   80285b <free_block>
  802e33:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802e36:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802e39:	eb 05                	jmp    802e40 <realloc_block+0x3c6>
	}
	return NULL;
  802e3b:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802e40:	c9                   	leave  
  802e41:	c3                   	ret    
  802e42:	66 90                	xchg   %ax,%ax

00802e44 <__udivdi3>:
  802e44:	55                   	push   %ebp
  802e45:	57                   	push   %edi
  802e46:	56                   	push   %esi
  802e47:	53                   	push   %ebx
  802e48:	83 ec 1c             	sub    $0x1c,%esp
  802e4b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802e4f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802e53:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802e57:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802e5b:	89 ca                	mov    %ecx,%edx
  802e5d:	89 f8                	mov    %edi,%eax
  802e5f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802e63:	85 f6                	test   %esi,%esi
  802e65:	75 2d                	jne    802e94 <__udivdi3+0x50>
  802e67:	39 cf                	cmp    %ecx,%edi
  802e69:	77 65                	ja     802ed0 <__udivdi3+0x8c>
  802e6b:	89 fd                	mov    %edi,%ebp
  802e6d:	85 ff                	test   %edi,%edi
  802e6f:	75 0b                	jne    802e7c <__udivdi3+0x38>
  802e71:	b8 01 00 00 00       	mov    $0x1,%eax
  802e76:	31 d2                	xor    %edx,%edx
  802e78:	f7 f7                	div    %edi
  802e7a:	89 c5                	mov    %eax,%ebp
  802e7c:	31 d2                	xor    %edx,%edx
  802e7e:	89 c8                	mov    %ecx,%eax
  802e80:	f7 f5                	div    %ebp
  802e82:	89 c1                	mov    %eax,%ecx
  802e84:	89 d8                	mov    %ebx,%eax
  802e86:	f7 f5                	div    %ebp
  802e88:	89 cf                	mov    %ecx,%edi
  802e8a:	89 fa                	mov    %edi,%edx
  802e8c:	83 c4 1c             	add    $0x1c,%esp
  802e8f:	5b                   	pop    %ebx
  802e90:	5e                   	pop    %esi
  802e91:	5f                   	pop    %edi
  802e92:	5d                   	pop    %ebp
  802e93:	c3                   	ret    
  802e94:	39 ce                	cmp    %ecx,%esi
  802e96:	77 28                	ja     802ec0 <__udivdi3+0x7c>
  802e98:	0f bd fe             	bsr    %esi,%edi
  802e9b:	83 f7 1f             	xor    $0x1f,%edi
  802e9e:	75 40                	jne    802ee0 <__udivdi3+0x9c>
  802ea0:	39 ce                	cmp    %ecx,%esi
  802ea2:	72 0a                	jb     802eae <__udivdi3+0x6a>
  802ea4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802ea8:	0f 87 9e 00 00 00    	ja     802f4c <__udivdi3+0x108>
  802eae:	b8 01 00 00 00       	mov    $0x1,%eax
  802eb3:	89 fa                	mov    %edi,%edx
  802eb5:	83 c4 1c             	add    $0x1c,%esp
  802eb8:	5b                   	pop    %ebx
  802eb9:	5e                   	pop    %esi
  802eba:	5f                   	pop    %edi
  802ebb:	5d                   	pop    %ebp
  802ebc:	c3                   	ret    
  802ebd:	8d 76 00             	lea    0x0(%esi),%esi
  802ec0:	31 ff                	xor    %edi,%edi
  802ec2:	31 c0                	xor    %eax,%eax
  802ec4:	89 fa                	mov    %edi,%edx
  802ec6:	83 c4 1c             	add    $0x1c,%esp
  802ec9:	5b                   	pop    %ebx
  802eca:	5e                   	pop    %esi
  802ecb:	5f                   	pop    %edi
  802ecc:	5d                   	pop    %ebp
  802ecd:	c3                   	ret    
  802ece:	66 90                	xchg   %ax,%ax
  802ed0:	89 d8                	mov    %ebx,%eax
  802ed2:	f7 f7                	div    %edi
  802ed4:	31 ff                	xor    %edi,%edi
  802ed6:	89 fa                	mov    %edi,%edx
  802ed8:	83 c4 1c             	add    $0x1c,%esp
  802edb:	5b                   	pop    %ebx
  802edc:	5e                   	pop    %esi
  802edd:	5f                   	pop    %edi
  802ede:	5d                   	pop    %ebp
  802edf:	c3                   	ret    
  802ee0:	bd 20 00 00 00       	mov    $0x20,%ebp
  802ee5:	89 eb                	mov    %ebp,%ebx
  802ee7:	29 fb                	sub    %edi,%ebx
  802ee9:	89 f9                	mov    %edi,%ecx
  802eeb:	d3 e6                	shl    %cl,%esi
  802eed:	89 c5                	mov    %eax,%ebp
  802eef:	88 d9                	mov    %bl,%cl
  802ef1:	d3 ed                	shr    %cl,%ebp
  802ef3:	89 e9                	mov    %ebp,%ecx
  802ef5:	09 f1                	or     %esi,%ecx
  802ef7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802efb:	89 f9                	mov    %edi,%ecx
  802efd:	d3 e0                	shl    %cl,%eax
  802eff:	89 c5                	mov    %eax,%ebp
  802f01:	89 d6                	mov    %edx,%esi
  802f03:	88 d9                	mov    %bl,%cl
  802f05:	d3 ee                	shr    %cl,%esi
  802f07:	89 f9                	mov    %edi,%ecx
  802f09:	d3 e2                	shl    %cl,%edx
  802f0b:	8b 44 24 08          	mov    0x8(%esp),%eax
  802f0f:	88 d9                	mov    %bl,%cl
  802f11:	d3 e8                	shr    %cl,%eax
  802f13:	09 c2                	or     %eax,%edx
  802f15:	89 d0                	mov    %edx,%eax
  802f17:	89 f2                	mov    %esi,%edx
  802f19:	f7 74 24 0c          	divl   0xc(%esp)
  802f1d:	89 d6                	mov    %edx,%esi
  802f1f:	89 c3                	mov    %eax,%ebx
  802f21:	f7 e5                	mul    %ebp
  802f23:	39 d6                	cmp    %edx,%esi
  802f25:	72 19                	jb     802f40 <__udivdi3+0xfc>
  802f27:	74 0b                	je     802f34 <__udivdi3+0xf0>
  802f29:	89 d8                	mov    %ebx,%eax
  802f2b:	31 ff                	xor    %edi,%edi
  802f2d:	e9 58 ff ff ff       	jmp    802e8a <__udivdi3+0x46>
  802f32:	66 90                	xchg   %ax,%ax
  802f34:	8b 54 24 08          	mov    0x8(%esp),%edx
  802f38:	89 f9                	mov    %edi,%ecx
  802f3a:	d3 e2                	shl    %cl,%edx
  802f3c:	39 c2                	cmp    %eax,%edx
  802f3e:	73 e9                	jae    802f29 <__udivdi3+0xe5>
  802f40:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802f43:	31 ff                	xor    %edi,%edi
  802f45:	e9 40 ff ff ff       	jmp    802e8a <__udivdi3+0x46>
  802f4a:	66 90                	xchg   %ax,%ax
  802f4c:	31 c0                	xor    %eax,%eax
  802f4e:	e9 37 ff ff ff       	jmp    802e8a <__udivdi3+0x46>
  802f53:	90                   	nop

00802f54 <__umoddi3>:
  802f54:	55                   	push   %ebp
  802f55:	57                   	push   %edi
  802f56:	56                   	push   %esi
  802f57:	53                   	push   %ebx
  802f58:	83 ec 1c             	sub    $0x1c,%esp
  802f5b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802f5f:	8b 74 24 34          	mov    0x34(%esp),%esi
  802f63:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f67:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802f6b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802f6f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802f73:	89 f3                	mov    %esi,%ebx
  802f75:	89 fa                	mov    %edi,%edx
  802f77:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802f7b:	89 34 24             	mov    %esi,(%esp)
  802f7e:	85 c0                	test   %eax,%eax
  802f80:	75 1a                	jne    802f9c <__umoddi3+0x48>
  802f82:	39 f7                	cmp    %esi,%edi
  802f84:	0f 86 a2 00 00 00    	jbe    80302c <__umoddi3+0xd8>
  802f8a:	89 c8                	mov    %ecx,%eax
  802f8c:	89 f2                	mov    %esi,%edx
  802f8e:	f7 f7                	div    %edi
  802f90:	89 d0                	mov    %edx,%eax
  802f92:	31 d2                	xor    %edx,%edx
  802f94:	83 c4 1c             	add    $0x1c,%esp
  802f97:	5b                   	pop    %ebx
  802f98:	5e                   	pop    %esi
  802f99:	5f                   	pop    %edi
  802f9a:	5d                   	pop    %ebp
  802f9b:	c3                   	ret    
  802f9c:	39 f0                	cmp    %esi,%eax
  802f9e:	0f 87 ac 00 00 00    	ja     803050 <__umoddi3+0xfc>
  802fa4:	0f bd e8             	bsr    %eax,%ebp
  802fa7:	83 f5 1f             	xor    $0x1f,%ebp
  802faa:	0f 84 ac 00 00 00    	je     80305c <__umoddi3+0x108>
  802fb0:	bf 20 00 00 00       	mov    $0x20,%edi
  802fb5:	29 ef                	sub    %ebp,%edi
  802fb7:	89 fe                	mov    %edi,%esi
  802fb9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802fbd:	89 e9                	mov    %ebp,%ecx
  802fbf:	d3 e0                	shl    %cl,%eax
  802fc1:	89 d7                	mov    %edx,%edi
  802fc3:	89 f1                	mov    %esi,%ecx
  802fc5:	d3 ef                	shr    %cl,%edi
  802fc7:	09 c7                	or     %eax,%edi
  802fc9:	89 e9                	mov    %ebp,%ecx
  802fcb:	d3 e2                	shl    %cl,%edx
  802fcd:	89 14 24             	mov    %edx,(%esp)
  802fd0:	89 d8                	mov    %ebx,%eax
  802fd2:	d3 e0                	shl    %cl,%eax
  802fd4:	89 c2                	mov    %eax,%edx
  802fd6:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fda:	d3 e0                	shl    %cl,%eax
  802fdc:	89 44 24 04          	mov    %eax,0x4(%esp)
  802fe0:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fe4:	89 f1                	mov    %esi,%ecx
  802fe6:	d3 e8                	shr    %cl,%eax
  802fe8:	09 d0                	or     %edx,%eax
  802fea:	d3 eb                	shr    %cl,%ebx
  802fec:	89 da                	mov    %ebx,%edx
  802fee:	f7 f7                	div    %edi
  802ff0:	89 d3                	mov    %edx,%ebx
  802ff2:	f7 24 24             	mull   (%esp)
  802ff5:	89 c6                	mov    %eax,%esi
  802ff7:	89 d1                	mov    %edx,%ecx
  802ff9:	39 d3                	cmp    %edx,%ebx
  802ffb:	0f 82 87 00 00 00    	jb     803088 <__umoddi3+0x134>
  803001:	0f 84 91 00 00 00    	je     803098 <__umoddi3+0x144>
  803007:	8b 54 24 04          	mov    0x4(%esp),%edx
  80300b:	29 f2                	sub    %esi,%edx
  80300d:	19 cb                	sbb    %ecx,%ebx
  80300f:	89 d8                	mov    %ebx,%eax
  803011:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803015:	d3 e0                	shl    %cl,%eax
  803017:	89 e9                	mov    %ebp,%ecx
  803019:	d3 ea                	shr    %cl,%edx
  80301b:	09 d0                	or     %edx,%eax
  80301d:	89 e9                	mov    %ebp,%ecx
  80301f:	d3 eb                	shr    %cl,%ebx
  803021:	89 da                	mov    %ebx,%edx
  803023:	83 c4 1c             	add    $0x1c,%esp
  803026:	5b                   	pop    %ebx
  803027:	5e                   	pop    %esi
  803028:	5f                   	pop    %edi
  803029:	5d                   	pop    %ebp
  80302a:	c3                   	ret    
  80302b:	90                   	nop
  80302c:	89 fd                	mov    %edi,%ebp
  80302e:	85 ff                	test   %edi,%edi
  803030:	75 0b                	jne    80303d <__umoddi3+0xe9>
  803032:	b8 01 00 00 00       	mov    $0x1,%eax
  803037:	31 d2                	xor    %edx,%edx
  803039:	f7 f7                	div    %edi
  80303b:	89 c5                	mov    %eax,%ebp
  80303d:	89 f0                	mov    %esi,%eax
  80303f:	31 d2                	xor    %edx,%edx
  803041:	f7 f5                	div    %ebp
  803043:	89 c8                	mov    %ecx,%eax
  803045:	f7 f5                	div    %ebp
  803047:	89 d0                	mov    %edx,%eax
  803049:	e9 44 ff ff ff       	jmp    802f92 <__umoddi3+0x3e>
  80304e:	66 90                	xchg   %ax,%ax
  803050:	89 c8                	mov    %ecx,%eax
  803052:	89 f2                	mov    %esi,%edx
  803054:	83 c4 1c             	add    $0x1c,%esp
  803057:	5b                   	pop    %ebx
  803058:	5e                   	pop    %esi
  803059:	5f                   	pop    %edi
  80305a:	5d                   	pop    %ebp
  80305b:	c3                   	ret    
  80305c:	3b 04 24             	cmp    (%esp),%eax
  80305f:	72 06                	jb     803067 <__umoddi3+0x113>
  803061:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803065:	77 0f                	ja     803076 <__umoddi3+0x122>
  803067:	89 f2                	mov    %esi,%edx
  803069:	29 f9                	sub    %edi,%ecx
  80306b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80306f:	89 14 24             	mov    %edx,(%esp)
  803072:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803076:	8b 44 24 04          	mov    0x4(%esp),%eax
  80307a:	8b 14 24             	mov    (%esp),%edx
  80307d:	83 c4 1c             	add    $0x1c,%esp
  803080:	5b                   	pop    %ebx
  803081:	5e                   	pop    %esi
  803082:	5f                   	pop    %edi
  803083:	5d                   	pop    %ebp
  803084:	c3                   	ret    
  803085:	8d 76 00             	lea    0x0(%esi),%esi
  803088:	2b 04 24             	sub    (%esp),%eax
  80308b:	19 fa                	sbb    %edi,%edx
  80308d:	89 d1                	mov    %edx,%ecx
  80308f:	89 c6                	mov    %eax,%esi
  803091:	e9 71 ff ff ff       	jmp    803007 <__umoddi3+0xb3>
  803096:	66 90                	xchg   %ax,%ax
  803098:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80309c:	72 ea                	jb     803088 <__umoddi3+0x134>
  80309e:	89 d9                	mov    %ebx,%ecx
  8030a0:	e9 62 ff ff ff       	jmp    803007 <__umoddi3+0xb3>
