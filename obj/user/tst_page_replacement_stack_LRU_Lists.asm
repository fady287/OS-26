
obj/user/tst_page_replacement_stack_LRU_Lists:     file format elf32-i386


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
  800031:	e8 f5 00 00 00       	call   80012b <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

#include <inc/lib.h>
extern volatile bool printStats;

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	53                   	push   %ebx
  80003c:	81 ec 14 a0 00 00    	sub    $0xa014,%esp
	printStats = 0;
  800042:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  800049:	00 00 00 

	char arr[PAGE_SIZE*10];

	uint32 kilo = 1024;
  80004c:	c7 45 f0 00 04 00 00 	movl   $0x400,-0x10(%ebp)

//	cprintf("envID = %d\n",envID);

	int freePages = sys_calculate_free_frames();
  800053:	e8 22 16 00 00       	call   80167a <sys_calculate_free_frames>
  800058:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages();
  80005b:	e8 65 16 00 00       	call   8016c5 <sys_pf_calculate_allocated_pages>
  800060:	89 45 e8             	mov    %eax,-0x18(%ebp)

	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  800063:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80006a:	eb 15                	jmp    800081 <_main+0x49>
		arr[i] = 'A' ;
  80006c:	8d 95 e8 5f ff ff    	lea    -0xa018(%ebp),%edx
  800072:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800075:	01 d0                	add    %edx,%eax
  800077:	c6 00 41             	movb   $0x41,(%eax)

	int freePages = sys_calculate_free_frames();
	int usedDiskPages = sys_pf_calculate_allocated_pages();

	int i ;
	for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  80007a:	81 45 f4 00 08 00 00 	addl   $0x800,-0xc(%ebp)
  800081:	81 7d f4 ff 9f 00 00 	cmpl   $0x9fff,-0xc(%ebp)
  800088:	7e e2                	jle    80006c <_main+0x34>
		arr[i] = 'A' ;


	//("checking REPLACEMENT fault handling of STACK pages... \n");
	{
		for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  80008a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800091:	eb 2c                	jmp    8000bf <_main+0x87>
			if( arr[i] != 'A') panic("modified stack page(s) not restored correctly");
  800093:	8d 95 e8 5f ff ff    	lea    -0xa018(%ebp),%edx
  800099:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80009c:	01 d0                	add    %edx,%eax
  80009e:	8a 00                	mov    (%eax),%al
  8000a0:	3c 41                	cmp    $0x41,%al
  8000a2:	74 14                	je     8000b8 <_main+0x80>
  8000a4:	83 ec 04             	sub    $0x4,%esp
  8000a7:	68 40 1d 80 00       	push   $0x801d40
  8000ac:	6a 1e                	push   $0x1e
  8000ae:	68 70 1d 80 00       	push   $0x801d70
  8000b3:	e8 f0 02 00 00       	call   8003a8 <_panic>
		arr[i] = 'A' ;


	//("checking REPLACEMENT fault handling of STACK pages... \n");
	{
		for (i = 0 ; i < PAGE_SIZE*10 ; i+=PAGE_SIZE/2)
  8000b8:	81 45 f4 00 08 00 00 	addl   $0x800,-0xc(%ebp)
  8000bf:	81 7d f4 ff 9f 00 00 	cmpl   $0x9fff,-0xc(%ebp)
  8000c6:	7e cb                	jle    800093 <_main+0x5b>
			if( arr[i] != 'A') panic("modified stack page(s) not restored correctly");

		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) != 10) panic("Unexpected extra/less pages have been added to page file");
  8000c8:	e8 f8 15 00 00       	call   8016c5 <sys_pf_calculate_allocated_pages>
  8000cd:	2b 45 e8             	sub    -0x18(%ebp),%eax
  8000d0:	83 f8 0a             	cmp    $0xa,%eax
  8000d3:	74 14                	je     8000e9 <_main+0xb1>
  8000d5:	83 ec 04             	sub    $0x4,%esp
  8000d8:	68 9c 1d 80 00       	push   $0x801d9c
  8000dd:	6a 20                	push   $0x20
  8000df:	68 70 1d 80 00       	push   $0x801d70
  8000e4:	e8 bf 02 00 00       	call   8003a8 <_panic>

		if( (freePages - (sys_calculate_free_frames() + sys_calculate_modified_frames())) != 0 ) panic("Extra memory are wrongly allocated... It's REplacement: expected that no extra frames are allocated");
  8000e9:	e8 8c 15 00 00       	call   80167a <sys_calculate_free_frames>
  8000ee:	89 c3                	mov    %eax,%ebx
  8000f0:	e8 9e 15 00 00       	call   801693 <sys_calculate_modified_frames>
  8000f5:	8d 14 03             	lea    (%ebx,%eax,1),%edx
  8000f8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000fb:	39 c2                	cmp    %eax,%edx
  8000fd:	74 14                	je     800113 <_main+0xdb>
  8000ff:	83 ec 04             	sub    $0x4,%esp
  800102:	68 d8 1d 80 00       	push   $0x801dd8
  800107:	6a 22                	push   $0x22
  800109:	68 70 1d 80 00       	push   $0x801d70
  80010e:	e8 95 02 00 00       	call   8003a8 <_panic>
	}

	cprintf_colored(TEXT_light_green, "%~Congratulations... stack pages created, modified and read successfully\n");
  800113:	83 ec 08             	sub    $0x8,%esp
  800116:	68 3c 1e 80 00       	push   $0x801e3c
  80011b:	6a 0a                	push   $0xa
  80011d:	e8 81 05 00 00       	call   8006a3 <cprintf_colored>
  800122:	83 c4 10             	add    $0x10,%esp


	return;
  800125:	90                   	nop
}
  800126:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800129:	c9                   	leave  
  80012a:	c3                   	ret    

0080012b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80012b:	55                   	push   %ebp
  80012c:	89 e5                	mov    %esp,%ebp
  80012e:	57                   	push   %edi
  80012f:	56                   	push   %esi
  800130:	53                   	push   %ebx
  800131:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800137:	e8 06 17 00 00       	call   801842 <sys_getenvindex>
  80013c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80013f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800142:	89 d0                	mov    %edx,%eax
  800144:	c1 e0 03             	shl    $0x3,%eax
  800147:	01 d0                	add    %edx,%eax
  800149:	c1 e0 07             	shl    $0x7,%eax
  80014c:	01 d0                	add    %edx,%eax
  80014e:	c1 e0 02             	shl    $0x2,%eax
  800151:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800156:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80015b:	a1 20 30 80 00       	mov    0x803020,%eax
  800160:	8a 40 18             	mov    0x18(%eax),%al
  800163:	84 c0                	test   %al,%al
  800165:	74 0d                	je     800174 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800167:	a1 20 30 80 00       	mov    0x803020,%eax
  80016c:	83 c0 18             	add    $0x18,%eax
  80016f:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800174:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800178:	7e 0a                	jle    800184 <libmain+0x59>
		binaryname = argv[0];
  80017a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80017d:	8b 00                	mov    (%eax),%eax
  80017f:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800184:	83 ec 08             	sub    $0x8,%esp
  800187:	ff 75 0c             	pushl  0xc(%ebp)
  80018a:	ff 75 08             	pushl  0x8(%ebp)
  80018d:	e8 a6 fe ff ff       	call   800038 <_main>
  800192:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800195:	a1 00 30 80 00       	mov    0x803000,%eax
  80019a:	85 c0                	test   %eax,%eax
  80019c:	0f 84 d4 01 00 00    	je     800376 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001a2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001a8:	bb 03 20 80 00       	mov    $0x802003,%ebx
  8001ad:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001b2:	89 c7                	mov    %eax,%edi
  8001b4:	89 de                	mov    %ebx,%esi
  8001b6:	89 d1                	mov    %edx,%ecx
  8001b8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001ba:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8001c0:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001c5:	b0 00                	mov    $0x0,%al
  8001c7:	89 d7                	mov    %edx,%edi
  8001c9:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001cb:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001d2:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001d5:	83 ec 08             	sub    $0x8,%esp
  8001d8:	50                   	push   %eax
  8001d9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001df:	50                   	push   %eax
  8001e0:	e8 5d 18 00 00       	call   801a42 <sys_utilities>
  8001e5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001e8:	e8 dd 13 00 00       	call   8015ca <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001ed:	83 ec 0c             	sub    $0xc,%esp
  8001f0:	68 a0 1e 80 00       	push   $0x801ea0
  8001f5:	e8 7c 04 00 00       	call   800676 <cprintf>
  8001fa:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001fd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800200:	85 c0                	test   %eax,%eax
  800202:	74 58                	je     80025c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800204:	e8 57 18 00 00       	call   801a60 <sys_get_optimal_num_faults>
  800209:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80020c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800212:	bb 67 20 80 00       	mov    $0x802067,%ebx
  800217:	ba 11 00 00 00       	mov    $0x11,%edx
  80021c:	89 c7                	mov    %eax,%edi
  80021e:	89 de                	mov    %ebx,%esi
  800220:	89 d1                	mov    %edx,%ecx
  800222:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800224:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800227:	b9 53 00 00 00       	mov    $0x53,%ecx
  80022c:	b0 00                	mov    $0x0,%al
  80022e:	89 d7                	mov    %edx,%edi
  800230:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800232:	83 ec 08             	sub    $0x8,%esp
  800235:	ff 75 dc             	pushl  -0x24(%ebp)
  800238:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80023e:	50                   	push   %eax
  80023f:	e8 fe 17 00 00       	call   801a42 <sys_utilities>
  800244:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800247:	83 ec 08             	sub    $0x8,%esp
  80024a:	ff 75 dc             	pushl  -0x24(%ebp)
  80024d:	68 c8 1e 80 00       	push   $0x801ec8
  800252:	e8 1f 04 00 00       	call   800676 <cprintf>
  800257:	83 c4 10             	add    $0x10,%esp
  80025a:	eb 59                	jmp    8002b5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80025c:	a1 20 30 80 00       	mov    0x803020,%eax
  800261:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800267:	a1 20 30 80 00       	mov    0x803020,%eax
  80026c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800272:	83 ec 04             	sub    $0x4,%esp
  800275:	52                   	push   %edx
  800276:	50                   	push   %eax
  800277:	68 ec 1e 80 00       	push   $0x801eec
  80027c:	e8 f5 03 00 00       	call   800676 <cprintf>
  800281:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800284:	a1 20 30 80 00       	mov    0x803020,%eax
  800289:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80028f:	a1 20 30 80 00       	mov    0x803020,%eax
  800294:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80029a:	a1 20 30 80 00       	mov    0x803020,%eax
  80029f:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002a5:	51                   	push   %ecx
  8002a6:	52                   	push   %edx
  8002a7:	50                   	push   %eax
  8002a8:	68 18 1f 80 00       	push   $0x801f18
  8002ad:	e8 c4 03 00 00       	call   800676 <cprintf>
  8002b2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002b5:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ba:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8002c0:	83 ec 08             	sub    $0x8,%esp
  8002c3:	50                   	push   %eax
  8002c4:	68 75 1f 80 00       	push   $0x801f75
  8002c9:	e8 a8 03 00 00       	call   800676 <cprintf>
  8002ce:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002d1:	83 ec 0c             	sub    $0xc,%esp
  8002d4:	68 8e 1f 80 00       	push   $0x801f8e
  8002d9:	e8 98 03 00 00       	call   800676 <cprintf>
  8002de:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002e1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002e8:	eb 29                	jmp    800313 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002ea:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ef:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002f2:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002f8:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8002fc:	83 ec 04             	sub    $0x4,%esp
  8002ff:	50                   	push   %eax
  800300:	ff 75 e4             	pushl  -0x1c(%ebp)
  800303:	68 aa 1f 80 00       	push   $0x801faa
  800308:	e8 69 03 00 00       	call   800676 <cprintf>
  80030d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800310:	ff 45 e4             	incl   -0x1c(%ebp)
  800313:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800317:	7e d1                	jle    8002ea <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800319:	83 ec 0c             	sub    $0xc,%esp
  80031c:	68 b9 1f 80 00       	push   $0x801fb9
  800321:	e8 50 03 00 00       	call   800676 <cprintf>
  800326:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800329:	a1 20 30 80 00       	mov    0x803020,%eax
  80032e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800334:	83 ec 08             	sub    $0x8,%esp
  800337:	50                   	push   %eax
  800338:	68 c0 1f 80 00       	push   $0x801fc0
  80033d:	e8 34 03 00 00       	call   800676 <cprintf>
  800342:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800345:	a1 20 30 80 00       	mov    0x803020,%eax
  80034a:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800350:	83 ec 08             	sub    $0x8,%esp
  800353:	50                   	push   %eax
  800354:	68 e0 1f 80 00       	push   $0x801fe0
  800359:	e8 18 03 00 00       	call   800676 <cprintf>
  80035e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800361:	83 ec 0c             	sub    $0xc,%esp
  800364:	68 a0 1e 80 00       	push   $0x801ea0
  800369:	e8 08 03 00 00       	call   800676 <cprintf>
  80036e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800371:	e8 6e 12 00 00       	call   8015e4 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800376:	e8 1f 00 00 00       	call   80039a <exit>
}
  80037b:	90                   	nop
  80037c:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80037f:	5b                   	pop    %ebx
  800380:	5e                   	pop    %esi
  800381:	5f                   	pop    %edi
  800382:	5d                   	pop    %ebp
  800383:	c3                   	ret    

00800384 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800384:	55                   	push   %ebp
  800385:	89 e5                	mov    %esp,%ebp
  800387:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80038a:	83 ec 0c             	sub    $0xc,%esp
  80038d:	6a 00                	push   $0x0
  80038f:	e8 7a 14 00 00       	call   80180e <sys_destroy_env>
  800394:	83 c4 10             	add    $0x10,%esp
}
  800397:	90                   	nop
  800398:	c9                   	leave  
  800399:	c3                   	ret    

0080039a <exit>:

void
exit(void)
{
  80039a:	55                   	push   %ebp
  80039b:	89 e5                	mov    %esp,%ebp
  80039d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003a0:	e8 cf 14 00 00       	call   801874 <sys_exit_env>
}
  8003a5:	90                   	nop
  8003a6:	c9                   	leave  
  8003a7:	c3                   	ret    

008003a8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003a8:	55                   	push   %ebp
  8003a9:	89 e5                	mov    %esp,%ebp
  8003ab:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003ae:	8d 45 10             	lea    0x10(%ebp),%eax
  8003b1:	83 c0 04             	add    $0x4,%eax
  8003b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003b7:	a1 28 31 80 00       	mov    0x803128,%eax
  8003bc:	85 c0                	test   %eax,%eax
  8003be:	74 16                	je     8003d6 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003c0:	a1 28 31 80 00       	mov    0x803128,%eax
  8003c5:	83 ec 08             	sub    $0x8,%esp
  8003c8:	50                   	push   %eax
  8003c9:	68 cc 20 80 00       	push   $0x8020cc
  8003ce:	e8 a3 02 00 00       	call   800676 <cprintf>
  8003d3:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003d6:	a1 04 30 80 00       	mov    0x803004,%eax
  8003db:	83 ec 0c             	sub    $0xc,%esp
  8003de:	ff 75 0c             	pushl  0xc(%ebp)
  8003e1:	ff 75 08             	pushl  0x8(%ebp)
  8003e4:	50                   	push   %eax
  8003e5:	68 d4 20 80 00       	push   $0x8020d4
  8003ea:	6a 74                	push   $0x74
  8003ec:	e8 b2 02 00 00       	call   8006a3 <cprintf_colored>
  8003f1:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8003f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8003f7:	83 ec 08             	sub    $0x8,%esp
  8003fa:	ff 75 f4             	pushl  -0xc(%ebp)
  8003fd:	50                   	push   %eax
  8003fe:	e8 04 02 00 00       	call   800607 <vcprintf>
  800403:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800406:	83 ec 08             	sub    $0x8,%esp
  800409:	6a 00                	push   $0x0
  80040b:	68 fc 20 80 00       	push   $0x8020fc
  800410:	e8 f2 01 00 00       	call   800607 <vcprintf>
  800415:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800418:	e8 7d ff ff ff       	call   80039a <exit>

	// should not return here
	while (1) ;
  80041d:	eb fe                	jmp    80041d <_panic+0x75>

