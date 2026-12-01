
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
  80005e:	68 e0 2c 80 00       	push   $0x802ce0
  800063:	6a 0c                	push   $0xc
  800065:	68 fc 2c 80 00       	push   $0x802cfc
  80006a:	e8 5d 03 00 00       	call   8003cc <_panic>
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
  800099:	e8 2a 12 00 00       	call   8012c8 <ltostr>
  80009e:	83 c4 10             	add    $0x10,%esp
			strcconcat(initname, index, name);
  8000a1:	83 ec 04             	sub    $0x4,%esp
  8000a4:	8d 45 dc             	lea    -0x24(%ebp),%eax
  8000a7:	50                   	push   %eax
  8000a8:	8d 45 d2             	lea    -0x2e(%ebp),%eax
  8000ab:	50                   	push   %eax
  8000ac:	8d 45 e6             	lea    -0x1a(%ebp),%eax
  8000af:	50                   	push   %eax
  8000b0:	e8 ec 12 00 00       	call   8013a1 <strcconcat>
  8000b5:	83 c4 10             	add    $0x10,%esp
			vars[s] = smalloc(name, PAGE_SIZE, 1);
  8000b8:	83 ec 04             	sub    $0x4,%esp
  8000bb:	6a 01                	push   $0x1
  8000bd:	68 00 10 00 00       	push   $0x1000
  8000c2:	8d 45 dc             	lea    -0x24(%ebp),%eax
  8000c5:	50                   	push   %eax
  8000c6:	e8 21 1b 00 00       	call   801bec <smalloc>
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
  800106:	68 19 2d 80 00       	push   $0x802d19
  80010b:	6a 0b                	push   $0xb
  80010d:	e8 b5 05 00 00       	call   8006c7 <cprintf_colored>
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
  800141:	68 37 2d 80 00       	push   $0x802d37
  800146:	68 45 2d 80 00       	push   $0x802d45
  80014b:	6a 24                	push   $0x24
  80014d:	68 fc 2c 80 00       	push   $0x802cfc
  800152:	e8 75 02 00 00       	call   8003cc <_panic>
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
  800163:	e8 df 1f 00 00       	call   802147 <inctst>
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
  800177:	e8 c3 1e 00 00       	call   80203f <sys_getenvindex>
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
  8001dc:	0f 84 b8 01 00 00    	je     80039a <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001e2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001e8:	bb 98 2e 80 00       	mov    $0x802e98,%ebx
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
  800220:	e8 1a 20 00 00       	call   80223f <sys_utilities>
  800225:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800228:	e8 9a 1b 00 00       	call   801dc7 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80022d:	83 ec 0c             	sub    $0xc,%esp
  800230:	68 74 2d 80 00       	push   $0x802d74
  800235:	e8 60 04 00 00       	call   80069a <cprintf>
  80023a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80023d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800240:	85 c0                	test   %eax,%eax
  800242:	74 58                	je     80029c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800244:	e8 14 20 00 00       	call   80225d <sys_get_optimal_num_faults>
  800249:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800252:	bb fc 2e 80 00       	mov    $0x802efc,%ebx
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
  80027f:	e8 bb 1f 00 00       	call   80223f <sys_utilities>
  800284:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800287:	83 ec 08             	sub    $0x8,%esp
  80028a:	ff 75 dc             	pushl  -0x24(%ebp)
  80028d:	68 9c 2d 80 00       	push   $0x802d9c
  800292:	e8 03 04 00 00       	call   80069a <cprintf>
  800297:	83 c4 10             	add    $0x10,%esp
  80029a:	eb 59                	jmp    8002f5 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80029c:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a1:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8002a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ac:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002b2:	83 ec 04             	sub    $0x4,%esp
  8002b5:	52                   	push   %edx
  8002b6:	50                   	push   %eax
  8002b7:	68 c0 2d 80 00       	push   $0x802dc0
  8002bc:	e8 d9 03 00 00       	call   80069a <cprintf>
  8002c1:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002c4:	a1 20 40 80 00       	mov    0x804020,%eax
  8002c9:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8002cf:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d4:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8002da:	a1 20 40 80 00       	mov    0x804020,%eax
  8002df:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002e5:	51                   	push   %ecx
  8002e6:	52                   	push   %edx
  8002e7:	50                   	push   %eax
  8002e8:	68 e8 2d 80 00       	push   $0x802de8
  8002ed:	e8 a8 03 00 00       	call   80069a <cprintf>
  8002f2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8002f5:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fa:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800300:	83 ec 08             	sub    $0x8,%esp
  800303:	50                   	push   %eax
  800304:	68 40 2e 80 00       	push   $0x802e40
  800309:	e8 8c 03 00 00       	call   80069a <cprintf>
  80030e:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800311:	83 ec 0c             	sub    $0xc,%esp
  800314:	68 54 2e 80 00       	push   $0x802e54
  800319:	e8 7c 03 00 00       	call   80069a <cprintf>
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
  800343:	68 6b 2e 80 00       	push   $0x802e6b
  800348:	e8 4d 03 00 00       	call   80069a <cprintf>
  80034d:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800350:	ff 45 e4             	incl   -0x1c(%ebp)
  800353:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800357:	7e d1                	jle    80032a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800359:	83 ec 0c             	sub    $0xc,%esp
  80035c:	68 7a 2e 80 00       	push   $0x802e7a
  800361:	e8 34 03 00 00       	call   80069a <cprintf>
  800366:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800369:	a1 20 40 80 00       	mov    0x804020,%eax
  80036e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800374:	83 ec 08             	sub    $0x8,%esp
  800377:	50                   	push   %eax
  800378:	68 7e 2e 80 00       	push   $0x802e7e
  80037d:	e8 18 03 00 00       	call   80069a <cprintf>
  800382:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800385:	83 ec 0c             	sub    $0xc,%esp
  800388:	68 74 2d 80 00       	push   $0x802d74
  80038d:	e8 08 03 00 00       	call   80069a <cprintf>
  800392:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800395:	e8 47 1a 00 00       	call   801de1 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80039a:	e8 1f 00 00 00       	call   8003be <exit>
}
  80039f:	90                   	nop
  8003a0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003a3:	5b                   	pop    %ebx
  8003a4:	5e                   	pop    %esi
  8003a5:	5f                   	pop    %edi
  8003a6:	5d                   	pop    %ebp
  8003a7:	c3                   	ret    

008003a8 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003a8:	55                   	push   %ebp
  8003a9:	89 e5                	mov    %esp,%ebp
  8003ab:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003ae:	83 ec 0c             	sub    $0xc,%esp
  8003b1:	6a 00                	push   $0x0
  8003b3:	e8 53 1c 00 00       	call   80200b <sys_destroy_env>
  8003b8:	83 c4 10             	add    $0x10,%esp
}
  8003bb:	90                   	nop
  8003bc:	c9                   	leave  
  8003bd:	c3                   	ret    

008003be <exit>:

void
exit(void)
{
  8003be:	55                   	push   %ebp
  8003bf:	89 e5                	mov    %esp,%ebp
  8003c1:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003c4:	e8 a8 1c 00 00       	call   802071 <sys_exit_env>
}
  8003c9:	90                   	nop
  8003ca:	c9                   	leave  
  8003cb:	c3                   	ret    

008003cc <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003cc:	55                   	push   %ebp
  8003cd:	89 e5                	mov    %esp,%ebp
  8003cf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003d2:	8d 45 10             	lea    0x10(%ebp),%eax
  8003d5:	83 c0 04             	add    $0x4,%eax
  8003d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003db:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8003e0:	85 c0                	test   %eax,%eax
  8003e2:	74 16                	je     8003fa <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003e4:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8003e9:	83 ec 08             	sub    $0x8,%esp
  8003ec:	50                   	push   %eax
  8003ed:	68 60 2f 80 00       	push   $0x802f60
  8003f2:	e8 a3 02 00 00       	call   80069a <cprintf>
  8003f7:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003fa:	a1 04 40 80 00       	mov    0x804004,%eax
  8003ff:	83 ec 0c             	sub    $0xc,%esp
  800402:	ff 75 0c             	pushl  0xc(%ebp)
  800405:	ff 75 08             	pushl  0x8(%ebp)
  800408:	50                   	push   %eax
  800409:	68 68 2f 80 00       	push   $0x802f68
  80040e:	6a 74                	push   $0x74
  800410:	e8 b2 02 00 00       	call   8006c7 <cprintf_colored>
  800415:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800418:	8b 45 10             	mov    0x10(%ebp),%eax
  80041b:	83 ec 08             	sub    $0x8,%esp
  80041e:	ff 75 f4             	pushl  -0xc(%ebp)
  800421:	50                   	push   %eax
  800422:	e8 04 02 00 00       	call   80062b <vcprintf>
  800427:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80042a:	83 ec 08             	sub    $0x8,%esp
  80042d:	6a 00                	push   $0x0
  80042f:	68 90 2f 80 00       	push   $0x802f90
  800434:	e8 f2 01 00 00       	call   80062b <vcprintf>
  800439:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80043c:	e8 7d ff ff ff       	call   8003be <exit>

	// should not return here
	while (1) ;
  800441:	eb fe                	jmp    800441 <_panic+0x75>

00800443 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800443:	55                   	push   %ebp
  800444:	89 e5                	mov    %esp,%ebp
  800446:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800449:	a1 20 40 80 00       	mov    0x804020,%eax
  80044e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800454:	8b 45 0c             	mov    0xc(%ebp),%eax
  800457:	39 c2                	cmp    %eax,%edx
  800459:	74 14                	je     80046f <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80045b:	83 ec 04             	sub    $0x4,%esp
  80045e:	68 94 2f 80 00       	push   $0x802f94
  800463:	6a 26                	push   $0x26
  800465:	68 e0 2f 80 00       	push   $0x802fe0
  80046a:	e8 5d ff ff ff       	call   8003cc <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80046f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800476:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80047d:	e9 c5 00 00 00       	jmp    800547 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800482:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800485:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80048c:	8b 45 08             	mov    0x8(%ebp),%eax
  80048f:	01 d0                	add    %edx,%eax
  800491:	8b 00                	mov    (%eax),%eax
  800493:	85 c0                	test   %eax,%eax
  800495:	75 08                	jne    80049f <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800497:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80049a:	e9 a5 00 00 00       	jmp    800544 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80049f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004a6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004ad:	eb 69                	jmp    800518 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004af:	a1 20 40 80 00       	mov    0x804020,%eax
  8004b4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004ba:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004bd:	89 d0                	mov    %edx,%eax
  8004bf:	01 c0                	add    %eax,%eax
  8004c1:	01 d0                	add    %edx,%eax
  8004c3:	c1 e0 03             	shl    $0x3,%eax
  8004c6:	01 c8                	add    %ecx,%eax
  8004c8:	8a 40 04             	mov    0x4(%eax),%al
  8004cb:	84 c0                	test   %al,%al
  8004cd:	75 46                	jne    800515 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004cf:	a1 20 40 80 00       	mov    0x804020,%eax
  8004d4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004da:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004dd:	89 d0                	mov    %edx,%eax
  8004df:	01 c0                	add    %eax,%eax
  8004e1:	01 d0                	add    %edx,%eax
  8004e3:	c1 e0 03             	shl    $0x3,%eax
  8004e6:	01 c8                	add    %ecx,%eax
  8004e8:	8b 00                	mov    (%eax),%eax
  8004ea:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004ed:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004f0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004f5:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004fa:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800501:	8b 45 08             	mov    0x8(%ebp),%eax
  800504:	01 c8                	add    %ecx,%eax
  800506:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800508:	39 c2                	cmp    %eax,%edx
  80050a:	75 09                	jne    800515 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80050c:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800513:	eb 15                	jmp    80052a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800515:	ff 45 e8             	incl   -0x18(%ebp)
  800518:	a1 20 40 80 00       	mov    0x804020,%eax
  80051d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800523:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800526:	39 c2                	cmp    %eax,%edx
  800528:	77 85                	ja     8004af <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80052a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80052e:	75 14                	jne    800544 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800530:	83 ec 04             	sub    $0x4,%esp
  800533:	68 ec 2f 80 00       	push   $0x802fec
  800538:	6a 3a                	push   $0x3a
  80053a:	68 e0 2f 80 00       	push   $0x802fe0
  80053f:	e8 88 fe ff ff       	call   8003cc <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800544:	ff 45 f0             	incl   -0x10(%ebp)
  800547:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80054a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80054d:	0f 8c 2f ff ff ff    	jl     800482 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800553:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80055a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800561:	eb 26                	jmp    800589 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800563:	a1 20 40 80 00       	mov    0x804020,%eax
  800568:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80056e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800571:	89 d0                	mov    %edx,%eax
  800573:	01 c0                	add    %eax,%eax
  800575:	01 d0                	add    %edx,%eax
  800577:	c1 e0 03             	shl    $0x3,%eax
  80057a:	01 c8                	add    %ecx,%eax
  80057c:	8a 40 04             	mov    0x4(%eax),%al
  80057f:	3c 01                	cmp    $0x1,%al
  800581:	75 03                	jne    800586 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800583:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800586:	ff 45 e0             	incl   -0x20(%ebp)
  800589:	a1 20 40 80 00       	mov    0x804020,%eax
  80058e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800594:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800597:	39 c2                	cmp    %eax,%edx
  800599:	77 c8                	ja     800563 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80059b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80059e:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005a1:	74 14                	je     8005b7 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005a3:	83 ec 04             	sub    $0x4,%esp
  8005a6:	68 40 30 80 00       	push   $0x803040
  8005ab:	6a 44                	push   $0x44
  8005ad:	68 e0 2f 80 00       	push   $0x802fe0
  8005b2:	e8 15 fe ff ff       	call   8003cc <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005b7:	90                   	nop
  8005b8:	c9                   	leave  
  8005b9:	c3                   	ret    

008005ba <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005ba:	55                   	push   %ebp
  8005bb:	89 e5                	mov    %esp,%ebp
  8005bd:	53                   	push   %ebx
  8005be:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005c4:	8b 00                	mov    (%eax),%eax
  8005c6:	8d 48 01             	lea    0x1(%eax),%ecx
  8005c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005cc:	89 0a                	mov    %ecx,(%edx)
  8005ce:	8b 55 08             	mov    0x8(%ebp),%edx
  8005d1:	88 d1                	mov    %dl,%cl
  8005d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005d6:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005dd:	8b 00                	mov    (%eax),%eax
  8005df:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005e4:	75 30                	jne    800616 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005e6:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  8005ec:	a0 40 40 80 00       	mov    0x804040,%al
  8005f1:	0f b6 c0             	movzbl %al,%eax
  8005f4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005f7:	8b 09                	mov    (%ecx),%ecx
  8005f9:	89 cb                	mov    %ecx,%ebx
  8005fb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005fe:	83 c1 08             	add    $0x8,%ecx
  800601:	52                   	push   %edx
  800602:	50                   	push   %eax
  800603:	53                   	push   %ebx
  800604:	51                   	push   %ecx
  800605:	e8 79 17 00 00       	call   801d83 <sys_cputs>
  80060a:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80060d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800610:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800616:	8b 45 0c             	mov    0xc(%ebp),%eax
  800619:	8b 40 04             	mov    0x4(%eax),%eax
  80061c:	8d 50 01             	lea    0x1(%eax),%edx
  80061f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800622:	89 50 04             	mov    %edx,0x4(%eax)
}
  800625:	90                   	nop
  800626:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800629:	c9                   	leave  
  80062a:	c3                   	ret    

0080062b <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80062b:	55                   	push   %ebp
  80062c:	89 e5                	mov    %esp,%ebp
  80062e:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800634:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80063b:	00 00 00 
	b.cnt = 0;
  80063e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800645:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800648:	ff 75 0c             	pushl  0xc(%ebp)
  80064b:	ff 75 08             	pushl  0x8(%ebp)
  80064e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800654:	50                   	push   %eax
  800655:	68 ba 05 80 00       	push   $0x8005ba
  80065a:	e8 5a 02 00 00       	call   8008b9 <vprintfmt>
  80065f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800662:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800668:	a0 40 40 80 00       	mov    0x804040,%al
  80066d:	0f b6 c0             	movzbl %al,%eax
  800670:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800676:	52                   	push   %edx
  800677:	50                   	push   %eax
  800678:	51                   	push   %ecx
  800679:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80067f:	83 c0 08             	add    $0x8,%eax
  800682:	50                   	push   %eax
  800683:	e8 fb 16 00 00       	call   801d83 <sys_cputs>
  800688:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80068b:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800692:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800698:	c9                   	leave  
  800699:	c3                   	ret    

0080069a <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80069a:	55                   	push   %ebp
  80069b:	89 e5                	mov    %esp,%ebp
  80069d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006a0:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8006a7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b0:	83 ec 08             	sub    $0x8,%esp
  8006b3:	ff 75 f4             	pushl  -0xc(%ebp)
  8006b6:	50                   	push   %eax
  8006b7:	e8 6f ff ff ff       	call   80062b <vcprintf>
  8006bc:	83 c4 10             	add    $0x10,%esp
  8006bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006c5:	c9                   	leave  
  8006c6:	c3                   	ret    

008006c7 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006c7:	55                   	push   %ebp
  8006c8:	89 e5                	mov    %esp,%ebp
  8006ca:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006cd:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8006d7:	c1 e0 08             	shl    $0x8,%eax
  8006da:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  8006df:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006e2:	83 c0 04             	add    $0x4,%eax
  8006e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006eb:	83 ec 08             	sub    $0x8,%esp
  8006ee:	ff 75 f4             	pushl  -0xc(%ebp)
  8006f1:	50                   	push   %eax
  8006f2:	e8 34 ff ff ff       	call   80062b <vcprintf>
  8006f7:	83 c4 10             	add    $0x10,%esp
  8006fa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006fd:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800704:	07 00 00 

	return cnt;
  800707:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80070a:	c9                   	leave  
  80070b:	c3                   	ret    

0080070c <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80070c:	55                   	push   %ebp
  80070d:	89 e5                	mov    %esp,%ebp
  80070f:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800712:	e8 b0 16 00 00       	call   801dc7 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800717:	8d 45 0c             	lea    0xc(%ebp),%eax
  80071a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80071d:	8b 45 08             	mov    0x8(%ebp),%eax
  800720:	83 ec 08             	sub    $0x8,%esp
  800723:	ff 75 f4             	pushl  -0xc(%ebp)
  800726:	50                   	push   %eax
  800727:	e8 ff fe ff ff       	call   80062b <vcprintf>
  80072c:	83 c4 10             	add    $0x10,%esp
  80072f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800732:	e8 aa 16 00 00       	call   801de1 <sys_unlock_cons>
	return cnt;
  800737:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80073a:	c9                   	leave  
  80073b:	c3                   	ret    

0080073c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80073c:	55                   	push   %ebp
  80073d:	89 e5                	mov    %esp,%ebp
  80073f:	53                   	push   %ebx
  800740:	83 ec 14             	sub    $0x14,%esp
  800743:	8b 45 10             	mov    0x10(%ebp),%eax
  800746:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800749:	8b 45 14             	mov    0x14(%ebp),%eax
  80074c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80074f:	8b 45 18             	mov    0x18(%ebp),%eax
  800752:	ba 00 00 00 00       	mov    $0x0,%edx
  800757:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80075a:	77 55                	ja     8007b1 <printnum+0x75>
  80075c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80075f:	72 05                	jb     800766 <printnum+0x2a>
  800761:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800764:	77 4b                	ja     8007b1 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800766:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800769:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80076c:	8b 45 18             	mov    0x18(%ebp),%eax
  80076f:	ba 00 00 00 00       	mov    $0x0,%edx
  800774:	52                   	push   %edx
  800775:	50                   	push   %eax
  800776:	ff 75 f4             	pushl  -0xc(%ebp)
  800779:	ff 75 f0             	pushl  -0x10(%ebp)
  80077c:	e8 f7 22 00 00       	call   802a78 <__udivdi3>
  800781:	83 c4 10             	add    $0x10,%esp
  800784:	83 ec 04             	sub    $0x4,%esp
  800787:	ff 75 20             	pushl  0x20(%ebp)
  80078a:	53                   	push   %ebx
  80078b:	ff 75 18             	pushl  0x18(%ebp)
  80078e:	52                   	push   %edx
  80078f:	50                   	push   %eax
  800790:	ff 75 0c             	pushl  0xc(%ebp)
  800793:	ff 75 08             	pushl  0x8(%ebp)
  800796:	e8 a1 ff ff ff       	call   80073c <printnum>
  80079b:	83 c4 20             	add    $0x20,%esp
  80079e:	eb 1a                	jmp    8007ba <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007a0:	83 ec 08             	sub    $0x8,%esp
  8007a3:	ff 75 0c             	pushl  0xc(%ebp)
  8007a6:	ff 75 20             	pushl  0x20(%ebp)
  8007a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ac:	ff d0                	call   *%eax
  8007ae:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007b1:	ff 4d 1c             	decl   0x1c(%ebp)
  8007b4:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007b8:	7f e6                	jg     8007a0 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007ba:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007bd:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007c5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007c8:	53                   	push   %ebx
  8007c9:	51                   	push   %ecx
  8007ca:	52                   	push   %edx
  8007cb:	50                   	push   %eax
  8007cc:	e8 b7 23 00 00       	call   802b88 <__umoddi3>
  8007d1:	83 c4 10             	add    $0x10,%esp
  8007d4:	05 b4 32 80 00       	add    $0x8032b4,%eax
  8007d9:	8a 00                	mov    (%eax),%al
  8007db:	0f be c0             	movsbl %al,%eax
  8007de:	83 ec 08             	sub    $0x8,%esp
  8007e1:	ff 75 0c             	pushl  0xc(%ebp)
  8007e4:	50                   	push   %eax
  8007e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e8:	ff d0                	call   *%eax
  8007ea:	83 c4 10             	add    $0x10,%esp
}
  8007ed:	90                   	nop
  8007ee:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007f1:	c9                   	leave  
  8007f2:	c3                   	ret    