0080041f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80041f:	55                   	push   %ebp
  800420:	89 e5                	mov    %esp,%ebp
  800422:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800425:	a1 20 30 80 00       	mov    0x803020,%eax
  80042a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800430:	8b 45 0c             	mov    0xc(%ebp),%eax
  800433:	39 c2                	cmp    %eax,%edx
  800435:	74 14                	je     80044b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800437:	83 ec 04             	sub    $0x4,%esp
  80043a:	68 00 21 80 00       	push   $0x802100
  80043f:	6a 26                	push   $0x26
  800441:	68 4c 21 80 00       	push   $0x80214c
  800446:	e8 5d ff ff ff       	call   8003a8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80044b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800452:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800459:	e9 c5 00 00 00       	jmp    800523 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80045e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800461:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800468:	8b 45 08             	mov    0x8(%ebp),%eax
  80046b:	01 d0                	add    %edx,%eax
  80046d:	8b 00                	mov    (%eax),%eax
  80046f:	85 c0                	test   %eax,%eax
  800471:	75 08                	jne    80047b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800473:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800476:	e9 a5 00 00 00       	jmp    800520 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80047b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800482:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800489:	eb 69                	jmp    8004f4 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80048b:	a1 20 30 80 00       	mov    0x803020,%eax
  800490:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800496:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800499:	89 d0                	mov    %edx,%eax
  80049b:	01 c0                	add    %eax,%eax
  80049d:	01 d0                	add    %edx,%eax
  80049f:	c1 e0 03             	shl    $0x3,%eax
  8004a2:	01 c8                	add    %ecx,%eax
  8004a4:	8a 40 04             	mov    0x4(%eax),%al
  8004a7:	84 c0                	test   %al,%al
  8004a9:	75 46                	jne    8004f1 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004ab:	a1 20 30 80 00       	mov    0x803020,%eax
  8004b0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004b6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004b9:	89 d0                	mov    %edx,%eax
  8004bb:	01 c0                	add    %eax,%eax
  8004bd:	01 d0                	add    %edx,%eax
  8004bf:	c1 e0 03             	shl    $0x3,%eax
  8004c2:	01 c8                	add    %ecx,%eax
  8004c4:	8b 00                	mov    (%eax),%eax
  8004c6:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004c9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004cc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004d1:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004d6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8004dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e0:	01 c8                	add    %ecx,%eax
  8004e2:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004e4:	39 c2                	cmp    %eax,%edx
  8004e6:	75 09                	jne    8004f1 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8004e8:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8004ef:	eb 15                	jmp    800506 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004f1:	ff 45 e8             	incl   -0x18(%ebp)
  8004f4:	a1 20 30 80 00       	mov    0x803020,%eax
  8004f9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8004ff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800502:	39 c2                	cmp    %eax,%edx
  800504:	77 85                	ja     80048b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800506:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80050a:	75 14                	jne    800520 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80050c:	83 ec 04             	sub    $0x4,%esp
  80050f:	68 58 21 80 00       	push   $0x802158
  800514:	6a 3a                	push   $0x3a
  800516:	68 4c 21 80 00       	push   $0x80214c
  80051b:	e8 88 fe ff ff       	call   8003a8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800520:	ff 45 f0             	incl   -0x10(%ebp)
  800523:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800526:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800529:	0f 8c 2f ff ff ff    	jl     80045e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80052f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800536:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80053d:	eb 26                	jmp    800565 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80053f:	a1 20 30 80 00       	mov    0x803020,%eax
  800544:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80054a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80054d:	89 d0                	mov    %edx,%eax
  80054f:	01 c0                	add    %eax,%eax
  800551:	01 d0                	add    %edx,%eax
  800553:	c1 e0 03             	shl    $0x3,%eax
  800556:	01 c8                	add    %ecx,%eax
  800558:	8a 40 04             	mov    0x4(%eax),%al
  80055b:	3c 01                	cmp    $0x1,%al
  80055d:	75 03                	jne    800562 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80055f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800562:	ff 45 e0             	incl   -0x20(%ebp)
  800565:	a1 20 30 80 00       	mov    0x803020,%eax
  80056a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800570:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800573:	39 c2                	cmp    %eax,%edx
  800575:	77 c8                	ja     80053f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800577:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80057a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80057d:	74 14                	je     800593 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80057f:	83 ec 04             	sub    $0x4,%esp
  800582:	68 ac 21 80 00       	push   $0x8021ac
  800587:	6a 44                	push   $0x44
  800589:	68 4c 21 80 00       	push   $0x80214c
  80058e:	e8 15 fe ff ff       	call   8003a8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800593:	90                   	nop
  800594:	c9                   	leave  
  800595:	c3                   	ret    

00800596 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800596:	55                   	push   %ebp
  800597:	89 e5                	mov    %esp,%ebp
  800599:	53                   	push   %ebx
  80059a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80059d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005a0:	8b 00                	mov    (%eax),%eax
  8005a2:	8d 48 01             	lea    0x1(%eax),%ecx
  8005a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005a8:	89 0a                	mov    %ecx,(%edx)
  8005aa:	8b 55 08             	mov    0x8(%ebp),%edx
  8005ad:	88 d1                	mov    %dl,%cl
  8005af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005b2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005b9:	8b 00                	mov    (%eax),%eax
  8005bb:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005c0:	75 30                	jne    8005f2 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005c2:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005c8:	a0 40 30 80 00       	mov    0x803040,%al
  8005cd:	0f b6 c0             	movzbl %al,%eax
  8005d0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005d3:	8b 09                	mov    (%ecx),%ecx
  8005d5:	89 cb                	mov    %ecx,%ebx
  8005d7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005da:	83 c1 08             	add    $0x8,%ecx
  8005dd:	52                   	push   %edx
  8005de:	50                   	push   %eax
  8005df:	53                   	push   %ebx
  8005e0:	51                   	push   %ecx
  8005e1:	e8 a0 0f 00 00       	call   801586 <sys_cputs>
  8005e6:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8005e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ec:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8005f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005f5:	8b 40 04             	mov    0x4(%eax),%eax
  8005f8:	8d 50 01             	lea    0x1(%eax),%edx
  8005fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005fe:	89 50 04             	mov    %edx,0x4(%eax)
}
  800601:	90                   	nop
  800602:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800605:	c9                   	leave  
  800606:	c3                   	ret    

00800607 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800607:	55                   	push   %ebp
  800608:	89 e5                	mov    %esp,%ebp
  80060a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800610:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800617:	00 00 00 
	b.cnt = 0;
  80061a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800621:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800624:	ff 75 0c             	pushl  0xc(%ebp)
  800627:	ff 75 08             	pushl  0x8(%ebp)
  80062a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800630:	50                   	push   %eax
  800631:	68 96 05 80 00       	push   $0x800596
  800636:	e8 5a 02 00 00       	call   800895 <vprintfmt>
  80063b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80063e:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800644:	a0 40 30 80 00       	mov    0x803040,%al
  800649:	0f b6 c0             	movzbl %al,%eax
  80064c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800652:	52                   	push   %edx
  800653:	50                   	push   %eax
  800654:	51                   	push   %ecx
  800655:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80065b:	83 c0 08             	add    $0x8,%eax
  80065e:	50                   	push   %eax
  80065f:	e8 22 0f 00 00       	call   801586 <sys_cputs>
  800664:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800667:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80066e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800674:	c9                   	leave  
  800675:	c3                   	ret    

00800676 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800676:	55                   	push   %ebp
  800677:	89 e5                	mov    %esp,%ebp
  800679:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80067c:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800683:	8d 45 0c             	lea    0xc(%ebp),%eax
  800686:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800689:	8b 45 08             	mov    0x8(%ebp),%eax
  80068c:	83 ec 08             	sub    $0x8,%esp
  80068f:	ff 75 f4             	pushl  -0xc(%ebp)
  800692:	50                   	push   %eax
  800693:	e8 6f ff ff ff       	call   800607 <vcprintf>
  800698:	83 c4 10             	add    $0x10,%esp
  80069b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80069e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006a1:	c9                   	leave  
  8006a2:	c3                   	ret    

008006a3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006a3:	55                   	push   %ebp
  8006a4:	89 e5                	mov    %esp,%ebp
  8006a6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006a9:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b3:	c1 e0 08             	shl    $0x8,%eax
  8006b6:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8006bb:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006be:	83 c0 04             	add    $0x4,%eax
  8006c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006c7:	83 ec 08             	sub    $0x8,%esp
  8006ca:	ff 75 f4             	pushl  -0xc(%ebp)
  8006cd:	50                   	push   %eax
  8006ce:	e8 34 ff ff ff       	call   800607 <vcprintf>
  8006d3:	83 c4 10             	add    $0x10,%esp
  8006d6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8006d9:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  8006e0:	07 00 00 

	return cnt;
  8006e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006e6:	c9                   	leave  
  8006e7:	c3                   	ret    

008006e8 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8006e8:	55                   	push   %ebp
  8006e9:	89 e5                	mov    %esp,%ebp
  8006eb:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8006ee:	e8 d7 0e 00 00       	call   8015ca <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8006f3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8006f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006fc:	83 ec 08             	sub    $0x8,%esp
  8006ff:	ff 75 f4             	pushl  -0xc(%ebp)
  800702:	50                   	push   %eax
  800703:	e8 ff fe ff ff       	call   800607 <vcprintf>
  800708:	83 c4 10             	add    $0x10,%esp
  80070b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80070e:	e8 d1 0e 00 00       	call   8015e4 <sys_unlock_cons>
	return cnt;
  800713:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800716:	c9                   	leave  
  800717:	c3                   	ret    

00800718 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800718:	55                   	push   %ebp
  800719:	89 e5                	mov    %esp,%ebp
  80071b:	53                   	push   %ebx
  80071c:	83 ec 14             	sub    $0x14,%esp
  80071f:	8b 45 10             	mov    0x10(%ebp),%eax
  800722:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800725:	8b 45 14             	mov    0x14(%ebp),%eax
  800728:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80072b:	8b 45 18             	mov    0x18(%ebp),%eax
  80072e:	ba 00 00 00 00       	mov    $0x0,%edx
  800733:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800736:	77 55                	ja     80078d <printnum+0x75>
  800738:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80073b:	72 05                	jb     800742 <printnum+0x2a>
  80073d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800740:	77 4b                	ja     80078d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800742:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800745:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800748:	8b 45 18             	mov    0x18(%ebp),%eax
  80074b:	ba 00 00 00 00       	mov    $0x0,%edx
  800750:	52                   	push   %edx
  800751:	50                   	push   %eax
  800752:	ff 75 f4             	pushl  -0xc(%ebp)
  800755:	ff 75 f0             	pushl  -0x10(%ebp)
  800758:	e8 73 13 00 00       	call   801ad0 <__udivdi3>
  80075d:	83 c4 10             	add    $0x10,%esp
  800760:	83 ec 04             	sub    $0x4,%esp
  800763:	ff 75 20             	pushl  0x20(%ebp)
  800766:	53                   	push   %ebx
  800767:	ff 75 18             	pushl  0x18(%ebp)
  80076a:	52                   	push   %edx
  80076b:	50                   	push   %eax
  80076c:	ff 75 0c             	pushl  0xc(%ebp)
  80076f:	ff 75 08             	pushl  0x8(%ebp)
  800772:	e8 a1 ff ff ff       	call   800718 <printnum>
  800777:	83 c4 20             	add    $0x20,%esp
  80077a:	eb 1a                	jmp    800796 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80077c:	83 ec 08             	sub    $0x8,%esp
  80077f:	ff 75 0c             	pushl  0xc(%ebp)
  800782:	ff 75 20             	pushl  0x20(%ebp)
  800785:	8b 45 08             	mov    0x8(%ebp),%eax
  800788:	ff d0                	call   *%eax
  80078a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80078d:	ff 4d 1c             	decl   0x1c(%ebp)
  800790:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800794:	7f e6                	jg     80077c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800796:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800799:	bb 00 00 00 00       	mov    $0x0,%ebx
  80079e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007a1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007a4:	53                   	push   %ebx
  8007a5:	51                   	push   %ecx
  8007a6:	52                   	push   %edx
  8007a7:	50                   	push   %eax
  8007a8:	e8 33 14 00 00       	call   801be0 <__umoddi3>
  8007ad:	83 c4 10             	add    $0x10,%esp
  8007b0:	05 14 24 80 00       	add    $0x802414,%eax
  8007b5:	8a 00                	mov    (%eax),%al
  8007b7:	0f be c0             	movsbl %al,%eax
  8007ba:	83 ec 08             	sub    $0x8,%esp
  8007bd:	ff 75 0c             	pushl  0xc(%ebp)
  8007c0:	50                   	push   %eax
  8007c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c4:	ff d0                	call   *%eax
  8007c6:	83 c4 10             	add    $0x10,%esp
}
  8007c9:	90                   	nop
  8007ca:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007cd:	c9                   	leave  
  8007ce:	c3                   	ret    

008007cf <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007cf:	55                   	push   %ebp
  8007d0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007d2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007d6:	7e 1c                	jle    8007f4 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007db:	8b 00                	mov    (%eax),%eax
  8007dd:	8d 50 08             	lea    0x8(%eax),%edx
  8007e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e3:	89 10                	mov    %edx,(%eax)
  8007e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e8:	8b 00                	mov    (%eax),%eax
  8007ea:	83 e8 08             	sub    $0x8,%eax
  8007ed:	8b 50 04             	mov    0x4(%eax),%edx
  8007f0:	8b 00                	mov    (%eax),%eax
  8007f2:	eb 40                	jmp    800834 <getuint+0x65>
	else if (lflag)
  8007f4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007f8:	74 1e                	je     800818 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8007fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fd:	8b 00                	mov    (%eax),%eax
  8007ff:	8d 50 04             	lea    0x4(%eax),%edx
  800802:	8b 45 08             	mov    0x8(%ebp),%eax
  800805:	89 10                	mov    %edx,(%eax)
  800807:	8b 45 08             	mov    0x8(%ebp),%eax
  80080a:	8b 00                	mov    (%eax),%eax
  80080c:	83 e8 04             	sub    $0x4,%eax
  80080f:	8b 00                	mov    (%eax),%eax
  800811:	ba 00 00 00 00       	mov    $0x0,%edx
  800816:	eb 1c                	jmp    800834 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800818:	8b 45 08             	mov    0x8(%ebp),%eax
  80081b:	8b 00                	mov    (%eax),%eax
  80081d:	8d 50 04             	lea    0x4(%eax),%edx
  800820:	8b 45 08             	mov    0x8(%ebp),%eax
  800823:	89 10                	mov    %edx,(%eax)
  800825:	8b 45 08             	mov    0x8(%ebp),%eax
  800828:	8b 00                	mov    (%eax),%eax
  80082a:	83 e8 04             	sub    $0x4,%eax
  80082d:	8b 00                	mov    (%eax),%eax
  80082f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800834:	5d                   	pop    %ebp
  800835:	c3                   	ret    

00800836 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800836:	55                   	push   %ebp
  800837:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800839:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80083d:	7e 1c                	jle    80085b <getint+0x25>
		return va_arg(*ap, long long);
  80083f:	8b 45 08             	mov    0x8(%ebp),%eax
  800842:	8b 00                	mov    (%eax),%eax
  800844:	8d 50 08             	lea    0x8(%eax),%edx
  800847:	8b 45 08             	mov    0x8(%ebp),%eax
  80084a:	89 10                	mov    %edx,(%eax)
  80084c:	8b 45 08             	mov    0x8(%ebp),%eax
  80084f:	8b 00                	mov    (%eax),%eax
  800851:	83 e8 08             	sub    $0x8,%eax
  800854:	8b 50 04             	mov    0x4(%eax),%edx
  800857:	8b 00                	mov    (%eax),%eax
  800859:	eb 38                	jmp    800893 <getint+0x5d>
	else if (lflag)
  80085b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80085f:	74 1a                	je     80087b <getint+0x45>
		return va_arg(*ap, long);
  800861:	8b 45 08             	mov    0x8(%ebp),%eax
  800864:	8b 00                	mov    (%eax),%eax
  800866:	8d 50 04             	lea    0x4(%eax),%edx
  800869:	8b 45 08             	mov    0x8(%ebp),%eax
  80086c:	89 10                	mov    %edx,(%eax)
  80086e:	8b 45 08             	mov    0x8(%ebp),%eax
  800871:	8b 00                	mov    (%eax),%eax
  800873:	83 e8 04             	sub    $0x4,%eax
  800876:	8b 00                	mov    (%eax),%eax
  800878:	99                   	cltd   
  800879:	eb 18                	jmp    800893 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80087b:	8b 45 08             	mov    0x8(%ebp),%eax
  80087e:	8b 00                	mov    (%eax),%eax
  800880:	8d 50 04             	lea    0x4(%eax),%edx
  800883:	8b 45 08             	mov    0x8(%ebp),%eax
  800886:	89 10                	mov    %edx,(%eax)
  800888:	8b 45 08             	mov    0x8(%ebp),%eax
  80088b:	8b 00                	mov    (%eax),%eax
  80088d:	83 e8 04             	sub    $0x4,%eax
  800890:	8b 00                	mov    (%eax),%eax
  800892:	99                   	cltd   
}
  800893:	5d                   	pop    %ebp
  800894:	c3                   	ret    

00800895 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800895:	55                   	push   %ebp
  800896:	89 e5                	mov    %esp,%ebp
  800898:	56                   	push   %esi
  800899:	53                   	push   %ebx
  80089a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80089d:	eb 17                	jmp    8008b6 <vprintfmt+0x21>
			if (ch == '\0')
  80089f:	85 db                	test   %ebx,%ebx
  8008a1:	0f 84 c1 03 00 00    	je     800c68 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008a7:	83 ec 08             	sub    $0x8,%esp
  8008aa:	ff 75 0c             	pushl  0xc(%ebp)
  8008ad:	53                   	push   %ebx
  8008ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b1:	ff d0                	call   *%eax
  8008b3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b9:	8d 50 01             	lea    0x1(%eax),%edx
  8008bc:	89 55 10             	mov    %edx,0x10(%ebp)
  8008bf:	8a 00                	mov    (%eax),%al
  8008c1:	0f b6 d8             	movzbl %al,%ebx
  8008c4:	83 fb 25             	cmp    $0x25,%ebx
  8008c7:	75 d6                	jne    80089f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008c9:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008cd:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008d4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8008db:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8008e2:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8008e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8008ec:	8d 50 01             	lea    0x1(%eax),%edx
  8008ef:	89 55 10             	mov    %edx,0x10(%ebp)
  8008f2:	8a 00                	mov    (%eax),%al
  8008f4:	0f b6 d8             	movzbl %al,%ebx
  8008f7:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8008fa:	83 f8 5b             	cmp    $0x5b,%eax
  8008fd:	0f 87 3d 03 00 00    	ja     800c40 <vprintfmt+0x3ab>
  800903:	8b 04 85 38 24 80 00 	mov    0x802438(,%eax,4),%eax
  80090a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80090c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800910:	eb d7                	jmp    8008e9 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800912:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800916:	eb d1                	jmp    8008e9 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800918:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80091f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800922:	89 d0                	mov    %edx,%eax
  800924:	c1 e0 02             	shl    $0x2,%eax
  800927:	01 d0                	add    %edx,%eax
  800929:	01 c0                	add    %eax,%eax
  80092b:	01 d8                	add    %ebx,%eax
  80092d:	83 e8 30             	sub    $0x30,%eax
  800930:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800933:	8b 45 10             	mov    0x10(%ebp),%eax
  800936:	8a 00                	mov    (%eax),%al
  800938:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80093b:	83 fb 2f             	cmp    $0x2f,%ebx
  80093e:	7e 3e                	jle    80097e <vprintfmt+0xe9>
  800940:	83 fb 39             	cmp    $0x39,%ebx
  800943:	7f 39                	jg     80097e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800945:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800948:	eb d5                	jmp    80091f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80094a:	8b 45 14             	mov    0x14(%ebp),%eax
  80094d:	83 c0 04             	add    $0x4,%eax
  800950:	89 45 14             	mov    %eax,0x14(%ebp)
  800953:	8b 45 14             	mov    0x14(%ebp),%eax
  800956:	83 e8 04             	sub    $0x4,%eax
  800959:	8b 00                	mov    (%eax),%eax
  80095b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80095e:	eb 1f                	jmp    80097f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800960:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800964:	79 83                	jns    8008e9 <vprintfmt+0x54>
				width = 0;
  800966:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80096d:	e9 77 ff ff ff       	jmp    8008e9 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800972:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800979:	e9 6b ff ff ff       	jmp    8008e9 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80097e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80097f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800983:	0f 89 60 ff ff ff    	jns    8008e9 <vprintfmt+0x54>
				width = precision, precision = -1;
  800989:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80098c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80098f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800996:	e9 4e ff ff ff       	jmp    8008e9 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80099b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80099e:	e9 46 ff ff ff       	jmp    8008e9 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a6:	83 c0 04             	add    $0x4,%eax
  8009a9:	89 45 14             	mov    %eax,0x14(%ebp)
  8009ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8009af:	83 e8 04             	sub    $0x4,%eax
  8009b2:	8b 00                	mov    (%eax),%eax
  8009b4:	83 ec 08             	sub    $0x8,%esp
  8009b7:	ff 75 0c             	pushl  0xc(%ebp)
  8009ba:	50                   	push   %eax
  8009bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009be:	ff d0                	call   *%eax
  8009c0:	83 c4 10             	add    $0x10,%esp
			break;
  8009c3:	e9 9b 02 00 00       	jmp    800c63 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8009cb:	83 c0 04             	add    $0x4,%eax
  8009ce:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d4:	83 e8 04             	sub    $0x4,%eax
  8009d7:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8009d9:	85 db                	test   %ebx,%ebx
  8009db:	79 02                	jns    8009df <vprintfmt+0x14a>
				err = -err;
  8009dd:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8009df:	83 fb 64             	cmp    $0x64,%ebx
  8009e2:	7f 0b                	jg     8009ef <vprintfmt+0x15a>
  8009e4:	8b 34 9d 80 22 80 00 	mov    0x802280(,%ebx,4),%esi
  8009eb:	85 f6                	test   %esi,%esi
  8009ed:	75 19                	jne    800a08 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8009ef:	53                   	push   %ebx
  8009f0:	68 25 24 80 00       	push   $0x802425
  8009f5:	ff 75 0c             	pushl  0xc(%ebp)
  8009f8:	ff 75 08             	pushl  0x8(%ebp)
  8009fb:	e8 70 02 00 00       	call   800c70 <printfmt>
  800a00:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a03:	e9 5b 02 00 00       	jmp    800c63 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a08:	56                   	push   %esi
  800a09:	68 2e 24 80 00       	push   $0x80242e
  800a0e:	ff 75 0c             	pushl  0xc(%ebp)
  800a11:	ff 75 08             	pushl  0x8(%ebp)
  800a14:	e8 57 02 00 00       	call   800c70 <printfmt>
  800a19:	83 c4 10             	add    $0x10,%esp
			break;
  800a1c:	e9 42 02 00 00       	jmp    800c63 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a21:	8b 45 14             	mov    0x14(%ebp),%eax
  800a24:	83 c0 04             	add    $0x4,%eax
  800a27:	89 45 14             	mov    %eax,0x14(%ebp)
  800a2a:	8b 45 14             	mov    0x14(%ebp),%eax
  800a2d:	83 e8 04             	sub    $0x4,%eax
  800a30:	8b 30                	mov    (%eax),%esi
  800a32:	85 f6                	test   %esi,%esi
  800a34:	75 05                	jne    800a3b <vprintfmt+0x1a6>
				p = "(null)";
  800a36:	be 31 24 80 00       	mov    $0x802431,%esi
			if (width > 0 && padc != '-')
  800a3b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a3f:	7e 6d                	jle    800aae <vprintfmt+0x219>
  800a41:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a45:	74 67                	je     800aae <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a47:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a4a:	83 ec 08             	sub    $0x8,%esp
  800a4d:	50                   	push   %eax
  800a4e:	56                   	push   %esi
  800a4f:	e8 1e 03 00 00       	call   800d72 <strnlen>
  800a54:	83 c4 10             	add    $0x10,%esp
  800a57:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a5a:	eb 16                	jmp    800a72 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a5c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a60:	83 ec 08             	sub    $0x8,%esp
  800a63:	ff 75 0c             	pushl  0xc(%ebp)
  800a66:	50                   	push   %eax
  800a67:	8b 45 08             	mov    0x8(%ebp),%eax
  800a6a:	ff d0                	call   *%eax
  800a6c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a6f:	ff 4d e4             	decl   -0x1c(%ebp)
  800a72:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a76:	7f e4                	jg     800a5c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a78:	eb 34                	jmp    800aae <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800a7a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800a7e:	74 1c                	je     800a9c <vprintfmt+0x207>
  800a80:	83 fb 1f             	cmp    $0x1f,%ebx
  800a83:	7e 05                	jle    800a8a <vprintfmt+0x1f5>
  800a85:	83 fb 7e             	cmp    $0x7e,%ebx
  800a88:	7e 12                	jle    800a9c <vprintfmt+0x207>
					putch('?', putdat);
  800a8a:	83 ec 08             	sub    $0x8,%esp
  800a8d:	ff 75 0c             	pushl  0xc(%ebp)
  800a90:	6a 3f                	push   $0x3f
  800a92:	8b 45 08             	mov    0x8(%ebp),%eax
  800a95:	ff d0                	call   *%eax
  800a97:	83 c4 10             	add    $0x10,%esp
  800a9a:	eb 0f                	jmp    800aab <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a9c:	83 ec 08             	sub    $0x8,%esp
  800a9f:	ff 75 0c             	pushl  0xc(%ebp)
  800aa2:	53                   	push   %ebx
  800aa3:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa6:	ff d0                	call   *%eax
  800aa8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aab:	ff 4d e4             	decl   -0x1c(%ebp)
  800aae:	89 f0                	mov    %esi,%eax
  800ab0:	8d 70 01             	lea    0x1(%eax),%esi
  800ab3:	8a 00                	mov    (%eax),%al
  800ab5:	0f be d8             	movsbl %al,%ebx
  800ab8:	85 db                	test   %ebx,%ebx
  800aba:	74 24                	je     800ae0 <vprintfmt+0x24b>
  800abc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ac0:	78 b8                	js     800a7a <vprintfmt+0x1e5>
  800ac2:	ff 4d e0             	decl   -0x20(%ebp)
  800ac5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ac9:	79 af                	jns    800a7a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800acb:	eb 13                	jmp    800ae0 <vprintfmt+0x24b>
				putch(' ', putdat);
  800acd:	83 ec 08             	sub    $0x8,%esp
  800ad0:	ff 75 0c             	pushl  0xc(%ebp)
  800ad3:	6a 20                	push   $0x20
  800ad5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad8:	ff d0                	call   *%eax
  800ada:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800add:	ff 4d e4             	decl   -0x1c(%ebp)
  800ae0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ae4:	7f e7                	jg     800acd <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800ae6:	e9 78 01 00 00       	jmp    800c63 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800aeb:	83 ec 08             	sub    $0x8,%esp
  800aee:	ff 75 e8             	pushl  -0x18(%ebp)
  800af1:	8d 45 14             	lea    0x14(%ebp),%eax
  800af4:	50                   	push   %eax
  800af5:	e8 3c fd ff ff       	call   800836 <getint>
  800afa:	83 c4 10             	add    $0x10,%esp
  800afd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b00:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b06:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b09:	85 d2                	test   %edx,%edx
  800b0b:	79 23                	jns    800b30 <vprintfmt+0x29b>
				putch('-', putdat);
  800b0d:	83 ec 08             	sub    $0x8,%esp
  800b10:	ff 75 0c             	pushl  0xc(%ebp)
  800b13:	6a 2d                	push   $0x2d
  800b15:	8b 45 08             	mov    0x8(%ebp),%eax
  800b18:	ff d0                	call   *%eax
  800b1a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b20:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b23:	f7 d8                	neg    %eax
  800b25:	83 d2 00             	adc    $0x0,%edx
  800b28:	f7 da                	neg    %edx
  800b2a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b2d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b30:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b37:	e9 bc 00 00 00       	jmp    800bf8 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b3c:	83 ec 08             	sub    $0x8,%esp
  800b3f:	ff 75 e8             	pushl  -0x18(%ebp)
  800b42:	8d 45 14             	lea    0x14(%ebp),%eax
  800b45:	50                   	push   %eax
  800b46:	e8 84 fc ff ff       	call   8007cf <getuint>
  800b4b:	83 c4 10             	add    $0x10,%esp
  800b4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b51:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b54:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b5b:	e9 98 00 00 00       	jmp    800bf8 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b60:	83 ec 08             	sub    $0x8,%esp
  800b63:	ff 75 0c             	pushl  0xc(%ebp)
  800b66:	6a 58                	push   $0x58
  800b68:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6b:	ff d0                	call   *%eax
  800b6d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b70:	83 ec 08             	sub    $0x8,%esp
  800b73:	ff 75 0c             	pushl  0xc(%ebp)
  800b76:	6a 58                	push   $0x58
  800b78:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7b:	ff d0                	call   *%eax
  800b7d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b80:	83 ec 08             	sub    $0x8,%esp
  800b83:	ff 75 0c             	pushl  0xc(%ebp)
  800b86:	6a 58                	push   $0x58
  800b88:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8b:	ff d0                	call   *%eax
  800b8d:	83 c4 10             	add    $0x10,%esp
			break;
  800b90:	e9 ce 00 00 00       	jmp    800c63 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b95:	83 ec 08             	sub    $0x8,%esp
  800b98:	ff 75 0c             	pushl  0xc(%ebp)
  800b9b:	6a 30                	push   $0x30
  800b9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba0:	ff d0                	call   *%eax
  800ba2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ba5:	83 ec 08             	sub    $0x8,%esp
  800ba8:	ff 75 0c             	pushl  0xc(%ebp)
  800bab:	6a 78                	push   $0x78
  800bad:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb0:	ff d0                	call   *%eax
  800bb2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bb5:	8b 45 14             	mov    0x14(%ebp),%eax
  800bb8:	83 c0 04             	add    $0x4,%eax
  800bbb:	89 45 14             	mov    %eax,0x14(%ebp)
  800bbe:	8b 45 14             	mov    0x14(%ebp),%eax
  800bc1:	83 e8 04             	sub    $0x4,%eax
  800bc4:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bc6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bc9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bd0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bd7:	eb 1f                	jmp    800bf8 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800bd9:	83 ec 08             	sub    $0x8,%esp
  800bdc:	ff 75 e8             	pushl  -0x18(%ebp)
  800bdf:	8d 45 14             	lea    0x14(%ebp),%eax
  800be2:	50                   	push   %eax
  800be3:	e8 e7 fb ff ff       	call   8007cf <getuint>
  800be8:	83 c4 10             	add    $0x10,%esp
  800beb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bee:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800bf1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800bf8:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800bfc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800bff:	83 ec 04             	sub    $0x4,%esp
  800c02:	52                   	push   %edx
  800c03:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c06:	50                   	push   %eax
  800c07:	ff 75 f4             	pushl  -0xc(%ebp)
  800c0a:	ff 75 f0             	pushl  -0x10(%ebp)
  800c0d:	ff 75 0c             	pushl  0xc(%ebp)
  800c10:	ff 75 08             	pushl  0x8(%ebp)
  800c13:	e8 00 fb ff ff       	call   800718 <printnum>
  800c18:	83 c4 20             	add    $0x20,%esp
			break;
  800c1b:	eb 46                	jmp    800c63 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c1d:	83 ec 08             	sub    $0x8,%esp
  800c20:	ff 75 0c             	pushl  0xc(%ebp)
  800c23:	53                   	push   %ebx
  800c24:	8b 45 08             	mov    0x8(%ebp),%eax
  800c27:	ff d0                	call   *%eax
  800c29:	83 c4 10             	add    $0x10,%esp
			break;
  800c2c:	eb 35                	jmp    800c63 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c2e:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800c35:	eb 2c                	jmp    800c63 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c37:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800c3e:	eb 23                	jmp    800c63 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c40:	83 ec 08             	sub    $0x8,%esp
  800c43:	ff 75 0c             	pushl  0xc(%ebp)
  800c46:	6a 25                	push   $0x25
  800c48:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4b:	ff d0                	call   *%eax
  800c4d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c50:	ff 4d 10             	decl   0x10(%ebp)
  800c53:	eb 03                	jmp    800c58 <vprintfmt+0x3c3>
  800c55:	ff 4d 10             	decl   0x10(%ebp)
  800c58:	8b 45 10             	mov    0x10(%ebp),%eax
  800c5b:	48                   	dec    %eax
  800c5c:	8a 00                	mov    (%eax),%al
  800c5e:	3c 25                	cmp    $0x25,%al
  800c60:	75 f3                	jne    800c55 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c62:	90                   	nop
		}
	}
  800c63:	e9 35 fc ff ff       	jmp    80089d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c68:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c69:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c6c:	5b                   	pop    %ebx
  800c6d:	5e                   	pop    %esi
  800c6e:	5d                   	pop    %ebp
  800c6f:	c3                   	ret    