008007f3 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007f3:	55                   	push   %ebp
  8007f4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007f6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007fa:	7e 1c                	jle    800818 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ff:	8b 00                	mov    (%eax),%eax
  800801:	8d 50 08             	lea    0x8(%eax),%edx
  800804:	8b 45 08             	mov    0x8(%ebp),%eax
  800807:	89 10                	mov    %edx,(%eax)
  800809:	8b 45 08             	mov    0x8(%ebp),%eax
  80080c:	8b 00                	mov    (%eax),%eax
  80080e:	83 e8 08             	sub    $0x8,%eax
  800811:	8b 50 04             	mov    0x4(%eax),%edx
  800814:	8b 00                	mov    (%eax),%eax
  800816:	eb 40                	jmp    800858 <getuint+0x65>
	else if (lflag)
  800818:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80081c:	74 1e                	je     80083c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80081e:	8b 45 08             	mov    0x8(%ebp),%eax
  800821:	8b 00                	mov    (%eax),%eax
  800823:	8d 50 04             	lea    0x4(%eax),%edx
  800826:	8b 45 08             	mov    0x8(%ebp),%eax
  800829:	89 10                	mov    %edx,(%eax)
  80082b:	8b 45 08             	mov    0x8(%ebp),%eax
  80082e:	8b 00                	mov    (%eax),%eax
  800830:	83 e8 04             	sub    $0x4,%eax
  800833:	8b 00                	mov    (%eax),%eax
  800835:	ba 00 00 00 00       	mov    $0x0,%edx
  80083a:	eb 1c                	jmp    800858 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80083c:	8b 45 08             	mov    0x8(%ebp),%eax
  80083f:	8b 00                	mov    (%eax),%eax
  800841:	8d 50 04             	lea    0x4(%eax),%edx
  800844:	8b 45 08             	mov    0x8(%ebp),%eax
  800847:	89 10                	mov    %edx,(%eax)
  800849:	8b 45 08             	mov    0x8(%ebp),%eax
  80084c:	8b 00                	mov    (%eax),%eax
  80084e:	83 e8 04             	sub    $0x4,%eax
  800851:	8b 00                	mov    (%eax),%eax
  800853:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800858:	5d                   	pop    %ebp
  800859:	c3                   	ret    

0080085a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80085a:	55                   	push   %ebp
  80085b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80085d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800861:	7e 1c                	jle    80087f <getint+0x25>
		return va_arg(*ap, long long);
  800863:	8b 45 08             	mov    0x8(%ebp),%eax
  800866:	8b 00                	mov    (%eax),%eax
  800868:	8d 50 08             	lea    0x8(%eax),%edx
  80086b:	8b 45 08             	mov    0x8(%ebp),%eax
  80086e:	89 10                	mov    %edx,(%eax)
  800870:	8b 45 08             	mov    0x8(%ebp),%eax
  800873:	8b 00                	mov    (%eax),%eax
  800875:	83 e8 08             	sub    $0x8,%eax
  800878:	8b 50 04             	mov    0x4(%eax),%edx
  80087b:	8b 00                	mov    (%eax),%eax
  80087d:	eb 38                	jmp    8008b7 <getint+0x5d>
	else if (lflag)
  80087f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800883:	74 1a                	je     80089f <getint+0x45>
		return va_arg(*ap, long);
  800885:	8b 45 08             	mov    0x8(%ebp),%eax
  800888:	8b 00                	mov    (%eax),%eax
  80088a:	8d 50 04             	lea    0x4(%eax),%edx
  80088d:	8b 45 08             	mov    0x8(%ebp),%eax
  800890:	89 10                	mov    %edx,(%eax)
  800892:	8b 45 08             	mov    0x8(%ebp),%eax
  800895:	8b 00                	mov    (%eax),%eax
  800897:	83 e8 04             	sub    $0x4,%eax
  80089a:	8b 00                	mov    (%eax),%eax
  80089c:	99                   	cltd   
  80089d:	eb 18                	jmp    8008b7 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80089f:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a2:	8b 00                	mov    (%eax),%eax
  8008a4:	8d 50 04             	lea    0x4(%eax),%edx
  8008a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008aa:	89 10                	mov    %edx,(%eax)
  8008ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8008af:	8b 00                	mov    (%eax),%eax
  8008b1:	83 e8 04             	sub    $0x4,%eax
  8008b4:	8b 00                	mov    (%eax),%eax
  8008b6:	99                   	cltd   
}
  8008b7:	5d                   	pop    %ebp
  8008b8:	c3                   	ret    

008008b9 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008b9:	55                   	push   %ebp
  8008ba:	89 e5                	mov    %esp,%ebp
  8008bc:	56                   	push   %esi
  8008bd:	53                   	push   %ebx
  8008be:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008c1:	eb 17                	jmp    8008da <vprintfmt+0x21>
			if (ch == '\0')
  8008c3:	85 db                	test   %ebx,%ebx
  8008c5:	0f 84 c1 03 00 00    	je     800c8c <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008cb:	83 ec 08             	sub    $0x8,%esp
  8008ce:	ff 75 0c             	pushl  0xc(%ebp)
  8008d1:	53                   	push   %ebx
  8008d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d5:	ff d0                	call   *%eax
  8008d7:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008da:	8b 45 10             	mov    0x10(%ebp),%eax
  8008dd:	8d 50 01             	lea    0x1(%eax),%edx
  8008e0:	89 55 10             	mov    %edx,0x10(%ebp)
  8008e3:	8a 00                	mov    (%eax),%al
  8008e5:	0f b6 d8             	movzbl %al,%ebx
  8008e8:	83 fb 25             	cmp    $0x25,%ebx
  8008eb:	75 d6                	jne    8008c3 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008ed:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008f1:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008f8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008ff:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800906:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80090d:	8b 45 10             	mov    0x10(%ebp),%eax
  800910:	8d 50 01             	lea    0x1(%eax),%edx
  800913:	89 55 10             	mov    %edx,0x10(%ebp)
  800916:	8a 00                	mov    (%eax),%al
  800918:	0f b6 d8             	movzbl %al,%ebx
  80091b:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80091e:	83 f8 5b             	cmp    $0x5b,%eax
  800921:	0f 87 3d 03 00 00    	ja     800c64 <vprintfmt+0x3ab>
  800927:	8b 04 85 d8 32 80 00 	mov    0x8032d8(,%eax,4),%eax
  80092e:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800930:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800934:	eb d7                	jmp    80090d <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800936:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80093a:	eb d1                	jmp    80090d <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80093c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800943:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800946:	89 d0                	mov    %edx,%eax
  800948:	c1 e0 02             	shl    $0x2,%eax
  80094b:	01 d0                	add    %edx,%eax
  80094d:	01 c0                	add    %eax,%eax
  80094f:	01 d8                	add    %ebx,%eax
  800951:	83 e8 30             	sub    $0x30,%eax
  800954:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800957:	8b 45 10             	mov    0x10(%ebp),%eax
  80095a:	8a 00                	mov    (%eax),%al
  80095c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80095f:	83 fb 2f             	cmp    $0x2f,%ebx
  800962:	7e 3e                	jle    8009a2 <vprintfmt+0xe9>
  800964:	83 fb 39             	cmp    $0x39,%ebx
  800967:	7f 39                	jg     8009a2 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800969:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80096c:	eb d5                	jmp    800943 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80096e:	8b 45 14             	mov    0x14(%ebp),%eax
  800971:	83 c0 04             	add    $0x4,%eax
  800974:	89 45 14             	mov    %eax,0x14(%ebp)
  800977:	8b 45 14             	mov    0x14(%ebp),%eax
  80097a:	83 e8 04             	sub    $0x4,%eax
  80097d:	8b 00                	mov    (%eax),%eax
  80097f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800982:	eb 1f                	jmp    8009a3 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800984:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800988:	79 83                	jns    80090d <vprintfmt+0x54>
				width = 0;
  80098a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800991:	e9 77 ff ff ff       	jmp    80090d <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800996:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80099d:	e9 6b ff ff ff       	jmp    80090d <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009a2:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009a3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009a7:	0f 89 60 ff ff ff    	jns    80090d <vprintfmt+0x54>
				width = precision, precision = -1;
  8009ad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009b0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009b3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009ba:	e9 4e ff ff ff       	jmp    80090d <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009bf:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009c2:	e9 46 ff ff ff       	jmp    80090d <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009c7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ca:	83 c0 04             	add    $0x4,%eax
  8009cd:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d3:	83 e8 04             	sub    $0x4,%eax
  8009d6:	8b 00                	mov    (%eax),%eax
  8009d8:	83 ec 08             	sub    $0x8,%esp
  8009db:	ff 75 0c             	pushl  0xc(%ebp)
  8009de:	50                   	push   %eax
  8009df:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e2:	ff d0                	call   *%eax
  8009e4:	83 c4 10             	add    $0x10,%esp
			break;
  8009e7:	e9 9b 02 00 00       	jmp    800c87 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ef:	83 c0 04             	add    $0x4,%eax
  8009f2:	89 45 14             	mov    %eax,0x14(%ebp)
  8009f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8009f8:	83 e8 04             	sub    $0x4,%eax
  8009fb:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009fd:	85 db                	test   %ebx,%ebx
  8009ff:	79 02                	jns    800a03 <vprintfmt+0x14a>
				err = -err;
  800a01:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a03:	83 fb 64             	cmp    $0x64,%ebx
  800a06:	7f 0b                	jg     800a13 <vprintfmt+0x15a>
  800a08:	8b 34 9d 20 31 80 00 	mov    0x803120(,%ebx,4),%esi
  800a0f:	85 f6                	test   %esi,%esi
  800a11:	75 19                	jne    800a2c <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a13:	53                   	push   %ebx
  800a14:	68 c5 32 80 00       	push   $0x8032c5
  800a19:	ff 75 0c             	pushl  0xc(%ebp)
  800a1c:	ff 75 08             	pushl  0x8(%ebp)
  800a1f:	e8 70 02 00 00       	call   800c94 <printfmt>
  800a24:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a27:	e9 5b 02 00 00       	jmp    800c87 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a2c:	56                   	push   %esi
  800a2d:	68 ce 32 80 00       	push   $0x8032ce
  800a32:	ff 75 0c             	pushl  0xc(%ebp)
  800a35:	ff 75 08             	pushl  0x8(%ebp)
  800a38:	e8 57 02 00 00       	call   800c94 <printfmt>
  800a3d:	83 c4 10             	add    $0x10,%esp
			break;
  800a40:	e9 42 02 00 00       	jmp    800c87 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a45:	8b 45 14             	mov    0x14(%ebp),%eax
  800a48:	83 c0 04             	add    $0x4,%eax
  800a4b:	89 45 14             	mov    %eax,0x14(%ebp)
  800a4e:	8b 45 14             	mov    0x14(%ebp),%eax
  800a51:	83 e8 04             	sub    $0x4,%eax
  800a54:	8b 30                	mov    (%eax),%esi
  800a56:	85 f6                	test   %esi,%esi
  800a58:	75 05                	jne    800a5f <vprintfmt+0x1a6>
				p = "(null)";
  800a5a:	be d1 32 80 00       	mov    $0x8032d1,%esi
			if (width > 0 && padc != '-')
  800a5f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a63:	7e 6d                	jle    800ad2 <vprintfmt+0x219>
  800a65:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a69:	74 67                	je     800ad2 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a6b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a6e:	83 ec 08             	sub    $0x8,%esp
  800a71:	50                   	push   %eax
  800a72:	56                   	push   %esi
  800a73:	e8 1e 03 00 00       	call   800d96 <strnlen>
  800a78:	83 c4 10             	add    $0x10,%esp
  800a7b:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a7e:	eb 16                	jmp    800a96 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a80:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a84:	83 ec 08             	sub    $0x8,%esp
  800a87:	ff 75 0c             	pushl  0xc(%ebp)
  800a8a:	50                   	push   %eax
  800a8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8e:	ff d0                	call   *%eax
  800a90:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a93:	ff 4d e4             	decl   -0x1c(%ebp)
  800a96:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a9a:	7f e4                	jg     800a80 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a9c:	eb 34                	jmp    800ad2 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a9e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800aa2:	74 1c                	je     800ac0 <vprintfmt+0x207>
  800aa4:	83 fb 1f             	cmp    $0x1f,%ebx
  800aa7:	7e 05                	jle    800aae <vprintfmt+0x1f5>
  800aa9:	83 fb 7e             	cmp    $0x7e,%ebx
  800aac:	7e 12                	jle    800ac0 <vprintfmt+0x207>
					putch('?', putdat);
  800aae:	83 ec 08             	sub    $0x8,%esp
  800ab1:	ff 75 0c             	pushl  0xc(%ebp)
  800ab4:	6a 3f                	push   $0x3f
  800ab6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab9:	ff d0                	call   *%eax
  800abb:	83 c4 10             	add    $0x10,%esp
  800abe:	eb 0f                	jmp    800acf <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ac0:	83 ec 08             	sub    $0x8,%esp
  800ac3:	ff 75 0c             	pushl  0xc(%ebp)
  800ac6:	53                   	push   %ebx
  800ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aca:	ff d0                	call   *%eax
  800acc:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800acf:	ff 4d e4             	decl   -0x1c(%ebp)
  800ad2:	89 f0                	mov    %esi,%eax
  800ad4:	8d 70 01             	lea    0x1(%eax),%esi
  800ad7:	8a 00                	mov    (%eax),%al
  800ad9:	0f be d8             	movsbl %al,%ebx
  800adc:	85 db                	test   %ebx,%ebx
  800ade:	74 24                	je     800b04 <vprintfmt+0x24b>
  800ae0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ae4:	78 b8                	js     800a9e <vprintfmt+0x1e5>
  800ae6:	ff 4d e0             	decl   -0x20(%ebp)
  800ae9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800aed:	79 af                	jns    800a9e <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800aef:	eb 13                	jmp    800b04 <vprintfmt+0x24b>
				putch(' ', putdat);
  800af1:	83 ec 08             	sub    $0x8,%esp
  800af4:	ff 75 0c             	pushl  0xc(%ebp)
  800af7:	6a 20                	push   $0x20
  800af9:	8b 45 08             	mov    0x8(%ebp),%eax
  800afc:	ff d0                	call   *%eax
  800afe:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b01:	ff 4d e4             	decl   -0x1c(%ebp)
  800b04:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b08:	7f e7                	jg     800af1 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b0a:	e9 78 01 00 00       	jmp    800c87 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b0f:	83 ec 08             	sub    $0x8,%esp
  800b12:	ff 75 e8             	pushl  -0x18(%ebp)
  800b15:	8d 45 14             	lea    0x14(%ebp),%eax
  800b18:	50                   	push   %eax
  800b19:	e8 3c fd ff ff       	call   80085a <getint>
  800b1e:	83 c4 10             	add    $0x10,%esp
  800b21:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b24:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b27:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b2a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b2d:	85 d2                	test   %edx,%edx
  800b2f:	79 23                	jns    800b54 <vprintfmt+0x29b>
				putch('-', putdat);
  800b31:	83 ec 08             	sub    $0x8,%esp
  800b34:	ff 75 0c             	pushl  0xc(%ebp)
  800b37:	6a 2d                	push   $0x2d
  800b39:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3c:	ff d0                	call   *%eax
  800b3e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b41:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b44:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b47:	f7 d8                	neg    %eax
  800b49:	83 d2 00             	adc    $0x0,%edx
  800b4c:	f7 da                	neg    %edx
  800b4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b51:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b54:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b5b:	e9 bc 00 00 00       	jmp    800c1c <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b60:	83 ec 08             	sub    $0x8,%esp
  800b63:	ff 75 e8             	pushl  -0x18(%ebp)
  800b66:	8d 45 14             	lea    0x14(%ebp),%eax
  800b69:	50                   	push   %eax
  800b6a:	e8 84 fc ff ff       	call   8007f3 <getuint>
  800b6f:	83 c4 10             	add    $0x10,%esp
  800b72:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b75:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b78:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b7f:	e9 98 00 00 00       	jmp    800c1c <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b84:	83 ec 08             	sub    $0x8,%esp
  800b87:	ff 75 0c             	pushl  0xc(%ebp)
  800b8a:	6a 58                	push   $0x58
  800b8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8f:	ff d0                	call   *%eax
  800b91:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b94:	83 ec 08             	sub    $0x8,%esp
  800b97:	ff 75 0c             	pushl  0xc(%ebp)
  800b9a:	6a 58                	push   $0x58
  800b9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9f:	ff d0                	call   *%eax
  800ba1:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ba4:	83 ec 08             	sub    $0x8,%esp
  800ba7:	ff 75 0c             	pushl  0xc(%ebp)
  800baa:	6a 58                	push   $0x58
  800bac:	8b 45 08             	mov    0x8(%ebp),%eax
  800baf:	ff d0                	call   *%eax
  800bb1:	83 c4 10             	add    $0x10,%esp
			break;
  800bb4:	e9 ce 00 00 00       	jmp    800c87 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bb9:	83 ec 08             	sub    $0x8,%esp
  800bbc:	ff 75 0c             	pushl  0xc(%ebp)
  800bbf:	6a 30                	push   $0x30
  800bc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc4:	ff d0                	call   *%eax
  800bc6:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800bc9:	83 ec 08             	sub    $0x8,%esp
  800bcc:	ff 75 0c             	pushl  0xc(%ebp)
  800bcf:	6a 78                	push   $0x78
  800bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd4:	ff d0                	call   *%eax
  800bd6:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bd9:	8b 45 14             	mov    0x14(%ebp),%eax
  800bdc:	83 c0 04             	add    $0x4,%eax
  800bdf:	89 45 14             	mov    %eax,0x14(%ebp)
  800be2:	8b 45 14             	mov    0x14(%ebp),%eax
  800be5:	83 e8 04             	sub    $0x4,%eax
  800be8:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bea:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bed:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bf4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bfb:	eb 1f                	jmp    800c1c <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bfd:	83 ec 08             	sub    $0x8,%esp
  800c00:	ff 75 e8             	pushl  -0x18(%ebp)
  800c03:	8d 45 14             	lea    0x14(%ebp),%eax
  800c06:	50                   	push   %eax
  800c07:	e8 e7 fb ff ff       	call   8007f3 <getuint>
  800c0c:	83 c4 10             	add    $0x10,%esp
  800c0f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c12:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c15:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c1c:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c20:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c23:	83 ec 04             	sub    $0x4,%esp
  800c26:	52                   	push   %edx
  800c27:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c2a:	50                   	push   %eax
  800c2b:	ff 75 f4             	pushl  -0xc(%ebp)
  800c2e:	ff 75 f0             	pushl  -0x10(%ebp)
  800c31:	ff 75 0c             	pushl  0xc(%ebp)
  800c34:	ff 75 08             	pushl  0x8(%ebp)
  800c37:	e8 00 fb ff ff       	call   80073c <printnum>
  800c3c:	83 c4 20             	add    $0x20,%esp
			break;
  800c3f:	eb 46                	jmp    800c87 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c41:	83 ec 08             	sub    $0x8,%esp
  800c44:	ff 75 0c             	pushl  0xc(%ebp)
  800c47:	53                   	push   %ebx
  800c48:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4b:	ff d0                	call   *%eax
  800c4d:	83 c4 10             	add    $0x10,%esp
			break;
  800c50:	eb 35                	jmp    800c87 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c52:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800c59:	eb 2c                	jmp    800c87 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c5b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800c62:	eb 23                	jmp    800c87 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c64:	83 ec 08             	sub    $0x8,%esp
  800c67:	ff 75 0c             	pushl  0xc(%ebp)
  800c6a:	6a 25                	push   $0x25
  800c6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6f:	ff d0                	call   *%eax
  800c71:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c74:	ff 4d 10             	decl   0x10(%ebp)
  800c77:	eb 03                	jmp    800c7c <vprintfmt+0x3c3>
  800c79:	ff 4d 10             	decl   0x10(%ebp)
  800c7c:	8b 45 10             	mov    0x10(%ebp),%eax
  800c7f:	48                   	dec    %eax
  800c80:	8a 00                	mov    (%eax),%al
  800c82:	3c 25                	cmp    $0x25,%al
  800c84:	75 f3                	jne    800c79 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c86:	90                   	nop
		}
	}
  800c87:	e9 35 fc ff ff       	jmp    8008c1 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c8c:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c8d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c90:	5b                   	pop    %ebx
  800c91:	5e                   	pop    %esi
  800c92:	5d                   	pop    %ebp
  800c93:	c3                   	ret    