00800c70 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c70:	55                   	push   %ebp
  800c71:	89 e5                	mov    %esp,%ebp
  800c73:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c76:	8d 45 10             	lea    0x10(%ebp),%eax
  800c79:	83 c0 04             	add    $0x4,%eax
  800c7c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800c7f:	8b 45 10             	mov    0x10(%ebp),%eax
  800c82:	ff 75 f4             	pushl  -0xc(%ebp)
  800c85:	50                   	push   %eax
  800c86:	ff 75 0c             	pushl  0xc(%ebp)
  800c89:	ff 75 08             	pushl  0x8(%ebp)
  800c8c:	e8 04 fc ff ff       	call   800895 <vprintfmt>
  800c91:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c94:	90                   	nop
  800c95:	c9                   	leave  
  800c96:	c3                   	ret    

00800c97 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c97:	55                   	push   %ebp
  800c98:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9d:	8b 40 08             	mov    0x8(%eax),%eax
  800ca0:	8d 50 01             	lea    0x1(%eax),%edx
  800ca3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800ca9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cac:	8b 10                	mov    (%eax),%edx
  800cae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb1:	8b 40 04             	mov    0x4(%eax),%eax
  800cb4:	39 c2                	cmp    %eax,%edx
  800cb6:	73 12                	jae    800cca <sprintputch+0x33>
		*b->buf++ = ch;
  800cb8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbb:	8b 00                	mov    (%eax),%eax
  800cbd:	8d 48 01             	lea    0x1(%eax),%ecx
  800cc0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cc3:	89 0a                	mov    %ecx,(%edx)
  800cc5:	8b 55 08             	mov    0x8(%ebp),%edx
  800cc8:	88 10                	mov    %dl,(%eax)
}
  800cca:	90                   	nop
  800ccb:	5d                   	pop    %ebp
  800ccc:	c3                   	ret    

00800ccd <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800ccd:	55                   	push   %ebp
  800cce:	89 e5                	mov    %esp,%ebp
  800cd0:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800cd9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	01 d0                	add    %edx,%eax
  800ce4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800cee:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cf2:	74 06                	je     800cfa <vsnprintf+0x2d>
  800cf4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cf8:	7f 07                	jg     800d01 <vsnprintf+0x34>
		return -E_INVAL;
  800cfa:	b8 03 00 00 00       	mov    $0x3,%eax
  800cff:	eb 20                	jmp    800d21 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d01:	ff 75 14             	pushl  0x14(%ebp)
  800d04:	ff 75 10             	pushl  0x10(%ebp)
  800d07:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d0a:	50                   	push   %eax
  800d0b:	68 97 0c 80 00       	push   $0x800c97
  800d10:	e8 80 fb ff ff       	call   800895 <vprintfmt>
  800d15:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d1b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d21:	c9                   	leave  
  800d22:	c3                   	ret    

00800d23 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d23:	55                   	push   %ebp
  800d24:	89 e5                	mov    %esp,%ebp
  800d26:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d29:	8d 45 10             	lea    0x10(%ebp),%eax
  800d2c:	83 c0 04             	add    $0x4,%eax
  800d2f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d32:	8b 45 10             	mov    0x10(%ebp),%eax
  800d35:	ff 75 f4             	pushl  -0xc(%ebp)
  800d38:	50                   	push   %eax
  800d39:	ff 75 0c             	pushl  0xc(%ebp)
  800d3c:	ff 75 08             	pushl  0x8(%ebp)
  800d3f:	e8 89 ff ff ff       	call   800ccd <vsnprintf>
  800d44:	83 c4 10             	add    $0x10,%esp
  800d47:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d4d:	c9                   	leave  
  800d4e:	c3                   	ret    

00800d4f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d4f:	55                   	push   %ebp
  800d50:	89 e5                	mov    %esp,%ebp
  800d52:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d55:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d5c:	eb 06                	jmp    800d64 <strlen+0x15>
		n++;
  800d5e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d61:	ff 45 08             	incl   0x8(%ebp)
  800d64:	8b 45 08             	mov    0x8(%ebp),%eax
  800d67:	8a 00                	mov    (%eax),%al
  800d69:	84 c0                	test   %al,%al
  800d6b:	75 f1                	jne    800d5e <strlen+0xf>
		n++;
	return n;
  800d6d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d70:	c9                   	leave  
  800d71:	c3                   	ret    

00800d72 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d72:	55                   	push   %ebp
  800d73:	89 e5                	mov    %esp,%ebp
  800d75:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d78:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d7f:	eb 09                	jmp    800d8a <strnlen+0x18>
		n++;
  800d81:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d84:	ff 45 08             	incl   0x8(%ebp)
  800d87:	ff 4d 0c             	decl   0xc(%ebp)
  800d8a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d8e:	74 09                	je     800d99 <strnlen+0x27>
  800d90:	8b 45 08             	mov    0x8(%ebp),%eax
  800d93:	8a 00                	mov    (%eax),%al
  800d95:	84 c0                	test   %al,%al
  800d97:	75 e8                	jne    800d81 <strnlen+0xf>
		n++;
	return n;
  800d99:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d9c:	c9                   	leave  
  800d9d:	c3                   	ret    

00800d9e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d9e:	55                   	push   %ebp
  800d9f:	89 e5                	mov    %esp,%ebp
  800da1:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800da4:	8b 45 08             	mov    0x8(%ebp),%eax
  800da7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800daa:	90                   	nop
  800dab:	8b 45 08             	mov    0x8(%ebp),%eax
  800dae:	8d 50 01             	lea    0x1(%eax),%edx
  800db1:	89 55 08             	mov    %edx,0x8(%ebp)
  800db4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800db7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dba:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800dbd:	8a 12                	mov    (%edx),%dl
  800dbf:	88 10                	mov    %dl,(%eax)
  800dc1:	8a 00                	mov    (%eax),%al
  800dc3:	84 c0                	test   %al,%al
  800dc5:	75 e4                	jne    800dab <strcpy+0xd>
		/* do nothing */;
	return ret;
  800dc7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dca:	c9                   	leave  
  800dcb:	c3                   	ret    

00800dcc <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800dcc:	55                   	push   %ebp
  800dcd:	89 e5                	mov    %esp,%ebp
  800dcf:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dd8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ddf:	eb 1f                	jmp    800e00 <strncpy+0x34>
		*dst++ = *src;
  800de1:	8b 45 08             	mov    0x8(%ebp),%eax
  800de4:	8d 50 01             	lea    0x1(%eax),%edx
  800de7:	89 55 08             	mov    %edx,0x8(%ebp)
  800dea:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ded:	8a 12                	mov    (%edx),%dl
  800def:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800df1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df4:	8a 00                	mov    (%eax),%al
  800df6:	84 c0                	test   %al,%al
  800df8:	74 03                	je     800dfd <strncpy+0x31>
			src++;
  800dfa:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800dfd:	ff 45 fc             	incl   -0x4(%ebp)
  800e00:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e03:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e06:	72 d9                	jb     800de1 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e08:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e0b:	c9                   	leave  
  800e0c:	c3                   	ret    

00800e0d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e0d:	55                   	push   %ebp
  800e0e:	89 e5                	mov    %esp,%ebp
  800e10:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e13:	8b 45 08             	mov    0x8(%ebp),%eax
  800e16:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e19:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e1d:	74 30                	je     800e4f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e1f:	eb 16                	jmp    800e37 <strlcpy+0x2a>
			*dst++ = *src++;
  800e21:	8b 45 08             	mov    0x8(%ebp),%eax
  800e24:	8d 50 01             	lea    0x1(%eax),%edx
  800e27:	89 55 08             	mov    %edx,0x8(%ebp)
  800e2a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e2d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e30:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e33:	8a 12                	mov    (%edx),%dl
  800e35:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e37:	ff 4d 10             	decl   0x10(%ebp)
  800e3a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e3e:	74 09                	je     800e49 <strlcpy+0x3c>
  800e40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e43:	8a 00                	mov    (%eax),%al
  800e45:	84 c0                	test   %al,%al
  800e47:	75 d8                	jne    800e21 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e49:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e4f:	8b 55 08             	mov    0x8(%ebp),%edx
  800e52:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e55:	29 c2                	sub    %eax,%edx
  800e57:	89 d0                	mov    %edx,%eax
}
  800e59:	c9                   	leave  
  800e5a:	c3                   	ret    

00800e5b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e5b:	55                   	push   %ebp
  800e5c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e5e:	eb 06                	jmp    800e66 <strcmp+0xb>
		p++, q++;
  800e60:	ff 45 08             	incl   0x8(%ebp)
  800e63:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e66:	8b 45 08             	mov    0x8(%ebp),%eax
  800e69:	8a 00                	mov    (%eax),%al
  800e6b:	84 c0                	test   %al,%al
  800e6d:	74 0e                	je     800e7d <strcmp+0x22>
  800e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e72:	8a 10                	mov    (%eax),%dl
  800e74:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e77:	8a 00                	mov    (%eax),%al
  800e79:	38 c2                	cmp    %al,%dl
  800e7b:	74 e3                	je     800e60 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e80:	8a 00                	mov    (%eax),%al
  800e82:	0f b6 d0             	movzbl %al,%edx
  800e85:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e88:	8a 00                	mov    (%eax),%al
  800e8a:	0f b6 c0             	movzbl %al,%eax
  800e8d:	29 c2                	sub    %eax,%edx
  800e8f:	89 d0                	mov    %edx,%eax
}
  800e91:	5d                   	pop    %ebp
  800e92:	c3                   	ret    

00800e93 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e93:	55                   	push   %ebp
  800e94:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e96:	eb 09                	jmp    800ea1 <strncmp+0xe>
		n--, p++, q++;
  800e98:	ff 4d 10             	decl   0x10(%ebp)
  800e9b:	ff 45 08             	incl   0x8(%ebp)
  800e9e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ea1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea5:	74 17                	je     800ebe <strncmp+0x2b>
  800ea7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaa:	8a 00                	mov    (%eax),%al
  800eac:	84 c0                	test   %al,%al
  800eae:	74 0e                	je     800ebe <strncmp+0x2b>
  800eb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb3:	8a 10                	mov    (%eax),%dl
  800eb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb8:	8a 00                	mov    (%eax),%al
  800eba:	38 c2                	cmp    %al,%dl
  800ebc:	74 da                	je     800e98 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ebe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ec2:	75 07                	jne    800ecb <strncmp+0x38>
		return 0;
  800ec4:	b8 00 00 00 00       	mov    $0x0,%eax
  800ec9:	eb 14                	jmp    800edf <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ece:	8a 00                	mov    (%eax),%al
  800ed0:	0f b6 d0             	movzbl %al,%edx
  800ed3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed6:	8a 00                	mov    (%eax),%al
  800ed8:	0f b6 c0             	movzbl %al,%eax
  800edb:	29 c2                	sub    %eax,%edx
  800edd:	89 d0                	mov    %edx,%eax
}
  800edf:	5d                   	pop    %ebp
  800ee0:	c3                   	ret    

00800ee1 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ee1:	55                   	push   %ebp
  800ee2:	89 e5                	mov    %esp,%ebp
  800ee4:	83 ec 04             	sub    $0x4,%esp
  800ee7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eea:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800eed:	eb 12                	jmp    800f01 <strchr+0x20>
		if (*s == c)
  800eef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef2:	8a 00                	mov    (%eax),%al
  800ef4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ef7:	75 05                	jne    800efe <strchr+0x1d>
			return (char *) s;
  800ef9:	8b 45 08             	mov    0x8(%ebp),%eax
  800efc:	eb 11                	jmp    800f0f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800efe:	ff 45 08             	incl   0x8(%ebp)
  800f01:	8b 45 08             	mov    0x8(%ebp),%eax
  800f04:	8a 00                	mov    (%eax),%al
  800f06:	84 c0                	test   %al,%al
  800f08:	75 e5                	jne    800eef <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f0a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f0f:	c9                   	leave  
  800f10:	c3                   	ret    

00800f11 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f11:	55                   	push   %ebp
  800f12:	89 e5                	mov    %esp,%ebp
  800f14:	83 ec 04             	sub    $0x4,%esp
  800f17:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f1d:	eb 0d                	jmp    800f2c <strfind+0x1b>
		if (*s == c)
  800f1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f22:	8a 00                	mov    (%eax),%al
  800f24:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f27:	74 0e                	je     800f37 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f29:	ff 45 08             	incl   0x8(%ebp)
  800f2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2f:	8a 00                	mov    (%eax),%al
  800f31:	84 c0                	test   %al,%al
  800f33:	75 ea                	jne    800f1f <strfind+0xe>
  800f35:	eb 01                	jmp    800f38 <strfind+0x27>
		if (*s == c)
			break;
  800f37:	90                   	nop
	return (char *) s;
  800f38:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f3b:	c9                   	leave  
  800f3c:	c3                   	ret    

00800f3d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f3d:	55                   	push   %ebp
  800f3e:	89 e5                	mov    %esp,%ebp
  800f40:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f43:	8b 45 08             	mov    0x8(%ebp),%eax
  800f46:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f49:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f4d:	76 63                	jbe    800fb2 <memset+0x75>
		uint64 data_block = c;
  800f4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f52:	99                   	cltd   
  800f53:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f56:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f5c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f5f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f63:	c1 e0 08             	shl    $0x8,%eax
  800f66:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f69:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f6f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f72:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f76:	c1 e0 10             	shl    $0x10,%eax
  800f79:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f7c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f82:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f85:	89 c2                	mov    %eax,%edx
  800f87:	b8 00 00 00 00       	mov    $0x0,%eax
  800f8c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f8f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f92:	eb 18                	jmp    800fac <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f94:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f97:	8d 41 08             	lea    0x8(%ecx),%eax
  800f9a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa3:	89 01                	mov    %eax,(%ecx)
  800fa5:	89 51 04             	mov    %edx,0x4(%ecx)
  800fa8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fac:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fb0:	77 e2                	ja     800f94 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fb2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fb6:	74 23                	je     800fdb <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fb8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fbb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fbe:	eb 0e                	jmp    800fce <memset+0x91>
			*p8++ = (uint8)c;
  800fc0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fc3:	8d 50 01             	lea    0x1(%eax),%edx
  800fc6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fc9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fcc:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800fce:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd1:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fd4:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd7:	85 c0                	test   %eax,%eax
  800fd9:	75 e5                	jne    800fc0 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fdb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fde:	c9                   	leave  
  800fdf:	c3                   	ret    

00800fe0 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fe0:	55                   	push   %ebp
  800fe1:	89 e5                	mov    %esp,%ebp
  800fe3:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fe6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fec:	8b 45 08             	mov    0x8(%ebp),%eax
  800fef:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800ff2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff6:	76 24                	jbe    80101c <memcpy+0x3c>
		while(n >= 8){
  800ff8:	eb 1c                	jmp    801016 <memcpy+0x36>
			*d64 = *s64;
  800ffa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ffd:	8b 50 04             	mov    0x4(%eax),%edx
  801000:	8b 00                	mov    (%eax),%eax
  801002:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801005:	89 01                	mov    %eax,(%ecx)
  801007:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80100a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80100e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801012:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801016:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80101a:	77 de                	ja     800ffa <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80101c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801020:	74 31                	je     801053 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801022:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801025:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801028:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80102b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80102e:	eb 16                	jmp    801046 <memcpy+0x66>
			*d8++ = *s8++;
  801030:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801033:	8d 50 01             	lea    0x1(%eax),%edx
  801036:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801039:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80103c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80103f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801042:	8a 12                	mov    (%edx),%dl
  801044:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801046:	8b 45 10             	mov    0x10(%ebp),%eax
  801049:	8d 50 ff             	lea    -0x1(%eax),%edx
  80104c:	89 55 10             	mov    %edx,0x10(%ebp)
  80104f:	85 c0                	test   %eax,%eax
  801051:	75 dd                	jne    801030 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801053:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801056:	c9                   	leave  
  801057:	c3                   	ret    

00801058 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801058:	55                   	push   %ebp
  801059:	89 e5                	mov    %esp,%ebp
  80105b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80105e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801061:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801064:	8b 45 08             	mov    0x8(%ebp),%eax
  801067:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80106a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80106d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801070:	73 50                	jae    8010c2 <memmove+0x6a>
  801072:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801075:	8b 45 10             	mov    0x10(%ebp),%eax
  801078:	01 d0                	add    %edx,%eax
  80107a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80107d:	76 43                	jbe    8010c2 <memmove+0x6a>
		s += n;
  80107f:	8b 45 10             	mov    0x10(%ebp),%eax
  801082:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801085:	8b 45 10             	mov    0x10(%ebp),%eax
  801088:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80108b:	eb 10                	jmp    80109d <memmove+0x45>
			*--d = *--s;
  80108d:	ff 4d f8             	decl   -0x8(%ebp)
  801090:	ff 4d fc             	decl   -0x4(%ebp)
  801093:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801096:	8a 10                	mov    (%eax),%dl
  801098:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80109b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80109d:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a3:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a6:	85 c0                	test   %eax,%eax
  8010a8:	75 e3                	jne    80108d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010aa:	eb 23                	jmp    8010cf <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010af:	8d 50 01             	lea    0x1(%eax),%edx
  8010b2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010b5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010b8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010bb:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010be:	8a 12                	mov    (%edx),%dl
  8010c0:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010c8:	89 55 10             	mov    %edx,0x10(%ebp)
  8010cb:	85 c0                	test   %eax,%eax
  8010cd:	75 dd                	jne    8010ac <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010cf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010d2:	c9                   	leave  
  8010d3:	c3                   	ret    

008010d4 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010d4:	55                   	push   %ebp
  8010d5:	89 e5                	mov    %esp,%ebp
  8010d7:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010da:	8b 45 08             	mov    0x8(%ebp),%eax
  8010dd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e3:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010e6:	eb 2a                	jmp    801112 <memcmp+0x3e>
		if (*s1 != *s2)
  8010e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010eb:	8a 10                	mov    (%eax),%dl
  8010ed:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010f0:	8a 00                	mov    (%eax),%al
  8010f2:	38 c2                	cmp    %al,%dl
  8010f4:	74 16                	je     80110c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010f9:	8a 00                	mov    (%eax),%al
  8010fb:	0f b6 d0             	movzbl %al,%edx
  8010fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801101:	8a 00                	mov    (%eax),%al
  801103:	0f b6 c0             	movzbl %al,%eax
  801106:	29 c2                	sub    %eax,%edx
  801108:	89 d0                	mov    %edx,%eax
  80110a:	eb 18                	jmp    801124 <memcmp+0x50>
		s1++, s2++;
  80110c:	ff 45 fc             	incl   -0x4(%ebp)
  80110f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801112:	8b 45 10             	mov    0x10(%ebp),%eax
  801115:	8d 50 ff             	lea    -0x1(%eax),%edx
  801118:	89 55 10             	mov    %edx,0x10(%ebp)
  80111b:	85 c0                	test   %eax,%eax
  80111d:	75 c9                	jne    8010e8 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80111f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801124:	c9                   	leave  
  801125:	c3                   	ret    

00801126 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801126:	55                   	push   %ebp
  801127:	89 e5                	mov    %esp,%ebp
  801129:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80112c:	8b 55 08             	mov    0x8(%ebp),%edx
  80112f:	8b 45 10             	mov    0x10(%ebp),%eax
  801132:	01 d0                	add    %edx,%eax
  801134:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801137:	eb 15                	jmp    80114e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801139:	8b 45 08             	mov    0x8(%ebp),%eax
  80113c:	8a 00                	mov    (%eax),%al
  80113e:	0f b6 d0             	movzbl %al,%edx
  801141:	8b 45 0c             	mov    0xc(%ebp),%eax
  801144:	0f b6 c0             	movzbl %al,%eax
  801147:	39 c2                	cmp    %eax,%edx
  801149:	74 0d                	je     801158 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80114b:	ff 45 08             	incl   0x8(%ebp)
  80114e:	8b 45 08             	mov    0x8(%ebp),%eax
  801151:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801154:	72 e3                	jb     801139 <memfind+0x13>
  801156:	eb 01                	jmp    801159 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801158:	90                   	nop
	return (void *) s;
  801159:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80115c:	c9                   	leave  
  80115d:	c3                   	ret    

0080115e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80115e:	55                   	push   %ebp
  80115f:	89 e5                	mov    %esp,%ebp
  801161:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801164:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80116b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801172:	eb 03                	jmp    801177 <strtol+0x19>
		s++;
  801174:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801177:	8b 45 08             	mov    0x8(%ebp),%eax
  80117a:	8a 00                	mov    (%eax),%al
  80117c:	3c 20                	cmp    $0x20,%al
  80117e:	74 f4                	je     801174 <strtol+0x16>
  801180:	8b 45 08             	mov    0x8(%ebp),%eax
  801183:	8a 00                	mov    (%eax),%al
  801185:	3c 09                	cmp    $0x9,%al
  801187:	74 eb                	je     801174 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	8a 00                	mov    (%eax),%al
  80118e:	3c 2b                	cmp    $0x2b,%al
  801190:	75 05                	jne    801197 <strtol+0x39>
		s++;
  801192:	ff 45 08             	incl   0x8(%ebp)
  801195:	eb 13                	jmp    8011aa <strtol+0x4c>
	else if (*s == '-')
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	8a 00                	mov    (%eax),%al
  80119c:	3c 2d                	cmp    $0x2d,%al
  80119e:	75 0a                	jne    8011aa <strtol+0x4c>
		s++, neg = 1;
  8011a0:	ff 45 08             	incl   0x8(%ebp)
  8011a3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011aa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011ae:	74 06                	je     8011b6 <strtol+0x58>
  8011b0:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011b4:	75 20                	jne    8011d6 <strtol+0x78>
  8011b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b9:	8a 00                	mov    (%eax),%al
  8011bb:	3c 30                	cmp    $0x30,%al
  8011bd:	75 17                	jne    8011d6 <strtol+0x78>
  8011bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c2:	40                   	inc    %eax
  8011c3:	8a 00                	mov    (%eax),%al
  8011c5:	3c 78                	cmp    $0x78,%al
  8011c7:	75 0d                	jne    8011d6 <strtol+0x78>
		s += 2, base = 16;
  8011c9:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011cd:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011d4:	eb 28                	jmp    8011fe <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011d6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011da:	75 15                	jne    8011f1 <strtol+0x93>
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	8a 00                	mov    (%eax),%al
  8011e1:	3c 30                	cmp    $0x30,%al
  8011e3:	75 0c                	jne    8011f1 <strtol+0x93>
		s++, base = 8;
  8011e5:	ff 45 08             	incl   0x8(%ebp)
  8011e8:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011ef:	eb 0d                	jmp    8011fe <strtol+0xa0>
	else if (base == 0)
  8011f1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011f5:	75 07                	jne    8011fe <strtol+0xa0>
		base = 10;
  8011f7:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801201:	8a 00                	mov    (%eax),%al
  801203:	3c 2f                	cmp    $0x2f,%al
  801205:	7e 19                	jle    801220 <strtol+0xc2>
  801207:	8b 45 08             	mov    0x8(%ebp),%eax
  80120a:	8a 00                	mov    (%eax),%al
  80120c:	3c 39                	cmp    $0x39,%al
  80120e:	7f 10                	jg     801220 <strtol+0xc2>
			dig = *s - '0';
  801210:	8b 45 08             	mov    0x8(%ebp),%eax
  801213:	8a 00                	mov    (%eax),%al
  801215:	0f be c0             	movsbl %al,%eax
  801218:	83 e8 30             	sub    $0x30,%eax
  80121b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80121e:	eb 42                	jmp    801262 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801220:	8b 45 08             	mov    0x8(%ebp),%eax
  801223:	8a 00                	mov    (%eax),%al
  801225:	3c 60                	cmp    $0x60,%al
  801227:	7e 19                	jle    801242 <strtol+0xe4>
  801229:	8b 45 08             	mov    0x8(%ebp),%eax
  80122c:	8a 00                	mov    (%eax),%al
  80122e:	3c 7a                	cmp    $0x7a,%al
  801230:	7f 10                	jg     801242 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801232:	8b 45 08             	mov    0x8(%ebp),%eax
  801235:	8a 00                	mov    (%eax),%al
  801237:	0f be c0             	movsbl %al,%eax
  80123a:	83 e8 57             	sub    $0x57,%eax
  80123d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801240:	eb 20                	jmp    801262 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801242:	8b 45 08             	mov    0x8(%ebp),%eax
  801245:	8a 00                	mov    (%eax),%al
  801247:	3c 40                	cmp    $0x40,%al
  801249:	7e 39                	jle    801284 <strtol+0x126>
  80124b:	8b 45 08             	mov    0x8(%ebp),%eax
  80124e:	8a 00                	mov    (%eax),%al
  801250:	3c 5a                	cmp    $0x5a,%al
  801252:	7f 30                	jg     801284 <strtol+0x126>
			dig = *s - 'A' + 10;
  801254:	8b 45 08             	mov    0x8(%ebp),%eax
  801257:	8a 00                	mov    (%eax),%al
  801259:	0f be c0             	movsbl %al,%eax
  80125c:	83 e8 37             	sub    $0x37,%eax
  80125f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801262:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801265:	3b 45 10             	cmp    0x10(%ebp),%eax
  801268:	7d 19                	jge    801283 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80126a:	ff 45 08             	incl   0x8(%ebp)
  80126d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801270:	0f af 45 10          	imul   0x10(%ebp),%eax
  801274:	89 c2                	mov    %eax,%edx
  801276:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801279:	01 d0                	add    %edx,%eax
  80127b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80127e:	e9 7b ff ff ff       	jmp    8011fe <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801283:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801284:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801288:	74 08                	je     801292 <strtol+0x134>
		*endptr = (char *) s;
  80128a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128d:	8b 55 08             	mov    0x8(%ebp),%edx
  801290:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801292:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801296:	74 07                	je     80129f <strtol+0x141>
  801298:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80129b:	f7 d8                	neg    %eax
  80129d:	eb 03                	jmp    8012a2 <strtol+0x144>
  80129f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012a2:	c9                   	leave  
  8012a3:	c3                   	ret    

008012a4 <ltostr>:

void
ltostr(long value, char *str)
{
  8012a4:	55                   	push   %ebp
  8012a5:	89 e5                	mov    %esp,%ebp
  8012a7:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012aa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012b1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012b8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012bc:	79 13                	jns    8012d1 <ltostr+0x2d>
	{
		neg = 1;
  8012be:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c8:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012cb:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012ce:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d4:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012d9:	99                   	cltd   
  8012da:	f7 f9                	idiv   %ecx
  8012dc:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012e2:	8d 50 01             	lea    0x1(%eax),%edx
  8012e5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012e8:	89 c2                	mov    %eax,%edx
  8012ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ed:	01 d0                	add    %edx,%eax
  8012ef:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012f2:	83 c2 30             	add    $0x30,%edx
  8012f5:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012f7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012fa:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012ff:	f7 e9                	imul   %ecx
  801301:	c1 fa 02             	sar    $0x2,%edx
  801304:	89 c8                	mov    %ecx,%eax
  801306:	c1 f8 1f             	sar    $0x1f,%eax
  801309:	29 c2                	sub    %eax,%edx
  80130b:	89 d0                	mov    %edx,%eax
  80130d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801310:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801314:	75 bb                	jne    8012d1 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801316:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80131d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801320:	48                   	dec    %eax
  801321:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801324:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801328:	74 3d                	je     801367 <ltostr+0xc3>
		start = 1 ;
  80132a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801331:	eb 34                	jmp    801367 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801333:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801336:	8b 45 0c             	mov    0xc(%ebp),%eax
  801339:	01 d0                	add    %edx,%eax
  80133b:	8a 00                	mov    (%eax),%al
  80133d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801340:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801343:	8b 45 0c             	mov    0xc(%ebp),%eax
  801346:	01 c2                	add    %eax,%edx
  801348:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80134b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134e:	01 c8                	add    %ecx,%eax
  801350:	8a 00                	mov    (%eax),%al
  801352:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801354:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801357:	8b 45 0c             	mov    0xc(%ebp),%eax
  80135a:	01 c2                	add    %eax,%edx
  80135c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80135f:	88 02                	mov    %al,(%edx)
		start++ ;
  801361:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801364:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801367:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80136a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80136d:	7c c4                	jl     801333 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80136f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801372:	8b 45 0c             	mov    0xc(%ebp),%eax
  801375:	01 d0                	add    %edx,%eax
  801377:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80137a:	90                   	nop
  80137b:	c9                   	leave  
  80137c:	c3                   	ret    

0080137d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80137d:	55                   	push   %ebp
  80137e:	89 e5                	mov    %esp,%ebp
  801380:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801383:	ff 75 08             	pushl  0x8(%ebp)
  801386:	e8 c4 f9 ff ff       	call   800d4f <strlen>
  80138b:	83 c4 04             	add    $0x4,%esp
  80138e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801391:	ff 75 0c             	pushl  0xc(%ebp)
  801394:	e8 b6 f9 ff ff       	call   800d4f <strlen>
  801399:	83 c4 04             	add    $0x4,%esp
  80139c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80139f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013a6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013ad:	eb 17                	jmp    8013c6 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b5:	01 c2                	add    %eax,%edx
  8013b7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bd:	01 c8                	add    %ecx,%eax
  8013bf:	8a 00                	mov    (%eax),%al
  8013c1:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013c3:	ff 45 fc             	incl   -0x4(%ebp)
  8013c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013c9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013cc:	7c e1                	jl     8013af <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013ce:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013d5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013dc:	eb 1f                	jmp    8013fd <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013de:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013e1:	8d 50 01             	lea    0x1(%eax),%edx
  8013e4:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013e7:	89 c2                	mov    %eax,%edx
  8013e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ec:	01 c2                	add    %eax,%edx
  8013ee:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f4:	01 c8                	add    %ecx,%eax
  8013f6:	8a 00                	mov    (%eax),%al
  8013f8:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013fa:	ff 45 f8             	incl   -0x8(%ebp)
  8013fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801400:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801403:	7c d9                	jl     8013de <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801405:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801408:	8b 45 10             	mov    0x10(%ebp),%eax
  80140b:	01 d0                	add    %edx,%eax
  80140d:	c6 00 00             	movb   $0x0,(%eax)
}
  801410:	90                   	nop
  801411:	c9                   	leave  
  801412:	c3                   	ret    

00801413 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801413:	55                   	push   %ebp
  801414:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801416:	8b 45 14             	mov    0x14(%ebp),%eax
  801419:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80141f:	8b 45 14             	mov    0x14(%ebp),%eax
  801422:	8b 00                	mov    (%eax),%eax
  801424:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80142b:	8b 45 10             	mov    0x10(%ebp),%eax
  80142e:	01 d0                	add    %edx,%eax
  801430:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801436:	eb 0c                	jmp    801444 <strsplit+0x31>
			*string++ = 0;
  801438:	8b 45 08             	mov    0x8(%ebp),%eax
  80143b:	8d 50 01             	lea    0x1(%eax),%edx
  80143e:	89 55 08             	mov    %edx,0x8(%ebp)
  801441:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801444:	8b 45 08             	mov    0x8(%ebp),%eax
  801447:	8a 00                	mov    (%eax),%al
  801449:	84 c0                	test   %al,%al
  80144b:	74 18                	je     801465 <strsplit+0x52>
  80144d:	8b 45 08             	mov    0x8(%ebp),%eax
  801450:	8a 00                	mov    (%eax),%al
  801452:	0f be c0             	movsbl %al,%eax
  801455:	50                   	push   %eax
  801456:	ff 75 0c             	pushl  0xc(%ebp)
  801459:	e8 83 fa ff ff       	call   800ee1 <strchr>
  80145e:	83 c4 08             	add    $0x8,%esp
  801461:	85 c0                	test   %eax,%eax
  801463:	75 d3                	jne    801438 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801465:	8b 45 08             	mov    0x8(%ebp),%eax
  801468:	8a 00                	mov    (%eax),%al
  80146a:	84 c0                	test   %al,%al
  80146c:	74 5a                	je     8014c8 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80146e:	8b 45 14             	mov    0x14(%ebp),%eax
  801471:	8b 00                	mov    (%eax),%eax
  801473:	83 f8 0f             	cmp    $0xf,%eax
  801476:	75 07                	jne    80147f <strsplit+0x6c>
		{
			return 0;
  801478:	b8 00 00 00 00       	mov    $0x0,%eax
  80147d:	eb 66                	jmp    8014e5 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80147f:	8b 45 14             	mov    0x14(%ebp),%eax
  801482:	8b 00                	mov    (%eax),%eax
  801484:	8d 48 01             	lea    0x1(%eax),%ecx
  801487:	8b 55 14             	mov    0x14(%ebp),%edx
  80148a:	89 0a                	mov    %ecx,(%edx)
  80148c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801493:	8b 45 10             	mov    0x10(%ebp),%eax
  801496:	01 c2                	add    %eax,%edx
  801498:	8b 45 08             	mov    0x8(%ebp),%eax
  80149b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80149d:	eb 03                	jmp    8014a2 <strsplit+0x8f>
			string++;
  80149f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a5:	8a 00                	mov    (%eax),%al
  8014a7:	84 c0                	test   %al,%al
  8014a9:	74 8b                	je     801436 <strsplit+0x23>
  8014ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ae:	8a 00                	mov    (%eax),%al
  8014b0:	0f be c0             	movsbl %al,%eax
  8014b3:	50                   	push   %eax
  8014b4:	ff 75 0c             	pushl  0xc(%ebp)
  8014b7:	e8 25 fa ff ff       	call   800ee1 <strchr>
  8014bc:	83 c4 08             	add    $0x8,%esp
  8014bf:	85 c0                	test   %eax,%eax
  8014c1:	74 dc                	je     80149f <strsplit+0x8c>
			string++;
	}
  8014c3:	e9 6e ff ff ff       	jmp    801436 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014c8:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8014cc:	8b 00                	mov    (%eax),%eax
  8014ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d8:	01 d0                	add    %edx,%eax
  8014da:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014e0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014e5:	c9                   	leave  
  8014e6:	c3                   	ret    

008014e7 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014e7:	55                   	push   %ebp
  8014e8:	89 e5                	mov    %esp,%ebp
  8014ea:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014f3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014fa:	eb 4a                	jmp    801546 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014fc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801502:	01 c2                	add    %eax,%edx
  801504:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801507:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150a:	01 c8                	add    %ecx,%eax
  80150c:	8a 00                	mov    (%eax),%al
  80150e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801510:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801513:	8b 45 0c             	mov    0xc(%ebp),%eax
  801516:	01 d0                	add    %edx,%eax
  801518:	8a 00                	mov    (%eax),%al
  80151a:	3c 40                	cmp    $0x40,%al
  80151c:	7e 25                	jle    801543 <str2lower+0x5c>
  80151e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801521:	8b 45 0c             	mov    0xc(%ebp),%eax
  801524:	01 d0                	add    %edx,%eax
  801526:	8a 00                	mov    (%eax),%al
  801528:	3c 5a                	cmp    $0x5a,%al
  80152a:	7f 17                	jg     801543 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80152c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80152f:	8b 45 08             	mov    0x8(%ebp),%eax
  801532:	01 d0                	add    %edx,%eax
  801534:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801537:	8b 55 08             	mov    0x8(%ebp),%edx
  80153a:	01 ca                	add    %ecx,%edx
  80153c:	8a 12                	mov    (%edx),%dl
  80153e:	83 c2 20             	add    $0x20,%edx
  801541:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801543:	ff 45 fc             	incl   -0x4(%ebp)
  801546:	ff 75 0c             	pushl  0xc(%ebp)
  801549:	e8 01 f8 ff ff       	call   800d4f <strlen>
  80154e:	83 c4 04             	add    $0x4,%esp
  801551:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801554:	7f a6                	jg     8014fc <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801556:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801559:	c9                   	leave  
  80155a:	c3                   	ret    

0080155b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80155b:	55                   	push   %ebp
  80155c:	89 e5                	mov    %esp,%ebp
  80155e:	57                   	push   %edi
  80155f:	56                   	push   %esi
  801560:	53                   	push   %ebx
  801561:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801564:	8b 45 08             	mov    0x8(%ebp),%eax
  801567:	8b 55 0c             	mov    0xc(%ebp),%edx
  80156a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80156d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801570:	8b 7d 18             	mov    0x18(%ebp),%edi
  801573:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801576:	cd 30                	int    $0x30
  801578:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80157b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80157e:	83 c4 10             	add    $0x10,%esp
  801581:	5b                   	pop    %ebx
  801582:	5e                   	pop    %esi
  801583:	5f                   	pop    %edi
  801584:	5d                   	pop    %ebp
  801585:	c3                   	ret    

00801586 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801586:	55                   	push   %ebp
  801587:	89 e5                	mov    %esp,%ebp
  801589:	83 ec 04             	sub    $0x4,%esp
  80158c:	8b 45 10             	mov    0x10(%ebp),%eax
  80158f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801592:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801595:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801599:	8b 45 08             	mov    0x8(%ebp),%eax
  80159c:	6a 00                	push   $0x0
  80159e:	51                   	push   %ecx
  80159f:	52                   	push   %edx
  8015a0:	ff 75 0c             	pushl  0xc(%ebp)
  8015a3:	50                   	push   %eax
  8015a4:	6a 00                	push   $0x0
  8015a6:	e8 b0 ff ff ff       	call   80155b <syscall>
  8015ab:	83 c4 18             	add    $0x18,%esp
}
  8015ae:	90                   	nop
  8015af:	c9                   	leave  
  8015b0:	c3                   	ret    

008015b1 <sys_cgetc>:

int
sys_cgetc(void)
{
  8015b1:	55                   	push   %ebp
  8015b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8015b4:	6a 00                	push   $0x0
  8015b6:	6a 00                	push   $0x0
  8015b8:	6a 00                	push   $0x0
  8015ba:	6a 00                	push   $0x0
  8015bc:	6a 00                	push   $0x0
  8015be:	6a 02                	push   $0x2
  8015c0:	e8 96 ff ff ff       	call   80155b <syscall>
  8015c5:	83 c4 18             	add    $0x18,%esp
}
  8015c8:	c9                   	leave  
  8015c9:	c3                   	ret    

008015ca <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015ca:	55                   	push   %ebp
  8015cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015cd:	6a 00                	push   $0x0
  8015cf:	6a 00                	push   $0x0
  8015d1:	6a 00                	push   $0x0
  8015d3:	6a 00                	push   $0x0
  8015d5:	6a 00                	push   $0x0
  8015d7:	6a 03                	push   $0x3
  8015d9:	e8 7d ff ff ff       	call   80155b <syscall>
  8015de:	83 c4 18             	add    $0x18,%esp
}
  8015e1:	90                   	nop
  8015e2:	c9                   	leave  
  8015e3:	c3                   	ret    