00800c94 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c94:	55                   	push   %ebp
  800c95:	89 e5                	mov    %esp,%ebp
  800c97:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c9a:	8d 45 10             	lea    0x10(%ebp),%eax
  800c9d:	83 c0 04             	add    $0x4,%eax
  800ca0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800ca3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ca6:	ff 75 f4             	pushl  -0xc(%ebp)
  800ca9:	50                   	push   %eax
  800caa:	ff 75 0c             	pushl  0xc(%ebp)
  800cad:	ff 75 08             	pushl  0x8(%ebp)
  800cb0:	e8 04 fc ff ff       	call   8008b9 <vprintfmt>
  800cb5:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cb8:	90                   	nop
  800cb9:	c9                   	leave  
  800cba:	c3                   	ret    

00800cbb <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cbb:	55                   	push   %ebp
  800cbc:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cbe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc1:	8b 40 08             	mov    0x8(%eax),%eax
  800cc4:	8d 50 01             	lea    0x1(%eax),%edx
  800cc7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cca:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ccd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd0:	8b 10                	mov    (%eax),%edx
  800cd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd5:	8b 40 04             	mov    0x4(%eax),%eax
  800cd8:	39 c2                	cmp    %eax,%edx
  800cda:	73 12                	jae    800cee <sprintputch+0x33>
		*b->buf++ = ch;
  800cdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdf:	8b 00                	mov    (%eax),%eax
  800ce1:	8d 48 01             	lea    0x1(%eax),%ecx
  800ce4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ce7:	89 0a                	mov    %ecx,(%edx)
  800ce9:	8b 55 08             	mov    0x8(%ebp),%edx
  800cec:	88 10                	mov    %dl,(%eax)
}
  800cee:	90                   	nop
  800cef:	5d                   	pop    %ebp
  800cf0:	c3                   	ret    

00800cf1 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cf1:	55                   	push   %ebp
  800cf2:	89 e5                	mov    %esp,%ebp
  800cf4:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cf7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfa:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800cfd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d00:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d03:	8b 45 08             	mov    0x8(%ebp),%eax
  800d06:	01 d0                	add    %edx,%eax
  800d08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d12:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d16:	74 06                	je     800d1e <vsnprintf+0x2d>
  800d18:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d1c:	7f 07                	jg     800d25 <vsnprintf+0x34>
		return -E_INVAL;
  800d1e:	b8 03 00 00 00       	mov    $0x3,%eax
  800d23:	eb 20                	jmp    800d45 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d25:	ff 75 14             	pushl  0x14(%ebp)
  800d28:	ff 75 10             	pushl  0x10(%ebp)
  800d2b:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d2e:	50                   	push   %eax
  800d2f:	68 bb 0c 80 00       	push   $0x800cbb
  800d34:	e8 80 fb ff ff       	call   8008b9 <vprintfmt>
  800d39:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d3f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d42:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d45:	c9                   	leave  
  800d46:	c3                   	ret    

00800d47 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d47:	55                   	push   %ebp
  800d48:	89 e5                	mov    %esp,%ebp
  800d4a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d4d:	8d 45 10             	lea    0x10(%ebp),%eax
  800d50:	83 c0 04             	add    $0x4,%eax
  800d53:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d56:	8b 45 10             	mov    0x10(%ebp),%eax
  800d59:	ff 75 f4             	pushl  -0xc(%ebp)
  800d5c:	50                   	push   %eax
  800d5d:	ff 75 0c             	pushl  0xc(%ebp)
  800d60:	ff 75 08             	pushl  0x8(%ebp)
  800d63:	e8 89 ff ff ff       	call   800cf1 <vsnprintf>
  800d68:	83 c4 10             	add    $0x10,%esp
  800d6b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d71:	c9                   	leave  
  800d72:	c3                   	ret    

00800d73 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d73:	55                   	push   %ebp
  800d74:	89 e5                	mov    %esp,%ebp
  800d76:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d79:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d80:	eb 06                	jmp    800d88 <strlen+0x15>
		n++;
  800d82:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d85:	ff 45 08             	incl   0x8(%ebp)
  800d88:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8b:	8a 00                	mov    (%eax),%al
  800d8d:	84 c0                	test   %al,%al
  800d8f:	75 f1                	jne    800d82 <strlen+0xf>
		n++;
	return n;
  800d91:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d94:	c9                   	leave  
  800d95:	c3                   	ret    

00800d96 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d96:	55                   	push   %ebp
  800d97:	89 e5                	mov    %esp,%ebp
  800d99:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d9c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800da3:	eb 09                	jmp    800dae <strnlen+0x18>
		n++;
  800da5:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800da8:	ff 45 08             	incl   0x8(%ebp)
  800dab:	ff 4d 0c             	decl   0xc(%ebp)
  800dae:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800db2:	74 09                	je     800dbd <strnlen+0x27>
  800db4:	8b 45 08             	mov    0x8(%ebp),%eax
  800db7:	8a 00                	mov    (%eax),%al
  800db9:	84 c0                	test   %al,%al
  800dbb:	75 e8                	jne    800da5 <strnlen+0xf>
		n++;
	return n;
  800dbd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dc0:	c9                   	leave  
  800dc1:	c3                   	ret    

00800dc2 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800dc2:	55                   	push   %ebp
  800dc3:	89 e5                	mov    %esp,%ebp
  800dc5:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800dc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800dce:	90                   	nop
  800dcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd2:	8d 50 01             	lea    0x1(%eax),%edx
  800dd5:	89 55 08             	mov    %edx,0x8(%ebp)
  800dd8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ddb:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dde:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800de1:	8a 12                	mov    (%edx),%dl
  800de3:	88 10                	mov    %dl,(%eax)
  800de5:	8a 00                	mov    (%eax),%al
  800de7:	84 c0                	test   %al,%al
  800de9:	75 e4                	jne    800dcf <strcpy+0xd>
		/* do nothing */;
	return ret;
  800deb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dee:	c9                   	leave  
  800def:	c3                   	ret    

00800df0 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800df0:	55                   	push   %ebp
  800df1:	89 e5                	mov    %esp,%ebp
  800df3:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800df6:	8b 45 08             	mov    0x8(%ebp),%eax
  800df9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dfc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e03:	eb 1f                	jmp    800e24 <strncpy+0x34>
		*dst++ = *src;
  800e05:	8b 45 08             	mov    0x8(%ebp),%eax
  800e08:	8d 50 01             	lea    0x1(%eax),%edx
  800e0b:	89 55 08             	mov    %edx,0x8(%ebp)
  800e0e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e11:	8a 12                	mov    (%edx),%dl
  800e13:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e18:	8a 00                	mov    (%eax),%al
  800e1a:	84 c0                	test   %al,%al
  800e1c:	74 03                	je     800e21 <strncpy+0x31>
			src++;
  800e1e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e21:	ff 45 fc             	incl   -0x4(%ebp)
  800e24:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e27:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e2a:	72 d9                	jb     800e05 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e2c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e2f:	c9                   	leave  
  800e30:	c3                   	ret    

00800e31 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e31:	55                   	push   %ebp
  800e32:	89 e5                	mov    %esp,%ebp
  800e34:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e37:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e3d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e41:	74 30                	je     800e73 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e43:	eb 16                	jmp    800e5b <strlcpy+0x2a>
			*dst++ = *src++;
  800e45:	8b 45 08             	mov    0x8(%ebp),%eax
  800e48:	8d 50 01             	lea    0x1(%eax),%edx
  800e4b:	89 55 08             	mov    %edx,0x8(%ebp)
  800e4e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e51:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e54:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e57:	8a 12                	mov    (%edx),%dl
  800e59:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e5b:	ff 4d 10             	decl   0x10(%ebp)
  800e5e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e62:	74 09                	je     800e6d <strlcpy+0x3c>
  800e64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e67:	8a 00                	mov    (%eax),%al
  800e69:	84 c0                	test   %al,%al
  800e6b:	75 d8                	jne    800e45 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e70:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e73:	8b 55 08             	mov    0x8(%ebp),%edx
  800e76:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e79:	29 c2                	sub    %eax,%edx
  800e7b:	89 d0                	mov    %edx,%eax
}
  800e7d:	c9                   	leave  
  800e7e:	c3                   	ret    

00800e7f <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e7f:	55                   	push   %ebp
  800e80:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e82:	eb 06                	jmp    800e8a <strcmp+0xb>
		p++, q++;
  800e84:	ff 45 08             	incl   0x8(%ebp)
  800e87:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	8a 00                	mov    (%eax),%al
  800e8f:	84 c0                	test   %al,%al
  800e91:	74 0e                	je     800ea1 <strcmp+0x22>
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
  800e96:	8a 10                	mov    (%eax),%dl
  800e98:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9b:	8a 00                	mov    (%eax),%al
  800e9d:	38 c2                	cmp    %al,%dl
  800e9f:	74 e3                	je     800e84 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea4:	8a 00                	mov    (%eax),%al
  800ea6:	0f b6 d0             	movzbl %al,%edx
  800ea9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eac:	8a 00                	mov    (%eax),%al
  800eae:	0f b6 c0             	movzbl %al,%eax
  800eb1:	29 c2                	sub    %eax,%edx
  800eb3:	89 d0                	mov    %edx,%eax
}
  800eb5:	5d                   	pop    %ebp
  800eb6:	c3                   	ret    

00800eb7 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800eb7:	55                   	push   %ebp
  800eb8:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800eba:	eb 09                	jmp    800ec5 <strncmp+0xe>
		n--, p++, q++;
  800ebc:	ff 4d 10             	decl   0x10(%ebp)
  800ebf:	ff 45 08             	incl   0x8(%ebp)
  800ec2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ec5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ec9:	74 17                	je     800ee2 <strncmp+0x2b>
  800ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ece:	8a 00                	mov    (%eax),%al
  800ed0:	84 c0                	test   %al,%al
  800ed2:	74 0e                	je     800ee2 <strncmp+0x2b>
  800ed4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed7:	8a 10                	mov    (%eax),%dl
  800ed9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edc:	8a 00                	mov    (%eax),%al
  800ede:	38 c2                	cmp    %al,%dl
  800ee0:	74 da                	je     800ebc <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ee2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee6:	75 07                	jne    800eef <strncmp+0x38>
		return 0;
  800ee8:	b8 00 00 00 00       	mov    $0x0,%eax
  800eed:	eb 14                	jmp    800f03 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800eef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef2:	8a 00                	mov    (%eax),%al
  800ef4:	0f b6 d0             	movzbl %al,%edx
  800ef7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efa:	8a 00                	mov    (%eax),%al
  800efc:	0f b6 c0             	movzbl %al,%eax
  800eff:	29 c2                	sub    %eax,%edx
  800f01:	89 d0                	mov    %edx,%eax
}
  800f03:	5d                   	pop    %ebp
  800f04:	c3                   	ret    

00800f05 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f05:	55                   	push   %ebp
  800f06:	89 e5                	mov    %esp,%ebp
  800f08:	83 ec 04             	sub    $0x4,%esp
  800f0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f0e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f11:	eb 12                	jmp    800f25 <strchr+0x20>
		if (*s == c)
  800f13:	8b 45 08             	mov    0x8(%ebp),%eax
  800f16:	8a 00                	mov    (%eax),%al
  800f18:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f1b:	75 05                	jne    800f22 <strchr+0x1d>
			return (char *) s;
  800f1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f20:	eb 11                	jmp    800f33 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f22:	ff 45 08             	incl   0x8(%ebp)
  800f25:	8b 45 08             	mov    0x8(%ebp),%eax
  800f28:	8a 00                	mov    (%eax),%al
  800f2a:	84 c0                	test   %al,%al
  800f2c:	75 e5                	jne    800f13 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f2e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f33:	c9                   	leave  
  800f34:	c3                   	ret    

00800f35 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f35:	55                   	push   %ebp
  800f36:	89 e5                	mov    %esp,%ebp
  800f38:	83 ec 04             	sub    $0x4,%esp
  800f3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f41:	eb 0d                	jmp    800f50 <strfind+0x1b>
		if (*s == c)
  800f43:	8b 45 08             	mov    0x8(%ebp),%eax
  800f46:	8a 00                	mov    (%eax),%al
  800f48:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f4b:	74 0e                	je     800f5b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f4d:	ff 45 08             	incl   0x8(%ebp)
  800f50:	8b 45 08             	mov    0x8(%ebp),%eax
  800f53:	8a 00                	mov    (%eax),%al
  800f55:	84 c0                	test   %al,%al
  800f57:	75 ea                	jne    800f43 <strfind+0xe>
  800f59:	eb 01                	jmp    800f5c <strfind+0x27>
		if (*s == c)
			break;
  800f5b:	90                   	nop
	return (char *) s;
  800f5c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f5f:	c9                   	leave  
  800f60:	c3                   	ret    

00800f61 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f61:	55                   	push   %ebp
  800f62:	89 e5                	mov    %esp,%ebp
  800f64:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f67:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f6d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f71:	76 63                	jbe    800fd6 <memset+0x75>
		uint64 data_block = c;
  800f73:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f76:	99                   	cltd   
  800f77:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f7a:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f80:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f83:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f87:	c1 e0 08             	shl    $0x8,%eax
  800f8a:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f8d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f93:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f96:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f9a:	c1 e0 10             	shl    $0x10,%eax
  800f9d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fa0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fa3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa9:	89 c2                	mov    %eax,%edx
  800fab:	b8 00 00 00 00       	mov    $0x0,%eax
  800fb0:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fb3:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fb6:	eb 18                	jmp    800fd0 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fb8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fbb:	8d 41 08             	lea    0x8(%ecx),%eax
  800fbe:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc7:	89 01                	mov    %eax,(%ecx)
  800fc9:	89 51 04             	mov    %edx,0x4(%ecx)
  800fcc:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fd0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fd4:	77 e2                	ja     800fb8 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fd6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fda:	74 23                	je     800fff <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fdc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fdf:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fe2:	eb 0e                	jmp    800ff2 <memset+0x91>
			*p8++ = (uint8)c;
  800fe4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fe7:	8d 50 01             	lea    0x1(%eax),%edx
  800fea:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fed:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ff0:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800ff2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff5:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ff8:	89 55 10             	mov    %edx,0x10(%ebp)
  800ffb:	85 c0                	test   %eax,%eax
  800ffd:	75 e5                	jne    800fe4 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fff:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801002:	c9                   	leave  
  801003:	c3                   	ret    