008015e4 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015e4:	55                   	push   %ebp
  8015e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015e7:	6a 00                	push   $0x0
  8015e9:	6a 00                	push   $0x0
  8015eb:	6a 00                	push   $0x0
  8015ed:	6a 00                	push   $0x0
  8015ef:	6a 00                	push   $0x0
  8015f1:	6a 04                	push   $0x4
  8015f3:	e8 63 ff ff ff       	call   80155b <syscall>
  8015f8:	83 c4 18             	add    $0x18,%esp
}
  8015fb:	90                   	nop
  8015fc:	c9                   	leave  
  8015fd:	c3                   	ret    

008015fe <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015fe:	55                   	push   %ebp
  8015ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801601:	8b 55 0c             	mov    0xc(%ebp),%edx
  801604:	8b 45 08             	mov    0x8(%ebp),%eax
  801607:	6a 00                	push   $0x0
  801609:	6a 00                	push   $0x0
  80160b:	6a 00                	push   $0x0
  80160d:	52                   	push   %edx
  80160e:	50                   	push   %eax
  80160f:	6a 08                	push   $0x8
  801611:	e8 45 ff ff ff       	call   80155b <syscall>
  801616:	83 c4 18             	add    $0x18,%esp
}
  801619:	c9                   	leave  
  80161a:	c3                   	ret    

0080161b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80161b:	55                   	push   %ebp
  80161c:	89 e5                	mov    %esp,%ebp
  80161e:	56                   	push   %esi
  80161f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801620:	8b 75 18             	mov    0x18(%ebp),%esi
  801623:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801626:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801629:	8b 55 0c             	mov    0xc(%ebp),%edx
  80162c:	8b 45 08             	mov    0x8(%ebp),%eax
  80162f:	56                   	push   %esi
  801630:	53                   	push   %ebx
  801631:	51                   	push   %ecx
  801632:	52                   	push   %edx
  801633:	50                   	push   %eax
  801634:	6a 09                	push   $0x9
  801636:	e8 20 ff ff ff       	call   80155b <syscall>
  80163b:	83 c4 18             	add    $0x18,%esp
}
  80163e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801641:	5b                   	pop    %ebx
  801642:	5e                   	pop    %esi
  801643:	5d                   	pop    %ebp
  801644:	c3                   	ret    

00801645 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801645:	55                   	push   %ebp
  801646:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801648:	6a 00                	push   $0x0
  80164a:	6a 00                	push   $0x0
  80164c:	6a 00                	push   $0x0
  80164e:	6a 00                	push   $0x0
  801650:	ff 75 08             	pushl  0x8(%ebp)
  801653:	6a 0a                	push   $0xa
  801655:	e8 01 ff ff ff       	call   80155b <syscall>
  80165a:	83 c4 18             	add    $0x18,%esp
}
  80165d:	c9                   	leave  
  80165e:	c3                   	ret    

0080165f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80165f:	55                   	push   %ebp
  801660:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801662:	6a 00                	push   $0x0
  801664:	6a 00                	push   $0x0
  801666:	6a 00                	push   $0x0
  801668:	ff 75 0c             	pushl  0xc(%ebp)
  80166b:	ff 75 08             	pushl  0x8(%ebp)
  80166e:	6a 0b                	push   $0xb
  801670:	e8 e6 fe ff ff       	call   80155b <syscall>
  801675:	83 c4 18             	add    $0x18,%esp
}
  801678:	c9                   	leave  
  801679:	c3                   	ret    

0080167a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80167a:	55                   	push   %ebp
  80167b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80167d:	6a 00                	push   $0x0
  80167f:	6a 00                	push   $0x0
  801681:	6a 00                	push   $0x0
  801683:	6a 00                	push   $0x0
  801685:	6a 00                	push   $0x0
  801687:	6a 0c                	push   $0xc
  801689:	e8 cd fe ff ff       	call   80155b <syscall>
  80168e:	83 c4 18             	add    $0x18,%esp
}
  801691:	c9                   	leave  
  801692:	c3                   	ret    

00801693 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801693:	55                   	push   %ebp
  801694:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801696:	6a 00                	push   $0x0
  801698:	6a 00                	push   $0x0
  80169a:	6a 00                	push   $0x0
  80169c:	6a 00                	push   $0x0
  80169e:	6a 00                	push   $0x0
  8016a0:	6a 0d                	push   $0xd
  8016a2:	e8 b4 fe ff ff       	call   80155b <syscall>
  8016a7:	83 c4 18             	add    $0x18,%esp
}
  8016aa:	c9                   	leave  
  8016ab:	c3                   	ret    

008016ac <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8016ac:	55                   	push   %ebp
  8016ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8016af:	6a 00                	push   $0x0
  8016b1:	6a 00                	push   $0x0
  8016b3:	6a 00                	push   $0x0
  8016b5:	6a 00                	push   $0x0
  8016b7:	6a 00                	push   $0x0
  8016b9:	6a 0e                	push   $0xe
  8016bb:	e8 9b fe ff ff       	call   80155b <syscall>
  8016c0:	83 c4 18             	add    $0x18,%esp
}
  8016c3:	c9                   	leave  
  8016c4:	c3                   	ret    

008016c5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016c5:	55                   	push   %ebp
  8016c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016c8:	6a 00                	push   $0x0
  8016ca:	6a 00                	push   $0x0
  8016cc:	6a 00                	push   $0x0
  8016ce:	6a 00                	push   $0x0
  8016d0:	6a 00                	push   $0x0
  8016d2:	6a 0f                	push   $0xf
  8016d4:	e8 82 fe ff ff       	call   80155b <syscall>
  8016d9:	83 c4 18             	add    $0x18,%esp
}
  8016dc:	c9                   	leave  
  8016dd:	c3                   	ret    

008016de <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016de:	55                   	push   %ebp
  8016df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016e1:	6a 00                	push   $0x0
  8016e3:	6a 00                	push   $0x0
  8016e5:	6a 00                	push   $0x0
  8016e7:	6a 00                	push   $0x0
  8016e9:	ff 75 08             	pushl  0x8(%ebp)
  8016ec:	6a 10                	push   $0x10
  8016ee:	e8 68 fe ff ff       	call   80155b <syscall>
  8016f3:	83 c4 18             	add    $0x18,%esp
}
  8016f6:	c9                   	leave  
  8016f7:	c3                   	ret    

008016f8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016f8:	55                   	push   %ebp
  8016f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 00                	push   $0x0
  801703:	6a 00                	push   $0x0
  801705:	6a 11                	push   $0x11
  801707:	e8 4f fe ff ff       	call   80155b <syscall>
  80170c:	83 c4 18             	add    $0x18,%esp
}
  80170f:	90                   	nop
  801710:	c9                   	leave  
  801711:	c3                   	ret    

00801712 <sys_cputc>:

void
sys_cputc(const char c)
{
  801712:	55                   	push   %ebp
  801713:	89 e5                	mov    %esp,%ebp
  801715:	83 ec 04             	sub    $0x4,%esp
  801718:	8b 45 08             	mov    0x8(%ebp),%eax
  80171b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80171e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801722:	6a 00                	push   $0x0
  801724:	6a 00                	push   $0x0
  801726:	6a 00                	push   $0x0
  801728:	6a 00                	push   $0x0
  80172a:	50                   	push   %eax
  80172b:	6a 01                	push   $0x1
  80172d:	e8 29 fe ff ff       	call   80155b <syscall>
  801732:	83 c4 18             	add    $0x18,%esp
}
  801735:	90                   	nop
  801736:	c9                   	leave  
  801737:	c3                   	ret    

00801738 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801738:	55                   	push   %ebp
  801739:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80173b:	6a 00                	push   $0x0
  80173d:	6a 00                	push   $0x0
  80173f:	6a 00                	push   $0x0
  801741:	6a 00                	push   $0x0
  801743:	6a 00                	push   $0x0
  801745:	6a 14                	push   $0x14
  801747:	e8 0f fe ff ff       	call   80155b <syscall>
  80174c:	83 c4 18             	add    $0x18,%esp
}
  80174f:	90                   	nop
  801750:	c9                   	leave  
  801751:	c3                   	ret    

00801752 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801752:	55                   	push   %ebp
  801753:	89 e5                	mov    %esp,%ebp
  801755:	83 ec 04             	sub    $0x4,%esp
  801758:	8b 45 10             	mov    0x10(%ebp),%eax
  80175b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80175e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801761:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801765:	8b 45 08             	mov    0x8(%ebp),%eax
  801768:	6a 00                	push   $0x0
  80176a:	51                   	push   %ecx
  80176b:	52                   	push   %edx
  80176c:	ff 75 0c             	pushl  0xc(%ebp)
  80176f:	50                   	push   %eax
  801770:	6a 15                	push   $0x15
  801772:	e8 e4 fd ff ff       	call   80155b <syscall>
  801777:	83 c4 18             	add    $0x18,%esp
}
  80177a:	c9                   	leave  
  80177b:	c3                   	ret    

0080177c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80177c:	55                   	push   %ebp
  80177d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80177f:	8b 55 10             	mov    0x10(%ebp),%edx
  801782:	8b 45 0c             	mov    0xc(%ebp),%eax
  801785:	6a 00                	push   $0x0
  801787:	6a 00                	push   $0x0
  801789:	52                   	push   %edx
  80178a:	50                   	push   %eax
  80178b:	ff 75 08             	pushl  0x8(%ebp)
  80178e:	6a 16                	push   $0x16
  801790:	e8 c6 fd ff ff       	call   80155b <syscall>
  801795:	83 c4 18             	add    $0x18,%esp
}
  801798:	c9                   	leave  
  801799:	c3                   	ret    

0080179a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80179a:	55                   	push   %ebp
  80179b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80179d:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	52                   	push   %edx
  8017aa:	50                   	push   %eax
  8017ab:	6a 17                	push   $0x17
  8017ad:	e8 a9 fd ff ff       	call   80155b <syscall>
  8017b2:	83 c4 18             	add    $0x18,%esp
}
  8017b5:	c9                   	leave  
  8017b6:	c3                   	ret    

008017b7 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8017b7:	55                   	push   %ebp
  8017b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8017ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c0:	6a 00                	push   $0x0
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	52                   	push   %edx
  8017c7:	50                   	push   %eax
  8017c8:	6a 18                	push   $0x18
  8017ca:	e8 8c fd ff ff       	call   80155b <syscall>
  8017cf:	83 c4 18             	add    $0x18,%esp
}
  8017d2:	c9                   	leave  
  8017d3:	c3                   	ret    

008017d4 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017d4:	55                   	push   %ebp
  8017d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017da:	6a 00                	push   $0x0
  8017dc:	ff 75 14             	pushl  0x14(%ebp)
  8017df:	ff 75 10             	pushl  0x10(%ebp)
  8017e2:	ff 75 0c             	pushl  0xc(%ebp)
  8017e5:	50                   	push   %eax
  8017e6:	6a 19                	push   $0x19
  8017e8:	e8 6e fd ff ff       	call   80155b <syscall>
  8017ed:	83 c4 18             	add    $0x18,%esp
}
  8017f0:	c9                   	leave  
  8017f1:	c3                   	ret    

008017f2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017f2:	55                   	push   %ebp
  8017f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	50                   	push   %eax
  801801:	6a 1a                	push   $0x1a
  801803:	e8 53 fd ff ff       	call   80155b <syscall>
  801808:	83 c4 18             	add    $0x18,%esp
}
  80180b:	90                   	nop
  80180c:	c9                   	leave  
  80180d:	c3                   	ret    

0080180e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80180e:	55                   	push   %ebp
  80180f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801811:	8b 45 08             	mov    0x8(%ebp),%eax
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	6a 00                	push   $0x0
  80181a:	6a 00                	push   $0x0
  80181c:	50                   	push   %eax
  80181d:	6a 1b                	push   $0x1b
  80181f:	e8 37 fd ff ff       	call   80155b <syscall>
  801824:	83 c4 18             	add    $0x18,%esp
}
  801827:	c9                   	leave  
  801828:	c3                   	ret    

00801829 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801829:	55                   	push   %ebp
  80182a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	6a 00                	push   $0x0
  801832:	6a 00                	push   $0x0
  801834:	6a 00                	push   $0x0
  801836:	6a 05                	push   $0x5
  801838:	e8 1e fd ff ff       	call   80155b <syscall>
  80183d:	83 c4 18             	add    $0x18,%esp
}
  801840:	c9                   	leave  
  801841:	c3                   	ret    

00801842 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801842:	55                   	push   %ebp
  801843:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801845:	6a 00                	push   $0x0
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	6a 06                	push   $0x6
  801851:	e8 05 fd ff ff       	call   80155b <syscall>
  801856:	83 c4 18             	add    $0x18,%esp
}
  801859:	c9                   	leave  
  80185a:	c3                   	ret    

0080185b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80185b:	55                   	push   %ebp
  80185c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80185e:	6a 00                	push   $0x0
  801860:	6a 00                	push   $0x0
  801862:	6a 00                	push   $0x0
  801864:	6a 00                	push   $0x0
  801866:	6a 00                	push   $0x0
  801868:	6a 07                	push   $0x7
  80186a:	e8 ec fc ff ff       	call   80155b <syscall>
  80186f:	83 c4 18             	add    $0x18,%esp
}
  801872:	c9                   	leave  
  801873:	c3                   	ret    

00801874 <sys_exit_env>:


void sys_exit_env(void)
{
  801874:	55                   	push   %ebp
  801875:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801877:	6a 00                	push   $0x0
  801879:	6a 00                	push   $0x0
  80187b:	6a 00                	push   $0x0
  80187d:	6a 00                	push   $0x0
  80187f:	6a 00                	push   $0x0
  801881:	6a 1c                	push   $0x1c
  801883:	e8 d3 fc ff ff       	call   80155b <syscall>
  801888:	83 c4 18             	add    $0x18,%esp
}
  80188b:	90                   	nop
  80188c:	c9                   	leave  
  80188d:	c3                   	ret    

0080188e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80188e:	55                   	push   %ebp
  80188f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801891:	6a 00                	push   $0x0
  801893:	6a 00                	push   $0x0
  801895:	ff 75 10             	pushl  0x10(%ebp)
  801898:	ff 75 0c             	pushl  0xc(%ebp)
  80189b:	ff 75 08             	pushl  0x8(%ebp)
  80189e:	6a 13                	push   $0x13
  8018a0:	e8 b6 fc ff ff       	call   80155b <syscall>
  8018a5:	83 c4 18             	add    $0x18,%esp
	return ;
  8018a8:	90                   	nop
}
  8018a9:	c9                   	leave  
  8018aa:	c3                   	ret    

008018ab <sys_rcr2>:
uint32 sys_rcr2()
{
  8018ab:	55                   	push   %ebp
  8018ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8018ae:	6a 00                	push   $0x0
  8018b0:	6a 00                	push   $0x0
  8018b2:	6a 00                	push   $0x0
  8018b4:	6a 00                	push   $0x0
  8018b6:	6a 00                	push   $0x0
  8018b8:	6a 1e                	push   $0x1e
  8018ba:	e8 9c fc ff ff       	call   80155b <syscall>
  8018bf:	83 c4 18             	add    $0x18,%esp
}
  8018c2:	c9                   	leave  
  8018c3:	c3                   	ret    

008018c4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018c4:	55                   	push   %ebp
  8018c5:	89 e5                	mov    %esp,%ebp
  8018c7:	83 ec 04             	sub    $0x4,%esp
  8018ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018d0:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018d4:	6a 00                	push   $0x0
  8018d6:	6a 00                	push   $0x0
  8018d8:	6a 00                	push   $0x0
  8018da:	6a 00                	push   $0x0
  8018dc:	50                   	push   %eax
  8018dd:	6a 1f                	push   $0x1f
  8018df:	e8 77 fc ff ff       	call   80155b <syscall>
  8018e4:	83 c4 18             	add    $0x18,%esp
	return ;
  8018e7:	90                   	nop
}
  8018e8:	c9                   	leave  
  8018e9:	c3                   	ret    

008018ea <rsttst>:
void rsttst()
{
  8018ea:	55                   	push   %ebp
  8018eb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018ed:	6a 00                	push   $0x0
  8018ef:	6a 00                	push   $0x0
  8018f1:	6a 00                	push   $0x0
  8018f3:	6a 00                	push   $0x0
  8018f5:	6a 00                	push   $0x0
  8018f7:	6a 21                	push   $0x21
  8018f9:	e8 5d fc ff ff       	call   80155b <syscall>
  8018fe:	83 c4 18             	add    $0x18,%esp
	return ;
  801901:	90                   	nop
}
  801902:	c9                   	leave  
  801903:	c3                   	ret    

00801904 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801904:	55                   	push   %ebp
  801905:	89 e5                	mov    %esp,%ebp
  801907:	83 ec 04             	sub    $0x4,%esp
  80190a:	8b 45 14             	mov    0x14(%ebp),%eax
  80190d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801910:	8b 55 18             	mov    0x18(%ebp),%edx
  801913:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801917:	52                   	push   %edx
  801918:	50                   	push   %eax
  801919:	ff 75 10             	pushl  0x10(%ebp)
  80191c:	ff 75 0c             	pushl  0xc(%ebp)
  80191f:	ff 75 08             	pushl  0x8(%ebp)
  801922:	6a 20                	push   $0x20
  801924:	e8 32 fc ff ff       	call   80155b <syscall>
  801929:	83 c4 18             	add    $0x18,%esp
	return ;
  80192c:	90                   	nop
}
  80192d:	c9                   	leave  
  80192e:	c3                   	ret    

0080192f <chktst>:
void chktst(uint32 n)
{
  80192f:	55                   	push   %ebp
  801930:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801932:	6a 00                	push   $0x0
  801934:	6a 00                	push   $0x0
  801936:	6a 00                	push   $0x0
  801938:	6a 00                	push   $0x0
  80193a:	ff 75 08             	pushl  0x8(%ebp)
  80193d:	6a 22                	push   $0x22
  80193f:	e8 17 fc ff ff       	call   80155b <syscall>
  801944:	83 c4 18             	add    $0x18,%esp
	return ;
  801947:	90                   	nop
}
  801948:	c9                   	leave  
  801949:	c3                   	ret    

0080194a <inctst>:

void inctst()
{
  80194a:	55                   	push   %ebp
  80194b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80194d:	6a 00                	push   $0x0
  80194f:	6a 00                	push   $0x0
  801951:	6a 00                	push   $0x0
  801953:	6a 00                	push   $0x0
  801955:	6a 00                	push   $0x0
  801957:	6a 23                	push   $0x23
  801959:	e8 fd fb ff ff       	call   80155b <syscall>
  80195e:	83 c4 18             	add    $0x18,%esp
	return ;
  801961:	90                   	nop
}
  801962:	c9                   	leave  
  801963:	c3                   	ret    

00801964 <gettst>:
uint32 gettst()
{
  801964:	55                   	push   %ebp
  801965:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801967:	6a 00                	push   $0x0
  801969:	6a 00                	push   $0x0
  80196b:	6a 00                	push   $0x0
  80196d:	6a 00                	push   $0x0
  80196f:	6a 00                	push   $0x0
  801971:	6a 24                	push   $0x24
  801973:	e8 e3 fb ff ff       	call   80155b <syscall>
  801978:	83 c4 18             	add    $0x18,%esp
}
  80197b:	c9                   	leave  
  80197c:	c3                   	ret    

0080197d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80197d:	55                   	push   %ebp
  80197e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801980:	6a 00                	push   $0x0
  801982:	6a 00                	push   $0x0
  801984:	6a 00                	push   $0x0
  801986:	6a 00                	push   $0x0
  801988:	6a 00                	push   $0x0
  80198a:	6a 25                	push   $0x25
  80198c:	e8 ca fb ff ff       	call   80155b <syscall>
  801991:	83 c4 18             	add    $0x18,%esp
  801994:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801999:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80199e:	c9                   	leave  
  80199f:	c3                   	ret    

008019a0 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8019a0:	55                   	push   %ebp
  8019a1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8019a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a6:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8019ab:	6a 00                	push   $0x0
  8019ad:	6a 00                	push   $0x0
  8019af:	6a 00                	push   $0x0
  8019b1:	6a 00                	push   $0x0
  8019b3:	ff 75 08             	pushl  0x8(%ebp)
  8019b6:	6a 26                	push   $0x26
  8019b8:	e8 9e fb ff ff       	call   80155b <syscall>
  8019bd:	83 c4 18             	add    $0x18,%esp
	return ;
  8019c0:	90                   	nop
}
  8019c1:	c9                   	leave  
  8019c2:	c3                   	ret    

008019c3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8019c3:	55                   	push   %ebp
  8019c4:	89 e5                	mov    %esp,%ebp
  8019c6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019c7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019ca:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d3:	6a 00                	push   $0x0
  8019d5:	53                   	push   %ebx
  8019d6:	51                   	push   %ecx
  8019d7:	52                   	push   %edx
  8019d8:	50                   	push   %eax
  8019d9:	6a 27                	push   $0x27
  8019db:	e8 7b fb ff ff       	call   80155b <syscall>
  8019e0:	83 c4 18             	add    $0x18,%esp
}
  8019e3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019e6:	c9                   	leave  
  8019e7:	c3                   	ret    

008019e8 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019e8:	55                   	push   %ebp
  8019e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f1:	6a 00                	push   $0x0
  8019f3:	6a 00                	push   $0x0
  8019f5:	6a 00                	push   $0x0
  8019f7:	52                   	push   %edx
  8019f8:	50                   	push   %eax
  8019f9:	6a 28                	push   $0x28
  8019fb:	e8 5b fb ff ff       	call   80155b <syscall>
  801a00:	83 c4 18             	add    $0x18,%esp
}
  801a03:	c9                   	leave  
  801a04:	c3                   	ret    

00801a05 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801a05:	55                   	push   %ebp
  801a06:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801a08:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a0b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a11:	6a 00                	push   $0x0
  801a13:	51                   	push   %ecx
  801a14:	ff 75 10             	pushl  0x10(%ebp)
  801a17:	52                   	push   %edx
  801a18:	50                   	push   %eax
  801a19:	6a 29                	push   $0x29
  801a1b:	e8 3b fb ff ff       	call   80155b <syscall>
  801a20:	83 c4 18             	add    $0x18,%esp
}
  801a23:	c9                   	leave  
  801a24:	c3                   	ret    

00801a25 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a25:	55                   	push   %ebp
  801a26:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a28:	6a 00                	push   $0x0
  801a2a:	6a 00                	push   $0x0
  801a2c:	ff 75 10             	pushl  0x10(%ebp)
  801a2f:	ff 75 0c             	pushl  0xc(%ebp)
  801a32:	ff 75 08             	pushl  0x8(%ebp)
  801a35:	6a 12                	push   $0x12
  801a37:	e8 1f fb ff ff       	call   80155b <syscall>
  801a3c:	83 c4 18             	add    $0x18,%esp
	return ;
  801a3f:	90                   	nop
}
  801a40:	c9                   	leave  
  801a41:	c3                   	ret    

00801a42 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a42:	55                   	push   %ebp
  801a43:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a45:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a48:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4b:	6a 00                	push   $0x0
  801a4d:	6a 00                	push   $0x0
  801a4f:	6a 00                	push   $0x0
  801a51:	52                   	push   %edx
  801a52:	50                   	push   %eax
  801a53:	6a 2a                	push   $0x2a
  801a55:	e8 01 fb ff ff       	call   80155b <syscall>
  801a5a:	83 c4 18             	add    $0x18,%esp
	return;
  801a5d:	90                   	nop
}
  801a5e:	c9                   	leave  
  801a5f:	c3                   	ret    

00801a60 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a60:	55                   	push   %ebp
  801a61:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a63:	6a 00                	push   $0x0
  801a65:	6a 00                	push   $0x0
  801a67:	6a 00                	push   $0x0
  801a69:	6a 00                	push   $0x0
  801a6b:	6a 00                	push   $0x0
  801a6d:	6a 2b                	push   $0x2b
  801a6f:	e8 e7 fa ff ff       	call   80155b <syscall>
  801a74:	83 c4 18             	add    $0x18,%esp
}
  801a77:	c9                   	leave  
  801a78:	c3                   	ret    