00801004 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801004:	55                   	push   %ebp
  801005:	89 e5                	mov    %esp,%ebp
  801007:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80100a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80100d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801010:	8b 45 08             	mov    0x8(%ebp),%eax
  801013:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801016:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80101a:	76 24                	jbe    801040 <memcpy+0x3c>
		while(n >= 8){
  80101c:	eb 1c                	jmp    80103a <memcpy+0x36>
			*d64 = *s64;
  80101e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801021:	8b 50 04             	mov    0x4(%eax),%edx
  801024:	8b 00                	mov    (%eax),%eax
  801026:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801029:	89 01                	mov    %eax,(%ecx)
  80102b:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80102e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801032:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801036:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80103a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80103e:	77 de                	ja     80101e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801040:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801044:	74 31                	je     801077 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801046:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801049:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80104c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80104f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801052:	eb 16                	jmp    80106a <memcpy+0x66>
			*d8++ = *s8++;
  801054:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801057:	8d 50 01             	lea    0x1(%eax),%edx
  80105a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80105d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801060:	8d 4a 01             	lea    0x1(%edx),%ecx
  801063:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801066:	8a 12                	mov    (%edx),%dl
  801068:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80106a:	8b 45 10             	mov    0x10(%ebp),%eax
  80106d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801070:	89 55 10             	mov    %edx,0x10(%ebp)
  801073:	85 c0                	test   %eax,%eax
  801075:	75 dd                	jne    801054 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801077:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80107a:	c9                   	leave  
  80107b:	c3                   	ret    

0080107c <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80107c:	55                   	push   %ebp
  80107d:	89 e5                	mov    %esp,%ebp
  80107f:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801082:	8b 45 0c             	mov    0xc(%ebp),%eax
  801085:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801088:	8b 45 08             	mov    0x8(%ebp),%eax
  80108b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80108e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801091:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801094:	73 50                	jae    8010e6 <memmove+0x6a>
  801096:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801099:	8b 45 10             	mov    0x10(%ebp),%eax
  80109c:	01 d0                	add    %edx,%eax
  80109e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010a1:	76 43                	jbe    8010e6 <memmove+0x6a>
		s += n;
  8010a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a6:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ac:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010af:	eb 10                	jmp    8010c1 <memmove+0x45>
			*--d = *--s;
  8010b1:	ff 4d f8             	decl   -0x8(%ebp)
  8010b4:	ff 4d fc             	decl   -0x4(%ebp)
  8010b7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ba:	8a 10                	mov    (%eax),%dl
  8010bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010bf:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010c7:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ca:	85 c0                	test   %eax,%eax
  8010cc:	75 e3                	jne    8010b1 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010ce:	eb 23                	jmp    8010f3 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010d0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d3:	8d 50 01             	lea    0x1(%eax),%edx
  8010d6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010d9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010dc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010df:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010e2:	8a 12                	mov    (%edx),%dl
  8010e4:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010ec:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ef:	85 c0                	test   %eax,%eax
  8010f1:	75 dd                	jne    8010d0 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010f3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010f6:	c9                   	leave  
  8010f7:	c3                   	ret    

008010f8 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010f8:	55                   	push   %ebp
  8010f9:	89 e5                	mov    %esp,%ebp
  8010fb:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801101:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801104:	8b 45 0c             	mov    0xc(%ebp),%eax
  801107:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80110a:	eb 2a                	jmp    801136 <memcmp+0x3e>
		if (*s1 != *s2)
  80110c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80110f:	8a 10                	mov    (%eax),%dl
  801111:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801114:	8a 00                	mov    (%eax),%al
  801116:	38 c2                	cmp    %al,%dl
  801118:	74 16                	je     801130 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80111a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111d:	8a 00                	mov    (%eax),%al
  80111f:	0f b6 d0             	movzbl %al,%edx
  801122:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801125:	8a 00                	mov    (%eax),%al
  801127:	0f b6 c0             	movzbl %al,%eax
  80112a:	29 c2                	sub    %eax,%edx
  80112c:	89 d0                	mov    %edx,%eax
  80112e:	eb 18                	jmp    801148 <memcmp+0x50>
		s1++, s2++;
  801130:	ff 45 fc             	incl   -0x4(%ebp)
  801133:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801136:	8b 45 10             	mov    0x10(%ebp),%eax
  801139:	8d 50 ff             	lea    -0x1(%eax),%edx
  80113c:	89 55 10             	mov    %edx,0x10(%ebp)
  80113f:	85 c0                	test   %eax,%eax
  801141:	75 c9                	jne    80110c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801143:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801148:	c9                   	leave  
  801149:	c3                   	ret    

0080114a <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80114a:	55                   	push   %ebp
  80114b:	89 e5                	mov    %esp,%ebp
  80114d:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801150:	8b 55 08             	mov    0x8(%ebp),%edx
  801153:	8b 45 10             	mov    0x10(%ebp),%eax
  801156:	01 d0                	add    %edx,%eax
  801158:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80115b:	eb 15                	jmp    801172 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80115d:	8b 45 08             	mov    0x8(%ebp),%eax
  801160:	8a 00                	mov    (%eax),%al
  801162:	0f b6 d0             	movzbl %al,%edx
  801165:	8b 45 0c             	mov    0xc(%ebp),%eax
  801168:	0f b6 c0             	movzbl %al,%eax
  80116b:	39 c2                	cmp    %eax,%edx
  80116d:	74 0d                	je     80117c <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80116f:	ff 45 08             	incl   0x8(%ebp)
  801172:	8b 45 08             	mov    0x8(%ebp),%eax
  801175:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801178:	72 e3                	jb     80115d <memfind+0x13>
  80117a:	eb 01                	jmp    80117d <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80117c:	90                   	nop
	return (void *) s;
  80117d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801180:	c9                   	leave  
  801181:	c3                   	ret    

00801182 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801182:	55                   	push   %ebp
  801183:	89 e5                	mov    %esp,%ebp
  801185:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801188:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80118f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801196:	eb 03                	jmp    80119b <strtol+0x19>
		s++;
  801198:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
  80119e:	8a 00                	mov    (%eax),%al
  8011a0:	3c 20                	cmp    $0x20,%al
  8011a2:	74 f4                	je     801198 <strtol+0x16>
  8011a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a7:	8a 00                	mov    (%eax),%al
  8011a9:	3c 09                	cmp    $0x9,%al
  8011ab:	74 eb                	je     801198 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b0:	8a 00                	mov    (%eax),%al
  8011b2:	3c 2b                	cmp    $0x2b,%al
  8011b4:	75 05                	jne    8011bb <strtol+0x39>
		s++;
  8011b6:	ff 45 08             	incl   0x8(%ebp)
  8011b9:	eb 13                	jmp    8011ce <strtol+0x4c>
	else if (*s == '-')
  8011bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011be:	8a 00                	mov    (%eax),%al
  8011c0:	3c 2d                	cmp    $0x2d,%al
  8011c2:	75 0a                	jne    8011ce <strtol+0x4c>
		s++, neg = 1;
  8011c4:	ff 45 08             	incl   0x8(%ebp)
  8011c7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011ce:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d2:	74 06                	je     8011da <strtol+0x58>
  8011d4:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011d8:	75 20                	jne    8011fa <strtol+0x78>
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	8a 00                	mov    (%eax),%al
  8011df:	3c 30                	cmp    $0x30,%al
  8011e1:	75 17                	jne    8011fa <strtol+0x78>
  8011e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e6:	40                   	inc    %eax
  8011e7:	8a 00                	mov    (%eax),%al
  8011e9:	3c 78                	cmp    $0x78,%al
  8011eb:	75 0d                	jne    8011fa <strtol+0x78>
		s += 2, base = 16;
  8011ed:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011f1:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011f8:	eb 28                	jmp    801222 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011fa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011fe:	75 15                	jne    801215 <strtol+0x93>
  801200:	8b 45 08             	mov    0x8(%ebp),%eax
  801203:	8a 00                	mov    (%eax),%al
  801205:	3c 30                	cmp    $0x30,%al
  801207:	75 0c                	jne    801215 <strtol+0x93>
		s++, base = 8;
  801209:	ff 45 08             	incl   0x8(%ebp)
  80120c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801213:	eb 0d                	jmp    801222 <strtol+0xa0>
	else if (base == 0)
  801215:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801219:	75 07                	jne    801222 <strtol+0xa0>
		base = 10;
  80121b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801222:	8b 45 08             	mov    0x8(%ebp),%eax
  801225:	8a 00                	mov    (%eax),%al
  801227:	3c 2f                	cmp    $0x2f,%al
  801229:	7e 19                	jle    801244 <strtol+0xc2>
  80122b:	8b 45 08             	mov    0x8(%ebp),%eax
  80122e:	8a 00                	mov    (%eax),%al
  801230:	3c 39                	cmp    $0x39,%al
  801232:	7f 10                	jg     801244 <strtol+0xc2>
			dig = *s - '0';
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	8a 00                	mov    (%eax),%al
  801239:	0f be c0             	movsbl %al,%eax
  80123c:	83 e8 30             	sub    $0x30,%eax
  80123f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801242:	eb 42                	jmp    801286 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801244:	8b 45 08             	mov    0x8(%ebp),%eax
  801247:	8a 00                	mov    (%eax),%al
  801249:	3c 60                	cmp    $0x60,%al
  80124b:	7e 19                	jle    801266 <strtol+0xe4>
  80124d:	8b 45 08             	mov    0x8(%ebp),%eax
  801250:	8a 00                	mov    (%eax),%al
  801252:	3c 7a                	cmp    $0x7a,%al
  801254:	7f 10                	jg     801266 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801256:	8b 45 08             	mov    0x8(%ebp),%eax
  801259:	8a 00                	mov    (%eax),%al
  80125b:	0f be c0             	movsbl %al,%eax
  80125e:	83 e8 57             	sub    $0x57,%eax
  801261:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801264:	eb 20                	jmp    801286 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801266:	8b 45 08             	mov    0x8(%ebp),%eax
  801269:	8a 00                	mov    (%eax),%al
  80126b:	3c 40                	cmp    $0x40,%al
  80126d:	7e 39                	jle    8012a8 <strtol+0x126>
  80126f:	8b 45 08             	mov    0x8(%ebp),%eax
  801272:	8a 00                	mov    (%eax),%al
  801274:	3c 5a                	cmp    $0x5a,%al
  801276:	7f 30                	jg     8012a8 <strtol+0x126>
			dig = *s - 'A' + 10;
  801278:	8b 45 08             	mov    0x8(%ebp),%eax
  80127b:	8a 00                	mov    (%eax),%al
  80127d:	0f be c0             	movsbl %al,%eax
  801280:	83 e8 37             	sub    $0x37,%eax
  801283:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801286:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801289:	3b 45 10             	cmp    0x10(%ebp),%eax
  80128c:	7d 19                	jge    8012a7 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80128e:	ff 45 08             	incl   0x8(%ebp)
  801291:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801294:	0f af 45 10          	imul   0x10(%ebp),%eax
  801298:	89 c2                	mov    %eax,%edx
  80129a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80129d:	01 d0                	add    %edx,%eax
  80129f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012a2:	e9 7b ff ff ff       	jmp    801222 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012a7:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012a8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012ac:	74 08                	je     8012b6 <strtol+0x134>
		*endptr = (char *) s;
  8012ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b1:	8b 55 08             	mov    0x8(%ebp),%edx
  8012b4:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012b6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012ba:	74 07                	je     8012c3 <strtol+0x141>
  8012bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012bf:	f7 d8                	neg    %eax
  8012c1:	eb 03                	jmp    8012c6 <strtol+0x144>
  8012c3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012c6:	c9                   	leave  
  8012c7:	c3                   	ret    

008012c8 <ltostr>:

void
ltostr(long value, char *str)
{
  8012c8:	55                   	push   %ebp
  8012c9:	89 e5                	mov    %esp,%ebp
  8012cb:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012ce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012d5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012dc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012e0:	79 13                	jns    8012f5 <ltostr+0x2d>
	{
		neg = 1;
  8012e2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ec:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012ef:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012f2:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f8:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012fd:	99                   	cltd   
  8012fe:	f7 f9                	idiv   %ecx
  801300:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801303:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801306:	8d 50 01             	lea    0x1(%eax),%edx
  801309:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80130c:	89 c2                	mov    %eax,%edx
  80130e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801311:	01 d0                	add    %edx,%eax
  801313:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801316:	83 c2 30             	add    $0x30,%edx
  801319:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80131b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80131e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801323:	f7 e9                	imul   %ecx
  801325:	c1 fa 02             	sar    $0x2,%edx
  801328:	89 c8                	mov    %ecx,%eax
  80132a:	c1 f8 1f             	sar    $0x1f,%eax
  80132d:	29 c2                	sub    %eax,%edx
  80132f:	89 d0                	mov    %edx,%eax
  801331:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801334:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801338:	75 bb                	jne    8012f5 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80133a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801341:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801344:	48                   	dec    %eax
  801345:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801348:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80134c:	74 3d                	je     80138b <ltostr+0xc3>
		start = 1 ;
  80134e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801355:	eb 34                	jmp    80138b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801357:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80135a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80135d:	01 d0                	add    %edx,%eax
  80135f:	8a 00                	mov    (%eax),%al
  801361:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801364:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801367:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136a:	01 c2                	add    %eax,%edx
  80136c:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80136f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801372:	01 c8                	add    %ecx,%eax
  801374:	8a 00                	mov    (%eax),%al
  801376:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801378:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80137b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137e:	01 c2                	add    %eax,%edx
  801380:	8a 45 eb             	mov    -0x15(%ebp),%al
  801383:	88 02                	mov    %al,(%edx)
		start++ ;
  801385:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801388:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80138b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80138e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801391:	7c c4                	jl     801357 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801393:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801396:	8b 45 0c             	mov    0xc(%ebp),%eax
  801399:	01 d0                	add    %edx,%eax
  80139b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80139e:	90                   	nop
  80139f:	c9                   	leave  
  8013a0:	c3                   	ret    

008013a1 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013a1:	55                   	push   %ebp
  8013a2:	89 e5                	mov    %esp,%ebp
  8013a4:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013a7:	ff 75 08             	pushl  0x8(%ebp)
  8013aa:	e8 c4 f9 ff ff       	call   800d73 <strlen>
  8013af:	83 c4 04             	add    $0x4,%esp
  8013b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013b5:	ff 75 0c             	pushl  0xc(%ebp)
  8013b8:	e8 b6 f9 ff ff       	call   800d73 <strlen>
  8013bd:	83 c4 04             	add    $0x4,%esp
  8013c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013c3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013ca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013d1:	eb 17                	jmp    8013ea <strcconcat+0x49>
		final[s] = str1[s] ;
  8013d3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8013d9:	01 c2                	add    %eax,%edx
  8013db:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013de:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e1:	01 c8                	add    %ecx,%eax
  8013e3:	8a 00                	mov    (%eax),%al
  8013e5:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013e7:	ff 45 fc             	incl   -0x4(%ebp)
  8013ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013ed:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013f0:	7c e1                	jl     8013d3 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013f2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013f9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801400:	eb 1f                	jmp    801421 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801402:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801405:	8d 50 01             	lea    0x1(%eax),%edx
  801408:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80140b:	89 c2                	mov    %eax,%edx
  80140d:	8b 45 10             	mov    0x10(%ebp),%eax
  801410:	01 c2                	add    %eax,%edx
  801412:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801415:	8b 45 0c             	mov    0xc(%ebp),%eax
  801418:	01 c8                	add    %ecx,%eax
  80141a:	8a 00                	mov    (%eax),%al
  80141c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80141e:	ff 45 f8             	incl   -0x8(%ebp)
  801421:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801424:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801427:	7c d9                	jl     801402 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801429:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80142c:	8b 45 10             	mov    0x10(%ebp),%eax
  80142f:	01 d0                	add    %edx,%eax
  801431:	c6 00 00             	movb   $0x0,(%eax)
}
  801434:	90                   	nop
  801435:	c9                   	leave  
  801436:	c3                   	ret    

00801437 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801437:	55                   	push   %ebp
  801438:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80143a:	8b 45 14             	mov    0x14(%ebp),%eax
  80143d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801443:	8b 45 14             	mov    0x14(%ebp),%eax
  801446:	8b 00                	mov    (%eax),%eax
  801448:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80144f:	8b 45 10             	mov    0x10(%ebp),%eax
  801452:	01 d0                	add    %edx,%eax
  801454:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80145a:	eb 0c                	jmp    801468 <strsplit+0x31>
			*string++ = 0;
  80145c:	8b 45 08             	mov    0x8(%ebp),%eax
  80145f:	8d 50 01             	lea    0x1(%eax),%edx
  801462:	89 55 08             	mov    %edx,0x8(%ebp)
  801465:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801468:	8b 45 08             	mov    0x8(%ebp),%eax
  80146b:	8a 00                	mov    (%eax),%al
  80146d:	84 c0                	test   %al,%al
  80146f:	74 18                	je     801489 <strsplit+0x52>
  801471:	8b 45 08             	mov    0x8(%ebp),%eax
  801474:	8a 00                	mov    (%eax),%al
  801476:	0f be c0             	movsbl %al,%eax
  801479:	50                   	push   %eax
  80147a:	ff 75 0c             	pushl  0xc(%ebp)
  80147d:	e8 83 fa ff ff       	call   800f05 <strchr>
  801482:	83 c4 08             	add    $0x8,%esp
  801485:	85 c0                	test   %eax,%eax
  801487:	75 d3                	jne    80145c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801489:	8b 45 08             	mov    0x8(%ebp),%eax
  80148c:	8a 00                	mov    (%eax),%al
  80148e:	84 c0                	test   %al,%al
  801490:	74 5a                	je     8014ec <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801492:	8b 45 14             	mov    0x14(%ebp),%eax
  801495:	8b 00                	mov    (%eax),%eax
  801497:	83 f8 0f             	cmp    $0xf,%eax
  80149a:	75 07                	jne    8014a3 <strsplit+0x6c>
		{
			return 0;
  80149c:	b8 00 00 00 00       	mov    $0x0,%eax
  8014a1:	eb 66                	jmp    801509 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a6:	8b 00                	mov    (%eax),%eax
  8014a8:	8d 48 01             	lea    0x1(%eax),%ecx
  8014ab:	8b 55 14             	mov    0x14(%ebp),%edx
  8014ae:	89 0a                	mov    %ecx,(%edx)
  8014b0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ba:	01 c2                	add    %eax,%edx
  8014bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bf:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014c1:	eb 03                	jmp    8014c6 <strsplit+0x8f>
			string++;
  8014c3:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c9:	8a 00                	mov    (%eax),%al
  8014cb:	84 c0                	test   %al,%al
  8014cd:	74 8b                	je     80145a <strsplit+0x23>
  8014cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d2:	8a 00                	mov    (%eax),%al
  8014d4:	0f be c0             	movsbl %al,%eax
  8014d7:	50                   	push   %eax
  8014d8:	ff 75 0c             	pushl  0xc(%ebp)
  8014db:	e8 25 fa ff ff       	call   800f05 <strchr>
  8014e0:	83 c4 08             	add    $0x8,%esp
  8014e3:	85 c0                	test   %eax,%eax
  8014e5:	74 dc                	je     8014c3 <strsplit+0x8c>
			string++;
	}
  8014e7:	e9 6e ff ff ff       	jmp    80145a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014ec:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8014f0:	8b 00                	mov    (%eax),%eax
  8014f2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8014fc:	01 d0                	add    %edx,%eax
  8014fe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801504:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801509:	c9                   	leave  
  80150a:	c3                   	ret    

0080150b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80150b:	55                   	push   %ebp
  80150c:	89 e5                	mov    %esp,%ebp
  80150e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801511:	8b 45 08             	mov    0x8(%ebp),%eax
  801514:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801517:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80151e:	eb 4a                	jmp    80156a <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801520:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801523:	8b 45 08             	mov    0x8(%ebp),%eax
  801526:	01 c2                	add    %eax,%edx
  801528:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80152b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152e:	01 c8                	add    %ecx,%eax
  801530:	8a 00                	mov    (%eax),%al
  801532:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801534:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801537:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153a:	01 d0                	add    %edx,%eax
  80153c:	8a 00                	mov    (%eax),%al
  80153e:	3c 40                	cmp    $0x40,%al
  801540:	7e 25                	jle    801567 <str2lower+0x5c>
  801542:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801545:	8b 45 0c             	mov    0xc(%ebp),%eax
  801548:	01 d0                	add    %edx,%eax
  80154a:	8a 00                	mov    (%eax),%al
  80154c:	3c 5a                	cmp    $0x5a,%al
  80154e:	7f 17                	jg     801567 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801550:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801553:	8b 45 08             	mov    0x8(%ebp),%eax
  801556:	01 d0                	add    %edx,%eax
  801558:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80155b:	8b 55 08             	mov    0x8(%ebp),%edx
  80155e:	01 ca                	add    %ecx,%edx
  801560:	8a 12                	mov    (%edx),%dl
  801562:	83 c2 20             	add    $0x20,%edx
  801565:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801567:	ff 45 fc             	incl   -0x4(%ebp)
  80156a:	ff 75 0c             	pushl  0xc(%ebp)
  80156d:	e8 01 f8 ff ff       	call   800d73 <strlen>
  801572:	83 c4 04             	add    $0x4,%esp
  801575:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801578:	7f a6                	jg     801520 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80157a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80157d:	c9                   	leave  
  80157e:	c3                   	ret    

0080157f <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80157f:	55                   	push   %ebp
  801580:	89 e5                	mov    %esp,%ebp
  801582:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801585:	a1 10 40 80 00       	mov    0x804010,%eax
  80158a:	85 c0                	test   %eax,%eax
  80158c:	74 2d                	je     8015bb <uheap_init+0x3c>
	{
		buddy_init();
  80158e:	e8 38 0d 00 00       	call   8022cb <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801593:	e8 e2 0b 00 00       	call   80217a <sys_get_uheap_strategy>
  801598:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  80159d:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  8015a4:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015a7:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  8015ae:	00 00 80 
		__firstTimeFlag = 0;
  8015b1:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  8015b8:	00 00 00 
	}
}
  8015bb:	90                   	nop
  8015bc:	c9                   	leave  
  8015bd:	c3                   	ret    

008015be <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8015be:	55                   	push   %ebp
  8015bf:	89 e5                	mov    %esp,%ebp
  8015c1:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8015c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8015ca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015cd:	05 00 00 00 80       	add    $0x80000000,%eax
  8015d2:	c1 e8 0c             	shr    $0xc,%eax
  8015d5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8015d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015db:	c9                   	leave  
  8015dc:	c3                   	ret    

008015dd <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8015dd:	55                   	push   %ebp
  8015de:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8015e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e3:	05 00 00 08 00       	add    $0x80000,%eax
  8015e8:	c1 e0 0c             	shl    $0xc,%eax
}
  8015eb:	5d                   	pop    %ebp
  8015ec:	c3                   	ret    

008015ed <uremgap>:

void uremgap(uint32 curgap)
{
  8015ed:	55                   	push   %ebp
  8015ee:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8015f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f3:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8015fa:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8015ff:	74 1d                	je     80161e <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801601:	8b 45 08             	mov    0x8(%ebp),%eax
  801604:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80160b:	8b 55 08             	mov    0x8(%ebp),%edx
  80160e:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801615:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  80161c:	eb 0f                	jmp    80162d <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80161e:	8b 45 08             	mov    0x8(%ebp),%eax
  801621:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801628:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80162d:	8b 45 08             	mov    0x8(%ebp),%eax
  801630:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801637:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80163c:	74 1d                	je     80165b <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80163e:	8b 45 08             	mov    0x8(%ebp),%eax
  801641:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801648:	8b 55 08             	mov    0x8(%ebp),%edx
  80164b:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801652:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801659:	eb 0f                	jmp    80166a <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80165b:	8b 45 08             	mov    0x8(%ebp),%eax
  80165e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801665:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  80166a:	8b 45 08             	mov    0x8(%ebp),%eax
  80166d:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801674:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801678:	8b 45 08             	mov    0x8(%ebp),%eax
  80167b:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801682:	00 00 00 a0 
}
  801686:	90                   	nop
  801687:	5d                   	pop    %ebp
  801688:	c3                   	ret    

00801689 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801689:	55                   	push   %ebp
  80168a:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  80168c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80168f:	8b 55 08             	mov    0x8(%ebp),%edx
  801692:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801699:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016a0:	75 1a                	jne    8016bc <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016a2:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8016a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ab:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  8016b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b5:	a3 08 40 80 00       	mov    %eax,0x804008
  8016ba:	eb 21                	jmp    8016dd <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8016bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bf:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  8016c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c9:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  8016d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d6:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8016dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016e7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8016ec:	74 16                	je     801704 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8016ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f1:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016fb:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801702:	eb 08                	jmp    80170c <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801704:	8b 45 0c             	mov    0xc(%ebp),%eax
  801707:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  80170c:	90                   	nop
  80170d:	5d                   	pop    %ebp
  80170e:	c3                   	ret    

0080170f <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80170f:	55                   	push   %ebp
  801710:	89 e5                	mov    %esp,%ebp
  801712:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801715:	83 ec 0c             	sub    $0xc,%esp
  801718:	68 00 10 00 00       	push   $0x1000
  80171d:	e8 6a 00 00 00       	call   80178c <malloc>
  801722:	83 c4 10             	add    $0x10,%esp
  801725:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801728:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80172c:	75 07                	jne    801735 <create_buddy_space+0x26>
  80172e:	b8 00 00 00 00       	mov    $0x0,%eax
  801733:	eb 22                	jmp    801757 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801735:	83 ec 0c             	sub    $0xc,%esp
  801738:	ff 75 f4             	pushl  -0xc(%ebp)
  80173b:	e8 7e fe ff ff       	call   8015be <ugetindex>
  801740:	83 c4 10             	add    $0x10,%esp
  801743:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801746:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801749:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801750:	01 00 00 00 
	return va;
  801754:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801757:	c9                   	leave  
  801758:	c3                   	ret    

00801759 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801759:	55                   	push   %ebp
  80175a:	89 e5                	mov    %esp,%ebp
  80175c:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80175f:	ff 75 08             	pushl  0x8(%ebp)
  801762:	e8 57 fe ff ff       	call   8015be <ugetindex>
  801767:	83 c4 04             	add    $0x4,%esp
  80176a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80176d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801770:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801777:	00 00 00 00 
	free(va);
  80177b:	83 ec 0c             	sub    $0xc,%esp
  80177e:	ff 75 08             	pushl  0x8(%ebp)
  801781:	e8 4c 02 00 00       	call   8019d2 <free>
  801786:	83 c4 10             	add    $0x10,%esp
}
  801789:	90                   	nop
  80178a:	c9                   	leave  
  80178b:	c3                   	ret    

0080178c <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80178c:	55                   	push   %ebp
  80178d:	89 e5                	mov    %esp,%ebp
  80178f:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801792:	e8 e8 fd ff ff       	call   80157f <uheap_init>
	if (size == 0) return NULL ;
  801797:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80179b:	75 0a                	jne    8017a7 <malloc+0x1b>
  80179d:	b8 00 00 00 00       	mov    $0x0,%eax
  8017a2:	e9 29 02 00 00       	jmp    8019d0 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017a7:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8017ae:	77 13                	ja     8017c3 <malloc+0x37>
  8017b0:	83 ec 0c             	sub    $0xc,%esp
  8017b3:	ff 75 08             	pushl  0x8(%ebp)
  8017b6:	e8 ca 0b 00 00       	call   802385 <alloc_block>
  8017bb:	83 c4 10             	add    $0x10,%esp
  8017be:	e9 0d 02 00 00       	jmp    8019d0 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8017c3:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8017ca:	76 0a                	jbe    8017d6 <malloc+0x4a>
  8017cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8017d1:	e9 fa 01 00 00       	jmp    8019d0 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8017d6:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8017dd:	8b 55 08             	mov    0x8(%ebp),%edx
  8017e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017e3:	01 d0                	add    %edx,%eax
  8017e5:	48                   	dec    %eax
  8017e6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8017e9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017ec:	ba 00 00 00 00       	mov    $0x0,%edx
  8017f1:	f7 75 ec             	divl   -0x14(%ebp)
  8017f4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017f7:	29 d0                	sub    %edx,%eax
  8017f9:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8017fc:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801803:	a1 08 40 80 00       	mov    0x804008,%eax
  801808:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80180b:	eb 4b                	jmp    801858 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80180d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801810:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801817:	3b 45 08             	cmp    0x8(%ebp),%eax
  80181a:	75 08                	jne    801824 <malloc+0x98>
			mx = cur;
  80181c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80181f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801822:	eb 3d                	jmp    801861 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801824:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80182b:	74 18                	je     801845 <malloc+0xb9>
  80182d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801830:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801837:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80183a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801841:	39 c2                	cmp    %eax,%edx
  801843:	73 06                	jae    80184b <malloc+0xbf>
  801845:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801848:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80184b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80184e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801855:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801858:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80185f:	75 ac                	jne    80180d <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801861:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801868:	0f 84 a3 00 00 00    	je     801911 <malloc+0x185>
  80186e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801871:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801878:	3b 45 08             	cmp    0x8(%ebp),%eax
  80187b:	0f 86 90 00 00 00    	jbe    801911 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801881:	83 ec 0c             	sub    $0xc,%esp
  801884:	ff 75 f0             	pushl  -0x10(%ebp)
  801887:	e8 51 fd ff ff       	call   8015dd <ugetaddr>
  80188c:	83 c4 10             	add    $0x10,%esp
  80188f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801892:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801895:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80189c:	2b 45 08             	sub    0x8(%ebp),%eax
  80189f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a5:	c1 e8 0c             	shr    $0xc,%eax
  8018a8:	89 c2                	mov    %eax,%edx
  8018aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ad:	01 d0                	add    %edx,%eax
  8018af:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b5:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8018bc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8018bf:	83 ec 0c             	sub    $0xc,%esp
  8018c2:	ff 75 f0             	pushl  -0x10(%ebp)
  8018c5:	e8 23 fd ff ff       	call   8015ed <uremgap>
  8018ca:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d0:	8b 55 08             	mov    0x8(%ebp),%edx
  8018d3:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  8018da:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018dd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8018e0:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  8018e7:	83 ec 08             	sub    $0x8,%esp
  8018ea:	ff 75 dc             	pushl  -0x24(%ebp)
  8018ed:	ff 75 d8             	pushl  -0x28(%ebp)
  8018f0:	e8 94 fd ff ff       	call   801689 <uaddgap>
  8018f5:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8018f8:	83 ec 08             	sub    $0x8,%esp
  8018fb:	ff 75 08             	pushl  0x8(%ebp)
  8018fe:	ff 75 e4             	pushl  -0x1c(%ebp)
  801901:	e8 a9 09 00 00       	call   8022af <sys_allocate_user_mem>
  801906:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801909:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80190c:	e9 bf 00 00 00       	jmp    8019d0 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801911:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801918:	74 51                	je     80196b <malloc+0x1df>
  80191a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80191d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801924:	3b 45 08             	cmp    0x8(%ebp),%eax
  801927:	75 42                	jne    80196b <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801929:	83 ec 0c             	sub    $0xc,%esp
  80192c:	ff 75 f0             	pushl  -0x10(%ebp)
  80192f:	e8 a9 fc ff ff       	call   8015dd <ugetaddr>
  801934:	83 c4 10             	add    $0x10,%esp
  801937:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80193a:	83 ec 0c             	sub    $0xc,%esp
  80193d:	ff 75 f0             	pushl  -0x10(%ebp)
  801940:	e8 a8 fc ff ff       	call   8015ed <uremgap>
  801945:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801948:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80194b:	8b 55 08             	mov    0x8(%ebp),%edx
  80194e:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801955:	83 ec 08             	sub    $0x8,%esp
  801958:	ff 75 08             	pushl  0x8(%ebp)
  80195b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80195e:	e8 4c 09 00 00       	call   8022af <sys_allocate_user_mem>
  801963:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801966:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801969:	eb 65                	jmp    8019d0 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80196b:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801970:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801975:	29 c2                	sub    %eax,%edx
  801977:	89 d0                	mov    %edx,%eax
  801979:	3b 45 08             	cmp    0x8(%ebp),%eax
  80197c:	73 07                	jae    801985 <malloc+0x1f9>
  80197e:	b8 00 00 00 00       	mov    $0x0,%eax
  801983:	eb 4b                	jmp    8019d0 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801985:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80198a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80198d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801990:	83 ec 0c             	sub    $0xc,%esp
  801993:	50                   	push   %eax
  801994:	e8 25 fc ff ff       	call   8015be <ugetindex>
  801999:	83 c4 10             	add    $0x10,%esp
  80199c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80199f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019a2:	8b 55 08             	mov    0x8(%ebp),%edx
  8019a5:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  8019ac:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  8019b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b5:	01 d0                	add    %edx,%eax
  8019b7:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  8019bc:	83 ec 08             	sub    $0x8,%esp
  8019bf:	ff 75 08             	pushl  0x8(%ebp)
  8019c2:	ff 75 d0             	pushl  -0x30(%ebp)
  8019c5:	e8 e5 08 00 00       	call   8022af <sys_allocate_user_mem>
  8019ca:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019cd:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8019d0:	c9                   	leave  
  8019d1:	c3                   	ret    

008019d2 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8019d2:	55                   	push   %ebp
  8019d3:	89 e5                	mov    %esp,%ebp
  8019d5:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8019d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019db:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8019de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019e1:	85 c0                	test   %eax,%eax
  8019e3:	0f 89 fd 01 00 00    	jns    801be6 <free+0x214>
  8019e9:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019ee:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8019f1:	0f 83 ef 01 00 00    	jae    801be6 <free+0x214>
  8019f7:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019fb:	0f 84 e5 01 00 00    	je     801be6 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a01:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a04:	50                   	push   %eax
  801a05:	e8 b4 fb ff ff       	call   8015be <ugetindex>
  801a0a:	83 c4 04             	add    $0x4,%esp
  801a0d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a10:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a13:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801a1a:	85 c0                	test   %eax,%eax
  801a1c:	74 13                	je     801a31 <free+0x5f>
		free_block(virtual_address);
  801a1e:	83 ec 0c             	sub    $0xc,%esp
  801a21:	ff 75 08             	pushl  0x8(%ebp)
  801a24:	e8 12 0e 00 00       	call   80283b <free_block>
  801a29:	83 c4 10             	add    $0x10,%esp
		return;
  801a2c:	e9 b9 01 00 00       	jmp    801bea <free+0x218>
	}
	uint32 size = usz[index];
  801a31:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a34:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a3b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a3e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a41:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a44:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a4b:	a1 08 40 80 00       	mov    0x804008,%eax
  801a50:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a53:	eb 1b                	jmp    801a70 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a58:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a5b:	73 1e                	jae    801a7b <free+0xa9>
  801a5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a60:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a66:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a70:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801a77:	75 dc                	jne    801a55 <free+0x83>
  801a79:	eb 01                	jmp    801a7c <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801a7b:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801a7c:	83 ec 08             	sub    $0x8,%esp
  801a7f:	ff 75 e0             	pushl  -0x20(%ebp)
  801a82:	ff 75 f0             	pushl  -0x10(%ebp)
  801a85:	e8 ff fb ff ff       	call   801689 <uaddgap>
  801a8a:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801a8d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a90:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a97:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801a9a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a9d:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801aa4:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801aa7:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801aae:	74 55                	je     801b05 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801ab0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ab3:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801aba:	c1 e8 0c             	shr    $0xc,%eax
  801abd:	89 c2                	mov    %eax,%edx
  801abf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ac2:	01 d0                	add    %edx,%eax
  801ac4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801ac7:	75 3c                	jne    801b05 <free+0x133>
			usz[cur] += usz[nxt];
  801ac9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801acc:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801ad3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ad6:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801add:	01 c2                	add    %eax,%edx
  801adf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae2:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801ae9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801aec:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801af3:	00 00 00 00 
			uremgap(nxt);
  801af7:	83 ec 0c             	sub    $0xc,%esp
  801afa:	ff 75 dc             	pushl  -0x24(%ebp)
  801afd:	e8 eb fa ff ff       	call   8015ed <uremgap>
  801b02:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b05:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b0c:	74 5b                	je     801b69 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b0e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b11:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b18:	c1 e8 0c             	shr    $0xc,%eax
  801b1b:	89 c2                	mov    %eax,%edx
  801b1d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b20:	01 d0                	add    %edx,%eax
  801b22:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b25:	75 42                	jne    801b69 <free+0x197>
			usz[prv] += usz[cur];
  801b27:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b2a:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801b31:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b34:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b3b:	01 c2                	add    %eax,%edx
  801b3d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b40:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801b47:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b4a:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b51:	00 00 00 00 
			uremgap(cur);
  801b55:	83 ec 0c             	sub    $0xc,%esp
  801b58:	ff 75 e0             	pushl  -0x20(%ebp)
  801b5b:	e8 8d fa ff ff       	call   8015ed <uremgap>
  801b60:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801b63:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b66:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801b69:	83 ec 08             	sub    $0x8,%esp
  801b6c:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b6f:	ff 75 ec             	pushl  -0x14(%ebp)
  801b72:	e8 1c 07 00 00       	call   802293 <sys_free_user_mem>
  801b77:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801b7a:	eb 5c                	jmp    801bd8 <free+0x206>
		uint32 tmp = ULastGap;
  801b7c:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b81:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801b84:	83 ec 0c             	sub    $0xc,%esp
  801b87:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b8a:	e8 4e fa ff ff       	call   8015dd <ugetaddr>
  801b8f:	83 c4 10             	add    $0x10,%esp
  801b92:	89 c2                	mov    %eax,%edx
  801b94:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b97:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b9e:	01 c2                	add    %eax,%edx
  801ba0:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801ba5:	39 c2                	cmp    %eax,%edx
  801ba7:	75 40                	jne    801be9 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801ba9:	83 ec 0c             	sub    $0xc,%esp
  801bac:	ff 75 d4             	pushl  -0x2c(%ebp)
  801baf:	e8 29 fa ff ff       	call   8015dd <ugetaddr>
  801bb4:	83 c4 10             	add    $0x10,%esp
  801bb7:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801bbc:	83 ec 0c             	sub    $0xc,%esp
  801bbf:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bc2:	e8 26 fa ff ff       	call   8015ed <uremgap>
  801bc7:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801bca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bcd:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801bd4:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801bd8:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bdd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801be2:	75 98                	jne    801b7c <free+0x1aa>
  801be4:	eb 04                	jmp    801bea <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801be6:	90                   	nop
  801be7:	eb 01                	jmp    801bea <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801be9:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801bea:	c9                   	leave  
  801beb:	c3                   	ret    

00801bec <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801bec:	55                   	push   %ebp
  801bed:	89 e5                	mov    %esp,%ebp
  801bef:	83 ec 38             	sub    $0x38,%esp
  801bf2:	8b 45 10             	mov    0x10(%ebp),%eax
  801bf5:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801bf8:	e8 82 f9 ff ff       	call   80157f <uheap_init>
	if (size == 0) return NULL ;
  801bfd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c01:	75 0a                	jne    801c0d <smalloc+0x21>
  801c03:	b8 00 00 00 00       	mov    $0x0,%eax
  801c08:	e9 87 00 00 00       	jmp    801c94 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c0d:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c14:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c17:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c1a:	01 d0                	add    %edx,%eax
  801c1c:	48                   	dec    %eax
  801c1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c23:	ba 00 00 00 00       	mov    $0x0,%edx
  801c28:	f7 75 f4             	divl   -0xc(%ebp)
  801c2b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c2e:	29 d0                	sub    %edx,%eax
  801c30:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c33:	83 ec 0c             	sub    $0xc,%esp
  801c36:	ff 75 ec             	pushl  -0x14(%ebp)
  801c39:	e8 4e fb ff ff       	call   80178c <malloc>
  801c3e:	83 c4 10             	add    $0x10,%esp
  801c41:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c44:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c48:	75 07                	jne    801c51 <smalloc+0x65>
  801c4a:	b8 00 00 00 00       	mov    $0x0,%eax
  801c4f:	eb 43                	jmp    801c94 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c51:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c55:	ff 75 e8             	pushl  -0x18(%ebp)
  801c58:	50                   	push   %eax
  801c59:	ff 75 0c             	pushl  0xc(%ebp)
  801c5c:	ff 75 08             	pushl  0x8(%ebp)
  801c5f:	e8 eb 02 00 00       	call   801f4f <sys_create_shared_object>
  801c64:	83 c4 10             	add    $0x10,%esp
  801c67:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801c6a:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801c6e:	74 0c                	je     801c7c <smalloc+0x90>
  801c70:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801c74:	74 06                	je     801c7c <smalloc+0x90>
  801c76:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801c7a:	75 15                	jne    801c91 <smalloc+0xa5>
		free(va);
  801c7c:	83 ec 0c             	sub    $0xc,%esp
  801c7f:	ff 75 e8             	pushl  -0x18(%ebp)
  801c82:	e8 4b fd ff ff       	call   8019d2 <free>
  801c87:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801c8a:	b8 00 00 00 00       	mov    $0x0,%eax
  801c8f:	eb 03                	jmp    801c94 <smalloc+0xa8>
	}
	return va;
  801c91:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801c94:	c9                   	leave  
  801c95:	c3                   	ret    

00801c96 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c96:	55                   	push   %ebp
  801c97:	89 e5                	mov    %esp,%ebp
  801c99:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c9c:	e8 de f8 ff ff       	call   80157f <uheap_init>
	//==============================================================
	int size = 0;
  801ca1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801ca8:	8b 45 08             	mov    0x8(%ebp),%eax
  801cab:	83 ec 04             	sub    $0x4,%esp
  801cae:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801cb1:	52                   	push   %edx
  801cb2:	ff 75 0c             	pushl  0xc(%ebp)
  801cb5:	50                   	push   %eax
  801cb6:	e8 be 02 00 00       	call   801f79 <sys_get_share_info>
  801cbb:	83 c4 10             	add    $0x10,%esp
  801cbe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801cc1:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801cc5:	75 07                	jne    801cce <sget+0x38>
  801cc7:	b8 00 00 00 00       	mov    $0x0,%eax
  801ccc:	eb 6b                	jmp    801d39 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801cce:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801cd5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cd8:	89 c2                	mov    %eax,%edx
  801cda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cdd:	01 d0                	add    %edx,%eax
  801cdf:	48                   	dec    %eax
  801ce0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801ce3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ce6:	ba 00 00 00 00       	mov    $0x0,%edx
  801ceb:	f7 75 f0             	divl   -0x10(%ebp)
  801cee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cf1:	29 d0                	sub    %edx,%eax
  801cf3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801cf6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cf9:	83 ec 0c             	sub    $0xc,%esp
  801cfc:	50                   	push   %eax
  801cfd:	e8 8a fa ff ff       	call   80178c <malloc>
  801d02:	83 c4 10             	add    $0x10,%esp
  801d05:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d08:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d0c:	75 07                	jne    801d15 <sget+0x7f>
  801d0e:	b8 00 00 00 00       	mov    $0x0,%eax
  801d13:	eb 24                	jmp    801d39 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d15:	83 ec 08             	sub    $0x8,%esp
  801d18:	ff 75 e8             	pushl  -0x18(%ebp)
  801d1b:	ff 75 f4             	pushl  -0xc(%ebp)
  801d1e:	e8 74 02 00 00       	call   801f97 <sys_get_shared_object>
  801d23:	83 c4 10             	add    $0x10,%esp
  801d26:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d29:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d2d:	75 05                	jne    801d34 <sget+0x9e>
  801d2f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d32:	eb 05                	jmp    801d39 <sget+0xa3>
	else return NULL;
  801d34:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d39:	c9                   	leave  
  801d3a:	c3                   	ret    

00801d3b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d3b:	55                   	push   %ebp
  801d3c:	89 e5                	mov    %esp,%ebp
  801d3e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d41:	83 ec 04             	sub    $0x4,%esp
  801d44:	68 48 34 80 00       	push   $0x803448
  801d49:	68 0b 01 00 00       	push   $0x10b
  801d4e:	68 6c 34 80 00       	push   $0x80346c
  801d53:	e8 74 e6 ff ff       	call   8003cc <_panic>

00801d58 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d58:	55                   	push   %ebp
  801d59:	89 e5                	mov    %esp,%ebp
  801d5b:	57                   	push   %edi
  801d5c:	56                   	push   %esi
  801d5d:	53                   	push   %ebx
  801d5e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d61:	8b 45 08             	mov    0x8(%ebp),%eax
  801d64:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d67:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d6a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d6d:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d70:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d73:	cd 30                	int    $0x30
  801d75:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d78:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d7b:	83 c4 10             	add    $0x10,%esp
  801d7e:	5b                   	pop    %ebx
  801d7f:	5e                   	pop    %esi
  801d80:	5f                   	pop    %edi
  801d81:	5d                   	pop    %ebp
  801d82:	c3                   	ret    

00801d83 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d83:	55                   	push   %ebp
  801d84:	89 e5                	mov    %esp,%ebp
  801d86:	83 ec 04             	sub    $0x4,%esp
  801d89:	8b 45 10             	mov    0x10(%ebp),%eax
  801d8c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d8f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d92:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d96:	8b 45 08             	mov    0x8(%ebp),%eax
  801d99:	6a 00                	push   $0x0
  801d9b:	51                   	push   %ecx
  801d9c:	52                   	push   %edx
  801d9d:	ff 75 0c             	pushl  0xc(%ebp)
  801da0:	50                   	push   %eax
  801da1:	6a 00                	push   $0x0
  801da3:	e8 b0 ff ff ff       	call   801d58 <syscall>
  801da8:	83 c4 18             	add    $0x18,%esp
}
  801dab:	90                   	nop
  801dac:	c9                   	leave  
  801dad:	c3                   	ret    

00801dae <sys_cgetc>:

int
sys_cgetc(void)
{
  801dae:	55                   	push   %ebp
  801daf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801db1:	6a 00                	push   $0x0
  801db3:	6a 00                	push   $0x0
  801db5:	6a 00                	push   $0x0
  801db7:	6a 00                	push   $0x0
  801db9:	6a 00                	push   $0x0
  801dbb:	6a 02                	push   $0x2
  801dbd:	e8 96 ff ff ff       	call   801d58 <syscall>
  801dc2:	83 c4 18             	add    $0x18,%esp
}
  801dc5:	c9                   	leave  
  801dc6:	c3                   	ret    

00801dc7 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801dc7:	55                   	push   %ebp
  801dc8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801dca:	6a 00                	push   $0x0
  801dcc:	6a 00                	push   $0x0
  801dce:	6a 00                	push   $0x0
  801dd0:	6a 00                	push   $0x0
  801dd2:	6a 00                	push   $0x0
  801dd4:	6a 03                	push   $0x3
  801dd6:	e8 7d ff ff ff       	call   801d58 <syscall>
  801ddb:	83 c4 18             	add    $0x18,%esp
}
  801dde:	90                   	nop
  801ddf:	c9                   	leave  
  801de0:	c3                   	ret    

00801de1 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801de1:	55                   	push   %ebp
  801de2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801de4:	6a 00                	push   $0x0
  801de6:	6a 00                	push   $0x0
  801de8:	6a 00                	push   $0x0
  801dea:	6a 00                	push   $0x0
  801dec:	6a 00                	push   $0x0
  801dee:	6a 04                	push   $0x4
  801df0:	e8 63 ff ff ff       	call   801d58 <syscall>
  801df5:	83 c4 18             	add    $0x18,%esp
}
  801df8:	90                   	nop
  801df9:	c9                   	leave  
  801dfa:	c3                   	ret    

00801dfb <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801dfb:	55                   	push   %ebp
  801dfc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801dfe:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e01:	8b 45 08             	mov    0x8(%ebp),%eax
  801e04:	6a 00                	push   $0x0
  801e06:	6a 00                	push   $0x0
  801e08:	6a 00                	push   $0x0
  801e0a:	52                   	push   %edx
  801e0b:	50                   	push   %eax
  801e0c:	6a 08                	push   $0x8
  801e0e:	e8 45 ff ff ff       	call   801d58 <syscall>
  801e13:	83 c4 18             	add    $0x18,%esp
}
  801e16:	c9                   	leave  
  801e17:	c3                   	ret    

00801e18 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e18:	55                   	push   %ebp
  801e19:	89 e5                	mov    %esp,%ebp
  801e1b:	56                   	push   %esi
  801e1c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e1d:	8b 75 18             	mov    0x18(%ebp),%esi
  801e20:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e23:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e26:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e29:	8b 45 08             	mov    0x8(%ebp),%eax
  801e2c:	56                   	push   %esi
  801e2d:	53                   	push   %ebx
  801e2e:	51                   	push   %ecx
  801e2f:	52                   	push   %edx
  801e30:	50                   	push   %eax
  801e31:	6a 09                	push   $0x9
  801e33:	e8 20 ff ff ff       	call   801d58 <syscall>
  801e38:	83 c4 18             	add    $0x18,%esp
}
  801e3b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e3e:	5b                   	pop    %ebx
  801e3f:	5e                   	pop    %esi
  801e40:	5d                   	pop    %ebp
  801e41:	c3                   	ret    