00801a79 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a79:	55                   	push   %ebp
  801a7a:	89 e5                	mov    %esp,%ebp
  801a7c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a7f:	83 ec 04             	sub    $0x4,%esp
  801a82:	68 a8 25 80 00       	push   $0x8025a8
  801a87:	68 0a 01 00 00       	push   $0x10a
  801a8c:	68 b8 25 80 00       	push   $0x8025b8
  801a91:	e8 12 e9 ff ff       	call   8003a8 <_panic>

00801a96 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a96:	55                   	push   %ebp
  801a97:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a99:	6a 00                	push   $0x0
  801a9b:	6a 00                	push   $0x0
  801a9d:	6a 00                	push   $0x0
  801a9f:	ff 75 0c             	pushl  0xc(%ebp)
  801aa2:	ff 75 08             	pushl  0x8(%ebp)
  801aa5:	6a 33                	push   $0x33
  801aa7:	e8 af fa ff ff       	call   80155b <syscall>
  801aac:	83 c4 18             	add    $0x18,%esp
	return;
  801aaf:	90                   	nop
}
  801ab0:	c9                   	leave  
  801ab1:	c3                   	ret    

00801ab2 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801ab2:	55                   	push   %ebp
  801ab3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801ab5:	6a 00                	push   $0x0
  801ab7:	6a 00                	push   $0x0
  801ab9:	6a 00                	push   $0x0
  801abb:	ff 75 0c             	pushl  0xc(%ebp)
  801abe:	ff 75 08             	pushl  0x8(%ebp)
  801ac1:	6a 34                	push   $0x34
  801ac3:	e8 93 fa ff ff       	call   80155b <syscall>
  801ac8:	83 c4 18             	add    $0x18,%esp
	return ;
  801acb:	90                   	nop
}
  801acc:	c9                   	leave  
  801acd:	c3                   	ret    
  801ace:	66 90                	xchg   %ax,%ax

00801ad0 <__udivdi3>:
  801ad0:	55                   	push   %ebp
  801ad1:	57                   	push   %edi
  801ad2:	56                   	push   %esi
  801ad3:	53                   	push   %ebx
  801ad4:	83 ec 1c             	sub    $0x1c,%esp
  801ad7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801adb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801adf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801ae3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801ae7:	89 ca                	mov    %ecx,%edx
  801ae9:	89 f8                	mov    %edi,%eax
  801aeb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801aef:	85 f6                	test   %esi,%esi
  801af1:	75 2d                	jne    801b20 <__udivdi3+0x50>
  801af3:	39 cf                	cmp    %ecx,%edi
  801af5:	77 65                	ja     801b5c <__udivdi3+0x8c>
  801af7:	89 fd                	mov    %edi,%ebp
  801af9:	85 ff                	test   %edi,%edi
  801afb:	75 0b                	jne    801b08 <__udivdi3+0x38>
  801afd:	b8 01 00 00 00       	mov    $0x1,%eax
  801b02:	31 d2                	xor    %edx,%edx
  801b04:	f7 f7                	div    %edi
  801b06:	89 c5                	mov    %eax,%ebp
  801b08:	31 d2                	xor    %edx,%edx
  801b0a:	89 c8                	mov    %ecx,%eax
  801b0c:	f7 f5                	div    %ebp
  801b0e:	89 c1                	mov    %eax,%ecx
  801b10:	89 d8                	mov    %ebx,%eax
  801b12:	f7 f5                	div    %ebp
  801b14:	89 cf                	mov    %ecx,%edi
  801b16:	89 fa                	mov    %edi,%edx
  801b18:	83 c4 1c             	add    $0x1c,%esp
  801b1b:	5b                   	pop    %ebx
  801b1c:	5e                   	pop    %esi
  801b1d:	5f                   	pop    %edi
  801b1e:	5d                   	pop    %ebp
  801b1f:	c3                   	ret    
  801b20:	39 ce                	cmp    %ecx,%esi
  801b22:	77 28                	ja     801b4c <__udivdi3+0x7c>
  801b24:	0f bd fe             	bsr    %esi,%edi
  801b27:	83 f7 1f             	xor    $0x1f,%edi
  801b2a:	75 40                	jne    801b6c <__udivdi3+0x9c>
  801b2c:	39 ce                	cmp    %ecx,%esi
  801b2e:	72 0a                	jb     801b3a <__udivdi3+0x6a>
  801b30:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801b34:	0f 87 9e 00 00 00    	ja     801bd8 <__udivdi3+0x108>
  801b3a:	b8 01 00 00 00       	mov    $0x1,%eax
  801b3f:	89 fa                	mov    %edi,%edx
  801b41:	83 c4 1c             	add    $0x1c,%esp
  801b44:	5b                   	pop    %ebx
  801b45:	5e                   	pop    %esi
  801b46:	5f                   	pop    %edi
  801b47:	5d                   	pop    %ebp
  801b48:	c3                   	ret    
  801b49:	8d 76 00             	lea    0x0(%esi),%esi
  801b4c:	31 ff                	xor    %edi,%edi
  801b4e:	31 c0                	xor    %eax,%eax
  801b50:	89 fa                	mov    %edi,%edx
  801b52:	83 c4 1c             	add    $0x1c,%esp
  801b55:	5b                   	pop    %ebx
  801b56:	5e                   	pop    %esi
  801b57:	5f                   	pop    %edi
  801b58:	5d                   	pop    %ebp
  801b59:	c3                   	ret    
  801b5a:	66 90                	xchg   %ax,%ax
  801b5c:	89 d8                	mov    %ebx,%eax
  801b5e:	f7 f7                	div    %edi
  801b60:	31 ff                	xor    %edi,%edi
  801b62:	89 fa                	mov    %edi,%edx
  801b64:	83 c4 1c             	add    $0x1c,%esp
  801b67:	5b                   	pop    %ebx
  801b68:	5e                   	pop    %esi
  801b69:	5f                   	pop    %edi
  801b6a:	5d                   	pop    %ebp
  801b6b:	c3                   	ret    
  801b6c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b71:	89 eb                	mov    %ebp,%ebx
  801b73:	29 fb                	sub    %edi,%ebx
  801b75:	89 f9                	mov    %edi,%ecx
  801b77:	d3 e6                	shl    %cl,%esi
  801b79:	89 c5                	mov    %eax,%ebp
  801b7b:	88 d9                	mov    %bl,%cl
  801b7d:	d3 ed                	shr    %cl,%ebp
  801b7f:	89 e9                	mov    %ebp,%ecx
  801b81:	09 f1                	or     %esi,%ecx
  801b83:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b87:	89 f9                	mov    %edi,%ecx
  801b89:	d3 e0                	shl    %cl,%eax
  801b8b:	89 c5                	mov    %eax,%ebp
  801b8d:	89 d6                	mov    %edx,%esi
  801b8f:	88 d9                	mov    %bl,%cl
  801b91:	d3 ee                	shr    %cl,%esi
  801b93:	89 f9                	mov    %edi,%ecx
  801b95:	d3 e2                	shl    %cl,%edx
  801b97:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b9b:	88 d9                	mov    %bl,%cl
  801b9d:	d3 e8                	shr    %cl,%eax
  801b9f:	09 c2                	or     %eax,%edx
  801ba1:	89 d0                	mov    %edx,%eax
  801ba3:	89 f2                	mov    %esi,%edx
  801ba5:	f7 74 24 0c          	divl   0xc(%esp)
  801ba9:	89 d6                	mov    %edx,%esi
  801bab:	89 c3                	mov    %eax,%ebx
  801bad:	f7 e5                	mul    %ebp
  801baf:	39 d6                	cmp    %edx,%esi
  801bb1:	72 19                	jb     801bcc <__udivdi3+0xfc>
  801bb3:	74 0b                	je     801bc0 <__udivdi3+0xf0>
  801bb5:	89 d8                	mov    %ebx,%eax
  801bb7:	31 ff                	xor    %edi,%edi
  801bb9:	e9 58 ff ff ff       	jmp    801b16 <__udivdi3+0x46>
  801bbe:	66 90                	xchg   %ax,%ax
  801bc0:	8b 54 24 08          	mov    0x8(%esp),%edx
  801bc4:	89 f9                	mov    %edi,%ecx
  801bc6:	d3 e2                	shl    %cl,%edx
  801bc8:	39 c2                	cmp    %eax,%edx
  801bca:	73 e9                	jae    801bb5 <__udivdi3+0xe5>
  801bcc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801bcf:	31 ff                	xor    %edi,%edi
  801bd1:	e9 40 ff ff ff       	jmp    801b16 <__udivdi3+0x46>
  801bd6:	66 90                	xchg   %ax,%ax
  801bd8:	31 c0                	xor    %eax,%eax
  801bda:	e9 37 ff ff ff       	jmp    801b16 <__udivdi3+0x46>
  801bdf:	90                   	nop

00801be0 <__umoddi3>:
  801be0:	55                   	push   %ebp
  801be1:	57                   	push   %edi
  801be2:	56                   	push   %esi
  801be3:	53                   	push   %ebx
  801be4:	83 ec 1c             	sub    $0x1c,%esp
  801be7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801beb:	8b 74 24 34          	mov    0x34(%esp),%esi
  801bef:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801bf3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801bf7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801bfb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801bff:	89 f3                	mov    %esi,%ebx
  801c01:	89 fa                	mov    %edi,%edx
  801c03:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c07:	89 34 24             	mov    %esi,(%esp)
  801c0a:	85 c0                	test   %eax,%eax
  801c0c:	75 1a                	jne    801c28 <__umoddi3+0x48>
  801c0e:	39 f7                	cmp    %esi,%edi
  801c10:	0f 86 a2 00 00 00    	jbe    801cb8 <__umoddi3+0xd8>
  801c16:	89 c8                	mov    %ecx,%eax
  801c18:	89 f2                	mov    %esi,%edx
  801c1a:	f7 f7                	div    %edi
  801c1c:	89 d0                	mov    %edx,%eax
  801c1e:	31 d2                	xor    %edx,%edx
  801c20:	83 c4 1c             	add    $0x1c,%esp
  801c23:	5b                   	pop    %ebx
  801c24:	5e                   	pop    %esi
  801c25:	5f                   	pop    %edi
  801c26:	5d                   	pop    %ebp
  801c27:	c3                   	ret    
  801c28:	39 f0                	cmp    %esi,%eax
  801c2a:	0f 87 ac 00 00 00    	ja     801cdc <__umoddi3+0xfc>
  801c30:	0f bd e8             	bsr    %eax,%ebp
  801c33:	83 f5 1f             	xor    $0x1f,%ebp
  801c36:	0f 84 ac 00 00 00    	je     801ce8 <__umoddi3+0x108>
  801c3c:	bf 20 00 00 00       	mov    $0x20,%edi
  801c41:	29 ef                	sub    %ebp,%edi
  801c43:	89 fe                	mov    %edi,%esi
  801c45:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c49:	89 e9                	mov    %ebp,%ecx
  801c4b:	d3 e0                	shl    %cl,%eax
  801c4d:	89 d7                	mov    %edx,%edi
  801c4f:	89 f1                	mov    %esi,%ecx
  801c51:	d3 ef                	shr    %cl,%edi
  801c53:	09 c7                	or     %eax,%edi
  801c55:	89 e9                	mov    %ebp,%ecx
  801c57:	d3 e2                	shl    %cl,%edx
  801c59:	89 14 24             	mov    %edx,(%esp)
  801c5c:	89 d8                	mov    %ebx,%eax
  801c5e:	d3 e0                	shl    %cl,%eax
  801c60:	89 c2                	mov    %eax,%edx
  801c62:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c66:	d3 e0                	shl    %cl,%eax
  801c68:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c6c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c70:	89 f1                	mov    %esi,%ecx
  801c72:	d3 e8                	shr    %cl,%eax
  801c74:	09 d0                	or     %edx,%eax
  801c76:	d3 eb                	shr    %cl,%ebx
  801c78:	89 da                	mov    %ebx,%edx
  801c7a:	f7 f7                	div    %edi
  801c7c:	89 d3                	mov    %edx,%ebx
  801c7e:	f7 24 24             	mull   (%esp)
  801c81:	89 c6                	mov    %eax,%esi
  801c83:	89 d1                	mov    %edx,%ecx
  801c85:	39 d3                	cmp    %edx,%ebx
  801c87:	0f 82 87 00 00 00    	jb     801d14 <__umoddi3+0x134>
  801c8d:	0f 84 91 00 00 00    	je     801d24 <__umoddi3+0x144>
  801c93:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c97:	29 f2                	sub    %esi,%edx
  801c99:	19 cb                	sbb    %ecx,%ebx
  801c9b:	89 d8                	mov    %ebx,%eax
  801c9d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ca1:	d3 e0                	shl    %cl,%eax
  801ca3:	89 e9                	mov    %ebp,%ecx
  801ca5:	d3 ea                	shr    %cl,%edx
  801ca7:	09 d0                	or     %edx,%eax
  801ca9:	89 e9                	mov    %ebp,%ecx
  801cab:	d3 eb                	shr    %cl,%ebx
  801cad:	89 da                	mov    %ebx,%edx
  801caf:	83 c4 1c             	add    $0x1c,%esp
  801cb2:	5b                   	pop    %ebx
  801cb3:	5e                   	pop    %esi
  801cb4:	5f                   	pop    %edi
  801cb5:	5d                   	pop    %ebp
  801cb6:	c3                   	ret    
  801cb7:	90                   	nop
  801cb8:	89 fd                	mov    %edi,%ebp
  801cba:	85 ff                	test   %edi,%edi
  801cbc:	75 0b                	jne    801cc9 <__umoddi3+0xe9>
  801cbe:	b8 01 00 00 00       	mov    $0x1,%eax
  801cc3:	31 d2                	xor    %edx,%edx
  801cc5:	f7 f7                	div    %edi
  801cc7:	89 c5                	mov    %eax,%ebp
  801cc9:	89 f0                	mov    %esi,%eax
  801ccb:	31 d2                	xor    %edx,%edx
  801ccd:	f7 f5                	div    %ebp
  801ccf:	89 c8                	mov    %ecx,%eax
  801cd1:	f7 f5                	div    %ebp
  801cd3:	89 d0                	mov    %edx,%eax
  801cd5:	e9 44 ff ff ff       	jmp    801c1e <__umoddi3+0x3e>
  801cda:	66 90                	xchg   %ax,%ax
  801cdc:	89 c8                	mov    %ecx,%eax
  801cde:	89 f2                	mov    %esi,%edx
  801ce0:	83 c4 1c             	add    $0x1c,%esp
  801ce3:	5b                   	pop    %ebx
  801ce4:	5e                   	pop    %esi
  801ce5:	5f                   	pop    %edi
  801ce6:	5d                   	pop    %ebp
  801ce7:	c3                   	ret    
  801ce8:	3b 04 24             	cmp    (%esp),%eax
  801ceb:	72 06                	jb     801cf3 <__umoddi3+0x113>
  801ced:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801cf1:	77 0f                	ja     801d02 <__umoddi3+0x122>
  801cf3:	89 f2                	mov    %esi,%edx
  801cf5:	29 f9                	sub    %edi,%ecx
  801cf7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801cfb:	89 14 24             	mov    %edx,(%esp)
  801cfe:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801d02:	8b 44 24 04          	mov    0x4(%esp),%eax
  801d06:	8b 14 24             	mov    (%esp),%edx
  801d09:	83 c4 1c             	add    $0x1c,%esp
  801d0c:	5b                   	pop    %ebx
  801d0d:	5e                   	pop    %esi
  801d0e:	5f                   	pop    %edi
  801d0f:	5d                   	pop    %ebp
  801d10:	c3                   	ret    
  801d11:	8d 76 00             	lea    0x0(%esi),%esi
  801d14:	2b 04 24             	sub    (%esp),%eax
  801d17:	19 fa                	sbb    %edi,%edx
  801d19:	89 d1                	mov    %edx,%ecx
  801d1b:	89 c6                	mov    %eax,%esi
  801d1d:	e9 71 ff ff ff       	jmp    801c93 <__umoddi3+0xb3>
  801d22:	66 90                	xchg   %ax,%ax
  801d24:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801d28:	72 ea                	jb     801d14 <__umoddi3+0x134>
  801d2a:	89 d9                	mov    %ebx,%ecx
  801d2c:	e9 62 ff ff ff       	jmp    801c93 <__umoddi3+0xb3>