00801e42 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e42:	55                   	push   %ebp
  801e43:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e45:	6a 00                	push   $0x0
  801e47:	6a 00                	push   $0x0
  801e49:	6a 00                	push   $0x0
  801e4b:	6a 00                	push   $0x0
  801e4d:	ff 75 08             	pushl  0x8(%ebp)
  801e50:	6a 0a                	push   $0xa
  801e52:	e8 01 ff ff ff       	call   801d58 <syscall>
  801e57:	83 c4 18             	add    $0x18,%esp
}
  801e5a:	c9                   	leave  
  801e5b:	c3                   	ret    

00801e5c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e5c:	55                   	push   %ebp
  801e5d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e5f:	6a 00                	push   $0x0
  801e61:	6a 00                	push   $0x0
  801e63:	6a 00                	push   $0x0
  801e65:	ff 75 0c             	pushl  0xc(%ebp)
  801e68:	ff 75 08             	pushl  0x8(%ebp)
  801e6b:	6a 0b                	push   $0xb
  801e6d:	e8 e6 fe ff ff       	call   801d58 <syscall>
  801e72:	83 c4 18             	add    $0x18,%esp
}
  801e75:	c9                   	leave  
  801e76:	c3                   	ret    

00801e77 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e77:	55                   	push   %ebp
  801e78:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e7a:	6a 00                	push   $0x0
  801e7c:	6a 00                	push   $0x0
  801e7e:	6a 00                	push   $0x0
  801e80:	6a 00                	push   $0x0
  801e82:	6a 00                	push   $0x0
  801e84:	6a 0c                	push   $0xc
  801e86:	e8 cd fe ff ff       	call   801d58 <syscall>
  801e8b:	83 c4 18             	add    $0x18,%esp
}
  801e8e:	c9                   	leave  
  801e8f:	c3                   	ret    

00801e90 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e90:	55                   	push   %ebp
  801e91:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e93:	6a 00                	push   $0x0
  801e95:	6a 00                	push   $0x0
  801e97:	6a 00                	push   $0x0
  801e99:	6a 00                	push   $0x0
  801e9b:	6a 00                	push   $0x0
  801e9d:	6a 0d                	push   $0xd
  801e9f:	e8 b4 fe ff ff       	call   801d58 <syscall>
  801ea4:	83 c4 18             	add    $0x18,%esp
}
  801ea7:	c9                   	leave  
  801ea8:	c3                   	ret    

00801ea9 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801ea9:	55                   	push   %ebp
  801eaa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801eac:	6a 00                	push   $0x0
  801eae:	6a 00                	push   $0x0
  801eb0:	6a 00                	push   $0x0
  801eb2:	6a 00                	push   $0x0
  801eb4:	6a 00                	push   $0x0
  801eb6:	6a 0e                	push   $0xe
  801eb8:	e8 9b fe ff ff       	call   801d58 <syscall>
  801ebd:	83 c4 18             	add    $0x18,%esp
}
  801ec0:	c9                   	leave  
  801ec1:	c3                   	ret    

00801ec2 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ec2:	55                   	push   %ebp
  801ec3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ec5:	6a 00                	push   $0x0
  801ec7:	6a 00                	push   $0x0
  801ec9:	6a 00                	push   $0x0
  801ecb:	6a 00                	push   $0x0
  801ecd:	6a 00                	push   $0x0
  801ecf:	6a 0f                	push   $0xf
  801ed1:	e8 82 fe ff ff       	call   801d58 <syscall>
  801ed6:	83 c4 18             	add    $0x18,%esp
}
  801ed9:	c9                   	leave  
  801eda:	c3                   	ret    

00801edb <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801edb:	55                   	push   %ebp
  801edc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801ede:	6a 00                	push   $0x0
  801ee0:	6a 00                	push   $0x0
  801ee2:	6a 00                	push   $0x0
  801ee4:	6a 00                	push   $0x0
  801ee6:	ff 75 08             	pushl  0x8(%ebp)
  801ee9:	6a 10                	push   $0x10
  801eeb:	e8 68 fe ff ff       	call   801d58 <syscall>
  801ef0:	83 c4 18             	add    $0x18,%esp
}
  801ef3:	c9                   	leave  
  801ef4:	c3                   	ret    

00801ef5 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801ef5:	55                   	push   %ebp
  801ef6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801ef8:	6a 00                	push   $0x0
  801efa:	6a 00                	push   $0x0
  801efc:	6a 00                	push   $0x0
  801efe:	6a 00                	push   $0x0
  801f00:	6a 00                	push   $0x0
  801f02:	6a 11                	push   $0x11
  801f04:	e8 4f fe ff ff       	call   801d58 <syscall>
  801f09:	83 c4 18             	add    $0x18,%esp
}
  801f0c:	90                   	nop
  801f0d:	c9                   	leave  
  801f0e:	c3                   	ret    

00801f0f <sys_cputc>:

void
sys_cputc(const char c)
{
  801f0f:	55                   	push   %ebp
  801f10:	89 e5                	mov    %esp,%ebp
  801f12:	83 ec 04             	sub    $0x4,%esp
  801f15:	8b 45 08             	mov    0x8(%ebp),%eax
  801f18:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f1b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f1f:	6a 00                	push   $0x0
  801f21:	6a 00                	push   $0x0
  801f23:	6a 00                	push   $0x0
  801f25:	6a 00                	push   $0x0
  801f27:	50                   	push   %eax
  801f28:	6a 01                	push   $0x1
  801f2a:	e8 29 fe ff ff       	call   801d58 <syscall>
  801f2f:	83 c4 18             	add    $0x18,%esp
}
  801f32:	90                   	nop
  801f33:	c9                   	leave  
  801f34:	c3                   	ret    

00801f35 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f35:	55                   	push   %ebp
  801f36:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f38:	6a 00                	push   $0x0
  801f3a:	6a 00                	push   $0x0
  801f3c:	6a 00                	push   $0x0
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 00                	push   $0x0
  801f42:	6a 14                	push   $0x14
  801f44:	e8 0f fe ff ff       	call   801d58 <syscall>
  801f49:	83 c4 18             	add    $0x18,%esp
}
  801f4c:	90                   	nop
  801f4d:	c9                   	leave  
  801f4e:	c3                   	ret    

00801f4f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f4f:	55                   	push   %ebp
  801f50:	89 e5                	mov    %esp,%ebp
  801f52:	83 ec 04             	sub    $0x4,%esp
  801f55:	8b 45 10             	mov    0x10(%ebp),%eax
  801f58:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f5b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f5e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f62:	8b 45 08             	mov    0x8(%ebp),%eax
  801f65:	6a 00                	push   $0x0
  801f67:	51                   	push   %ecx
  801f68:	52                   	push   %edx
  801f69:	ff 75 0c             	pushl  0xc(%ebp)
  801f6c:	50                   	push   %eax
  801f6d:	6a 15                	push   $0x15
  801f6f:	e8 e4 fd ff ff       	call   801d58 <syscall>
  801f74:	83 c4 18             	add    $0x18,%esp
}
  801f77:	c9                   	leave  
  801f78:	c3                   	ret    

00801f79 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f79:	55                   	push   %ebp
  801f7a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f7c:	8b 55 10             	mov    0x10(%ebp),%edx
  801f7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f82:	6a 00                	push   $0x0
  801f84:	6a 00                	push   $0x0
  801f86:	52                   	push   %edx
  801f87:	50                   	push   %eax
  801f88:	ff 75 08             	pushl  0x8(%ebp)
  801f8b:	6a 16                	push   $0x16
  801f8d:	e8 c6 fd ff ff       	call   801d58 <syscall>
  801f92:	83 c4 18             	add    $0x18,%esp
}
  801f95:	c9                   	leave  
  801f96:	c3                   	ret    

00801f97 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801f97:	55                   	push   %ebp
  801f98:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f9a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa0:	6a 00                	push   $0x0
  801fa2:	6a 00                	push   $0x0
  801fa4:	6a 00                	push   $0x0
  801fa6:	52                   	push   %edx
  801fa7:	50                   	push   %eax
  801fa8:	6a 17                	push   $0x17
  801faa:	e8 a9 fd ff ff       	call   801d58 <syscall>
  801faf:	83 c4 18             	add    $0x18,%esp
}
  801fb2:	c9                   	leave  
  801fb3:	c3                   	ret    

00801fb4 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fb4:	55                   	push   %ebp
  801fb5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fb7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fba:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbd:	6a 00                	push   $0x0
  801fbf:	6a 00                	push   $0x0
  801fc1:	6a 00                	push   $0x0
  801fc3:	52                   	push   %edx
  801fc4:	50                   	push   %eax
  801fc5:	6a 18                	push   $0x18
  801fc7:	e8 8c fd ff ff       	call   801d58 <syscall>
  801fcc:	83 c4 18             	add    $0x18,%esp
}
  801fcf:	c9                   	leave  
  801fd0:	c3                   	ret    

00801fd1 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801fd1:	55                   	push   %ebp
  801fd2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801fd4:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd7:	6a 00                	push   $0x0
  801fd9:	ff 75 14             	pushl  0x14(%ebp)
  801fdc:	ff 75 10             	pushl  0x10(%ebp)
  801fdf:	ff 75 0c             	pushl  0xc(%ebp)
  801fe2:	50                   	push   %eax
  801fe3:	6a 19                	push   $0x19
  801fe5:	e8 6e fd ff ff       	call   801d58 <syscall>
  801fea:	83 c4 18             	add    $0x18,%esp
}
  801fed:	c9                   	leave  
  801fee:	c3                   	ret    

00801fef <sys_run_env>:

void sys_run_env(int32 envId)
{
  801fef:	55                   	push   %ebp
  801ff0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801ff2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff5:	6a 00                	push   $0x0
  801ff7:	6a 00                	push   $0x0
  801ff9:	6a 00                	push   $0x0
  801ffb:	6a 00                	push   $0x0
  801ffd:	50                   	push   %eax
  801ffe:	6a 1a                	push   $0x1a
  802000:	e8 53 fd ff ff       	call   801d58 <syscall>
  802005:	83 c4 18             	add    $0x18,%esp
}
  802008:	90                   	nop
  802009:	c9                   	leave  
  80200a:	c3                   	ret    

0080200b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80200b:	55                   	push   %ebp
  80200c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80200e:	8b 45 08             	mov    0x8(%ebp),%eax
  802011:	6a 00                	push   $0x0
  802013:	6a 00                	push   $0x0
  802015:	6a 00                	push   $0x0
  802017:	6a 00                	push   $0x0
  802019:	50                   	push   %eax
  80201a:	6a 1b                	push   $0x1b
  80201c:	e8 37 fd ff ff       	call   801d58 <syscall>
  802021:	83 c4 18             	add    $0x18,%esp
}
  802024:	c9                   	leave  
  802025:	c3                   	ret    

00802026 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802026:	55                   	push   %ebp
  802027:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802029:	6a 00                	push   $0x0
  80202b:	6a 00                	push   $0x0
  80202d:	6a 00                	push   $0x0
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 05                	push   $0x5
  802035:	e8 1e fd ff ff       	call   801d58 <syscall>
  80203a:	83 c4 18             	add    $0x18,%esp
}
  80203d:	c9                   	leave  
  80203e:	c3                   	ret    

0080203f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80203f:	55                   	push   %ebp
  802040:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802042:	6a 00                	push   $0x0
  802044:	6a 00                	push   $0x0
  802046:	6a 00                	push   $0x0
  802048:	6a 00                	push   $0x0
  80204a:	6a 00                	push   $0x0
  80204c:	6a 06                	push   $0x6
  80204e:	e8 05 fd ff ff       	call   801d58 <syscall>
  802053:	83 c4 18             	add    $0x18,%esp
}
  802056:	c9                   	leave  
  802057:	c3                   	ret    

00802058 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802058:	55                   	push   %ebp
  802059:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80205b:	6a 00                	push   $0x0
  80205d:	6a 00                	push   $0x0
  80205f:	6a 00                	push   $0x0
  802061:	6a 00                	push   $0x0
  802063:	6a 00                	push   $0x0
  802065:	6a 07                	push   $0x7
  802067:	e8 ec fc ff ff       	call   801d58 <syscall>
  80206c:	83 c4 18             	add    $0x18,%esp
}
  80206f:	c9                   	leave  
  802070:	c3                   	ret    

00802071 <sys_exit_env>:


void sys_exit_env(void)
{
  802071:	55                   	push   %ebp
  802072:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802074:	6a 00                	push   $0x0
  802076:	6a 00                	push   $0x0
  802078:	6a 00                	push   $0x0
  80207a:	6a 00                	push   $0x0
  80207c:	6a 00                	push   $0x0
  80207e:	6a 1c                	push   $0x1c
  802080:	e8 d3 fc ff ff       	call   801d58 <syscall>
  802085:	83 c4 18             	add    $0x18,%esp
}
  802088:	90                   	nop
  802089:	c9                   	leave  
  80208a:	c3                   	ret    

0080208b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80208b:	55                   	push   %ebp
  80208c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80208e:	6a 00                	push   $0x0
  802090:	6a 00                	push   $0x0
  802092:	ff 75 10             	pushl  0x10(%ebp)
  802095:	ff 75 0c             	pushl  0xc(%ebp)
  802098:	ff 75 08             	pushl  0x8(%ebp)
  80209b:	6a 13                	push   $0x13
  80209d:	e8 b6 fc ff ff       	call   801d58 <syscall>
  8020a2:	83 c4 18             	add    $0x18,%esp
	return ;
  8020a5:	90                   	nop
}
  8020a6:	c9                   	leave  
  8020a7:	c3                   	ret    

008020a8 <sys_rcr2>:
uint32 sys_rcr2()
{
  8020a8:	55                   	push   %ebp
  8020a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020ab:	6a 00                	push   $0x0
  8020ad:	6a 00                	push   $0x0
  8020af:	6a 00                	push   $0x0
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 1e                	push   $0x1e
  8020b7:	e8 9c fc ff ff       	call   801d58 <syscall>
  8020bc:	83 c4 18             	add    $0x18,%esp
}
  8020bf:	c9                   	leave  
  8020c0:	c3                   	ret    

008020c1 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020c1:	55                   	push   %ebp
  8020c2:	89 e5                	mov    %esp,%ebp
  8020c4:	83 ec 04             	sub    $0x4,%esp
  8020c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ca:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020cd:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 00                	push   $0x0
  8020d5:	6a 00                	push   $0x0
  8020d7:	6a 00                	push   $0x0
  8020d9:	50                   	push   %eax
  8020da:	6a 1f                	push   $0x1f
  8020dc:	e8 77 fc ff ff       	call   801d58 <syscall>
  8020e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8020e4:	90                   	nop
}
  8020e5:	c9                   	leave  
  8020e6:	c3                   	ret    

008020e7 <rsttst>:
void rsttst()
{
  8020e7:	55                   	push   %ebp
  8020e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8020ea:	6a 00                	push   $0x0
  8020ec:	6a 00                	push   $0x0
  8020ee:	6a 00                	push   $0x0
  8020f0:	6a 00                	push   $0x0
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 21                	push   $0x21
  8020f6:	e8 5d fc ff ff       	call   801d58 <syscall>
  8020fb:	83 c4 18             	add    $0x18,%esp
	return ;
  8020fe:	90                   	nop
}
  8020ff:	c9                   	leave  
  802100:	c3                   	ret    

00802101 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802101:	55                   	push   %ebp
  802102:	89 e5                	mov    %esp,%ebp
  802104:	83 ec 04             	sub    $0x4,%esp
  802107:	8b 45 14             	mov    0x14(%ebp),%eax
  80210a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80210d:	8b 55 18             	mov    0x18(%ebp),%edx
  802110:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802114:	52                   	push   %edx
  802115:	50                   	push   %eax
  802116:	ff 75 10             	pushl  0x10(%ebp)
  802119:	ff 75 0c             	pushl  0xc(%ebp)
  80211c:	ff 75 08             	pushl  0x8(%ebp)
  80211f:	6a 20                	push   $0x20
  802121:	e8 32 fc ff ff       	call   801d58 <syscall>
  802126:	83 c4 18             	add    $0x18,%esp
	return ;
  802129:	90                   	nop
}
  80212a:	c9                   	leave  
  80212b:	c3                   	ret    

0080212c <chktst>:
void chktst(uint32 n)
{
  80212c:	55                   	push   %ebp
  80212d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80212f:	6a 00                	push   $0x0
  802131:	6a 00                	push   $0x0
  802133:	6a 00                	push   $0x0
  802135:	6a 00                	push   $0x0
  802137:	ff 75 08             	pushl  0x8(%ebp)
  80213a:	6a 22                	push   $0x22
  80213c:	e8 17 fc ff ff       	call   801d58 <syscall>
  802141:	83 c4 18             	add    $0x18,%esp
	return ;
  802144:	90                   	nop
}
  802145:	c9                   	leave  
  802146:	c3                   	ret    

00802147 <inctst>:

void inctst()
{
  802147:	55                   	push   %ebp
  802148:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80214a:	6a 00                	push   $0x0
  80214c:	6a 00                	push   $0x0
  80214e:	6a 00                	push   $0x0
  802150:	6a 00                	push   $0x0
  802152:	6a 00                	push   $0x0
  802154:	6a 23                	push   $0x23
  802156:	e8 fd fb ff ff       	call   801d58 <syscall>
  80215b:	83 c4 18             	add    $0x18,%esp
	return ;
  80215e:	90                   	nop
}
  80215f:	c9                   	leave  
  802160:	c3                   	ret    

00802161 <gettst>:
uint32 gettst()
{
  802161:	55                   	push   %ebp
  802162:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802164:	6a 00                	push   $0x0
  802166:	6a 00                	push   $0x0
  802168:	6a 00                	push   $0x0
  80216a:	6a 00                	push   $0x0
  80216c:	6a 00                	push   $0x0
  80216e:	6a 24                	push   $0x24
  802170:	e8 e3 fb ff ff       	call   801d58 <syscall>
  802175:	83 c4 18             	add    $0x18,%esp
}
  802178:	c9                   	leave  
  802179:	c3                   	ret    

0080217a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80217a:	55                   	push   %ebp
  80217b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80217d:	6a 00                	push   $0x0
  80217f:	6a 00                	push   $0x0
  802181:	6a 00                	push   $0x0
  802183:	6a 00                	push   $0x0
  802185:	6a 00                	push   $0x0
  802187:	6a 25                	push   $0x25
  802189:	e8 ca fb ff ff       	call   801d58 <syscall>
  80218e:	83 c4 18             	add    $0x18,%esp
  802191:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802196:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  80219b:	c9                   	leave  
  80219c:	c3                   	ret    

0080219d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80219d:	55                   	push   %ebp
  80219e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a3:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021a8:	6a 00                	push   $0x0
  8021aa:	6a 00                	push   $0x0
  8021ac:	6a 00                	push   $0x0
  8021ae:	6a 00                	push   $0x0
  8021b0:	ff 75 08             	pushl  0x8(%ebp)
  8021b3:	6a 26                	push   $0x26
  8021b5:	e8 9e fb ff ff       	call   801d58 <syscall>
  8021ba:	83 c4 18             	add    $0x18,%esp
	return ;
  8021bd:	90                   	nop
}
  8021be:	c9                   	leave  
  8021bf:	c3                   	ret    

008021c0 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021c0:	55                   	push   %ebp
  8021c1:	89 e5                	mov    %esp,%ebp
  8021c3:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021c4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021c7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d0:	6a 00                	push   $0x0
  8021d2:	53                   	push   %ebx
  8021d3:	51                   	push   %ecx
  8021d4:	52                   	push   %edx
  8021d5:	50                   	push   %eax
  8021d6:	6a 27                	push   $0x27
  8021d8:	e8 7b fb ff ff       	call   801d58 <syscall>
  8021dd:	83 c4 18             	add    $0x18,%esp
}
  8021e0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8021e3:	c9                   	leave  
  8021e4:	c3                   	ret    

008021e5 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8021e5:	55                   	push   %ebp
  8021e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8021e8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ee:	6a 00                	push   $0x0
  8021f0:	6a 00                	push   $0x0
  8021f2:	6a 00                	push   $0x0
  8021f4:	52                   	push   %edx
  8021f5:	50                   	push   %eax
  8021f6:	6a 28                	push   $0x28
  8021f8:	e8 5b fb ff ff       	call   801d58 <syscall>
  8021fd:	83 c4 18             	add    $0x18,%esp
}
  802200:	c9                   	leave  
  802201:	c3                   	ret    

00802202 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802202:	55                   	push   %ebp
  802203:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802205:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802208:	8b 55 0c             	mov    0xc(%ebp),%edx
  80220b:	8b 45 08             	mov    0x8(%ebp),%eax
  80220e:	6a 00                	push   $0x0
  802210:	51                   	push   %ecx
  802211:	ff 75 10             	pushl  0x10(%ebp)
  802214:	52                   	push   %edx
  802215:	50                   	push   %eax
  802216:	6a 29                	push   $0x29
  802218:	e8 3b fb ff ff       	call   801d58 <syscall>
  80221d:	83 c4 18             	add    $0x18,%esp
}
  802220:	c9                   	leave  
  802221:	c3                   	ret    

00802222 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802222:	55                   	push   %ebp
  802223:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802225:	6a 00                	push   $0x0
  802227:	6a 00                	push   $0x0
  802229:	ff 75 10             	pushl  0x10(%ebp)
  80222c:	ff 75 0c             	pushl  0xc(%ebp)
  80222f:	ff 75 08             	pushl  0x8(%ebp)
  802232:	6a 12                	push   $0x12
  802234:	e8 1f fb ff ff       	call   801d58 <syscall>
  802239:	83 c4 18             	add    $0x18,%esp
	return ;
  80223c:	90                   	nop
}
  80223d:	c9                   	leave  
  80223e:	c3                   	ret    

0080223f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80223f:	55                   	push   %ebp
  802240:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802242:	8b 55 0c             	mov    0xc(%ebp),%edx
  802245:	8b 45 08             	mov    0x8(%ebp),%eax
  802248:	6a 00                	push   $0x0
  80224a:	6a 00                	push   $0x0
  80224c:	6a 00                	push   $0x0
  80224e:	52                   	push   %edx
  80224f:	50                   	push   %eax
  802250:	6a 2a                	push   $0x2a
  802252:	e8 01 fb ff ff       	call   801d58 <syscall>
  802257:	83 c4 18             	add    $0x18,%esp
	return;
  80225a:	90                   	nop
}
  80225b:	c9                   	leave  
  80225c:	c3                   	ret    

0080225d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80225d:	55                   	push   %ebp
  80225e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802260:	6a 00                	push   $0x0
  802262:	6a 00                	push   $0x0
  802264:	6a 00                	push   $0x0
  802266:	6a 00                	push   $0x0
  802268:	6a 00                	push   $0x0
  80226a:	6a 2b                	push   $0x2b
  80226c:	e8 e7 fa ff ff       	call   801d58 <syscall>
  802271:	83 c4 18             	add    $0x18,%esp
}
  802274:	c9                   	leave  
  802275:	c3                   	ret    

00802276 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802276:	55                   	push   %ebp
  802277:	89 e5                	mov    %esp,%ebp
  802279:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80227c:	83 ec 04             	sub    $0x4,%esp
  80227f:	68 78 34 80 00       	push   $0x803478
  802284:	68 0a 01 00 00       	push   $0x10a
  802289:	68 88 34 80 00       	push   $0x803488
  80228e:	e8 39 e1 ff ff       	call   8003cc <_panic>

00802293 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802293:	55                   	push   %ebp
  802294:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802296:	6a 00                	push   $0x0
  802298:	6a 00                	push   $0x0
  80229a:	6a 00                	push   $0x0
  80229c:	ff 75 0c             	pushl  0xc(%ebp)
  80229f:	ff 75 08             	pushl  0x8(%ebp)
  8022a2:	6a 33                	push   $0x33
  8022a4:	e8 af fa ff ff       	call   801d58 <syscall>
  8022a9:	83 c4 18             	add    $0x18,%esp
	return;
  8022ac:	90                   	nop
}
  8022ad:	c9                   	leave  
  8022ae:	c3                   	ret    

008022af <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022af:	55                   	push   %ebp
  8022b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022b2:	6a 00                	push   $0x0
  8022b4:	6a 00                	push   $0x0
  8022b6:	6a 00                	push   $0x0
  8022b8:	ff 75 0c             	pushl  0xc(%ebp)
  8022bb:	ff 75 08             	pushl  0x8(%ebp)
  8022be:	6a 34                	push   $0x34
  8022c0:	e8 93 fa ff ff       	call   801d58 <syscall>
  8022c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8022c8:	90                   	nop
}
  8022c9:	c9                   	leave  
  8022ca:	c3                   	ret    

008022cb <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022cb:	55                   	push   %ebp
  8022cc:	89 e5                	mov    %esp,%ebp
  8022ce:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022d1:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022d8:	eb 36                	jmp    802310 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022da:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022dd:	c1 e0 04             	shl    $0x4,%eax
  8022e0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8022e5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022eb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022ee:	c1 e0 04             	shl    $0x4,%eax
  8022f1:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8022f6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022fc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022ff:	c1 e0 04             	shl    $0x4,%eax
  802302:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802307:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80230d:	ff 45 fc             	incl   -0x4(%ebp)
  802310:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802314:	7e c4                	jle    8022da <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802316:	90                   	nop
  802317:	c9                   	leave  
  802318:	c3                   	ret    

00802319 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802319:	55                   	push   %ebp
  80231a:	89 e5                	mov    %esp,%ebp
  80231c:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80231f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802326:	eb 24                	jmp    80234c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802328:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80232b:	c1 e0 04             	shl    $0x4,%eax
  80232e:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802333:	8b 00                	mov    (%eax),%eax
  802335:	83 ec 04             	sub    $0x4,%esp
  802338:	50                   	push   %eax
  802339:	ff 75 f4             	pushl  -0xc(%ebp)
  80233c:	68 98 34 80 00       	push   $0x803498
  802341:	e8 54 e3 ff ff       	call   80069a <cprintf>
  802346:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802349:	ff 45 f4             	incl   -0xc(%ebp)
  80234c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802350:	7e d6                	jle    802328 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802352:	90                   	nop
  802353:	c9                   	leave  
  802354:	c3                   	ret    

00802355 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802355:	55                   	push   %ebp
  802356:	89 e5                	mov    %esp,%ebp
  802358:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80235b:	8b 45 08             	mov    0x8(%ebp),%eax
  80235e:	83 e8 0a             	sub    $0xa,%eax
  802361:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802364:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802367:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80236a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80236d:	8a 00                	mov    (%eax),%al
  80236f:	0f b6 c0             	movzbl %al,%eax
  802372:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802375:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802378:	ba 01 00 00 00       	mov    $0x1,%edx
  80237d:	88 c1                	mov    %al,%cl
  80237f:	d3 e2                	shl    %cl,%edx
  802381:	89 d0                	mov    %edx,%eax

}
  802383:	c9                   	leave  
  802384:	c3                   	ret    

00802385 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802385:	55                   	push   %ebp
  802386:	89 e5                	mov    %esp,%ebp
  802388:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80238b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80238f:	75 0a                	jne    80239b <alloc_block+0x16>
  802391:	b8 00 00 00 00       	mov    $0x0,%eax
  802396:	e9 9e 04 00 00       	jmp    802839 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80239b:	8b 45 08             	mov    0x8(%ebp),%eax
  80239e:	83 c0 0a             	add    $0xa,%eax
  8023a1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023a4:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8023ab:	eb 1e                	jmp    8023cb <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8023ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023b0:	ba 01 00 00 00       	mov    $0x1,%edx
  8023b5:	88 c1                	mov    %al,%cl
  8023b7:	d3 e2                	shl    %cl,%edx
  8023b9:	89 d0                	mov    %edx,%eax
  8023bb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023be:	72 08                	jb     8023c8 <alloc_block+0x43>
			level=i;
  8023c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8023c6:	eb 09                	jmp    8023d1 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023c8:	ff 45 f0             	incl   -0x10(%ebp)
  8023cb:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023cf:	7e dc                	jle    8023ad <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8023d1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8023d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023db:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8023de:	eb 23                	jmp    802403 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8023e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023e3:	c1 e0 04             	shl    $0x4,%eax
  8023e6:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8023eb:	8b 00                	mov    (%eax),%eax
  8023ed:	85 c0                	test   %eax,%eax
  8023ef:	74 0f                	je     802400 <alloc_block+0x7b>
			found = 1;
  8023f1:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8023f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023fb:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8023fe:	eb 09                	jmp    802409 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802400:	ff 45 e4             	incl   -0x1c(%ebp)
  802403:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802407:	7e d7                	jle    8023e0 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802409:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80240d:	0f 85 4e 03 00 00    	jne    802761 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802413:	e8 f7 f2 ff ff       	call   80170f <create_buddy_space>
  802418:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80241b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80241f:	75 0a                	jne    80242b <alloc_block+0xa6>
  802421:	b8 00 00 00 00       	mov    $0x0,%eax
  802426:	e9 0e 04 00 00       	jmp    802839 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80242b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80242e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802431:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802434:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802437:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80243a:	05 00 08 00 00       	add    $0x800,%eax
  80243f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802442:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802445:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802448:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80244b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80244f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802452:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802455:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802458:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80245c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80245f:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802462:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802466:	75 14                	jne    80247c <alloc_block+0xf7>
  802468:	83 ec 04             	sub    $0x4,%esp
  80246b:	68 a8 34 80 00       	push   $0x8034a8
  802470:	6a 5a                	push   $0x5a
  802472:	68 cb 34 80 00       	push   $0x8034cb
  802477:	e8 50 df ff ff       	call   8003cc <_panic>
  80247c:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802482:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802485:	89 50 02             	mov    %edx,0x2(%eax)
  802488:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80248b:	8b 40 02             	mov    0x2(%eax),%eax
  80248e:	85 c0                	test   %eax,%eax
  802490:	74 0d                	je     80249f <alloc_block+0x11a>
  802492:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802497:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80249a:	89 50 06             	mov    %edx,0x6(%eax)
  80249d:	eb 08                	jmp    8024a7 <alloc_block+0x122>
  80249f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024a2:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8024a7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024aa:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8024af:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024b2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024b9:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  8024be:	40                   	inc    %eax
  8024bf:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8024c4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024c8:	75 14                	jne    8024de <alloc_block+0x159>
  8024ca:	83 ec 04             	sub    $0x4,%esp
  8024cd:	68 a8 34 80 00       	push   $0x8034a8
  8024d2:	6a 5b                	push   $0x5b
  8024d4:	68 cb 34 80 00       	push   $0x8034cb
  8024d9:	e8 ee de ff ff       	call   8003cc <_panic>
  8024de:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8024e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024e7:	89 50 02             	mov    %edx,0x2(%eax)
  8024ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024ed:	8b 40 02             	mov    0x2(%eax),%eax
  8024f0:	85 c0                	test   %eax,%eax
  8024f2:	74 0d                	je     802501 <alloc_block+0x17c>
  8024f4:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8024f9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8024fc:	89 50 06             	mov    %edx,0x6(%eax)
  8024ff:	eb 08                	jmp    802509 <alloc_block+0x184>
  802501:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802504:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802509:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80250c:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802511:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802514:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80251b:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802520:	40                   	inc    %eax
  802521:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802526:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80252d:	e9 2f 02 00 00       	jmp    802761 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802532:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802535:	c1 e0 04             	shl    $0x4,%eax
  802538:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80253d:	8b 00                	mov    (%eax),%eax
  80253f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802542:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802546:	75 14                	jne    80255c <alloc_block+0x1d7>
  802548:	83 ec 04             	sub    $0x4,%esp
  80254b:	68 e3 34 80 00       	push   $0x8034e3
  802550:	6a 62                	push   $0x62
  802552:	68 cb 34 80 00       	push   $0x8034cb
  802557:	e8 70 de ff ff       	call   8003cc <_panic>
  80255c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80255f:	8b 40 02             	mov    0x2(%eax),%eax
  802562:	85 c0                	test   %eax,%eax
  802564:	74 11                	je     802577 <alloc_block+0x1f2>
  802566:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802569:	8b 40 02             	mov    0x2(%eax),%eax
  80256c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80256f:	8b 52 06             	mov    0x6(%edx),%edx
  802572:	89 50 06             	mov    %edx,0x6(%eax)
  802575:	eb 14                	jmp    80258b <alloc_block+0x206>
  802577:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80257a:	8b 40 06             	mov    0x6(%eax),%eax
  80257d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802580:	c1 e2 04             	shl    $0x4,%edx
  802583:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802589:	89 02                	mov    %eax,(%edx)
  80258b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80258e:	8b 40 06             	mov    0x6(%eax),%eax
  802591:	85 c0                	test   %eax,%eax
  802593:	74 11                	je     8025a6 <alloc_block+0x221>
  802595:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802598:	8b 40 06             	mov    0x6(%eax),%eax
  80259b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80259e:	8b 52 02             	mov    0x2(%edx),%edx
  8025a1:	89 50 02             	mov    %edx,0x2(%eax)
  8025a4:	eb 14                	jmp    8025ba <alloc_block+0x235>
  8025a6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025a9:	8b 40 02             	mov    0x2(%eax),%eax
  8025ac:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025af:	c1 e2 04             	shl    $0x4,%edx
  8025b2:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8025b8:	89 02                	mov    %eax,(%edx)
  8025ba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025bd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025c4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025c7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025d1:	c1 e0 04             	shl    $0x4,%eax
  8025d4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8025d9:	8b 00                	mov    (%eax),%eax
  8025db:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025e1:	c1 e0 04             	shl    $0x4,%eax
  8025e4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8025e9:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8025eb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025ee:	48                   	dec    %eax
  8025ef:	ba 01 00 00 00       	mov    $0x1,%edx
  8025f4:	88 c1                	mov    %al,%cl
  8025f6:	d3 e2                	shl    %cl,%edx
  8025f8:	89 d0                	mov    %edx,%eax
  8025fa:	89 c2                	mov    %eax,%edx
  8025fc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ff:	31 d0                	xor    %edx,%eax
  802601:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802604:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802607:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80260a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80260d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802610:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802613:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802615:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802618:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80261c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80261f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802623:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802626:	8d 50 ff             	lea    -0x1(%eax),%edx
  802629:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80262c:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80262e:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802632:	75 14                	jne    802648 <alloc_block+0x2c3>
  802634:	83 ec 04             	sub    $0x4,%esp
  802637:	68 a8 34 80 00       	push   $0x8034a8
  80263c:	6a 69                	push   $0x69
  80263e:	68 cb 34 80 00       	push   $0x8034cb
  802643:	e8 84 dd ff ff       	call   8003cc <_panic>
  802648:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80264b:	48                   	dec    %eax
  80264c:	c1 e0 04             	shl    $0x4,%eax
  80264f:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802654:	8b 10                	mov    (%eax),%edx
  802656:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802659:	89 50 02             	mov    %edx,0x2(%eax)
  80265c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80265f:	8b 40 02             	mov    0x2(%eax),%eax
  802662:	85 c0                	test   %eax,%eax
  802664:	74 16                	je     80267c <alloc_block+0x2f7>
  802666:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802669:	48                   	dec    %eax
  80266a:	c1 e0 04             	shl    $0x4,%eax
  80266d:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802672:	8b 00                	mov    (%eax),%eax
  802674:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802677:	89 50 06             	mov    %edx,0x6(%eax)
  80267a:	eb 12                	jmp    80268e <alloc_block+0x309>
  80267c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80267f:	48                   	dec    %eax
  802680:	c1 e0 04             	shl    $0x4,%eax
  802683:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802689:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80268c:	89 02                	mov    %eax,(%edx)
  80268e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802691:	48                   	dec    %eax
  802692:	c1 e0 04             	shl    $0x4,%eax
  802695:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  80269b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80269e:	89 02                	mov    %eax,(%edx)
  8026a0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026a3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ad:	48                   	dec    %eax
  8026ae:	89 c2                	mov    %eax,%edx
  8026b0:	c1 e2 04             	shl    $0x4,%edx
  8026b3:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8026b9:	8b 12                	mov    (%edx),%edx
  8026bb:	42                   	inc    %edx
  8026bc:	c1 e0 04             	shl    $0x4,%eax
  8026bf:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8026c4:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8026c6:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8026ca:	75 14                	jne    8026e0 <alloc_block+0x35b>
  8026cc:	83 ec 04             	sub    $0x4,%esp
  8026cf:	68 a8 34 80 00       	push   $0x8034a8
  8026d4:	6a 6a                	push   $0x6a
  8026d6:	68 cb 34 80 00       	push   $0x8034cb
  8026db:	e8 ec dc ff ff       	call   8003cc <_panic>
  8026e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026e3:	48                   	dec    %eax
  8026e4:	c1 e0 04             	shl    $0x4,%eax
  8026e7:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8026ec:	8b 10                	mov    (%eax),%edx
  8026ee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026f1:	89 50 02             	mov    %edx,0x2(%eax)
  8026f4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026f7:	8b 40 02             	mov    0x2(%eax),%eax
  8026fa:	85 c0                	test   %eax,%eax
  8026fc:	74 16                	je     802714 <alloc_block+0x38f>
  8026fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802701:	48                   	dec    %eax
  802702:	c1 e0 04             	shl    $0x4,%eax
  802705:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80270a:	8b 00                	mov    (%eax),%eax
  80270c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80270f:	89 50 06             	mov    %edx,0x6(%eax)
  802712:	eb 12                	jmp    802726 <alloc_block+0x3a1>
  802714:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802717:	48                   	dec    %eax
  802718:	c1 e0 04             	shl    $0x4,%eax
  80271b:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802721:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802724:	89 02                	mov    %eax,(%edx)
  802726:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802729:	48                   	dec    %eax
  80272a:	c1 e0 04             	shl    $0x4,%eax
  80272d:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802733:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802736:	89 02                	mov    %eax,(%edx)
  802738:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80273b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802742:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802745:	48                   	dec    %eax
  802746:	89 c2                	mov    %eax,%edx
  802748:	c1 e2 04             	shl    $0x4,%edx
  80274b:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802751:	8b 12                	mov    (%edx),%edx
  802753:	42                   	inc    %edx
  802754:	c1 e0 04             	shl    $0x4,%eax
  802757:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80275c:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80275e:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802761:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802764:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802767:	0f 87 c5 fd ff ff    	ja     802532 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80276d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802770:	c1 e0 04             	shl    $0x4,%eax
  802773:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802778:	8b 00                	mov    (%eax),%eax
  80277a:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80277d:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802781:	75 14                	jne    802797 <alloc_block+0x412>
  802783:	83 ec 04             	sub    $0x4,%esp
  802786:	68 e3 34 80 00       	push   $0x8034e3
  80278b:	6a 6e                	push   $0x6e
  80278d:	68 cb 34 80 00       	push   $0x8034cb
  802792:	e8 35 dc ff ff       	call   8003cc <_panic>
  802797:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80279a:	8b 40 02             	mov    0x2(%eax),%eax
  80279d:	85 c0                	test   %eax,%eax
  80279f:	74 11                	je     8027b2 <alloc_block+0x42d>
  8027a1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027a4:	8b 40 02             	mov    0x2(%eax),%eax
  8027a7:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027aa:	8b 52 06             	mov    0x6(%edx),%edx
  8027ad:	89 50 06             	mov    %edx,0x6(%eax)
  8027b0:	eb 14                	jmp    8027c6 <alloc_block+0x441>
  8027b2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027b5:	8b 40 06             	mov    0x6(%eax),%eax
  8027b8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027bb:	c1 e2 04             	shl    $0x4,%edx
  8027be:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8027c4:	89 02                	mov    %eax,(%edx)
  8027c6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027c9:	8b 40 06             	mov    0x6(%eax),%eax
  8027cc:	85 c0                	test   %eax,%eax
  8027ce:	74 11                	je     8027e1 <alloc_block+0x45c>
  8027d0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027d3:	8b 40 06             	mov    0x6(%eax),%eax
  8027d6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027d9:	8b 52 02             	mov    0x2(%edx),%edx
  8027dc:	89 50 02             	mov    %edx,0x2(%eax)
  8027df:	eb 14                	jmp    8027f5 <alloc_block+0x470>
  8027e1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027e4:	8b 40 02             	mov    0x2(%eax),%eax
  8027e7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027ea:	c1 e2 04             	shl    $0x4,%edx
  8027ed:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8027f3:	89 02                	mov    %eax,(%edx)
  8027f5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027f8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8027ff:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802802:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802809:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80280c:	c1 e0 04             	shl    $0x4,%eax
  80280f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802814:	8b 00                	mov    (%eax),%eax
  802816:	8d 50 ff             	lea    -0x1(%eax),%edx
  802819:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80281c:	c1 e0 04             	shl    $0x4,%eax
  80281f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802824:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802826:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802829:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80282d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802830:	83 c0 0a             	add    $0xa,%eax
  802833:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802836:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802839:	c9                   	leave  
  80283a:	c3                   	ret    

0080283b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80283b:	55                   	push   %ebp
  80283c:	89 e5                	mov    %esp,%ebp
  80283e:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802841:	8b 45 08             	mov    0x8(%ebp),%eax
  802844:	83 e8 0a             	sub    $0xa,%eax
  802847:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80284a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80284d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802850:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802853:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802857:	e9 1a 01 00 00       	jmp    802976 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80285c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80285f:	83 c0 0a             	add    $0xa,%eax
  802862:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802865:	ff 75 ec             	pushl  -0x14(%ebp)
  802868:	e8 e8 fa ff ff       	call   802355 <get_block_size>
  80286d:	83 c4 04             	add    $0x4,%esp
  802870:	33 45 f4             	xor    -0xc(%ebp),%eax
  802873:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802876:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802879:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80287c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80287f:	8a 40 01             	mov    0x1(%eax),%al
  802882:	3c 01                	cmp    $0x1,%al
  802884:	0f 85 f9 00 00 00    	jne    802983 <free_block+0x148>
  80288a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80288d:	8a 10                	mov    (%eax),%dl
  80288f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802892:	8a 00                	mov    (%eax),%al
  802894:	38 c2                	cmp    %al,%dl
  802896:	0f 85 e7 00 00 00    	jne    802983 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80289c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80289f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028a2:	73 06                	jae    8028aa <free_block+0x6f>
  8028a4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8028aa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028ae:	75 17                	jne    8028c7 <free_block+0x8c>
  8028b0:	83 ec 04             	sub    $0x4,%esp
  8028b3:	68 e3 34 80 00       	push   $0x8034e3
  8028b8:	68 83 00 00 00       	push   $0x83
  8028bd:	68 cb 34 80 00       	push   $0x8034cb
  8028c2:	e8 05 db ff ff       	call   8003cc <_panic>
  8028c7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ca:	8b 40 02             	mov    0x2(%eax),%eax
  8028cd:	85 c0                	test   %eax,%eax
  8028cf:	74 11                	je     8028e2 <free_block+0xa7>
  8028d1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028d4:	8b 40 02             	mov    0x2(%eax),%eax
  8028d7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028da:	8b 52 06             	mov    0x6(%edx),%edx
  8028dd:	89 50 06             	mov    %edx,0x6(%eax)
  8028e0:	eb 19                	jmp    8028fb <free_block+0xc0>
  8028e2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028e5:	8a 00                	mov    (%eax),%al
  8028e7:	0f b6 d0             	movzbl %al,%edx
  8028ea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ed:	8b 40 06             	mov    0x6(%eax),%eax
  8028f0:	c1 e2 04             	shl    $0x4,%edx
  8028f3:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8028f9:	89 02                	mov    %eax,(%edx)
  8028fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028fe:	8b 40 06             	mov    0x6(%eax),%eax
  802901:	85 c0                	test   %eax,%eax
  802903:	74 11                	je     802916 <free_block+0xdb>
  802905:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802908:	8b 40 06             	mov    0x6(%eax),%eax
  80290b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80290e:	8b 52 02             	mov    0x2(%edx),%edx
  802911:	89 50 02             	mov    %edx,0x2(%eax)
  802914:	eb 19                	jmp    80292f <free_block+0xf4>
  802916:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802919:	8a 00                	mov    (%eax),%al
  80291b:	0f b6 d0             	movzbl %al,%edx
  80291e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802921:	8b 40 02             	mov    0x2(%eax),%eax
  802924:	c1 e2 04             	shl    $0x4,%edx
  802927:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  80292d:	89 02                	mov    %eax,(%edx)
  80292f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802932:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802939:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80293c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802943:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802946:	8a 00                	mov    (%eax),%al
  802948:	0f b6 c0             	movzbl %al,%eax
  80294b:	89 c2                	mov    %eax,%edx
  80294d:	c1 e2 04             	shl    $0x4,%edx
  802950:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802956:	8b 12                	mov    (%edx),%edx
  802958:	4a                   	dec    %edx
  802959:	c1 e0 04             	shl    $0x4,%eax
  80295c:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802961:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802963:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802966:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802969:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80296c:	8a 00                	mov    (%eax),%al
  80296e:	8d 50 01             	lea    0x1(%eax),%edx
  802971:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802974:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802976:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802979:	8a 00                	mov    (%eax),%al
  80297b:	3c 0b                	cmp    $0xb,%al
  80297d:	0f 86 d9 fe ff ff    	jbe    80285c <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802983:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802986:	8a 00                	mov    (%eax),%al
  802988:	3c 0b                	cmp    $0xb,%al
  80298a:	76 1c                	jbe    8029a8 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80298c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80298f:	83 c0 0a             	add    $0xa,%eax
  802992:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802995:	83 ec 0c             	sub    $0xc,%esp
  802998:	ff 75 e0             	pushl  -0x20(%ebp)
  80299b:	e8 b9 ed ff ff       	call   801759 <delete_buddy_space>
  8029a0:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8029a3:	e9 af 00 00 00       	jmp    802a57 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8029a8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029ac:	75 17                	jne    8029c5 <free_block+0x18a>
  8029ae:	83 ec 04             	sub    $0x4,%esp
  8029b1:	68 a8 34 80 00       	push   $0x8034a8
  8029b6:	68 8d 00 00 00       	push   $0x8d
  8029bb:	68 cb 34 80 00       	push   $0x8034cb
  8029c0:	e8 07 da ff ff       	call   8003cc <_panic>
  8029c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029c8:	8a 00                	mov    (%eax),%al
  8029ca:	0f b6 c0             	movzbl %al,%eax
  8029cd:	c1 e0 04             	shl    $0x4,%eax
  8029d0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8029d5:	8b 10                	mov    (%eax),%edx
  8029d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029da:	89 50 02             	mov    %edx,0x2(%eax)
  8029dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e0:	8b 40 02             	mov    0x2(%eax),%eax
  8029e3:	85 c0                	test   %eax,%eax
  8029e5:	74 1a                	je     802a01 <free_block+0x1c6>
  8029e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ea:	8a 00                	mov    (%eax),%al
  8029ec:	0f b6 c0             	movzbl %al,%eax
  8029ef:	c1 e0 04             	shl    $0x4,%eax
  8029f2:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8029f7:	8b 00                	mov    (%eax),%eax
  8029f9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8029fc:	89 50 06             	mov    %edx,0x6(%eax)
  8029ff:	eb 16                	jmp    802a17 <free_block+0x1dc>
  802a01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a04:	8a 00                	mov    (%eax),%al
  802a06:	0f b6 c0             	movzbl %al,%eax
  802a09:	c1 e0 04             	shl    $0x4,%eax
  802a0c:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802a12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a15:	89 02                	mov    %eax,(%edx)
  802a17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a1a:	8a 00                	mov    (%eax),%al
  802a1c:	0f b6 c0             	movzbl %al,%eax
  802a1f:	c1 e0 04             	shl    $0x4,%eax
  802a22:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802a28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a2b:	89 02                	mov    %eax,(%edx)
  802a2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a30:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a37:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3a:	8a 00                	mov    (%eax),%al
  802a3c:	0f b6 c0             	movzbl %al,%eax
  802a3f:	89 c2                	mov    %eax,%edx
  802a41:	c1 e2 04             	shl    $0x4,%edx
  802a44:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802a4a:	8b 12                	mov    (%edx),%edx
  802a4c:	42                   	inc    %edx
  802a4d:	c1 e0 04             	shl    $0x4,%eax
  802a50:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a55:	89 10                	mov    %edx,(%eax)
}
  802a57:	90                   	nop
  802a58:	c9                   	leave  
  802a59:	c3                   	ret    

00802a5a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a5a:	55                   	push   %ebp
  802a5b:	89 e5                	mov    %esp,%ebp
  802a5d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802a60:	83 ec 04             	sub    $0x4,%esp
  802a63:	68 04 35 80 00       	push   $0x803504
  802a68:	68 9c 00 00 00       	push   $0x9c
  802a6d:	68 cb 34 80 00       	push   $0x8034cb
  802a72:	e8 55 d9 ff ff       	call   8003cc <_panic>
  802a77:	90                   	nop

00802a78 <__udivdi3>:
  802a78:	55                   	push   %ebp
  802a79:	57                   	push   %edi
  802a7a:	56                   	push   %esi
  802a7b:	53                   	push   %ebx
  802a7c:	83 ec 1c             	sub    $0x1c,%esp
  802a7f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802a83:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802a87:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802a8b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802a8f:	89 ca                	mov    %ecx,%edx
  802a91:	89 f8                	mov    %edi,%eax
  802a93:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802a97:	85 f6                	test   %esi,%esi
  802a99:	75 2d                	jne    802ac8 <__udivdi3+0x50>
  802a9b:	39 cf                	cmp    %ecx,%edi
  802a9d:	77 65                	ja     802b04 <__udivdi3+0x8c>
  802a9f:	89 fd                	mov    %edi,%ebp
  802aa1:	85 ff                	test   %edi,%edi
  802aa3:	75 0b                	jne    802ab0 <__udivdi3+0x38>
  802aa5:	b8 01 00 00 00       	mov    $0x1,%eax
  802aaa:	31 d2                	xor    %edx,%edx
  802aac:	f7 f7                	div    %edi
  802aae:	89 c5                	mov    %eax,%ebp
  802ab0:	31 d2                	xor    %edx,%edx
  802ab2:	89 c8                	mov    %ecx,%eax
  802ab4:	f7 f5                	div    %ebp
  802ab6:	89 c1                	mov    %eax,%ecx
  802ab8:	89 d8                	mov    %ebx,%eax
  802aba:	f7 f5                	div    %ebp
  802abc:	89 cf                	mov    %ecx,%edi
  802abe:	89 fa                	mov    %edi,%edx
  802ac0:	83 c4 1c             	add    $0x1c,%esp
  802ac3:	5b                   	pop    %ebx
  802ac4:	5e                   	pop    %esi
  802ac5:	5f                   	pop    %edi
  802ac6:	5d                   	pop    %ebp
  802ac7:	c3                   	ret    
  802ac8:	39 ce                	cmp    %ecx,%esi
  802aca:	77 28                	ja     802af4 <__udivdi3+0x7c>
  802acc:	0f bd fe             	bsr    %esi,%edi
  802acf:	83 f7 1f             	xor    $0x1f,%edi
  802ad2:	75 40                	jne    802b14 <__udivdi3+0x9c>
  802ad4:	39 ce                	cmp    %ecx,%esi
  802ad6:	72 0a                	jb     802ae2 <__udivdi3+0x6a>
  802ad8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802adc:	0f 87 9e 00 00 00    	ja     802b80 <__udivdi3+0x108>
  802ae2:	b8 01 00 00 00       	mov    $0x1,%eax
  802ae7:	89 fa                	mov    %edi,%edx
  802ae9:	83 c4 1c             	add    $0x1c,%esp
  802aec:	5b                   	pop    %ebx
  802aed:	5e                   	pop    %esi
  802aee:	5f                   	pop    %edi
  802aef:	5d                   	pop    %ebp
  802af0:	c3                   	ret    
  802af1:	8d 76 00             	lea    0x0(%esi),%esi
  802af4:	31 ff                	xor    %edi,%edi
  802af6:	31 c0                	xor    %eax,%eax
  802af8:	89 fa                	mov    %edi,%edx
  802afa:	83 c4 1c             	add    $0x1c,%esp
  802afd:	5b                   	pop    %ebx
  802afe:	5e                   	pop    %esi
  802aff:	5f                   	pop    %edi
  802b00:	5d                   	pop    %ebp
  802b01:	c3                   	ret    
  802b02:	66 90                	xchg   %ax,%ax
  802b04:	89 d8                	mov    %ebx,%eax
  802b06:	f7 f7                	div    %edi
  802b08:	31 ff                	xor    %edi,%edi
  802b0a:	89 fa                	mov    %edi,%edx
  802b0c:	83 c4 1c             	add    $0x1c,%esp
  802b0f:	5b                   	pop    %ebx
  802b10:	5e                   	pop    %esi
  802b11:	5f                   	pop    %edi
  802b12:	5d                   	pop    %ebp
  802b13:	c3                   	ret    
  802b14:	bd 20 00 00 00       	mov    $0x20,%ebp
  802b19:	89 eb                	mov    %ebp,%ebx
  802b1b:	29 fb                	sub    %edi,%ebx
  802b1d:	89 f9                	mov    %edi,%ecx
  802b1f:	d3 e6                	shl    %cl,%esi
  802b21:	89 c5                	mov    %eax,%ebp
  802b23:	88 d9                	mov    %bl,%cl
  802b25:	d3 ed                	shr    %cl,%ebp
  802b27:	89 e9                	mov    %ebp,%ecx
  802b29:	09 f1                	or     %esi,%ecx
  802b2b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802b2f:	89 f9                	mov    %edi,%ecx
  802b31:	d3 e0                	shl    %cl,%eax
  802b33:	89 c5                	mov    %eax,%ebp
  802b35:	89 d6                	mov    %edx,%esi
  802b37:	88 d9                	mov    %bl,%cl
  802b39:	d3 ee                	shr    %cl,%esi
  802b3b:	89 f9                	mov    %edi,%ecx
  802b3d:	d3 e2                	shl    %cl,%edx
  802b3f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b43:	88 d9                	mov    %bl,%cl
  802b45:	d3 e8                	shr    %cl,%eax
  802b47:	09 c2                	or     %eax,%edx
  802b49:	89 d0                	mov    %edx,%eax
  802b4b:	89 f2                	mov    %esi,%edx
  802b4d:	f7 74 24 0c          	divl   0xc(%esp)
  802b51:	89 d6                	mov    %edx,%esi
  802b53:	89 c3                	mov    %eax,%ebx
  802b55:	f7 e5                	mul    %ebp
  802b57:	39 d6                	cmp    %edx,%esi
  802b59:	72 19                	jb     802b74 <__udivdi3+0xfc>
  802b5b:	74 0b                	je     802b68 <__udivdi3+0xf0>
  802b5d:	89 d8                	mov    %ebx,%eax
  802b5f:	31 ff                	xor    %edi,%edi
  802b61:	e9 58 ff ff ff       	jmp    802abe <__udivdi3+0x46>
  802b66:	66 90                	xchg   %ax,%ax
  802b68:	8b 54 24 08          	mov    0x8(%esp),%edx
  802b6c:	89 f9                	mov    %edi,%ecx
  802b6e:	d3 e2                	shl    %cl,%edx
  802b70:	39 c2                	cmp    %eax,%edx
  802b72:	73 e9                	jae    802b5d <__udivdi3+0xe5>
  802b74:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802b77:	31 ff                	xor    %edi,%edi
  802b79:	e9 40 ff ff ff       	jmp    802abe <__udivdi3+0x46>
  802b7e:	66 90                	xchg   %ax,%ax
  802b80:	31 c0                	xor    %eax,%eax
  802b82:	e9 37 ff ff ff       	jmp    802abe <__udivdi3+0x46>
  802b87:	90                   	nop

00802b88 <__umoddi3>:
  802b88:	55                   	push   %ebp
  802b89:	57                   	push   %edi
  802b8a:	56                   	push   %esi
  802b8b:	53                   	push   %ebx
  802b8c:	83 ec 1c             	sub    $0x1c,%esp
  802b8f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802b93:	8b 74 24 34          	mov    0x34(%esp),%esi
  802b97:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802b9b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802b9f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802ba3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802ba7:	89 f3                	mov    %esi,%ebx
  802ba9:	89 fa                	mov    %edi,%edx
  802bab:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802baf:	89 34 24             	mov    %esi,(%esp)
  802bb2:	85 c0                	test   %eax,%eax
  802bb4:	75 1a                	jne    802bd0 <__umoddi3+0x48>
  802bb6:	39 f7                	cmp    %esi,%edi
  802bb8:	0f 86 a2 00 00 00    	jbe    802c60 <__umoddi3+0xd8>
  802bbe:	89 c8                	mov    %ecx,%eax
  802bc0:	89 f2                	mov    %esi,%edx
  802bc2:	f7 f7                	div    %edi
  802bc4:	89 d0                	mov    %edx,%eax
  802bc6:	31 d2                	xor    %edx,%edx
  802bc8:	83 c4 1c             	add    $0x1c,%esp
  802bcb:	5b                   	pop    %ebx
  802bcc:	5e                   	pop    %esi
  802bcd:	5f                   	pop    %edi
  802bce:	5d                   	pop    %ebp
  802bcf:	c3                   	ret    
  802bd0:	39 f0                	cmp    %esi,%eax
  802bd2:	0f 87 ac 00 00 00    	ja     802c84 <__umoddi3+0xfc>
  802bd8:	0f bd e8             	bsr    %eax,%ebp
  802bdb:	83 f5 1f             	xor    $0x1f,%ebp
  802bde:	0f 84 ac 00 00 00    	je     802c90 <__umoddi3+0x108>
  802be4:	bf 20 00 00 00       	mov    $0x20,%edi
  802be9:	29 ef                	sub    %ebp,%edi
  802beb:	89 fe                	mov    %edi,%esi
  802bed:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802bf1:	89 e9                	mov    %ebp,%ecx
  802bf3:	d3 e0                	shl    %cl,%eax
  802bf5:	89 d7                	mov    %edx,%edi
  802bf7:	89 f1                	mov    %esi,%ecx
  802bf9:	d3 ef                	shr    %cl,%edi
  802bfb:	09 c7                	or     %eax,%edi
  802bfd:	89 e9                	mov    %ebp,%ecx
  802bff:	d3 e2                	shl    %cl,%edx
  802c01:	89 14 24             	mov    %edx,(%esp)
  802c04:	89 d8                	mov    %ebx,%eax
  802c06:	d3 e0                	shl    %cl,%eax
  802c08:	89 c2                	mov    %eax,%edx
  802c0a:	8b 44 24 08          	mov    0x8(%esp),%eax
  802c0e:	d3 e0                	shl    %cl,%eax
  802c10:	89 44 24 04          	mov    %eax,0x4(%esp)
  802c14:	8b 44 24 08          	mov    0x8(%esp),%eax
  802c18:	89 f1                	mov    %esi,%ecx
  802c1a:	d3 e8                	shr    %cl,%eax
  802c1c:	09 d0                	or     %edx,%eax
  802c1e:	d3 eb                	shr    %cl,%ebx
  802c20:	89 da                	mov    %ebx,%edx
  802c22:	f7 f7                	div    %edi
  802c24:	89 d3                	mov    %edx,%ebx
  802c26:	f7 24 24             	mull   (%esp)
  802c29:	89 c6                	mov    %eax,%esi
  802c2b:	89 d1                	mov    %edx,%ecx
  802c2d:	39 d3                	cmp    %edx,%ebx
  802c2f:	0f 82 87 00 00 00    	jb     802cbc <__umoddi3+0x134>
  802c35:	0f 84 91 00 00 00    	je     802ccc <__umoddi3+0x144>
  802c3b:	8b 54 24 04          	mov    0x4(%esp),%edx
  802c3f:	29 f2                	sub    %esi,%edx
  802c41:	19 cb                	sbb    %ecx,%ebx
  802c43:	89 d8                	mov    %ebx,%eax
  802c45:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802c49:	d3 e0                	shl    %cl,%eax
  802c4b:	89 e9                	mov    %ebp,%ecx
  802c4d:	d3 ea                	shr    %cl,%edx
  802c4f:	09 d0                	or     %edx,%eax
  802c51:	89 e9                	mov    %ebp,%ecx
  802c53:	d3 eb                	shr    %cl,%ebx
  802c55:	89 da                	mov    %ebx,%edx
  802c57:	83 c4 1c             	add    $0x1c,%esp
  802c5a:	5b                   	pop    %ebx
  802c5b:	5e                   	pop    %esi
  802c5c:	5f                   	pop    %edi
  802c5d:	5d                   	pop    %ebp
  802c5e:	c3                   	ret    
  802c5f:	90                   	nop
  802c60:	89 fd                	mov    %edi,%ebp
  802c62:	85 ff                	test   %edi,%edi
  802c64:	75 0b                	jne    802c71 <__umoddi3+0xe9>
  802c66:	b8 01 00 00 00       	mov    $0x1,%eax
  802c6b:	31 d2                	xor    %edx,%edx
  802c6d:	f7 f7                	div    %edi
  802c6f:	89 c5                	mov    %eax,%ebp
  802c71:	89 f0                	mov    %esi,%eax
  802c73:	31 d2                	xor    %edx,%edx
  802c75:	f7 f5                	div    %ebp
  802c77:	89 c8                	mov    %ecx,%eax
  802c79:	f7 f5                	div    %ebp
  802c7b:	89 d0                	mov    %edx,%eax
  802c7d:	e9 44 ff ff ff       	jmp    802bc6 <__umoddi3+0x3e>
  802c82:	66 90                	xchg   %ax,%ax
  802c84:	89 c8                	mov    %ecx,%eax
  802c86:	89 f2                	mov    %esi,%edx
  802c88:	83 c4 1c             	add    $0x1c,%esp
  802c8b:	5b                   	pop    %ebx
  802c8c:	5e                   	pop    %esi
  802c8d:	5f                   	pop    %edi
  802c8e:	5d                   	pop    %ebp
  802c8f:	c3                   	ret    
  802c90:	3b 04 24             	cmp    (%esp),%eax
  802c93:	72 06                	jb     802c9b <__umoddi3+0x113>
  802c95:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802c99:	77 0f                	ja     802caa <__umoddi3+0x122>
  802c9b:	89 f2                	mov    %esi,%edx
  802c9d:	29 f9                	sub    %edi,%ecx
  802c9f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802ca3:	89 14 24             	mov    %edx,(%esp)
  802ca6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802caa:	8b 44 24 04          	mov    0x4(%esp),%eax
  802cae:	8b 14 24             	mov    (%esp),%edx
  802cb1:	83 c4 1c             	add    $0x1c,%esp
  802cb4:	5b                   	pop    %ebx
  802cb5:	5e                   	pop    %esi
  802cb6:	5f                   	pop    %edi
  802cb7:	5d                   	pop    %ebp
  802cb8:	c3                   	ret    
  802cb9:	8d 76 00             	lea    0x0(%esi),%esi
  802cbc:	2b 04 24             	sub    (%esp),%eax
  802cbf:	19 fa                	sbb    %edi,%edx
  802cc1:	89 d1                	mov    %edx,%ecx
  802cc3:	89 c6                	mov    %eax,%esi
  802cc5:	e9 71 ff ff ff       	jmp    802c3b <__umoddi3+0xb3>
  802cca:	66 90                	xchg   %ax,%ax
  802ccc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802cd0:	72 ea                	jb     802cbc <__umoddi3+0x134>
  802cd2:	89 d9                	mov    %ebx,%ecx
  802cd4:	e9 62 ff ff ff       	jmp    802c3b <__umoddi3+0xb3>
